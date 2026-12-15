import { createClient } from "npm:@supabase/supabase-js@2";

const allowedOrigin = "https://masmaildigitalspstempletmaster-cloud.github.io";
const corsHeaders = {
  "Access-Control-Allow-Origin": allowedOrigin,
  "Access-Control-Allow-Headers": "authorization, x-client-info, apikey, content-type",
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

Deno.serve(async (req: Request) => {
  if (req.method === "OPTIONS") return new Response("ok", { headers: corsHeaders });
  if (req.headers.get("Origin") && req.headers.get("Origin") !== allowedOrigin) {
    return json({ success: false, error: "Origin tidak diizinkan." }, 403);
  }
  if (req.method !== "POST") return json({ success: false, error: "Metode tidak didukung." }, 405);

  try {
    const body = await req.json();

    // Pertahankan huruf asli untuk validasi; pencarian di bawah tidak peka kapitalisasi.
    const username = String(body?.username ?? "").trim();
    const password = String(body?.password ?? "");

    if (!/^[a-z0-9._-]{3,30}$/i.test(username) || password.length < 1 || password.length > 72) {
      return json({ success: false, error: "Username atau password salah, atau akun tidak aktif." }, 400);
    }

    const url = Deno.env.get("SUPABASE_URL");
    const publishableKey = namedKey("SUPABASE_PUBLISHABLE_KEYS") ||
      Deno.env.get("SUPABASE_PUBLISHABLE_KEY") || Deno.env.get("SUPABASE_ANON_KEY");
    const secretKey = namedKey("SUPABASE_SECRET_KEYS") ||
      Deno.env.get("SUPABASE_SECRET_KEY") || Deno.env.get("SUPABASE_SERVICE_ROLE_KEY");

    if (!url || !publishableKey || !secretKey) {
      console.error("Konfigurasi server login username belum lengkap.");
      return json({ success: false, error: "Layanan login belum dikonfigurasi. Hubungi administrator." }, 500);
    }

    const admin = createClient(url, secretKey, {
      auth: { autoRefreshToken: false, persistSession: false, detectSessionInUrl: false },
    });

    // Karakter "_" adalah wildcard pada pola LIKE. Escape agar username dicocokkan secara literal.
    const usernamePattern = username.replaceAll("_", "\\_");
    const { data: memberships, error: membershipError } = await admin
      .from("memberships")
      .select("user_id,is_active,username")
      .ilike("username", usernamePattern)
      .eq("is_active", true)
      .limit(3);

    if (membershipError) {
      console.error("Lookup username gagal:", membershipError.message);
      return json({ success: false, error: "Username atau password salah, atau akun tidak aktif." }, 401);
    }

    // Pastikan hasil memang sama persis bila dibandingkan tanpa membedakan kapitalisasi.
    const matchingRows = (memberships || []).filter(
      row => String(row.username ?? "").toLowerCase() === username.toLowerCase()
    );
    const userIds = [...new Set(matchingRows.map(row => row.user_id))];

    if (userIds.length !== 1) {
      return json({ success: false, error: "Username atau password salah, atau akun tidak aktif." }, 401);
    }

    const { data: authUserData, error: authUserError } = await admin.auth.admin.getUserById(userIds[0]);
    const email = authUserData.user?.email;

    if (authUserError || !email || authUserData.user?.banned_until) {
      return json({ success: false, error: "Username atau password salah, atau akun tidak aktif." }, 401);
    }

    const publicClient = createClient(url, publishableKey, {
      auth: { autoRefreshToken: false, persistSession: false, detectSessionInUrl: false },
    });

    const { data: signInData, error: signInError } = await publicClient.auth.signInWithPassword({
      email,
      password,
    });

    if (signInError || !signInData.session) {
      return json({ success: false, error: "Username atau password salah, atau akun tidak aktif." }, 401);
    }

    return json({
      success: true,
      session: {
        access_token: signInData.session.access_token,
        refresh_token: signInData.session.refresh_token,
      },
    });
  } catch (error) {
    console.error("Login username gagal diproses:", error instanceof Error ? error.message : "unknown");
    return json({ success: false, error: "Permintaan login tidak dapat diproses." }, 400);
  }
});
