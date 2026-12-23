
begin;

-- 1. Jenis periode pembayaran
alter table public.payment_types
  add column if not exists period_type text not null default 'one_time',
  add column if not exists monthly_due_day smallint,
  add column if not exists default_due_date date;

-- Pertahankan jenis pembayaran lama.
update public.payment_types
set period_type = case
  when is_monthly = true then 'monthly'
  else 'one_time'
end;

-- Ambil tanggal jatuh tempo bulanan dari pengaturan lembaga.
update public.payment_types pt
set monthly_due_day = coalesce(s.monthly_due_day, 10)
from public.institution_settings s
where s.institution_id = pt.institution_id
  and pt.period_type = 'monthly'
  and pt.monthly_due_day is null;

update public.payment_types
set monthly_due_day = 10
where period_type = 'monthly'
  and monthly_due_day is null;

-- 2. Snapshot periode pada setiap tagihan.
alter table public.bills
  add column if not exists period_type_snapshot text,
  add column if not exists period_start date,
  add column if not exists period_end date;

-- Isi snapshot untuk tagihan lama tanpa mengubah nominal,
-- status, tanggal jatuh tempo, atau riwayat pembayaran.
update public.bills b
set
  period_type_snapshot = case
    when pt.is_monthly then 'monthly'
    else 'one_time'
  end,
  period_start = coalesce(
    b.period_start,
    b.period_month
  ),
  period_end = coalesce(
    b.period_end,
    case
      when b.period_month is not null then
        (
          date_trunc('month', b.period_month::timestamp)
          + interval '1 month - 1 day'
        )::date
      else null
    end
  )
from public.payment_types pt
where pt.id = b.payment_type_id
  and (
    b.period_type_snapshot is null
    or b.period_start is null
    or b.period_end is null
  );

-- 3. Validasi jenis periode.
alter table public.payment_types
  drop constraint if exists payment_types_period_type_check;

alter table public.payment_types
  add constraint payment_types_period_type_check
  check (period_type in (
    'monthly',
    'yearly',
    'semesterly',
    'one_time'
  ));

alter table public.payment_types
  drop constraint if exists payment_types_monthly_due_day_check;

alter table public.payment_types
  add constraint payment_types_monthly_due_day_check
  check (
    monthly_due_day is null
    or monthly_due_day between 1 and 31
  );

alter table public.bills
  drop constraint if exists bills_period_type_snapshot_check;

alter table public.bills
  add constraint bills_period_type_snapshot_check
  check (
    period_type_snapshot is null
    or period_type_snapshot in (
      'monthly',
      'yearly',
      'semesterly',
      'one_time'
    )
  );

alter table public.bills
  drop constraint if exists bills_period_range_check;

alter table public.bills
  add constraint bills_period_range_check
  check (
    period_start is null
    or period_end is null
    or period_end >= period_start
  );

-- 4. Cegah tagihan ganda untuk rentang periode yang sama.
create unique index if not exists
  bills_one_per_student_type_range_uidx
on public.bills (
  institution_id,
  student_id,
  payment_type_id,
  period_start,
  period_end
)
where period_start is not null
  and period_end is not null;

commit;
