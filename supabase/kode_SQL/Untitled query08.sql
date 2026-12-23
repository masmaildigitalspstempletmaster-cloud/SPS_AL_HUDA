create or replace function private.generate_student_future_bills_core(
  p_institution_id uuid,
  p_student_id uuid,
  p_months_ahead integer default 6
)
returns integer
language plpgsql
security definer
set search_path to ''
as $function$
declare
  v_user_id uuid;
  v_due_day integer;
  v_base_month date;
  v_period date;
  v_due_date date;
  v_i integer;
  v_step integer := 0;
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
      and m.role in ('admin', 'petugas')
      and m.is_active = true
  ) then
    raise exception 'Akses ditolak. Hanya Admin atau Petugas aktif yang dapat menyiapkan tagihan santri.';
  end if;

  if p_institution_id is null or p_student_id is null then
    raise exception 'Lembaga dan santri wajib diisi.';
  end if;

  if p_months_ahead is null or p_months_ahead < 1 or p_months_ahead > 24 then
    raise exception 'Jumlah bulan ke depan harus antara 1 sampai 24.';
  end if;

  if not exists (
    select 1
    from public.students s
    where s.id = p_student_id
      and s.institution_id = p_institution_id
      and s.status = 'aktif'
  ) then
    raise exception 'Santri aktif tidak ditemukan pada lembaga ini.';
  end if;

  select coalesce(s.monthly_due_day, 10)
    into v_due_day
  from public.institution_settings s
  where s.institution_id = p_institution_id;

  v_due_day := coalesce(v_due_day, 10);
  v_base_month := pg_catalog.date_trunc('month', current_date::timestamp)::date;

  for v_i in 0..(p_months_ahead - 1) loop
    v_period := (v_base_month + (v_i || ' month')::interval)::date;
    v_due_date := v_period + (
      least(
        v_due_day,
        extract(day from (v_period + interval '1 month - 1 day'))::integer
      ) - 1
    );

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
    where s.id = p_student_id
      and s.institution_id = p_institution_id
      and s.status = 'aktif'
      and coalesce(s.billing_start_date, s.created_at::date)
          < (v_period + interval '1 month')::date
      and pt.institution_id = p_institution_id
      and pt.is_monthly = true
      and pt.is_active = true
      and pt.amount > 0
    on conflict do nothing;

    get diagnostics v_step = row_count;
    v_inserted := v_inserted + v_step;
  end loop;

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
    'student_future_bills_generated',
    'bills',
    p_student_id,
    pg_catalog.format(
      'Penyiapan tagihan mendatang (%s bulan) untuk santri %s. Jumlah tagihan baru: %s.',
      p_months_ahead,
      p_student_id,
      v_inserted
    )
  );

  return v_inserted;
end;
$function$;

create or replace function public.generate_student_future_bills(
  p_institution_id uuid,
  p_student_id uuid,
  p_months_ahead integer default 6
)
returns integer
language sql
set search_path to ''
as $function$
  select private.generate_student_future_bills_core(
    p_institution_id,
    p_student_id,
    p_months_ahead
  );
$function$;

revoke all on function public.generate_student_future_bills(uuid, uuid, integer) from public;
grant execute on function public.generate_student_future_bills(uuid, uuid, integer) to authenticated;
