
select
  period_type,
  count(*) as jumlah
from public.payment_types
group by period_type
order by period_type;

select
  period_type_snapshot,
  count(*) as jumlah,
  count(*) filter (
    where period_start is null or period_end is null
  ) as periode_belum_lengkap
from public.bills
group by period_type_snapshot
order by period_type_snapshot;
