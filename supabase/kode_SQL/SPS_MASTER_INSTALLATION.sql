-- SPS MASTER INSTALLATION
-- Release Candidate: sumber struktur/function/policy berdasarkan audit SPS V1.
-- WAJIB dijalankan hanya pada project Supabase BARU dan KOSONG milik pesantren.
-- JANGAN dijalankan pada project SPS V1 produksi atau project MASTER TEST yang sudah terisi.
-- Jalankan sekali melalui Supabase Dashboard > SQL Editor.
-- Bootstrap Admin dilakukan TERPISAH setelah membuat user di Authentication.
--
-- Catatan keamanan:
-- * RLS aktif pada seluruh 10 tabel public.
-- * sps_usage_metrics() merupakan pengecualian SECURITY DEFINER terdokumentasi
--   dengan pemeriksaan role Admin; jangan menghapus guard-nya.
-- * Leaked Password Protection tidak dinyatakan aktif; ketersediaannya bergantung paket/UI Supabase.
--
BEGIN;


-- ==================== 01_SPS_MASTER_SCHEMA.sql ====================

-- SPS MASTER TEMPLATE | BAGIAN 01: STRUKTUR DATABASE
-- Sumber: metadata katalog PostgreSQL project V1 (dibaca saja).
-- Dibuat untuk dijalankan pada project Supabase BARU yang kosong.
-- Jangan jalankan pada project V1 produksi.
-- Bagian ini membuat 10 tabel, constraint, dan index. Belum termasuk RLS,
-- function/RPC, trigger, Storage, grant, maupun bootstrap Admin.

create table public.institutions (
  id uuid not null default gen_random_uuid(),
  name text not null,
  address text,
  phone text,
  created_at timestamptz not null default now(),
  constraint institutions_pkey primary key (id)
);

create table public.memberships (
  id uuid not null default gen_random_uuid(),
  institution_id uuid not null,
  user_id uuid not null,
  full_name text not null,
  username text,
  phone text,
  role text not null,
  is_active boolean not null default true,
  created_at timestamptz not null default now(),
  constraint memberships_pkey primary key (id),
  constraint memberships_role_check check (role = any (array['admin'::text, 'petugas'::text, 'pimpinan'::text])),
  constraint memberships_institution_id_user_id_key unique (institution_id, user_id),
  constraint memberships_institution_id_username_key unique (institution_id, username),
  constraint memberships_institution_id_fkey foreign key (institution_id) references public.institutions(id),
  constraint memberships_user_id_fkey foreign key (user_id) references auth.users(id) on delete restrict
);

create table public.students (
  id uuid not null default gen_random_uuid(),
  institution_id uuid not null,
  student_code text not null,
  nis text,
  nik text,
  full_name text not null,
  gender text,
  birth_date date,
  class_name text,
  room_name text,
  parent_name text,
  parent_phone text,
  address text,
  photo_path text,
  barcode_value text,
  status text not null default 'aktif',
  notes text,
  created_at timestamptz not null default now(),
  updated_at timestamptz not null default now(),
  constraint students_pkey primary key (id),
  constraint students_gender_check check (gender = any (array['L'::text, 'P'::text])),
  constraint students_status_check check (status = any (array['aktif'::text, 'nonaktif'::text, 'lulus'::text, 'keluar'::text])),
  constraint students_institution_id_student_code_key unique (institution_id, student_code),
  constraint students_institution_id_barcode_value_key unique (institution_id, barcode_value),
  constraint students_institution_id_fkey foreign key (institution_id) references public.institutions(id)
);

create table public.payment_types (
  id uuid not null default gen_random_uuid(),
  institution_id uuid not null,
  name text not null,
  description text,
  amount numeric(14,2) not null default 0,
  is_monthly boolean not null default false,
  is_active boolean not null default true,
  created_at timestamptz not null default now(),
  constraint payment_types_pkey primary key (id),
  constraint payment_types_amount_check check (amount >= 0::numeric),
  constraint payment_types_institution_id_name_key unique (institution_id, name),
  constraint payment_types_institution_id_fkey foreign key (institution_id) references public.institutions(id)
);

create table public.bills (
  id uuid not null default gen_random_uuid(),
  institution_id uuid not null,
  student_id uuid not null,
  payment_type_id uuid not null,
  bill_number text not null,
  period_month date,
  description text,
  amount numeric(14,2) not null,
  due_date date,
  status text not null default 'unpaid',
  created_at timestamptz not null default now(),
  constraint bills_pkey primary key (id),
  constraint bills_amount_check check (amount > 0::numeric),
  constraint bills_status_check check (status = any (array['unpaid'::text, 'partial'::text, 'paid'::text, 'cancelled'::text])),
  constraint bills_institution_id_bill_number_key unique (institution_id, bill_number),
  constraint bills_institution_id_fkey foreign key (institution_id) references public.institutions(id),
  constraint bills_student_id_fkey foreign key (student_id) references public.students(id),
  constraint bills_payment_type_id_fkey foreign key (payment_type_id) references public.payment_types(id)
);

