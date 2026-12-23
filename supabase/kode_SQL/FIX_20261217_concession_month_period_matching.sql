
BEGIN;

UPDATE public.bills AS b
SET
    standard_amount = pt.amount,
    concession_amount = pt.amount,
    amount = 0,
    concession_id = c.id,
    concession_reason = c.reason,
    status = 'exempt'
FROM public.students AS s,
     public.payment_types AS pt,
     public.student_payment_concessions AS c
WHERE b.student_id = s.id
  AND b.payment_type_id = pt.id
  AND c.student_id = s.id
  AND c.payment_type_id = pt.id
  AND c.institution_id = b.institution_id
  AND b.institution_id = s.institution_id
  AND b.institution_id = pt.institution_id
  AND s.full_name = 'Sahal'
  AND pt.name = 'SPP Bulanan'
  AND b.period_month = DATE '2026-12-01'
  AND c.concession_type = 'exemption'
  AND c.is_active = true
  AND c.valid_from < DATE '2027-01-01'
  AND (
      c.valid_until IS NULL
      OR c.valid_until >= DATE '2026-12-01'
  )
  AND b.status = 'unpaid'
  AND b.amount = pt.amount
  AND NOT EXISTS (
      SELECT 1
      FROM public.transaction_allocations ta
      WHERE ta.bill_id = b.id
  );

SELECT
    s.full_name,
    b.period_month,
    b.standard_amount,
    b.concession_amount,
    b.amount,
    b.status,
    b.concession_id
FROM public.bills b
JOIN public.students s ON s.id = b.student_id
JOIN public.payment_types pt ON pt.id = b.payment_type_id
WHERE s.full_name = 'Sahal'
  AND pt.name = 'SPP Bulanan'
ORDER BY b.period_month;

COMMIT;
