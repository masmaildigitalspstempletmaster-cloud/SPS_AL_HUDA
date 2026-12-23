
BEGIN;

WITH candidates AS (
    SELECT
        b.id AS bill_id,
        pt.amount AS standard_amount,
        c.id AS concession_id,
        c.reason AS concession_reason,
        CASE
            WHEN c.concession_type = 'special_amount'
                THEN c.concession_value
            WHEN c.concession_type IN ('discount', 'scholarship')
                THEN pt.amount - c.concession_value
            WHEN c.concession_type = 'exemption'
                THEN 0
        END AS final_amount,
        CASE
            WHEN c.concession_type = 'special_amount'
                THEN pt.amount - c.concession_value
            WHEN c.concession_type IN ('discount', 'scholarship')
                THEN c.concession_value
            WHEN c.concession_type = 'exemption'
                THEN pt.amount
        END AS reduction_amount,
        CASE
            WHEN c.concession_type = 'exemption'
                THEN 'exempt'
            ELSE 'unpaid'
        END AS new_status
    FROM public.bills b
    JOIN public.payment_types pt
      ON pt.id = b.payment_type_id
     AND pt.institution_id = b.institution_id
    JOIN public.student_payment_concessions c
      ON c.institution_id = b.institution_id
     AND c.student_id = b.student_id
     AND c.payment_type_id = b.payment_type_id
     AND c.is_active = true
     AND c.valid_from <=
         (date_trunc('month', b.period_month::timestamp)
          + interval '1 month - 1 day')::date
     AND (
         c.valid_until IS NULL
         OR c.valid_until >=
            date_trunc('month', b.period_month::timestamp)::date
     )
    WHERE b.period_month IS NOT NULL
      AND b.status = 'unpaid'
      AND NOT EXISTS (
          SELECT 1
          FROM public.transaction_allocations ta
          WHERE ta.bill_id = b.id
      )
      AND (
          c.concession_type = 'exemption'
          OR (
              c.concession_type = 'special_amount'
              AND c.concession_value > 0
              AND c.concession_value <= pt.amount
          )
          OR (
              c.concession_type IN ('discount', 'scholarship')
              AND c.concession_value > 0
              AND c.concession_value < pt.amount
          )
      )
),
unique_candidates AS (
    SELECT *
    FROM candidates
    WHERE bill_id IN (
        SELECT bill_id
        FROM candidates
        GROUP BY bill_id
        HAVING count(*) = 1
    )
)
UPDATE public.bills b
SET
    standard_amount = c.standard_amount,
    concession_amount = c.reduction_amount,
    amount = c.final_amount,
    concession_id = c.concession_id,
    concession_reason = c.concession_reason,
    status = c.new_status
FROM unique_candidates c
WHERE b.id = c.bill_id
  AND b.status = 'unpaid'
  AND NOT EXISTS (
      SELECT 1
      FROM public.transaction_allocations ta
      WHERE ta.bill_id = b.id
  );

-- Tampilkan hasil perbaikan
SELECT
    s.full_name,
    pt.name AS payment_type,
    b.period_month,
    b.standard_amount,
    b.concession_amount,
    b.amount,
    b.status,
    b.concession_id
FROM public.bills b
JOIN public.students s ON s.id = b.student_id
JOIN public.payment_types pt ON pt.id = b.payment_type_id
WHERE s.full_name IN (
    'Akrom Salamah',
    'Muhammad Slamet',
    'Suhail Rahma',
    'Sahal'
)
AND pt.name = 'SPP Bulanan'
ORDER BY s.full_name, b.period_month;

COMMIT;