create table public.transactions (
  id uuid not null default gen_random_uuid(),
  institution_id uuid not null,
  student_id uuid not null,
  transaction_number text not null,
  amount numeric(14,2) not null,
  payment_method text not null,
  payment_date timestamptz not null default now(),
  proof_path text,
  notes text,
  status text not null default 'posted',
  void_reason text,
  voided_by uuid,
  voided_at timestamptz,
  created_by uuid not null,
  created_at timestamptz not null default now(),
  constraint transactions_pkey primary key (id),
  constraint transactions_amount_check check (amount > 0::numeric),
  constraint transactions_payment_method_check check (payment_method = any (array['cash'::text, 'transfer'::text])),
  constraint transactions_status_check check (status = any (array['posted'::text, 'void'::text])),
  constraint transactions_check check (((status = 'posted'::text) and (voided_at is null)) or ((status = 'void'::text) and (voided_at is not null) and (void_reason is not null))),
  constraint transactions_institution_id_transaction_number_key unique (institution_id, transaction_number),
  constraint transactions_institution_id_fkey foreign key (institution_id) references public.institutions(id),
  constraint transactions_student_id_fkey foreign key (student_id) references public.students(id),
  constraint transactions_created_by_fkey foreign key (created_by) references auth.users(id),
  constraint transactions_voided_by_fkey foreign key (voided_by) references auth.users(id)
);

create table public.transaction_allocations (
  id uuid not null default gen_random_uuid(),
  institution_id uuid not null,
  transaction_id uuid not null,
  bill_id uuid not null,
  amount numeric(14,2) not null,
  created_at timestamptz not null default now(),
  constraint transaction_allocations_pkey primary key (id),
  constraint transaction_allocations_amount_check check (amount > 0::numeric),
  constraint transaction_allocations_transaction_id_bill_id_key unique (transaction_id, bill_id),
  constraint transaction_allocations_institution_id_fkey foreign key (institution_id) references public.institutions(id),
  constraint transaction_allocations_transaction_id_fkey foreign key (transaction_id) references public.transactions(id),
  constraint transaction_allocations_bill_id_fkey foreign key (bill_id) references public.bills(id)
);

create table public.cash_movements (
  id uuid not null default gen_random_uuid(),
  institution_id uuid not null,
  movement_type text not null,
  category text not null,
  description text,
  amount numeric(14,2) not null,
  movement_date timestamptz not null default now(),
  proof_path text,
  created_by uuid not null,
  created_at timestamptz not null default now(),
  constraint cash_movements_pkey primary key (id),
  constraint cash_movements_amount_check check (amount > 0::numeric),
  constraint cash_movements_movement_type_check check (movement_type = any (array['in'::text, 'out'::text])),
  constraint cash_movements_institution_id_fkey foreign key (institution_id) references public.institutions(id),
  constraint cash_movements_created_by_fkey foreign key (created_by) references auth.users(id)
);

create table public.audit_logs (
  id uuid not null default gen_random_uuid(),
  institution_id uuid not null,
  user_id uuid,
  action text not null,
  table_name text,
  record_id uuid,
  description text,
  created_at timestamptz not null default now(),
  constraint audit_logs_pkey primary key (id),
  constraint audit_logs_institution_id_fkey foreign key (institution_id) references public.institutions(id),
  constraint audit_logs_user_id_fkey foreign key (user_id) references auth.users(id)
);

create table public.institution_settings (
  id uuid not null default gen_random_uuid(),
  institution_id uuid not null,
  institution_code text,
  bank_name text,
  bank_account_number text,
  bank_account_holder text,
  receipt_prefix text default 'SPP',
  updated_at timestamptz not null default now(),
  dashboard_message text,
  dashboard_theme text not null default 'navy-gold',
  dashboard_background_style text not null default 'soft',
  constraint institution_settings_pkey primary key (id),
  constraint institution_settings_institution_id_key unique (institution_id),
  constraint institution_settings_dashboard_message_length check (dashboard_message is null or char_length(dashboard_message) <= 180),
  constraint institution_settings_dashboard_theme_check check (dashboard_theme = any (array['navy-gold'::text, 'teal'::text, 'blue'::text, 'maroon'::text])),
  constraint institution_settings_dashboard_background_check check (dashboard_background_style = any (array['soft'::text, 'plain'::text, 'warm'::text, 'green'::text, 'blue'::text])),
  constraint institution_settings_institution_id_fkey foreign key (institution_id) references public.institutions(id)
);

-- Index non-PK dan non-unique yang terverifikasi dari pg_indexes V1.
create index idx_audit_logs_date on public.audit_logs using btree (institution_id, created_at desc);
create index idx_audit_logs_user_id on public.audit_logs using btree (user_id);
create index idx_bills_payment_type_id on public.bills using btree (payment_type_id);
create index idx_bills_period on public.bills using btree (institution_id, period_month);
create index idx_bills_student on public.bills using btree (institution_id, student_id);
create index idx_bills_student_id on public.bills using btree (student_id);
create index idx_cash_movements_created_by on public.cash_movements using btree (created_by);
create index idx_cash_movements_institution_id on public.cash_movements using btree (institution_id);
create index idx_memberships_user_id on public.memberships using btree (user_id);
create index idx_students_name on public.students using btree (institution_id, full_name);
create index idx_students_nis on public.students using btree (institution_id, nis);
create index idx_transaction_allocations_bill_id on public.transaction_allocations using btree (bill_id);
create index idx_transaction_allocations_institution_id on public.transaction_allocations using btree (institution_id);
create index idx_transactions_created_by on public.transactions using btree (created_by);
create index idx_transactions_date on public.transactions using btree (institution_id, payment_date);
create index idx_transactions_student on public.transactions using btree (institution_id, student_id);
create index idx_transactions_student_id on public.transactions using btree (student_id);
create index idx_transactions_voided_by on public.transactions using btree (voided_by);

-- Catatan: index primary key dan unique otomatis dibuat oleh constraint.


-- ==================== 02_SPS_MASTER_FUNCTIONS_RPC_TRIGGERS.sql ====================

