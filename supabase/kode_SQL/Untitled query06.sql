
create or replace function public.apply_student_payment_concession_to_bill()
returns trigger
language plpgsql
set search_path to ''
as $function$
declare
  v_standard numeric(14,2);
  v_student_institution uuid;
  v_type_institution uuid;
  v_period_type text;
  v_period_start date;
  v_period_end date;
  v_period_days integer;
  v_concession_days integer;
  v_rule_count integer;
  v_rule public.student_payment_concessions%rowtype;
  v_raw_concession numeric(20,6);
  v_concession numeric(14,2);
begin
  select s.institution_id
  into v_student_institution
  from public.students s
  where s.id = new.student_id;

  if v_student_institution is distinct from new.institution_id then
    raise exception 'Santri dan tagihan berbeda lembaga.';
  end if;

  select
    pt.institution_id,
    pt.amount,
    pt.period_type
  into
    v_type_institution,
    v_standard,
    v_period_type
  from public.payment_types pt
  where pt.id = new.payment_type_id;

  if v_type_institution is distinct from new.institution_id then
    raise exception 'Jenis pembayaran dan tagihan berbeda lembaga.';
  end if;

  if v_standard is null or v_standard <= 0 then
    raise exception 'Nominal standar pembayaran belum valid.';
  end if;

  -- Tentukan rentang periode.
  if new.period_start is not null
     and new.period_end is not null then
    v_period_start := new.period_start;
    v_period_end := new.period_end;

  elsif new.period_month is not null then
    v_period_start :=
      date_trunc('month', new.period_month::timestamp)::date;
    v_period_end :=
      (v_period_start + interval '1 month - 1 day')::date;

  else
    raise exception 'Rentang periode tagihan wajib diisi.';
  end if;

  if v_period_end < v_period_start then
    raise exception 'Tanggal akhir periode tidak valid.';
  end if;

  v_period_days := (v_period_end - v_period_start) + 1;

  -- Simpan snapshot periode dan nominal.
  new.period_type_snapshot := coalesce(v_period_type, 'one_time');
  new.period_start := v_period_start;
  new.period_end := v_period_end;

  if new.period_type_snapshot = 'monthly' then
    new.period_month :=
      date_trunc('month', v_period_start::timestamp)::date;
  end if;

  select count(*)
  into v_rule_count
  from public.student_payment_concessions c
  where c.institution_id = new.institution_id
    and c.student_id = new.student_id
    and c.payment_type_id = new.payment_type_id
    and c.is_active = true
    and c.valid_from <= v_period_end
    and (
      c.valid_until is null
      or c.valid_until >= v_period_start
    );

  if v_rule_count > 1 then
    raise exception
      'Ditemukan lebih dari satu aturan keringanan yang berlaku pada periode tagihan.';
  end if;

  new.standard_amount := v_standard;
  new.concession_amount := 0;
  new.concession_id := null;
  new.concession_reason := null;
  new.concession_type_snapshot := null;
  new.concession_value_snapshot := null;
  new.concession_days_snapshot := 0;
  new.period_days_snapshot := v_period_days;
  new.concession_valid_from_snapshot := null;
  new.concession_valid_until_snapshot := null;

  if v_rule_count = 0 then
    new.amount := v_standard;
    new.status := 'unpaid';
    return new;
  end if;

  select c.*
  into v_rule
  from public.student_payment_concessions c
  where c.institution_id = new.institution_id
    and c.student_id = new.student_id
    and c.payment_type_id = new.payment_type_id
    and c.is_active = true
    and c.valid_from <= v_period_end
    and (
      c.valid_until is null
      or c.valid_until >= v_period_start
    )
  limit 1;

  v_concession_days :=
    greatest(
      0,
      least(v_period_end, coalesce(v_rule.valid_until, v_period_end))
      - greatest(v_period_start, v_rule.valid_from) + 1
    );

  v_raw_concession := 0;

  if v_rule.concession_type = 'special_amount' then
    v_raw_concession :=
      (v_standard - v_rule.concession_value)
      * v_concession_days::numeric / v_period_days;

  elsif v_rule.concession_type in ('discount', 'scholarship') then
    v_raw_concession :=
      v_rule.concession_value
      * v_concession_days::numeric / v_period_days;

  elsif v_rule.concession_type in (
    'discount_percentage',
    'scholarship_percentage'
  ) then
    v_raw_concession :=
      v_standard * v_rule.concession_value / 100
      * v_concession_days::numeric / v_period_days;

  elsif v_rule.concession_type = 'exemption' then
    v_raw_concession :=
      v_standard * v_concession_days::numeric / v_period_days;

  else
    raise exception 'Jenis keringanan tidak didukung.';
  end if;

  v_concession :=
    least(v_standard, greatest(0, round(v_raw_concession, 0)));

  new.concession_id := v_rule.id;
  new.concession_reason := v_rule.reason;
  new.concession_type_snapshot := v_rule.concession_type;
  new.concession_value_snapshot := v_rule.concession_value;
  new.concession_days_snapshot := v_concession_days;
  new.period_days_snapshot := v_period_days;
  new.concession_valid_from_snapshot := v_rule.valid_from;
  new.concession_valid_until_snapshot := v_rule.valid_until;
  new.concession_amount := v_concession;
  new.amount := greatest(0, v_standard - v_concession);

  if new.amount = 0 then
    new.status := 'exempt';
  else
    new.status := 'unpaid';
  end if;

  return new;
end;
$function$;
