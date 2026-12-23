
BEGIN;

-- =========================================================
-- SPS MASTER TEMPLATE
-- MODUL KEUANGAN - TAHAP 1
-- NOMINAL KHUSUS, DISKON, BEASISWA, PEMBEBASAN
--
-- Target: DATABASE_AL_HUDA
-- Project: ctnoeyzthhemozomwimd
--
-- Script ini tidak menghapus tagihan lama.
-- Generator bulanan yang ada tetap dipertahankan.
-- =========================================================


-- =========================================================
-- BAGIAN 1. TABEL ATURAN KERINGANAN SANTRI
-- =========================================================

CREATE TABLE IF NOT EXISTS public.student_payment_concessions (

    id uuid PRIMARY KEY DEFAULT gen_random_uuid(),

    institution_id uuid NOT NULL
        REFERENCES public.institutions(id),

    student_id uuid NOT NULL
        REFERENCES public.students(id),

    payment_type_id uuid NOT NULL
        REFERENCES public.payment_types(id),

    concession_type text NOT NULL
        CHECK (
            concession_type IN (
                'special_amount',
                'discount',
                'scholarship',
                'exemption'
            )
        ),

    concession_value numeric(14,2) NOT NULL
        DEFAULT 0
        CHECK (concession_value >= 0),

    reason text NOT NULL
        CHECK (
            length(trim(reason)) BETWEEN 3 AND 1000
        ),

    valid_from date NOT NULL,

    valid_until date,

    is_active boolean NOT NULL DEFAULT true,

    approved_by uuid NOT NULL
        REFERENCES auth.users(id),

    created_by uuid NOT NULL
        REFERENCES auth.users(id),

    updated_by uuid NOT NULL
        REFERENCES auth.users(id),

    created_at timestamptz NOT NULL DEFAULT now(),

    updated_at timestamptz NOT NULL DEFAULT now(),

    CONSTRAINT concession_valid_period_check
        CHECK (
            valid_until IS NULL
            OR valid_until >= valid_from
        ),

    CONSTRAINT concession_exemption_value_check
        CHECK (
            concession_type <> 'exemption'
            OR concession_value = 0
        )
);


CREATE INDEX IF NOT EXISTS
    idx_concessions_student_payment

ON public.student_payment_concessions (
    institution_id,
    student_id,
    payment_type_id,
    is_active
);


CREATE INDEX IF NOT EXISTS
    idx_concessions_validity

ON public.student_payment_concessions (
    institution_id,
    valid_from,
    valid_until
);


-- =========================================================
-- BAGIAN 2. TAMBAHKAN SNAPSHOT PADA TAGIHAN
-- =========================================================

ALTER TABLE public.bills
ADD COLUMN IF NOT EXISTS standard_amount numeric(14,2);

ALTER TABLE public.bills
ADD COLUMN IF NOT EXISTS concession_amount numeric(14,2)
NOT NULL DEFAULT 0;

ALTER TABLE public.bills
ADD COLUMN IF NOT EXISTS concession_id uuid;

ALTER TABLE public.bills
ADD COLUMN IF NOT EXISTS concession_reason text;


-- Tagihan lama hanya diberi nilai snapshot.
-- Nominal dan status lama tidak diubah.

UPDATE public.bills
SET standard_amount = amount
WHERE standard_amount IS NULL;


ALTER TABLE public.bills
ALTER COLUMN standard_amount SET NOT NULL;


-- Relasi tagihan dengan aturan keringanan.

DO $$
BEGIN

    IF NOT EXISTS (
        SELECT 1
        FROM pg_constraint
        WHERE conname = 'bills_concession_fk'
          AND conrelid = 'public.bills'::regclass
    ) THEN

        ALTER TABLE public.bills
        ADD CONSTRAINT bills_concession_fk
        FOREIGN KEY (concession_id)
        REFERENCES public.student_payment_concessions(id);

    END IF;

END;
$$;


-- =========================================================
-- BAGIAN 3. VALIDASI NOMINAL TAGIHAN
-- =========================================================

ALTER TABLE public.bills
DROP CONSTRAINT IF EXISTS bills_amount_check;

ALTER TABLE public.bills
ADD CONSTRAINT bills_amount_check
CHECK (amount >= 0);


ALTER TABLE public.bills
DROP CONSTRAINT IF EXISTS bills_status_check;

ALTER TABLE public.bills
ADD CONSTRAINT bills_status_check
CHECK (
    status IN (
        'unpaid',
        'partial',
        'paid',
        'cancelled',
        'exempt'
    )
);