-- SPS MASTER TEMPLATE | BAGIAN 02: FUNCTION, RPC, DAN TRIGGER
-- Sumber: pg_get_functiondef + ACL + pg_get_triggerdef dari metadata V1 (read-only).
-- Jalankan hanya setelah 01_SPS_MASTER_SCHEMA.sql pada project Supabase BARU.
-- Jangan jalankan pada project V1 produksi.

create schema if not exists private;
revoke all on schema private from public, anon;
grant usage on schema private to authenticated;

-- ============================================================
-- PRIVATE: pemeriksaan keanggotaan dan role
-- ============================================================
create or replace function private.has_role(p_institution_id uuid, p_roles text[])
returns boolean
language sql
stable
security definer
set search_path to ''
as $function$
  select exists (
    select 1
    from public.memberships m
    where m.institution_id = p_institution_id
      and m.user_id = (select auth.uid())
      and m.is_active = true
      and m.role = any(p_roles)
  );
$function$;

create or replace function private.is_member(p_institution_id uuid)
returns boolean
language sql
stable
security definer
set search_path to ''
as $function$
  select exists (
    select 1
    from public.memberships m
    where m.institution_id = p_institution_id
      and m.user_id = (select auth.uid())
      and m.is_active = true
  );
$function$;

-- ============================================================
-- PRIVATE: audit log otomatis
-- ============================================================
create or replace function private.audit_payment_transaction()
returns trigger
language plpgsql
security definer
set search_path to ''
as $function$
begin
    insert into public.audit_logs (
        institution_id, user_id, action, table_name, record_id, description
    ) values (
        new.institution_id,
        new.created_by,
        'payment_recorded',
        'transactions',
        new.id,
        pg_catalog.format(
            'Pembayaran berhasil dicatat. Nomor transaksi: %s | Nominal: %s | Metode: %s | Santri ID: %s',
            new.transaction_number, new.amount, new.payment_method, new.student_id
        )
    );
    return new;
end;
$function$;

create or replace function private.audit_payment_type_change()
returns trigger
language plpgsql
security definer
set search_path to ''
as $function$
declare
    v_action text;
    v_description text;
begin
    if tg_op = 'INSERT' then
        v_action := 'payment_type_created';
        v_description := pg_catalog.format(
            'Jenis pembayaran "%s" ditambahkan dengan nominal Rp%s.',
            new.name, new.amount
        );
    elsif tg_op = 'UPDATE' then
        v_action := 'payment_type_updated';
        v_description := pg_catalog.format(
            'Jenis pembayaran diperbarui: "%s" menjadi "%s". Nominal terbaru Rp%s. Status: %s.',
            old.name, new.name, new.amount,
            case when new.is_active then 'Aktif' else 'Nonaktif' end
        );
    else
        return null;
    end if;

    insert into public.audit_logs (
        institution_id, user_id, action, table_name, record_id, description
    ) values (
        new.institution_id, auth.uid(), v_action, 'payment_types', new.id, v_description
    );
    return new;
end;
$function$;

create or replace function private.audit_payment_void()
returns trigger
language plpgsql
security definer
set search_path to ''
as $function$
begin
    if old.status = 'posted' and new.status = 'void' then
        insert into public.audit_logs (
            institution_id, user_id, action, table_name, record_id, description
        ) values (
            new.institution_id,
            new.voided_by,
            'payment_voided',
            'transactions',
            new.id,
            pg_catalog.format(
                'Transaksi dibatalkan. Nomor: %s | Nominal: %s | Alasan: %s',
                new.transaction_number, new.amount, new.void_reason
            )
        );
    end if;
    return new;
end;
$function$;

-- ============================================================
-- PRIVATE: inti pembuatan tagihan bulanan
-- ============================================================
create or replace function private.generate_monthly_bills_core(
    p_institution_id uuid, p_period_month date, p_due_date date
)
returns integer
language plpgsql
security definer
set search_path to ''
as $function$
declare
    v_user_id uuid;
    v_period date;
    v_inserted integer := 0;
begin
    v_user_id := auth.uid();
    if v_user_id is null then
        raise exception 'Anda harus login terlebih dahulu.';
    end if;
    if not exists (
        select 1 from public.memberships m
        where m.institution_id = p_institution_id
          and m.user_id = v_user_id and m.role = 'admin' and m.is_active = true
    ) then
        raise exception 'Akses ditolak. Hanya Admin aktif yang dapat membuat tagihan.';
    end if;
    if p_period_month is null then
        raise exception 'Periode tagihan wajib diisi.';
    end if;
    v_period := pg_catalog.date_trunc('month', p_period_month::timestamp)::date;
    if not exists (
        select 1 from public.payment_types pt
        where pt.institution_id = p_institution_id and pt.is_monthly = true
          and pt.is_active = true and pt.amount > 0
    ) then
        raise exception 'Belum ada jenis pembayaran bulanan aktif dengan nominal lebih dari nol.';
    end if;

    insert into public.bills (
        institution_id, student_id, payment_type_id, bill_number,
        period_month, description, amount, due_date, status
    )
    select p_institution_id, s.id, pt.id,
        pg_catalog.format('BL-%s-%s-%s', pg_catalog.to_char(v_period, 'YYYYMM'),
            s.student_code, pg_catalog.left(pt.id::text, 8)),
        v_period, pt.name || ' - ' || pg_catalog.to_char(v_period, 'TMMonth YYYY'),
        pt.amount, p_due_date, 'unpaid'
    from public.students s
    cross join public.payment_types pt
    where s.institution_id = p_institution_id and s.status = 'aktif'
      and pt.institution_id = p_institution_id and pt.is_monthly = true
      and pt.is_active = true and pt.amount > 0
    on conflict (institution_id, bill_number) do nothing;
    get diagnostics v_inserted = row_count;

    insert into public.audit_logs (
        institution_id, user_id, action, table_name, record_id, description
    ) values (
        p_institution_id, v_user_id, 'monthly_bills_generated', 'bills', null,
        pg_catalog.format(
            'Pembuatan tagihan bulanan periode %s. Jumlah tagihan baru: %s.',
            pg_catalog.to_char(v_period, 'YYYY-MM'), v_inserted
        )
    );
    return v_inserted;
