import { createClient } from "npm:@supabase/supabase-js@2";

const allowedOrigin = Deno.env.get("FRONTEND_ORIGIN") || "";

const corsHeaders = {
  "Access-Control-Allow-Origin": allowedOrigin,
  "Access-Control-Allow-Headers":
    "authorization, x-client-info, apikey, content-type",
  "Access-Control-Allow-Methods": "POST, OPTIONS",
  "Vary": "Origin",
  "Content-Type": "application/json; charset=utf-8",
};


function json(body: Record<string, unknown>, status = 200): Response {
  return new Response(JSON.stringify(body), { status, headers: corsHeaders });
}

function namedKey(variableName: string): string | null {
  const raw = Deno.env.get(variableName);
  if (!raw) return null;
  try {
    const parsed = JSON.parse(raw);
    return parsed && typeof parsed.default === "string" ? parsed.default : null;
  } catch {
    return raw;
  }
}

async function adminContext(req: Request) {
  const match = (req.headers.get("Authorization") || "").match(/^Bearer\s+(.+)$/i);
  if (!match) throw Object.assign(new Error("Sesi login tidak valid."), { status: 401 });

  const url = Deno.env.get("SUPABASE_URL");
  if (!url) throw new Error("Konfigurasi URL Supabase pada Edge Function belum tersedia.");

  const publishableKey =
    namedKey("SUPABASE_PUBLISHABLE_KEYS") ||
    Deno.env.get("SUPABASE_PUBLISHABLE_KEY") ||
    Deno.env.get("SUPABASE_ANON_KEY");
  const secretKey =
    namedKey("SUPABASE_SECRET_KEYS") ||
    Deno.env.get("SUPABASE_SECRET_KEY") ||
    Deno.env.get("SUPABASE_SERVICE_ROLE_KEY");

  if (!publishableKey) throw new Error("Publishable Key server tidak tersedia.");
  if (!secretKey) throw new Error("Secret Key server tidak tersedia.");

  const token = match[1];
  const authClient = createClient(url, publishableKey, {
    auth: { autoRefreshToken: false, persistSession: false, detectSessionInUrl: false },
    global: { headers: { Authorization: `Bearer ${token}` } },
  });

  const { data: authData, error: authError } = await authClient.auth.getUser(token);
  if (authError || !authData.user) {
    throw Object.assign(new Error("Sesi login tidak valid atau sudah berakhir."), {
      status: 401,
    });
  }

  const adminClient = createClient(url, secretKey, {
    auth: { autoRefreshToken: false, persistSession: false, detectSessionInUrl: false },
  });

  const { data: memberships, error } = await adminClient
    .from("memberships")
    .select("id,institution_id,user_id,role,is_active,full_name")
    .eq("user_id", authData.user.id)
    .eq("is_active", true)
    .limit(2);

  if (error) throw new Error("Gagal memeriksa hak akses Admin.");
  if (!memberships || memberships.length !== 1) {
    throw Object.assign(
      new Error("Keanggotaan aktif tidak ditemukan atau tidak valid."),
      { status: 403 },
    );
  }
  if (memberships[0].role !== "admin") {
    throw Object.assign(new Error("Hanya Admin aktif yang dapat mengelola akun anggota."), {
      status: 403,
    });
  }

  return { adminClient, user: authData.user, membership: memberships[0] };
}

function fail(error: unknown): Response {
  const value = error as { message?: string; status?: number };
  const status = Number.isInteger(value?.status) ? Number(value.status) : 500;
  return json(
    { success: false, error: value?.message || "Permintaan tidak dapat diproses." },
    status,
  );
}

async function bodyOf(req: Request): Promise<Record<string, unknown>> {
  try {
    const value = await req.json();
    if (!value || typeof value !== "object" || Array.isArray(value)) throw new Error();
    return value as Record<string, unknown>;
  } catch {
    throw Object.assign(new Error("Format permintaan tidak valid."), { status: 400 });
  }
}


