-- 1. Pastikan fungsi internal sudah berisi perlindungan exempt.
select
    p.proname as nama_fungsi,
    pg_get_functiondef(p.oid) like '%exempt%' as memuat_pemeriksaan_exempt,
    p.prosecdef as security_definer,
    p.proconfig as pengaturan
from pg_proc p
join pg_namespace n on n.oid = p.pronamespace
where n.nspname = 'private'
  and p.proname in (
      'record_payment_core',
      'void_payment_core'
  )
order by p.proname;

-- 2. Pastikan trigger audit tetap tersedia.
select
    c.relname as tabel,
    t.tgname as nama_trigger,
    p.proname as fungsi_trigger
from pg_trigger t
join pg_class c on c.oid = t.tgrelid
join pg_proc p on p.oid = t.tgfoid
join pg_namespace n on n.oid = c.relnamespace
where not t.tgisinternal
  and n.nspname = 'public'
  and p.proname in (
      'audit_payment_transaction',
      'audit_payment_void'
  )
order by c.relname, t.tgname;

-- 3. Ringkasan tagihan terbuka berdasarkan tanggal jatuh tempo.
select
    count(*) as total_tagihan_terbuka,
    count(*) filter (
        where due_date < current_date
    ) as sudah_jatuh_tempo,
    count(*) filter (
        where due_date >= current_date
    ) as belum_jatuh_tempo,
    count(*) filter (
        where due_date is null
    ) as tanpa_tanggal_jatuh_tempo
from public.bills
where status in ('unpaid', 'partial');

-- 4. Ringkasan status tagihan.
select status, count(*) as jumlah
from public.bills
group by status
order by status;