end;
$function$;

-- ============================================================
-- PRIVATE: total pembayaran per tagihan
-- ============================================================
create or replace function private.get_bill_paid_totals_core(
    p_institution_id uuid, p_bill_ids uuid[]
)
returns table(bill_id uuid, paid_amount numeric)
language plpgsql
security definer
set search_path to ''
as $function$
declare
  v_user_id uuid;
begin
  v_user_id := auth.uid();
  if v_user_id is null then
    raise exception 'Anda harus login terlebih dahulu.';
  end if;
  if not exists (
    select 1 from public.memberships m
    where m.institution_id = p_institution_id and m.user_id = v_user_id
      and m.is_active = true and m.role in ('admin', 'pimpinan', 'petugas')
  ) then
    raise exception 'Akses ditolak.';
  end if;
  if p_bill_ids is null or cardinality(p_bill_ids) = 0 then return; end if;
  if exists (
    select 1 from unnest(p_bill_ids) as requested(id)
    left join public.bills b on b.id = requested.id and b.institution_id = p_institution_id
    where b.id is null
  ) then
    raise exception 'Tagihan tidak ditemukan pada lembaga ini.';
  end if;
  return query
  select a.bill_id, coalesce(sum(a.amount), 0)::numeric
  from public.transaction_allocations a
  join public.transactions t on t.id = a.transaction_id
  where a.institution_id = p_institution_id and a.bill_id = any(p_bill_ids)
    and t.status = 'posted'
  group by a.bill_id;
end;
$function$;

-- ============================================================
-- PRIVATE: pencatatan pemasukan/pengeluaran kas
-- ============================================================
create or replace function private.record_cash_movement_core(
    p_institution_id uuid, p_movement_type text, p_category text,
    p_description text, p_amount numeric,
    p_movement_date timestamp with time zone default null
)
returns uuid
language plpgsql
security definer
set search_path to ''
as $function$
declare
  v_user_id uuid;
  v_movement_id uuid;
  v_category text;
  v_description text;
  v_movement_date timestamptz;
begin
  v_user_id := auth.uid();
  if v_user_id is null then raise exception 'Silakan login terlebih dahulu.'; end if;
  if not exists (
    select 1 from public.memberships m
    where m.institution_id = p_institution_id and m.user_id = v_user_id
      and m.role = 'admin' and m.is_active = true
  ) then raise exception 'Hanya Admin aktif yang dapat mencatat arus kas.'; end if;
  if p_movement_type not in ('in', 'out') then raise exception 'Jenis arus kas tidak valid.'; end if;
  v_category := pg_catalog.btrim(coalesce(p_category, ''));
  if v_category = '' or pg_catalog.char_length(v_category) > 80 then
    raise exception 'Kategori wajib diisi dan maksimal 80 karakter.';
  end if;
  v_description := nullif(pg_catalog.btrim(coalesce(p_description, '')), '');
  if v_description is not null and pg_catalog.char_length(v_description) > 500 then
    raise exception 'Keterangan maksimal 500 karakter.';
  end if;
  if p_amount is null or p_amount <= 0 then raise exception 'Nominal harus lebih besar dari nol.'; end if;
  if p_amount <> pg_catalog.trunc(p_amount) then raise exception 'Nominal harus menggunakan angka rupiah bulat.'; end if;
  v_movement_date := coalesce(p_movement_date, pg_catalog.now());

  insert into public.cash_movements (
    institution_id, movement_type, category, description, amount, movement_date, created_by
  ) values (
    p_institution_id, p_movement_type, v_category, v_description,
    p_amount, v_movement_date, v_user_id
  ) returning id into v_movement_id;

  insert into public.audit_logs (
    institution_id, user_id, action, table_name, record_id, description
  ) values (
    p_institution_id, v_user_id, 'cash_movement_recorded', 'cash_movements', v_movement_id,
    'Arus kas dicatat. Jenis: ' || p_movement_type || ' | Kategori: ' || v_category || ' | Nominal: ' || p_amount::text
  );
  return v_movement_id;
end;
$function$;

