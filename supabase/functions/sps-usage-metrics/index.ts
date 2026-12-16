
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

function json(body: Record<string, unknown>, status = 200) {
  return new Response(JSON.stringify(body), {
    status,
    headers: corsHeaders,
  });
}

function namedKey(name: string): string | null {
  const raw = Deno.env.get(name);
  if (!raw) return null;

  try {
    const parsed = JSON.parse(raw);
    return parsed && typeof parsed.default === "string"
      ? parsed.default
      : raw;
  } catch {
    return raw;
  }
}


Deno.serve(async (req: Request) => {
  if (!allowedOrigin) {
    return json(
      {
        success: false,
        error: "Origin frontend belum dikonfigurasi.",
      },
      500
    );
  }

  const origin = req.headers.get("Origin");

  if (origin && origin !== allowedOrigin) {
    return json(
      {
        success: false,
        error: "Origin tidak diizinkan.",
      },
      403
    );
  }

  if (req.method === "OPTIONS") {
    return new Response("ok", { headers: corsHeaders });
  }

  if (req.method !== "POST") {
    return json(
      { success: false, error: "Metode tidak didukung." },
      405
    );
  }
  try {
    const authorization = req.headers.get("Authorization") || "";
    const match = authorization.match(/^Bearer\s+(.+)$/i);

    if (!match) {
      return json({ success: false, error: "Sesi login tidak valid." }, 401);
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
      throw new Error("Konfigurasi Supabase belum lengkap.");
    }

    const token = match[1];

    const authClient = createClient(url, publishableKey, {
      auth: {
        autoRefreshToken: false,
        persistSession: false,
        detectSessionInUrl: false,
      },
    });

    const { data: authData, error: authError } =
      await authClient.auth.getUser(token);

    if (authError || !authData.user) {
      return json({ success: false, error: "Sesi login tidak valid." }, 401);
    }

    const adminClient = createClient(url, secretKey, {
      auth: {
        autoRefreshToken: false,
        persistSession: false,
        detectSessionInUrl: false,
      },
    });

    const { data: memberships, error: membershipError } =
      await adminClient
        .from("memberships")
        .select("id,role,is_active")
        .eq("user_id", authData.user.id)
        .eq("is_active", true)
        .limit(2);

    if (membershipError) {
      throw new Error("Gagal memeriksa hak akses Admin.");
    }

    if (
      !memberships ||
      memberships.length !== 1 ||
      memberships[0].role !== "admin"
    ) {
      return json({
        success: false,
        error: "Hanya Admin aktif yang dapat melihat kapasitas.",
      }, 403);
    }

    const { data, error } = await adminClient.rpc(
      "sps_usage_metrics_internal",
    );

    if (error) {
      console.error("Metrik kapasitas gagal:", error.message);
      throw new Error("Metrik kapasitas belum dapat dimuat.");
    }

    return json({
      success: true,
      data,
    });
  } catch (error) {
    console.error("sps-usage-metrics:", error);

    return json({
      success: false,
      error: error instanceof Error
        ? error.message
        : "Terjadi kesalahan server.",
    }, 500);
  }
});
