create or replace function private.auto_generate_all_monthly_bills()
returns void
language plpgsql
security definer
set search_path to ''
as $function$
declare
  r record;
begin
  for r in
    select pt.institution_id, pt.id as payment_type_id
    from public.payment_types pt
    where pt.is_monthly = true
      and pt.is_active = true
      and pt.amount > 0
  loop
    perform private.auto_generate_bills_for_payment_type(
      r.institution_id,
      r.payment_type_id
    );
  end loop;
end;
$function$;

select cron.schedule(
  'sps-auto-monthly-bills',
  '5 0 1 * *',
  $$select private.auto_generate_all_monthly_bills();$$
);