-- ============================================================
-- PRIVATE: pencatatan pembayaran dan alokasi tagihan
-- ============================================================
create or replace function private.record_payment_core(
    p_institution_id uuid, p_student_id uuid, p_transaction_number text,
    p_amount numeric, p_payment_method text, p_allocations jsonb,
    p_payment_date timestamp with time zone, p_proof_path text, p_notes text
)
returns uuid
language plpgsql
security definer
set search_path to ''
as $function$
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
    if v_user_id is null then raise exception 'Anda harus login terlebih dahulu.'; end if;
    if not exists (
        select 1 from public.memberships m
        where m.institution_id = p_institution_id and m.user_id = v_user_id
          and m.role = 'petugas' and m.is_active = true
    ) then raise exception 'Akses ditolak. Hanya Petugas aktif yang dapat mencatat pembayaran.'; end if;
    if p_student_id is null or p_transaction_number is null
       or pg_catalog.btrim(p_transaction_number) = '' or p_amount is null or p_amount <= 0 then
        raise exception 'Data transaksi tidak valid.';
    end if;
    if p_payment_method not in ('cash', 'transfer') then raise exception 'Metode pembayaran tidak valid.'; end if;
    if p_payment_method = 'transfer' then
        if p_proof_path is null or pg_catalog.btrim(p_proof_path) = ''
           or p_proof_path not like p_institution_id::text || '/%' then
            raise exception 'Bukti transfer wajib diunggah pada folder institusi yang sesuai.';
        end if;
    end if;
    if not exists (
        select 1 from public.students s
        where s.id = p_student_id and s.institution_id = p_institution_id
    ) then raise exception 'Data santri tidak ditemukan pada institusi ini.'; end if;
    if p_allocations is null or pg_catalog.jsonb_typeof(p_allocations) <> 'array'
       or pg_catalog.jsonb_array_length(p_allocations) = 0 then
        raise exception 'Daftar alokasi pembayaran tidak boleh kosong.';
    end if;

    for v_item in select value from pg_catalog.jsonb_array_elements(p_allocations) loop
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
        if v_allocation_amount <= 0 then raise exception 'Nominal alokasi harus lebih besar dari nol.'; end if;
        select b.amount into v_bill_amount
        from public.bills b
        where b.id = v_bill_id and b.institution_id = p_institution_id
          and b.student_id = p_student_id and b.status <> 'cancelled'
        for update;
        if not found then raise exception 'Tagihan tidak ditemukan, dibatalkan, atau bukan milik santri ini.'; end if;
        select coalesce(sum(a.amount), 0) into v_paid_amount
        from public.transaction_allocations a
        join public.transactions t on t.id = a.transaction_id
        where a.bill_id = v_bill_id and a.institution_id = p_institution_id and t.status = 'posted';
        if v_allocation_amount > (v_bill_amount - v_paid_amount) then
            raise exception 'Pembayaran melebihi sisa tagihan.';
        end if;
        v_total_allocated := v_total_allocated + v_allocation_amount;
        v_count := v_count + 1;
    end loop;

    if (select pg_catalog.count(*) from (
        select value ->> 'bill_id' from pg_catalog.jsonb_array_elements(p_allocations)
        group by value ->> 'bill_id'
    ) as grouped_bills) <> v_count then
        raise exception 'Tagihan yang sama tidak boleh dimasukkan dua kali.';
    end if;
    if v_total_allocated <> p_amount then raise exception 'Total alokasi harus sama dengan nominal transaksi.'; end if;

    insert into public.transactions (
        institution_id, student_id, transaction_number, amount, payment_method,
        payment_date, proof_path, notes, status, created_by
    ) values (
        p_institution_id, p_student_id, pg_catalog.btrim(p_transaction_number), p_amount,
        p_payment_method, coalesce(p_payment_date, pg_catalog.now()), p_proof_path,
        p_notes, 'posted', v_user_id
    ) returning id into v_transaction_id;

    for v_item in select value from pg_catalog.jsonb_array_elements(p_allocations) loop
        insert into public.transaction_allocations (
            institution_id, transaction_id, bill_id, amount
        ) values (
            p_institution_id, v_transaction_id,
            (v_item ->> 'bill_id')::uuid, (v_item ->> 'amount')::numeric
        );
    end loop;

    for v_item in select value from pg_catalog.jsonb_array_elements(p_allocations) loop
        v_bill_id := (v_item ->> 'bill_id')::uuid;
        select b.amount into v_bill_amount from public.bills b where b.id = v_bill_id;
        select coalesce(sum(a.amount), 0) into v_paid_amount
        from public.transaction_allocations a
        join public.transactions t on t.id = a.transaction_id
        where a.bill_id = v_bill_id and t.status = 'posted';
        update public.bills set status = case
            when v_paid_amount >= v_bill_amount then 'paid'
            when v_paid_amount > 0 then 'partial' else 'unpaid' end
        where id = v_bill_id and institution_id = p_institution_id;
    end loop;
    return v_transaction_id;
end;
$function$;

-- ============================================================
-- PRIVATE: pembatalan transaksi tanpa menghapus histori
-- ============================================================
create or replace function private.void_payment_core(
    p_institution_id uuid, p_transaction_id uuid, p_reason text
)
returns uuid
language plpgsql
security definer
set search_path to ''
as $function$
declare
    v_user_id uuid;
    v_status text;
begin
    v_user_id := auth.uid();
    if v_user_id is null then raise exception 'Anda harus login terlebih dahulu.'; end if;
    if not exists (
        select 1 from public.memberships m
        where m.institution_id = p_institution_id and m.user_id = v_user_id
          and m.role = 'admin' and m.is_active = true
    ) then raise exception 'Akses ditolak. Hanya Admin aktif yang dapat membatalkan transaksi.'; end if;
    if p_reason is null or pg_catalog.btrim(p_reason) = '' then raise exception 'Alasan pembatalan wajib diisi.'; end if;
    select t.status into v_status from public.transactions t
    where t.id = p_transaction_id and t.institution_id = p_institution_id for update;
    if not found then raise exception 'Transaksi tidak ditemukan.'; end if;
    if v_status <> 'posted' then raise exception 'Transaksi sudah dibatalkan atau tidak dapat dibatalkan.'; end if;

    update public.transactions set status = 'void', void_reason = pg_catalog.btrim(p_reason),
        voided_by = v_user_id, voided_at = pg_catalog.now()
    where id = p_transaction_id and institution_id = p_institution_id;

    update public.bills b
    set status = case when totals.paid_amount >= b.amount then 'paid'
        when totals.paid_amount > 0 then 'partial' else 'unpaid' end
    from (
        select a.bill_id,
            coalesce(sum(a.amount) filter (where t.status = 'posted'), 0) as paid_amount
        from public.transaction_allocations a
        join public.transactions t on t.id = a.transaction_id
        where a.bill_id in (
            select ta.bill_id from public.transaction_allocations ta
            where ta.transaction_id = p_transaction_id and ta.institution_id = p_institution_id
        )
        group by a.bill_id
    ) totals
    where b.id = totals.bill_id and b.institution_id = p_institution_id;
    return p_transaction_id;
