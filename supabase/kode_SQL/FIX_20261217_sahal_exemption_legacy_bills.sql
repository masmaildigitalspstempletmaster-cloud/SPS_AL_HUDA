
BEGIN;

UPDATE public.bills AS b
SET
    standard_amount = pt.amount,
    amount = c.concession_value,
    concession_amount = pt.amount - c.concession_value,
    concession_id = c.id,
    concession_reason = c.reason,
    status = 'unpaid'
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
  AND b.period_month = DATE '2027-01-01'
  AND s.full_name = 'Akrom Salamah'
  AND pt.name = 'SPP Bulanan'
  AND c.concession_type = 'special_amount'
  AND c.is_active = true
  AND c.valid_from <= b.period_month
  AND (c.valid_until IS NULL OR c.valid_until >= b.period_month)
  AND b.status = 'unpaid'
  AND b.amount = pt.amount
  AND NOT EXISTS (
      SELECT 1
      FROM public.transaction_allocations AS ta
      JOIN public.transactions AS t
        ON t.id = ta.transaction_id
      WHERE ta.bill_id = b.id
        AND t.status = 'posted'
  );

-- Hasil pemeriksaan
SELECT
    s.full_name,
    pt.name AS jenis_pembayaran,
    b.period_month,
    b.standard_amount,
    b.concession_amount,
    b.amount,
    b.status,
    b.concession_id
FROM public.bills AS b
JOIN public.students AS s ON s.id = b.student_id
JOIN public.payment_types AS pt ON pt.id = b.payment_type_id
WHERE s.full_name = 'Akrom Salamah'
  AND pt.name = 'SPP Bulanan'
  AND b.period_month = DATE '2027-01-01';

COMMIT;
