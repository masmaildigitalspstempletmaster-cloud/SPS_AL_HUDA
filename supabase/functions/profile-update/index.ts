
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
  return new Response(JSON.stringify(body), {
    status,
    headers: corsHeaders,
  });
}

function namedKey(variableName: string): string | null {
  const raw = Deno.env.get(variableName);
  if (!raw) return null;

  try {
    const parsed = JSON.parse(raw);
    return parsed && typeof parsed.default === "string"
      ? parsed.default
      : null;
  } catch {
    return raw;
  }
}

function fail(error: unknown): Response {
  const value = error as { message?: string; status?: number };
  const status = Number.isInteger(value?.status)
    ? Number(value.status)
    : 500;

  return json(
    {
      success: false,
      error: value?.message || "Permintaan tidak dapat diproses.",
    },
    status,
  );
}

Deno.serve(async (req: Request) => {
  if (!allowedOrigin) {
    return json(
      { success: false, error: "Origin frontend belum dikonfigurasi." },
      500,
    );
  }

  const origin = req.headers.get("Origin");

  if (origin && origin !== allowedOrigin) {
    return json(
      { success: false, error: "Origin tidak diizinkan." },
      403,
    );
  }

  if (req.method === "OPTIONS") {
    return new Response("ok", { headers: corsHeaders });
  }

  if (req.method !== "POST") {
    return json(
      { success: false, error: "Metode permintaan tidak didukung." },
      405,
    );
  }

  try {
    const authorization = req.headers.get("Authorization") || "";
    const match = authorization.match(/^Bearer\s+(.+)$/i);

    if (!match) {
      throw Object.assign(
        new Error("Sesi login tidak valid."),
        { status: 401 },
      );
    }

    const url = Deno.env.get("SUPABASE_URL");

    const publishableKey =
      namedKey("SUPABASE_PUBLISHABLE_KEYS") ||
      Deno.env.get("SUPABASE_PUBLISHABLE_KEY") ||
      Deno.env.get("SUPABASE_ANON_KEY");

    const secretKey =
      namedKey("SUPABASE_SECRET_KEYS") ||
      Deno.env.get("SUPABASE_SECRET_KEY") ||
      Deno.env.get("SUPABASE_SERVICE_ROLE_KEY");

    if (!url || !publishableKey || !secretKey) {
      throw new Error("Konfigurasi server belum lengkap.");
    }

    const token = match[1];

    const authClient = createClient(url, publishableKey, {
      auth: {
        autoRefreshToken: false,
        persistSession: false,
        detectSessionInUrl: false,
      },
      global: {
        headers: { Authorization: `Bearer ${token}` },
      },
    });

    const { data: authData, error: authError } =
      await authClient.auth.getUser(token);

    if (authError || !authData.user) {
      throw Object.assign(
        new Error("Sesi login tidak valid atau sudah berakhir."),
        { status: 401 },
      );
    }

    const adminClient = createClient(url, secretKey, {
      auth: {
        autoRefreshToken: false,
        persistSession: false,
        detectSessionInUrl: false,
      },
    });

    const userId = authData.user.id;

    const { data: memberships, error: membershipError } =
      await adminClient
        .from("memberships")
        .select("id,institution_id,user_id,role,is_active")
        .eq("user_id", userId)
        .eq("is_active", true)
        .limit(2);

    if (membershipError) {
      throw new Error("Gagal memeriksa keanggotaan akun.");
    }

    if (!memberships || memberships.length !== 1) {
      throw Object.assign(
        new Error("Keanggotaan aktif tidak ditemukan atau tidak valid."),
        { status: 403 },
      );
    }

    const membership = memberships[0];

    if (!["admin", "pimpinan", "petugas"].includes(membership.role)) {
      throw Object.assign(
        new Error("Role akun tidak diizinkan."),
        { status: 403 },
      );
    }

    let body: Record<string, unknown>;

    try {
      const parsed = await req.json();

      if (!parsed || typeof parsed !== "object" || Array.isArray(parsed)) {
        throw new Error();
      }

      body = parsed as Record<string, unknown>;
    } catch {
      throw Object.assign(
        new Error("Format permintaan tidak valid."),
        { status: 400 },
      );
    }

    const fullName = String(body.full_name ?? "").trim();
    const username = String(body.username ?? "").trim().toLowerCase();
    const phone = String(body.phone ?? "").trim();

    if (!fullName || fullName.length > 160) {
      throw Object.assign(
        new Error("Nama wajib diisi dan maksimal 160 karakter."),
        { status: 400 },
      );
    }

    if (!/^[a-z0-9._-]{3,30}$/.test(username)) {
      throw Object.assign(
        new Error(
          "Username harus 3–30 karakter dan hanya memakai huruf kecil, angka, titik, garis bawah, atau tanda hubung.",
        ),
        { status: 400 },
      );
    }

    if (phone.length > 30) {
      throw Object.assign(
        new Error("Nomor telepon maksimal 30 karakter."),
        { status: 400 },
      );
    }

    // Login SPS mencari username di seluruh project.
    // Karena itu username aktif harus unik secara global.
    const { data: matches, error: usernameError } =
      await adminClient
        .from("memberships")
        .select("user_id")
        .eq("username", username)
        .eq("is_active", true)
        .limit(10);

    if (usernameError) {
      throw new Error("Gagal memeriksa ketersediaan username.");
    }

    const usedByAnotherUser = (matches || []).some(
      (row) => row.user_id !== userId,
    );

    if (usedByAnotherUser) {
      throw Object.assign(
        new Error("Username sudah digunakan akun lain."),
        { status: 409 },
      );
    }

    const { error: updateError } = await adminClient
      .from("memberships")
      .update({
        full_name: fullName,
        username,
        phone: phone || null,
      })
      .eq("id", membership.id)
      .eq("user_id", userId)
      .eq("institution_id", membership.institution_id)
      .eq("is_active", true);

    if (updateError) {
      if (updateError.code === "23505") {
        throw Object.assign(
          new Error("Username sudah digunakan."),
          { status: 409 },
        );
      }

      throw new Error("Profil gagal diperbarui.");
    }

    return json({
      success: true,
      message: "Profil berhasil diperbarui.",
      profile: {
        full_name: fullName,
        username,
        phone,
      },
    });
  } catch (error) {
    return fail(error);
  }
});