end;
$function$;

-- ============================================================
-- PUBLIC RPC: wrapper yang dipanggil frontend
-- ============================================================
create or replace function public.generate_monthly_bills(
    p_institution_id uuid, p_period_month date, p_due_date date default null
)
returns integer language sql set search_path to '' as $function$
    select private.generate_monthly_bills_core(p_institution_id, p_period_month, p_due_date);
$function$;

create or replace function public.get_bill_paid_totals(
    p_institution_id uuid, p_bill_ids uuid[]
)
returns table(bill_id uuid, paid_amount numeric)
language sql set search_path to '' as $function$
  select * from private.get_bill_paid_totals_core(p_institution_id, p_bill_ids);
$function$;

create or replace function public.record_cash_movement(
    p_institution_id uuid, p_movement_type text, p_category text,
    p_description text, p_amount numeric,
    p_movement_date timestamp with time zone default null
)
returns uuid language sql set search_path to '' as $function$
  select private.record_cash_movement_core(
    p_institution_id, p_movement_type, p_category, p_description, p_amount, p_movement_date
  );
$function$;

create or replace function public.record_payment(
    p_institution_id uuid, p_student_id uuid, p_transaction_number text,
    p_amount numeric, p_payment_method text, p_allocations jsonb,
    p_payment_date timestamp with time zone default null,
    p_proof_path text default null, p_notes text default null
)
returns uuid language sql set search_path to '' as $function$
    select private.record_payment_core(
        p_institution_id, p_student_id, p_transaction_number, p_amount,
        p_payment_method, p_allocations, p_payment_date, p_proof_path, p_notes
    );
$function$;

create or replace function public.sps_usage_metrics()
returns jsonb
language plpgsql
stable
security definer
set search_path to ''
as $function$
declare
  v_user_id uuid;
  v_result jsonb;
begin
  v_user_id := auth.uid();
  if v_user_id is null or not exists (
    select 1 from public.memberships as m
    where m.user_id = v_user_id and m.is_active = true and m.role = 'admin'
  ) then
    raise exception 'Akses ditolak. Metrik kapasitas hanya tersedia untuk Admin aktif.';
  end if;
  select pg_catalog.jsonb_build_object(
    'database_bytes', pg_catalog.pg_database_size(pg_catalog.current_database()),
    'storage_bytes', coalesce((
      select pg_catalog.sum((o.metadata ->> 'size')::bigint)
      from storage.objects as o where coalesce(o.is_delete_marker, false) = false
    ), 0),
    'storage_objects', (
      select pg_catalog.count(*) from storage.objects as o
      where coalesce(o.is_delete_marker, false) = false
    )
  ) into v_result;
  return v_result;
end;
$function$;

create or replace function public.void_payment(
    p_institution_id uuid, p_transaction_id uuid, p_reason text
)
returns uuid language sql set search_path to '' as $function$
    select private.void_payment_core(p_institution_id, p_transaction_id, p_reason);
$function$;

-- ============================================================
-- EXECUTE ACL: meniru ACL V1 secara eksplisit.
-- Fungsi audit hanya postgres (dipanggil trigger), helper/core authenticated.
-- RPC publik hanya authenticated/service_role; PUBLIC dan anon dicabut.
-- ============================================================
revoke all on all functions in schema private from public, anon, authenticated;
grant execute on function private.has_role(uuid, text[]) to authenticated;
grant execute on function private.is_member(uuid) to authenticated;
grant execute on function private.generate_monthly_bills_core(uuid, date, date) to authenticated;
grant execute on function private.get_bill_paid_totals_core(uuid, uuid[]) to authenticated;
grant execute on function private.record_cash_movement_core(uuid, text, text, text, numeric, timestamptz) to authenticated;
grant execute on function private.record_payment_core(uuid, uuid, text, numeric, text, jsonb, timestamptz, text, text) to authenticated;
grant execute on function private.void_payment_core(uuid, uuid, text) to authenticated;

revoke all on function public.generate_monthly_bills(uuid, date, date) from public, anon;
revoke all on function public.get_bill_paid_totals(uuid, uuid[]) from public, anon;
revoke all on function public.record_cash_movement(uuid, text, text, text, numeric, timestamptz) from public, anon;
revoke all on function public.record_payment(uuid, uuid, text, numeric, text, jsonb, timestamptz, text, text) from public, anon;
revoke all on function public.sps_usage_metrics() from public, anon;
revoke all on function public.void_payment(uuid, uuid, text) from public, anon;
grant execute on function public.generate_monthly_bills(uuid, date, date) to authenticated, service_role;
grant execute on function public.get_bill_paid_totals(uuid, uuid[]) to authenticated, service_role;
grant execute on function public.record_cash_movement(uuid, text, text, text, numeric, timestamptz) to authenticated, service_role;
grant execute on function public.record_payment(uuid, uuid, text, numeric, text, jsonb, timestamptz, text, text) to authenticated, service_role;
grant execute on function public.sps_usage_metrics() to authenticated, service_role;
grant execute on function public.void_payment(uuid, uuid, text) to authenticated, service_role;

-- Trigger otomatis sesuai metadata V1.
create trigger trigger_audit_payment_type_change
after insert or update on public.payment_types
for each row execute function private.audit_payment_type_change();

create trigger trigger_audit_payment_transaction
after insert on public.transactions
for each row execute function private.audit_payment_transaction();