ALTER TABLE public.bills
DROP CONSTRAINT IF EXISTS bills_standard_amount_check;

ALTER TABLE public.bills
ADD CONSTRAINT bills_standard_amount_check
CHECK (standard_amount > 0);


ALTER TABLE public.bills
DROP CONSTRAINT IF EXISTS bills_concession_amount_check;

ALTER TABLE public.bills
ADD CONSTRAINT bills_concession_amount_check
CHECK (
    concession_amount >= 0
    AND concession_amount <= standard_amount
);


ALTER TABLE public.bills
DROP CONSTRAINT IF EXISTS bills_exempt_consistency_check;

ALTER TABLE public.bills
ADD CONSTRAINT bills_exempt_consistency_check
CHECK (
    (
        status = 'exempt'
        AND amount = 0
        AND concession_id IS NOT NULL
    )
    OR
    (
        status <> 'exempt'
        AND amount > 0
    )
);


-- =========================================================
-- BAGIAN 4. RLS ATURAN KERINGANAN
-- =========================================================

ALTER TABLE public.student_payment_concessions
ENABLE ROW LEVEL SECURITY;


DROP POLICY IF EXISTS concessions_read
ON public.student_payment_concessions;

CREATE POLICY concessions_read
ON public.student_payment_concessions

FOR SELECT
TO authenticated

USING (
    private.has_role(
        student_payment_concessions.institution_id,
        ARRAY['admin', 'pimpinan']::text[]
    )
);


DROP POLICY IF EXISTS concessions_admin_insert
ON public.student_payment_concessions;

CREATE POLICY concessions_admin_insert
ON public.student_payment_concessions

FOR INSERT
TO authenticated

WITH CHECK (
    private.has_role(
        student_payment_concessions.institution_id,
        ARRAY['admin']::text[]
    )
    AND created_by = (SELECT auth.uid())
    AND updated_by = (SELECT auth.uid())
);


DROP POLICY IF EXISTS concessions_admin_update
ON public.student_payment_concessions;

CREATE POLICY concessions_admin_update
ON public.student_payment_concessions

FOR UPDATE
TO authenticated

USING (
    private.has_role(
        student_payment_concessions.institution_id,
        ARRAY['admin']::text[]
    )
)

WITH CHECK (
    private.has_role(
        student_payment_concessions.institution_id,
        ARRAY['admin']::text[]
    )
    AND updated_by = (SELECT auth.uid())
);


GRANT SELECT, INSERT, UPDATE
ON public.student_payment_concessions
TO authenticated;


-- Tidak memberikan hak DELETE kepada pengguna aplikasi.


-- =========================================================
-- BAGIAN 5. VALIDASI ATURAN KERINGANAN
-- =========================================================

CREATE OR REPLACE FUNCTION
public.validate_student_payment_concession()

RETURNS trigger

LANGUAGE plpgsql

SECURITY INVOKER

SET search_path TO ''

AS $function$

DECLARE

    v_user_id uuid;

    v_student_institution uuid;

    v_type_institution uuid;

    v_standard numeric(14,2);

