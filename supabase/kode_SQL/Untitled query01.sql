-- SPS PAKET 1: tanggal jatuh tempo lembaga dan tanggal mulai kewajiban santri
-- Aman dijalankan ulang (idempotent). Tidak mengubah data bills/transaksi yang sudah ada.

begin;

alter table public.institution_settings
  add column if not exists monthly_due_day integer not null default 10;

update public.institution_settings
set monthly_due_day = 10
where monthly_due_day is null
   or monthly_due_day < 1
   or monthly_due_day > 31;

alter table public.institution_settings
  alter column monthly_due_day set default 10,
  alter column monthly_due_day set not null;

alter table public.institution_settings
  drop constraint if exists institution_settings_monthly_due_day_check;

alter table public.institution_settings
  add constraint institution_settings_monthly_due_day_check
  check (monthly_due_day between 1 and 31);

alter table public.students
  add column if not exists billing_start_date date;

-- Migrasi nilai lama jika kolom payment_start_date memang tersedia.
do $$
begin
  if exists (
    select 1
    from information_schema.columns
    where table_schema = 'public'
      and table_name = 'students'
      and column_name = 'payment_start_date'
  ) then
    execute ' update public.students set billing_start_date = coalesce( billing_start_date, payment_start_date::date, created_at::date ) where billing_start_date is null ';
  else
    update public.students
    set billing_start_date = created_at::date
    where billing_start_date is null;
  end if;
end
$$;

-- Fungsi inti: hanya membuat tagihan yang belum ada, sesuai lembaga,
-- santri aktif, jenis pembayaran bulanan aktif, dan tanggal mulai kewajiban.
create or replace function private.generate_monthly_bills_core(
  p_institution_id uuid,
  p_period_month date,
  p_due_date date
)
returns integer
language plpgsql
security definer
set search_path to ''
as $function$
declare
  v_user_id uuid;
  v_period date;
  v_due_date date;
  v_due_day integer;
  v_inserted integer := 0;
begin
  v_user_id := auth.uid();

  if v_user_id is null then
    raise exception 'Anda harus login terlebih dahulu.';
  end if;

  if not exists (
    select 1
    from public.memberships m
    where m.institution_id = p_institution_id
      and m.user_id = v_user_id
      and m.role = 'admin'
      and m.is_active = true
  ) then
    raise exception 'Akses ditolak. Hanya Admin aktif yang dapat membuat tagihan.';
  end if;

  if p_institution_id is null or p_period_month is null then
    raise exception 'Lembaga dan periode tagihan wajib diisi.';
  end if;

  v_period := pg_catalog.date_trunc('month', p_period_month::timestamp)::date;

  select coalesce(s.monthly_due_day, 10)
    into v_due_day
  from public.institution_settings s
  where s.institution_id = p_institution_id;

  v_due_day := coalesce(v_due_day, 10);

  if p_due_date is not null then
    if p_due_date < v_period
       or p_due_date >= (v_period + interval '1 month')::date then
      raise exception 'Tanggal jatuh tempo harus berada dalam periode tagihan.';
    end if;
    v_due_date := p_due_date;
  else
    v_due_date := v_period + (
      least(
        v_due_day,
        extract(day from (v_period + interval '1 month - 1 day'))::integer
      ) - 1
    );
  end if;

  if not exists (
    select 1
    from public.payment_types pt
    where pt.institution_id = p_institution_id
      and pt.is_monthly = true
      and pt.is_active = true
      and pt.amount > 0
  ) then
    raise exception 'Belum ada jenis pembayaran bulanan aktif dengan nominal lebih dari nol.';
  end if;

  insert into public.bills (
    institution_id,
    student_id,
    payment_type_id,
    bill_number,
    period_month,
    description,
    amount,
    due_date,
    status
  )
  select
    p_institution_id,
    s.id,
    pt.id,
    pg_catalog.format(
      'BL-%s-%s-%s',
      pg_catalog.to_char(v_period, 'YYYYMM'),
      s.student_code,
      pg_catalog.left(pt.id::text, 8)
    ),
    v_period,
    pt.name || ' - ' || pg_catalog.to_char(v_period, 'TMMonth YYYY'),
    pt.amount,
    v_due_date,
    'unpaid'
  from public.students s
  cross join public.payment_types pt
  where s.institution_id = p_institution_id
    and s.status = 'aktif'
    and coalesce(s.billing_start_date, s.created_at::date)
        < (v_period + interval '1 month')::date
    and pt.institution_id = p_institution_id
    and pt.is_monthly = true
    and pt.is_active = true
    and pt.amount > 0
  on conflict do nothing;

  get diagnostics v_inserted = row_count;

  insert into public.audit_logs (
    institution_id,
    user_id,
    action,
    table_name,
    record_id,
    description
  ) values (
    p_institution_id,
    v_user_id,
    'monthly_bills_generated',
    'bills',
    null,
    pg_catalog.format(
      'Pembuatan tagihan bulanan periode %s. Jumlah tagihan baru: %s.',
      pg_catalog.to_char(v_period, 'YYYY-MM'),
      v_inserted
    )
  );

  return v_inserted;
end;
$function$;

commit;

-- Catatan: fungsi publik generate_monthly_bills(uuid,date,date) yang sudah ada
-- tetap menjadi pintu pemanggilan. Tidak ada perubahan RLS/grant/policy di sini.