create trigger trigger_audit_payment_void
after update of status on public.transactions
for each row when (old.status = 'posted' and new.status = 'void')
execute function private.audit_payment_void();

-- Verifikasi pasca-eksekusi (jalankan terpisah setelah instalasi):
-- select n.nspname, p.proname, pg_get_function_identity_arguments(p.oid)
-- from pg_proc p join pg_namespace n on n.oid=p.pronamespace
-- where n.nspname in ('public','private') order by n.nspname,p.proname;
-- select event_object_table, trigger_name from information_schema.triggers
-- where trigger_schema='public' order by event_object_table,trigger_name;


-- ==================== 03_SPS_MASTER_RLS_STORAGE.sql ====================

-- SPS MASTER TEMPLATE
-- BAGIAN 03: ROW LEVEL SECURITY, TABLE GRANTS, STORAGE BUCKETS & POLICIES
-- Dibangun berdasarkan metadata kebijakan project SPS V1 yang diaudit.
-- Jalankan HANYA pada project Supabase BARU yang masih kosong,
-- setelah 01_SPS_MASTER_SCHEMA.sql dan 02_SPS_MASTER_FUNCTIONS_RPC_TRIGGERS.sql.
-- JANGAN jalankan pada project Supabase V1/produksi.
--
-- Catatan:
-- 1) Seluruh 10 tabel public memakai RLS ENABLED, FORCE RLS = false (sesuai V1).
-- 2) Seluruh policy ditujukan ke authenticated.
-- 3) Bucket Storage bersifat PRIVATE.
-- 4) File bukti pembayaran maksimal 10 MB; foto santri maksimal 5 MB.

-- =========================================================
-- A. SCHEMA ACCESS
-- =========================================================
grant usage on schema public to anon, authenticated, service_role;
grant usage on schema private to authenticated;

-- =========================================================
-- B. TABLE GRANTS (mengikuti hak akses V1)
-- =========================================================
-- Hak akses authenticated
grant select on table public.audit_logs to authenticated;

grant select, insert, update
on table public.bills to authenticated;

grant select
on table public.cash_movements to authenticated;

grant select, insert, update, delete
on table public.institution_settings to authenticated;

grant select, insert, update, delete
on table public.institutions to authenticated;

grant select, insert, delete
on table public.memberships to authenticated;

grant select, insert, update, delete
on table public.payment_types to authenticated;

grant select, insert, update, delete
on table public.students to authenticated;

grant select
on table public.transaction_allocations to authenticated;

grant select
on table public.transactions to authenticated;

-- service_role memiliki hak penuh pada tabel aplikasi.
grant all privileges on all tables in schema public to service_role;

-- =========================================================
-- C. ENABLE ROW LEVEL SECURITY
-- =========================================================
alter table public.audit_logs enable row level security;
alter table public.bills enable row level security;
alter table public.cash_movements enable row level security;
alter table public.institution_settings enable row level security;
alter table public.institutions enable row level security;
alter table public.memberships enable row level security;
alter table public.payment_types enable row level security;
alter table public.students enable row level security;
alter table public.transaction_allocations enable row level security;
alter table public.transactions enable row level security;

-- =========================================================
-- D. PUBLIC TABLE POLICIES (21 policy)
-- =========================================================

-- audit_logs: hanya Admin dan Pimpinan
create policy audit_logs_read
on public.audit_logs
for select
to authenticated
using (private.has_role(institution_id, array['admin'::text, 'pimpinan'::text]));

-- bills
create policy bills_admin_insert
on public.bills
for insert
to authenticated
with check (
  private.has_role(institution_id, array['admin'::text])
  and exists (
    select 1 from public.students s
    where s.id = bills.student_id
      and s.institution_id = bills.institution_id
  )
  and exists (
    select 1 from public.payment_types pt
    where pt.id = bills.payment_type_id
      and pt.institution_id = bills.institution_id
  )
);

create policy bills_admin_update
on public.bills
for update
to authenticated
using (private.has_role(institution_id, array['admin'::text]))
with check (
  private.has_role(institution_id, array['admin'::text])
  and exists (
    select 1 from public.students s
    where s.id = bills.student_id
      and s.institution_id = bills.institution_id
  )
  and exists (
    select 1 from public.payment_types pt
    where pt.id = bills.payment_type_id
      and pt.institution_id = bills.institution_id
  )
);

create policy bills_read
on public.bills
for select
to authenticated
using (private.is_member(institution_id));

-- cash_movements
create policy cash_movements_admin_insert
on public.cash_movements
for insert
to authenticated
with check (
  private.has_role(institution_id, array['admin'::text])
  and created_by = (select auth.uid() as uid)
);

create policy cash_movements_admin_update
on public.cash_movements
for update
to authenticated
using (private.has_role(institution_id, array['admin'::text]))
with check (private.has_role(institution_id, array['admin'::text]));

create policy cash_movements_read
on public.cash_movements
for select
to authenticated
using (private.has_role(institution_id, array['admin'::text, 'pimpinan'::text]));

-- institution_settings
create policy settings_admin_insert
on public.institution_settings
for insert
to authenticated
with check (private.has_role(institution_id, array['admin'::text]));

create policy settings_admin_update
on public.institution_settings
for update
to authenticated
using (private.has_role(institution_id, array['admin'::text]))
with check (private.has_role(institution_id, array['admin'::text]));

create policy settings_read
on public.institution_settings
for select
to authenticated
using (private.is_member(institution_id));

-- institutions
create policy institution_admin_update
on public.institutions
for update
to authenticated
using (private.has_role(id, array['admin'::text]))
with check (private.has_role(id, array['admin'::text]));