function preflightOrMethod(req: Request): Response | null {
  if (!allowedOrigin) {
    return json(
      { success: false, error: "Origin frontend belum dikonfigurasi." },
      500
    );
  }

  const origin = req.headers.get("Origin");

  if (origin && origin !== allowedOrigin) {
    return json(
      { success: false, error: "Origin tidak diizinkan." },
      403
    );
  }

  if (req.method === "OPTIONS") {
    return new Response("ok", { headers: corsHeaders });
  }

  if (req.method !== "POST") {
    return json(
      { success: false, error: "Metode permintaan tidak didukung." },
      405
    );
  }

  return null;
}


Deno.serve(async (req: Request) => {
  const early = preflightOrMethod(req);
  if (early) return early;

  try {
    const { adminClient, user, membership: adminMembership } = await adminContext(req);
    const body = await bodyOf(req);

    const membershipId = body.membership_id;
    const nextActive = body.is_active;
    if (
      typeof membershipId !== "string" ||
      !/^[0-9a-f]{8}-[0-9a-f]{4}-[1-8][0-9a-f]{3}-[89ab][0-9a-f]{3}-[0-9a-f]{12}$/i
        .test(membershipId) ||
      typeof nextActive !== "boolean"
    ) {
      throw Object.assign(new Error("Data perubahan status tidak valid."), { status: 400 });
    }

    const institutionId = adminMembership.institution_id;
    const { data: target, error: targetError } = await adminClient
      .from("memberships")
      .select("id,user_id,full_name,role,is_active")
      .eq("id", membershipId)
      .eq("institution_id", institutionId)
      .maybeSingle();

    if (targetError) throw new Error("Gagal memeriksa data anggota.");
    if (!target) {
      throw Object.assign(new Error("Anggota tidak ditemukan pada lembaga ini."), {
        status: 404,
      });
    }
    if (target.user_id === user.id) {
      throw Object.assign(new Error("Admin tidak dapat menonaktifkan akunnya sendiri."), {
        status: 403,
      });
    }
    if (!["petugas", "pimpinan"].includes(target.role)) {
      throw Object.assign(new Error("Akun Admin tidak dapat diubah melalui fitur ini."), {
        status: 403,
      });
    }
    if (target.is_active === nextActive) {
      return json({
        success: true,
        message: nextActive ? "Akun anggota sudah aktif." : "Akun anggota sudah nonaktif.",
      });
    }

    const { error: updateError } = await adminClient
      .from("memberships")
      .update({ is_active: nextActive })
      .eq("id", membershipId)
      .eq("institution_id", institutionId);

    if (updateError) throw new Error("Status akun gagal diperbarui.");

    const action = nextActive ? "member_activated" : "member_deactivated";
    const description = nextActive
      ? `Akses aplikasi untuk anggota ${target.full_name} berhasil diaktifkan kembali.`
      : `Akses aplikasi untuk anggota ${target.full_name} dinonaktifkan oleh Admin.`;

    const { error: auditError } = await adminClient.from("audit_logs").insert({
      institution_id: institutionId,
      user_id: user.id,
      action,
      table_name: "memberships",
      record_id: membershipId,
      description,
    });

        if (auditError) {
      console.error("Status anggota berhasil diubah, tetapi audit gagal dicatat.", {
        membershipId,
        institutionId,
        nextActive,
        message: auditError.message,
      });

      return json({
        success: true,
        status_updated: true,
        audit_logged: false,
        warning: nextActive
          ? "Akun berhasil diaktifkan, tetapi riwayat aktivitas gagal dicatat."
          : "Akun berhasil dinonaktifkan, tetapi riwayat aktivitas gagal dicatat.",
      }, 200);
    }

    return json({
      success: true,
      message: nextActive
        ? "Akun anggota berhasil diaktifkan kembali."
        : "Akses aplikasi anggota berhasil dinonaktifkan.",
    });
  } catch (error) {
    return fail(error);
  }
});
