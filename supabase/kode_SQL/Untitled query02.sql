begin;

-- =========================================================
-- SPS FINANCE FIX
-- 1. Tolak pembayaran terhadap tagihan exempt/cancelled.
-- 2. Pertahankan status exempt ketika menghitung ulang tagihan.
-- 3. Pertahankan fungsi audit dan seluruh riwayat transaksi.
-- =========================================================

CREATE OR REPLACE FUNCTION private.record_payment_core(
    p_institution_id uuid,
    p_student_id uuid,
    p_transaction_number text,
    p_amount numeric,
    p_payment_method text,
    p_allocations jsonb,
    p_payment_date timestamp with time zone,
    p_proof_path text,
    p_notes text
)
RETURNS uuid
LANGUAGE plpgsql
SECURITY DEFINER
SET search_path TO ''
AS $function$
declare
    v_user_id uuid;
    v_transaction_id uuid;
    v_item jsonb;
    v_bill_id uuid;
    v_allocation_amount numeric;
    v_bill_amount numeric;
    v_paid_amount numeric;
    v_total_allocated numeric := 0;
    v_count integer := 0;
begin
    v_user_id := auth.uid();

    if v_user_id is null then
        raise exception 'Anda harus login terlebih dahulu.';
    end if;

    if not exists (
        select 1
        from public.memberships m
        where m.institution_id = p_institution_id
          and m.user_id = v_user_id
          and m.role = 'petugas'
          and m.is_active = true
    ) then
        raise exception 'Akses ditolak. Hanya Petugas aktif yang dapat mencatat pembayaran.';
    end if;

    if p_student_id is null
       or p_transaction_number is null
       or pg_catalog.btrim(p_transaction_number) = ''
       or p_amount is null
       or p_amount <= 0 then
        raise exception 'Data transaksi tidak valid.';
    end if;

    if p_payment_method not in ('cash', 'transfer') then
        raise exception 'Metode pembayaran tidak valid.';
    end if;

    if p_payment_method = 'transfer' then
        if p_proof_path is null
           or pg_catalog.btrim(p_proof_path) = ''
           or p_proof_path not like p_institution_id::text || '/%' then
            raise exception 'Bukti transfer wajib diunggah pada folder institusi yang sesuai.';
        end if;
    end if;

    if not exists (
        select 1
        from public.students s
        where s.id = p_student_id
          and s.institution_id = p_institution_id
    ) then
        raise exception 'Data santri tidak ditemukan pada institusi ini.';
    end if;

    if p_allocations is null
       or pg_catalog.jsonb_typeof(p_allocations) <> 'array'
       or pg_catalog.jsonb_array_length(p_allocations) = 0 then
        raise exception 'Daftar alokasi pembayaran tidak boleh kosong.';
    end if;

    for v_item in
        select value
        from pg_catalog.jsonb_array_elements(p_allocations)
    loop
        if pg_catalog.jsonb_typeof(v_item) <> 'object'
           or pg_catalog.jsonb_typeof(v_item -> 'bill_id') <> 'string'
           or pg_catalog.jsonb_typeof(v_item -> 'amount') <> 'number' then
            raise exception 'Format alokasi pembayaran tidak valid.';
        end if;

        begin
            v_bill_id := (v_item ->> 'bill_id')::uuid;
            v_allocation_amount := (v_item ->> 'amount')::numeric;
        exception when others then
            raise exception 'ID tagihan atau nominal alokasi tidak valid.';
        end;

        if v_allocation_amount <= 0 then
            raise exception 'Nominal alokasi harus lebih besar dari nol.';
        end if;

        select b.amount
        into v_bill_amount
        from public.bills b
        where b.id = v_bill_id
          and b.institution_id = p_institution_id
          and b.student_id = p_student_id
          and b.status not in ('cancelled', 'exempt')
        for update;

        if not found then
            raise exception 'Tagihan tidak ditemukan, dibatalkan, dibebaskan, atau bukan milik santri ini.';
        end if;

        select coalesce(sum(a.amount), 0)
        into v_paid_amount
        from public.transaction_allocations a
        join public.transactions t
          on t.id = a.transaction_id
        where a.bill_id = v_bill_id
          and a.institution_id = p_institution_id
          and t.status = 'posted';

        if v_allocation_amount > (v_bill_amount - v_paid_amount) then
            raise exception 'Pembayaran melebihi sisa tagihan.';
        end if;

        v_total_allocated := v_total_allocated + v_allocation_amount;
        v_count := v_count + 1;
    end loop;

    if (
        select pg_catalog.count(*)
        from (
            select value ->> 'bill_id'
            from pg_catalog.jsonb_array_elements(p_allocations)
            group by value ->> 'bill_id'
        ) as grouped_bills
    ) <> v_count then
        raise exception 'Tagihan yang sama tidak boleh dimasukkan dua kali.';
    end if;

    if v_total_allocated <> p_amount then
        raise exception 'Total alokasi harus sama dengan nominal transaksi.';
    end if;

    insert into public.transactions (
        institution_id,
        student_id,
        transaction_number,
        amount,
        payment_method,
        payment_date,
        proof_path,
        notes,
        status,
        created_by
    )
    values (
        p_institution_id,
        p_student_id,
        pg_catalog.btrim(p_transaction_number),
        p_amount,
        p_payment_method,
        coalesce(p_payment_date, pg_catalog.now()),
        p_proof_path,
        p_notes,
        'posted',
        v_user_id
    )
    returning id into v_transaction_id;

    for v_item in
        select value
        from pg_catalog.jsonb_array_elements(p_allocations)
    loop
        insert into public.transaction_allocations (
            institution_id,
            transaction_id,
            bill_id,
            amount
        )
        values (
            p_institution_id,
            v_transaction_id,
            (v_item ->> 'bill_id')::uuid,
            (v_item ->> 'amount')::numeric
        );
    end loop;

    for v_item in
        select value
        from pg_catalog.jsonb_array_elements(p_allocations)
    loop
        v_bill_id := (v_item ->> 'bill_id')::uuid;

        select b.amount
        into v_bill_amount
        from public.bills b
        where b.id = v_bill_id
          and b.institution_id = p_institution_id;

        select coalesce(sum(a.amount), 0)
        into v_paid_amount
        from public.transaction_allocations a
        join public.transactions t
          on t.id = a.transaction_id
        where a.bill_id = v_bill_id
          and t.status = 'posted';

        update public.bills
        set status = case
            when v_paid_amount >= v_bill_amount then 'paid'
            when v_paid_amount > 0 then 'partial'
            else 'unpaid'
        end
        where id = v_bill_id
          and institution_id = p_institution_id
          and status <> 'exempt';
    end loop;

    return v_transaction_id;
