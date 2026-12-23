create or replace function private.auto_generate_bills_for_payment_type(
  p_institution_id uuid,
  p_payment_type_id uuid,
  p_period_month date default pg_catalog.date_trunc('month', current_date::timestamp)::date
)
returns integer
language plpgsql
security definer
set search_path to ''
as $function$
declare
  v_period date;
  v_due_day integer;
  v_due_date date;
  v_inserted integer := 0;
begin
  v_period := pg_catalog.date_trunc('month', p_period_month::timestamp)::date;

  select coalesce(s.monthly_due_day, 10)
    into v_due_day
  from public.institution_settings s
  where s.institution_id = p_institution_id;

  v_due_day := coalesce(v_due_day, 10);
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
  join public.payment_types pt on pt.id = p_payment_type_id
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
  return v_inserted;
end;
$function$;

create or replace function private.trg_payment_types_auto_bills()
returns trigger
language plpgsql
security definer
set search_path to ''
as $function$
begin
  if new.is_monthly = true and new.is_active = true and new.amount > 0 then
    if tg_op = 'INSERT'
       or coalesce(old.is_monthly, false) = false
       or coalesce(old.is_active, false) = false
       or coalesce(old.amount, 0) <= 0 then
      perform private.auto_generate_bills_for_payment_type(
        new.institution_id,
        new.id
      );
    end if;
  end if;
  return new;
end;
$function$;

drop trigger if exists trg_payment_types_auto_bills on public.payment_types;
create trigger trg_payment_types_auto_bills
after insert or update of is_monthly, is_active, amount
on public.payment_types
for each row
execute function private.trg_payment_types_auto_bills();
