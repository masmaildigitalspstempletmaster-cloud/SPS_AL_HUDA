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

    const fullName = String(body.full_name ?? "").trim();
    const username = String(body.username ?? "").trim().toLowerCase();
    const email = String(body.email ?? "").trim().toLowerCase();
    const phone = String(body.phone ?? "").trim();
    const password = String(body.password ?? "");
    const role = String(body.role ?? "");

    if (!fullName || fullName.length > 160) {
      throw Object.assign(new Error("Nama lengkap wajib diisi dan maksimal 160 karakter."), {
        status: 400,
      });
    }
    if (!/^[a-z0-9._-]{3,30}$/.test(username)) {
      throw Object.assign(
        new Error("Username harus 3–30 karakter dan hanya memakai huruf kecil, angka, titik, garis bawah, atau tanda hubung."),
        { status: 400 },
      );
    }
    if (!/^[^\s@]+@[^\s@]+\.[^\s@]+$/.test(email) || email.length > 254) {
      throw Object.assign(new Error("Alamat email tidak valid."), { status: 400 });
    }
    if (password.length < 8 || password.length > 72) {
      throw Object.assign(new Error("Password harus terdiri dari 8–72 karakter."), {
        status: 400,
      });
    }
    if (phone.length > 30) {
      throw Object.assign(new Error("Nomor telepon maksimal 30 karakter."), { status: 400 });
    }
    if (!["petugas", "pimpinan"].includes(role)) {
      throw Object.assign(new Error("Role anggota hanya boleh Petugas atau Pimpinan."), {
        status: 400,
      });
    }

    const institutionId = adminMembership.institution_id;
    const { data: existing, error: usernameError } = await adminClient
      .from("memberships")
      .select("id")
      .eq("institution_id", institutionId)
      .eq("username", username)
      .maybeSingle();

    if (usernameError) throw new Error("Gagal memeriksa username.");
    if (existing) {
      throw Object.assign(new Error("Username sudah digunakan pada lembaga ini."), {
        status: 409,
      });
    }

    const { data: created, error: authCreateError } =
      await adminClient.auth.admin.createUser({
        email,
        password,
        email_confirm: true,
        user_metadata: { full_name: fullName, username },
      });

    if (authCreateError || !created.user) {
      const message = authCreateError?.message || "Akun Auth gagal dibuat.";
      const conflict = /already|registered|exists|duplicate/i.test(message);
      throw Object.assign(
        new Error(conflict ? "Email sudah terdaftar pada project Supabase ini." : message),
        { status: conflict ? 409 : 400 },
      );
    }

    const authUserId = created.user.id;
    const { data: newMembership, error: insertError } = await adminClient
      .from("memberships")
      .insert({
        institution_id: institutionId,
        user_id: authUserId,
        full_name: fullName,
        username,
        phone: phone || null,
        role,
        is_active: true,
      })
      .select("id")
      .single();

    if (insertError || !newMembership) {
      console.error("Membership gagal disimpan. Akun Auth dipertahankan.", {
        authUserId,
        code: insertError?.code,
        message: insertError?.message,
      });

      return json({
        success: false,
        account_created: true,
        membership_created: false,
        audit_logged: false,
        auth_user_id: authUserId,
        error: insertError?.code === "23505"
          ? "Akun Auth sudah dibuat, tetapi username bentrok. Akun tidak dihapus. Hubungi pengelola untuk rekonsiliasi."
          : "Akun Auth sudah dibuat, tetapi data keanggotaan gagal disimpan. Akun dipertahankan dan perlu rekonsiliasi Admin.",
      }, 500);
    }

    const { error: auditError } = await adminClient.from("audit_logs").insert({
      institution_id: institutionId,
      user_id: user.id,
      action: "member_created",
      table_name: "memberships",
      record_id: newMembership.id,
      description: `Akun anggota ${fullName} (${role}) berhasil dibuat oleh Admin.`,
    });

        if (auditError) {
      console.error("Akun berhasil dibuat, tetapi audit gagal dicatat.", {
        authUserId,
        membershipId: newMembership.id,
        message: auditError.message,
      });

      return json({
        success: true,
        account_created: true,
        membership_created: true,
        audit_logged: false,
        warning: "Akun berhasil dibuat dan dapat digunakan, tetapi riwayat aktivitas gagal dicatat. Mohon periksa audit log.",
        membership_id: newMembership.id,
      }, 200);
    }

    return json({
      success: true,
      message: "Akun anggota berhasil dibuat dan siap digunakan.",
    });
  } catch (error) {
    return fail(error);
  }
});
