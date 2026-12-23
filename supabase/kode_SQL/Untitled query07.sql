
select
  tgname,
  pg_get_triggerdef(oid) as trigger_definition
from pg_trigger
where tgrelid = 'public.bills'::regclass
  and not tgisinternal;

select
  period_type_snapshot,
  count(*) as jumlah,
  min(period_days_snapshot) as hari_minimum,
  max(period_days_snapshot) as hari_maksimum
from public.bills
group by period_type_snapshot
order by period_type_snapshot;
