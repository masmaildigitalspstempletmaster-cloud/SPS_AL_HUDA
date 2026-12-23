
-- 1. Fungsi internal hanya untuk Edge Function melalui service_role.
CREATE OR REPLACE FUNCTION public.sps_usage_metrics_internal()
RETURNS jsonb
LANGUAGE plpgsql
STABLE
SECURITY DEFINER
SET search_path = ''
AS $function$
BEGIN
  RETURN pg_catalog.jsonb_build_object(
    'database_bytes',
    pg_catalog.pg_database_size(pg_catalog.current_database()),

    'storage_bytes',
    COALESCE((
      SELECT pg_catalog.sum((o.metadata ->> 'size')::bigint)
      FROM storage.objects AS o
      WHERE COALESCE(o.is_delete_marker, false) = false
    ), 0),

    'storage_objects',
    (
      SELECT pg_catalog.count(*)
      FROM storage.objects AS o
      WHERE COALESCE(o.is_delete_marker, false) = false
    )
  );
END;
$function$;

-- 2. Batasi fungsi internal.
REVOKE ALL ON FUNCTION public.sps_usage_metrics_internal()
FROM PUBLIC, anon, authenticated;

GRANT EXECUTE ON FUNCTION public.sps_usage_metrics_internal()
TO service_role;

-- 3. Tutup pemanggilan RPC lama dari browser.
REVOKE ALL ON FUNCTION public.sps_usage_metrics()
FROM PUBLIC, anon, authenticated;

-- Jangan berikan kembali EXECUTE kepada authenticated.