end;
$function$;


CREATE OR REPLACE FUNCTION private.void_payment_core(
    p_institution_id uuid,
    p_transaction_id uuid,
    p_reason text
)
RETURNS uuid
LANGUAGE plpgsql
SECURITY DEFINER
SET search_path TO ''
AS $function$
declare
    v_user_id uuid;
    v_status text;
begin
    v_user_id := auth.uid();

    if v_user_id is null then
        raise exception 'Anda harus login terlebih dahulu.';
    end if;

    if not exists (
        select 1
        from public.memberships m
        where m.institution_id = p_institution_id
          and m.user_id = v_user_id
          and m.role = 'admin'
          and m.is_active = true
    ) then
        raise exception 'Akses ditolak. Hanya Admin aktif yang dapat membatalkan transaksi.';
    end if;

    if p_reason is null or pg_catalog.btrim(p_reason) = '' then
        raise exception 'Alasan pembatalan wajib diisi.';
    end if;

    select t.status
    into v_status
    from public.transactions t
    where t.id = p_transaction_id
      and t.institution_id = p_institution_id
    for update;

    if not found then
        raise exception 'Transaksi tidak ditemukan.';
    end if;

    if v_status <> 'posted' then
        raise exception 'Transaksi sudah dibatalkan atau tidak dapat dibatalkan.';
    end if;

    update public.transactions
    set status = 'void',
        void_reason = pg_catalog.btrim(p_reason),
        voided_by = v_user_id,
        voided_at = pg_catalog.now()
    where id = p_transaction_id
      and institution_id = p_institution_id;

    update public.bills b
    set status = case
        when b.status = 'exempt' then 'exempt'
        when totals.paid_amount >= b.amount then 'paid'
        when totals.paid_amount > 0 then 'partial'
        else 'unpaid'
    end
    from (
        select
            a.bill_id,
            coalesce(
                sum(a.amount) filter (where t.status = 'posted'),
                0
            ) as paid_amount
        from public.transaction_allocations a
        join public.transactions t
          on t.id = a.transaction_id
        where a.bill_id in (
            select ta.bill_id
            from public.transaction_allocations ta
            where ta.transaction_id = p_transaction_id
              and ta.institution_id = p_institution_id
        )
        group by a.bill_id
    ) totals
    where b.id = totals.bill_id
      and b.institution_id = p_institution_id;

    return p_transaction_id;
end;
$function$;

commit;
