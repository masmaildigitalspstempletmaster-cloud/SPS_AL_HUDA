
CREATE OR REPLACE FUNCTION public.apply_student_payment_concession_to_bill()
RETURNS trigger
LANGUAGE plpgsql
SET search_path TO ''
AS $function$
DECLARE
    v_standard numeric(14,2);
    v_student_institution uuid;
    v_type_institution uuid;
    v_period_start date;
    v_period_end date;
    v_rule_count integer;
    v_rule public.student_payment_concessions%ROWTYPE;
BEGIN
    SELECT s.institution_id
    INTO v_student_institution
    FROM public.students s
    WHERE s.id = NEW.student_id;

    IF v_student_institution IS DISTINCT FROM NEW.institution_id THEN
        RAISE EXCEPTION 'Santri dan tagihan berbeda lembaga.';
    END IF;

    SELECT pt.institution_id, pt.amount
    INTO v_type_institution, v_standard
    FROM public.payment_types pt
    WHERE pt.id = NEW.payment_type_id;

    IF v_type_institution IS DISTINCT FROM NEW.institution_id THEN
        RAISE EXCEPTION 'Jenis pembayaran dan tagihan berbeda lembaga.';
    END IF;

    IF v_standard IS NULL OR v_standard <= 0 THEN
        RAISE EXCEPTION 'Nominal standar pembayaran belum valid.';
    END IF;

    -- Tagihan bulanan menggunakan seluruh rentang bulan.
    -- Tagihan sekali bayar menggunakan tanggal saat ini.
    IF NEW.period_month IS NOT NULL THEN
        v_period_start :=
            pg_catalog.date_trunc('month', NEW.period_month::timestamp)::date;
        v_period_end :=
            (v_period_start + interval '1 month - 1 day')::date;
    ELSE
        v_period_start := CURRENT_DATE;
        v_period_end := CURRENT_DATE;
    END IF;

    SELECT count(*)
    INTO v_rule_count
    FROM public.student_payment_concessions c
    WHERE c.institution_id = NEW.institution_id
      AND c.student_id = NEW.student_id
      AND c.payment_type_id = NEW.payment_type_id
      AND c.is_active = true
      AND c.valid_from <= v_period_end
      AND (
          c.valid_until IS NULL
          OR c.valid_until >= v_period_start
      );

    IF v_rule_count > 1 THEN
        RAISE EXCEPTION
            'Ada lebih dari satu aturan keringanan aktif untuk santri dan jenis pembayaran ini. Periksa aturan terlebih dahulu.';
    END IF;

    NEW.standard_amount := v_standard;

    IF v_rule_count = 0 THEN
        NEW.amount := v_standard;
        NEW.concession_amount := 0;
        NEW.concession_id := NULL;
        NEW.concession_reason := NULL;
        NEW.status := 'unpaid';
        RETURN NEW;
    END IF;

    SELECT c.*
    INTO v_rule
    FROM public.student_payment_concessions c
    WHERE c.institution_id = NEW.institution_id
      AND c.student_id = NEW.student_id
      AND c.payment_type_id = NEW.payment_type_id
      AND c.is_active = true
      AND c.valid_from <= v_period_end
      AND (
          c.valid_until IS NULL
          OR c.valid_until >= v_period_start
      )
    LIMIT 1;

    NEW.concession_id := v_rule.id;
    NEW.concession_reason := v_rule.reason;

    IF v_rule.concession_type = 'special_amount' THEN
        IF v_rule.concession_value <= 0
           OR v_rule.concession_value > v_standard THEN
            RAISE EXCEPTION
                'Nominal khusus tidak valid terhadap nominal standar saat ini.';
        END IF;

        NEW.amount := v_rule.concession_value;
        NEW.concession_amount :=
            v_standard - v_rule.concession_value;
        NEW.status := 'unpaid';

    ELSIF v_rule.concession_type IN ('discount', 'scholarship') THEN
        IF v_rule.concession_value >= v_standard THEN
            RAISE EXCEPTION
                'Pengurangan penuh harus dicatat sebagai exemption.';
        END IF;

        NEW.amount := v_standard - v_rule.concession_value;
        NEW.concession_amount := v_rule.concession_value;
        NEW.status := 'unpaid';

    ELSIF v_rule.concession_type = 'exemption' THEN
        NEW.amount := 0;
        NEW.concession_amount := v_standard;
        NEW.status := 'exempt';
    END IF;

    RETURN NEW;
END;
$function$;
