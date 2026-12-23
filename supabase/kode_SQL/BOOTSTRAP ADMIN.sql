-- SPS MASTER TEMPLATE | BOOTSTRAP ADMIN PERTAMA
-- Jalankan SATU KALI setelah:
-- 1) SPS_MASTER_INSTALLATION.sql berhasil dijalankan pada project baru.
-- 2) Akun Admin pertama dibuat melalui Authentication > Users > Add user.
-- 3) Email akun tersebut sudah diverifikasi sesuai konfigurasi Auth.
--
-- Ganti nilai placeholder di bawah. Jangan menaruh password di file ini.
-- Untuk USER_UUID: buka Authentication > Users, salin UUID user Admin.
-- Jalankan script ini melalui SQL Editor Supabase project pelanggan.

DO $bootstrap$
DECLARE
  v_user_id_text text := 'cdafe590-22b9-464a-921e-2e091b9ee6d0';
  v_institution_name text := 'Al Huda';
  v_institution_address text := 'Kebumen Jawa Tengah';
  v_institution_phone text := '082253652317';
  v_admin_full_name text := 'Muhammad Ismail';
  v_admin_username text := 'Ismail';
  v_admin_phone text := '082253652317';
  v_receipt_prefix text := 'SPP';
  v_user_id uuid;
  v_institution_id uuid;
BEGIN
  IF v_user_id_text = 'GANTI_DENGAN_UUID_USER_AUTH'
     OR v_institution_name = 'NAMA_PESANTREN'
     OR v_admin_full_name = 'NAMA_LENGKAP_ADMIN' THEN
    RAISE EXCEPTION 'Ganti seluruh placeholder wajib pada bagian DECLARE sebelum menjalankan script.';
  END IF;

  BEGIN
    v_user_id := v_user_id_text::uuid;
  EXCEPTION WHEN invalid_text_representation THEN
    RAISE EXCEPTION 'USER_UUID tidak valid. Salin UUID dari Authentication > Users.';
  END;

  IF NOT EXISTS (SELECT 1 FROM auth.users WHERE id = v_user_id) THEN
    RAISE EXCEPTION 'User UUID tidak ditemukan di auth.users. Buat akun Admin lebih dahulu.';
  END IF;

  IF EXISTS (SELECT 1 FROM public.memberships WHERE user_id = v_user_id) THEN
    RAISE EXCEPTION 'User ini sudah memiliki membership. Bootstrap dihentikan agar tidak membuat data ganda.';
  END IF;

  INSERT INTO public.institutions (name, address, phone)
  VALUES (v_institution_name, NULLIF(v_institution_address, ''), NULLIF(v_institution_phone, ''))
  RETURNING id INTO v_institution_id;

  INSERT INTO public.memberships
    (institution_id, user_id, full_name, username, phone, role, is_active)
  VALUES
    (v_institution_id, v_user_id, v_admin_full_name,
     NULLIF(v_admin_username, ''), NULLIF(v_admin_phone, ''), 'admin', true);

  INSERT INTO public.institution_settings (institution_id, receipt_prefix)
  VALUES (v_institution_id, COALESCE(NULLIF(v_receipt_prefix, ''), 'SPP'));

  INSERT INTO public.audit_logs
    (institution_id, user_id, action, table_name, description)
  VALUES
    (v_institution_id, v_user_id, 'bootstrap_admin', 'memberships',
     'Pembuatan institusi dan Admin pertama melalui bootstrap.');

  RAISE NOTICE 'Bootstrap selesai. Institution ID: %', v_institution_id;
END
$bootstrap$;