BEGIN

    v_user_id := auth.uid();

    IF v_user_id IS NULL THEN
        RAISE EXCEPTION
            'Login diperlukan.';
    END IF;


    IF NOT private.has_role(
        NEW.institution_id,
        ARRAY['admin']::text[]
    ) THEN

        RAISE EXCEPTION
            'Hanya Admin lembaga yang dapat mengelola keringanan.';

    END IF;


    IF TG_OP = 'INSERT' THEN

        NEW.created_by := v_user_id;
        NEW.updated_by := v_user_id;

    ELSE

        IF NEW.created_by IS DISTINCT FROM OLD.created_by
           OR NEW.institution_id IS DISTINCT FROM OLD.institution_id
           OR NEW.student_id IS DISTINCT FROM OLD.student_id
           OR NEW.payment_type_id IS DISTINCT FROM OLD.payment_type_id
           OR NEW.concession_type IS DISTINCT FROM OLD.concession_type
        THEN

            RAISE EXCEPTION
                'Identitas dasar aturan tidak boleh diubah. Buat aturan baru jika diperlukan.';

        END IF;

        NEW.updated_by := v_user_id;

    END IF;


    -- Validasi santri dan lembaga.

    SELECT s.institution_id
    INTO v_student_institution

    FROM public.students s

    WHERE s.id = NEW.student_id;


    IF v_student_institution IS DISTINCT FROM NEW.institution_id THEN

        RAISE EXCEPTION
            'Santri tidak terdaftar pada lembaga ini.';

    END IF;


    -- Validasi jenis pembayaran.

    SELECT pt.institution_id, pt.amount
    INTO v_type_institution, v_standard

    FROM public.payment_types pt

    WHERE pt.id = NEW.payment_type_id;


    IF v_type_institution IS DISTINCT FROM NEW.institution_id THEN

        RAISE EXCEPTION
            'Jenis pembayaran berbeda lembaga.';

    END IF;


    IF v_standard <= 0 THEN

        RAISE EXCEPTION
            'Nominal standar pembayaran harus lebih besar dari nol.';

    END IF;


    -- Validasi pemberi persetujuan.

    IF NOT EXISTS (

        SELECT 1

        FROM public.memberships m

        WHERE m.user_id = NEW.approved_by

          AND m.institution_id = NEW.institution_id

          AND m.is_active = true

          AND m.role IN ('admin', 'pimpinan')

    ) THEN

        RAISE EXCEPTION
            'Pemberi persetujuan tidak memiliki kewenangan pada lembaga ini.';

    END IF;


    -- Nominal khusus adalah nominal akhir.

    IF NEW.concession_type = 'special_amount' THEN

        IF NEW.concession_value <= 0
           OR NEW.concession_value > v_standard THEN

            RAISE EXCEPTION
                'Nominal khusus harus lebih dari nol dan tidak melebihi nominal standar.';

        END IF;

    END IF;


    -- Diskon dan beasiswa adalah nominal pengurang.

    IF NEW.concession_type IN ('discount', 'scholarship') THEN

        IF NEW.concession_value >= v_standard THEN

            RAISE EXCEPTION
                'Pengurangan 100 persen harus menggunakan jenis exemption.';

        END IF;

    END IF;


    NEW.updated_at := now();

    RETURN NEW;

END;

$function$;


DROP TRIGGER IF EXISTS
trg_validate_student_payment_concession

ON public.student_payment_concessions;


CREATE TRIGGER trg_validate_student_payment_concession

BEFORE INSERT OR UPDATE

ON public.student_payment_concessions

FOR EACH ROW

EXECUTE FUNCTION
public.validate_student_payment_concession();


-- =========================================================
-- BAGIAN 6. AUDIT PERUBAHAN KERINGANAN
-- =========================================================

CREATE OR REPLACE FUNCTION
private.audit_student_payment_concession()

RETURNS trigger

LANGUAGE plpgsql

SECURITY DEFINER

SET search_path TO ''

AS $function$

DECLARE

    v_user_id uuid;

    v_action text;

BEGIN

    v_user_id := auth.uid();

    IF v_user_id IS NULL THEN
        RAISE EXCEPTION
            'Identitas pengguna tidak tersedia.';
    END IF;


    IF NOT private.has_role(
        NEW.institution_id,
        ARRAY['admin']::text[]
    ) THEN

        RAISE EXCEPTION
            'Akses audit ditolak.';

    END IF;


    IF TG_OP = 'INSERT' THEN

        v_action := 'student_concession_created';

    ELSE

        v_action := 'student_concession_updated';

    END IF;


    INSERT INTO public.audit_logs (

        institution_id,
        user_id,
        action,
        table_name,
        record_id,
        description

    )

    VALUES (

        NEW.institution_id,
        v_user_id,
        v_action,
        'student_payment_concessions',
        NEW.id,

        pg_catalog.format(
            'Aturan %s. Santri: %s. Jenis pembayaran: %s. Jenis keringanan: %s. Nilai: %s. Alasan: %s.',
            v_action,
            NEW.student_id,
            NEW.payment_type_id,
            NEW.concession_type,
            NEW.concession_value,
            NEW.reason
        )

    );


    RETURN NEW;

END;

$function$;


REVOKE ALL ON FUNCTION
private.audit_student_payment_concession()

FROM PUBLIC, anon, authenticated;


DROP TRIGGER IF EXISTS
trg_audit_student_payment_concession

ON public.student_payment_concessions;


CREATE TRIGGER trg_audit_student_payment_concession

AFTER INSERT OR UPDATE

ON public.student_payment_concessions

FOR EACH ROW

EXECUTE FUNCTION
private.audit_student_payment_concession();


-- =========================================================
-- BAGIAN 7. OTOMATISASI NOMINAL SETIAP TAGIHAN BARU
-- =========================================================

CREATE OR REPLACE FUNCTION
public.apply_student_payment_concession_to_bill()

RETURNS trigger

LANGUAGE plpgsql

SECURITY INVOKER

SET search_path TO ''

AS $function$