create policy institution_member_read
on public.institutions
for select
to authenticated
using (private.is_member(id));

-- memberships
create policy membership_admin_insert
on public.memberships
for insert
to authenticated
with check (private.has_role(institution_id, array['admin'::text]));

create policy membership_admin_update
on public.memberships
for update
to authenticated
using (private.has_role(institution_id, array['admin'::text]))
with check (private.has_role(institution_id, array['admin'::text]));

create policy membership_read
on public.memberships
for select
to authenticated
using (
  user_id = (select auth.uid() as uid)
  or private.has_role(institution_id, array['admin'::text, 'pimpinan'::text])
);

-- payment_types
create policy payment_types_admin_delete
on public.payment_types
for delete
to authenticated
using (private.has_role(institution_id, array['admin'::text]));

create policy payment_types_admin_insert
on public.payment_types
for insert
to authenticated
with check (private.has_role(institution_id, array['admin'::text]));

create policy payment_types_admin_update
on public.payment_types
for update
to authenticated
using (private.has_role(institution_id, array['admin'::text]))
with check (private.has_role(institution_id, array['admin'::text]));

create policy payment_types_read
on public.payment_types
for select
to authenticated
using (private.is_member(institution_id));

-- students
create policy students_admin_delete
on public.students
for delete
to authenticated
using (private.has_role(institution_id, array['admin'::text]));

create policy students_admin_insert
on public.students
for insert
to authenticated
with check (private.has_role(institution_id, array['admin'::text]));

create policy students_admin_update
on public.students
for update
to authenticated
using (private.has_role(institution_id, array['admin'::text]))
with check (private.has_role(institution_id, array['admin'::text]));

create policy students_read
on public.students
for select
to authenticated
using (private.is_member(institution_id));

-- transaction_allocations
create policy allocations_read
on public.transaction_allocations
for select
to authenticated
using (
  private.has_role(institution_id, array['admin'::text, 'pimpinan'::text])
  or (
    private.has_role(institution_id, array['petugas'::text])
    and exists (
      select 1 from public.transactions t
      where t.id = transaction_allocations.transaction_id
        and t.institution_id = transaction_allocations.institution_id
        and t.created_by = (select auth.uid() as uid)
    )
  )
);

-- transactions
create policy transactions_read
on public.transactions
for select
to authenticated
using (
  private.has_role(institution_id, array['admin'::text, 'pimpinan'::text])
  or (
    private.has_role(institution_id, array['petugas'::text])
    and created_by = (select auth.uid() as uid)
  )
);

-- =========================================================
-- E. STORAGE BUCKETS (2 private buckets)
-- =========================================================
insert into storage.buckets
  (id, name, public, file_size_limit, allowed_mime_types)
values
  (
    'foto-santri',
    'foto-santri',
    false,
    5242880,
    array['image/jpeg', 'image/png', 'image/webp']::text[]
  ),
  (
    'bukti-pembayaran',
    'bukti-pembayaran',
    false,
    10485760,
    array['image/jpeg', 'image/png', 'image/webp', 'application/pdf']::text[]
  );

-- =========================================================
-- F. STORAGE OBJECT POLICIES (4 policy)
-- Folder pertama harus berupa UUID institution_id.
-- =========================================================

create policy bukti_pembayaran_insert_petugas
on storage.objects
for insert
to authenticated
with check (
  bucket_id = 'bukti-pembayaran'
  and case
    when (storage.foldername(name))[1] ~*
      '^[0-9a-f]{8}-[0-9a-f]{4}-[0-9a-f]{4}-[0-9a-f]{4}-[0-9a-f]{12}$'
    then private.has_role(
      ((storage.foldername(name))[1])::uuid,
      array['petugas'::text]
    )
    else false
  end
);

create policy bukti_pembayaran_select_member
on storage.objects
for select
to authenticated
using (
  bucket_id = 'bukti-pembayaran'
  and case
    when (storage.foldername(name))[1] ~*
      '^[0-9a-f]{8}-[0-9a-f]{4}-[0-9a-f]{4}-[0-9a-f]{4}-[0-9a-f]{12}$'
    then private.is_member(((storage.foldername(name))[1])::uuid)
    else false
  end
);

create policy foto_santri_insert_admin
on storage.objects
for insert
to authenticated
with check (
  bucket_id = 'foto-santri'
  and case
    when (storage.foldername(name))[1] ~*
      '^[0-9a-f]{8}-[0-9a-f]{4}-[0-9a-f]{4}-[0-9a-f]{4}-[0-9a-f]{12}$'
    then private.has_role(
      ((storage.foldername(name))[1])::uuid,
      array['admin'::text]
    )
    else false
  end
);

create policy foto_santri_select_member
on storage.objects
for select
to authenticated
using (
  bucket_id = 'foto-santri'
  and case
    when (storage.foldername(name))[1] ~*
      '^[0-9a-f]{8}-[0-9a-f]{4}-[0-9a-f]{4}-[0-9a-f]{4}-[0-9a-f]{12}$'
    then private.is_member(((storage.foldername(name))[1])::uuid)
    else false
  end
);

-- =========================================================
-- G. CATATAN AUDIT
-- =========================================================
-- RLS: 10/10 tabel public aktif; FORCE RLS tidak aktif pada V1.
-- Policy: 21 public + 4 Storage = 25 policy.
-- Bucket: 2 private.
-- Leaked Password Protection pada Auth perlu diaktifkan secara manual
-- melalui Authentication > Settings pada project baru.
-- Tidak ada policy Storage UPDATE/DELETE pada model V1 yang diaudit.


COMMIT;