DECLARE

    v_standard numeric(14,2);

    v_student_institution uuid;

    v_type_institution uuid;

    v_effective_date date;

    v_rule_count integer;

    v_rule public.student_payment_concessions%ROWTYPE;

BEGIN

    -- Pastikan santri berasal dari lembaga yang sama.

    SELECT s.institution_id
    INTO v_student_institution

    FROM public.students s

    WHERE s.id = NEW.student_id;


    IF v_student_institution IS DISTINCT FROM NEW.institution_id THEN

        RAISE EXCEPTION
            'Santri dan tagihan berbeda lembaga.';

    END IF;


    -- Ambil nominal standar dari jenis pembayaran.
    -- Frontend tidak boleh menentukan nominal akhir sendiri.

    SELECT pt.institution_id, pt.amount

    INTO v_type_institution, v_standard

    FROM public.payment_types pt

    WHERE pt.id = NEW.payment_type_id;


    IF v_type_institution IS DISTINCT FROM NEW.institution_id THEN

        RAISE EXCEPTION
            'Jenis pembayaran dan tagihan berbeda lembaga.';

    END IF;


    IF v_standard IS NULL OR v_standard <= 0 THEN

        RAISE EXCEPTION
            'Nominal standar pembayaran belum valid.';

    END IF;


    -- Periode bulanan memakai period_month.
    -- Pembayaran sekali memakai tanggal pembuatan.

    v_effective_date :=
        COALESCE(NEW.period_month, CURRENT_DATE);


    -- Periksa apakah ada aturan yang berlaku.

    SELECT count(*)

    INTO v_rule_count

    FROM public.student_payment_concessions c

    WHERE c.institution_id = NEW.institution_id

      AND c.student_id = NEW.student_id

      AND c.payment_type_id = NEW.payment_type_id

      AND c.is_active = true

      AND c.valid_from <= v_effective_date

      AND (
          c.valid_until IS NULL
          OR c.valid_until >= v_effective_date
      );


    IF v_rule_count > 1 THEN

        RAISE EXCEPTION
            'Ada lebih dari satu aturan keringanan aktif untuk santri dan jenis pembayaran ini. Periksa aturan terlebih dahulu.';

    END IF;


    -- Simpan nominal standar sebagai snapshot.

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

      AND c.valid_from <= v_effective_date

      AND (
          c.valid_until IS NULL
          OR c.valid_until >= v_effective_date
      )

    LIMIT 1;


    NEW.concession_id := v_rule.id;

    NEW.concession_reason := v_rule.reason;


    -- Nominal khusus.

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


    -- Diskon dan beasiswa.

    ELSIF v_rule.concession_type IN (
        'discount',
        'scholarship'
    ) THEN

        IF v_rule.concession_value >= v_standard THEN

            RAISE EXCEPTION
                'Pengurangan penuh harus dicatat sebagai exemption.';

        END IF;

        NEW.amount :=
            v_standard - v_rule.concession_value;

        NEW.concession_amount :=
            v_rule.concession_value;

        NEW.status := 'unpaid';


    -- Pembebasan 100 persen.

    ELSIF v_rule.concession_type = 'exemption' THEN

        NEW.amount := 0;

        NEW.concession_amount := v_standard;

        NEW.status := 'exempt';

    END IF;


    RETURN NEW;

END;

$function$;


REVOKE ALL ON FUNCTION
public.apply_student_payment_concession_to_bill()

FROM PUBLIC, anon, authenticated;


DROP TRIGGER IF EXISTS
trg_apply_student_payment_concession_to_bill

ON public.bills;


CREATE TRIGGER trg_apply_student_payment_concession_to_bill

BEFORE INSERT

ON public.bills

FOR EACH ROW

EXECUTE FUNCTION
public.apply_student_payment_concession_to_bill();


-- =========================================================
-- BAGIAN 8. CATATAN STRUKTUR
-- =========================================================

COMMENT ON TABLE
public.student_payment_concessions

IS 'Aturan nominal khusus, diskon, beasiswa, dan pembebasan pembayaran santri.';


COMMENT ON COLUMN public.bills.standard_amount

IS 'Snapshot nominal standar saat tagihan dibuat.';


COMMENT ON COLUMN public.bills.concession_amount

IS 'Nilai pengurangan dari nominal standar saat tagihan dibuat.';


COMMENT ON COLUMN public.bills.concession_id

IS 'Referensi aturan keringanan yang diterapkan ketika tagihan dibuat.';


COMMENT ON COLUMN public.bills.concession_reason

IS 'Snapshot alasan keringanan pada saat tagihan dibuat.';


-- =========================================================
-- SELESAI
-- =========================================================

COMMIT;
