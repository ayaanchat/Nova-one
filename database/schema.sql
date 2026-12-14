-- NOVA ONE starter schema for Supabase (PostgreSQL).
-- Structure and access policies only; this does NOT deploy a backend.
create extension if not exists pgcrypto;

create table if not exists public.profiles (
  id uuid primary key references auth.users(id) on delete cascade,
  display_name text not null check (char_length(display_name) between 1 and 60),
  general_area text check (general_area is null or char_length(general_area) <= 70),
  created_at timestamptz not null default now()
);

create table if not exists public.p2p_requests (
  id uuid primary key default gen_random_uuid(),
  owner_id uuid not null references auth.users(id) on delete cascade,
  post_type text not null check (post_type in ('need', 'offer')),
  category text not null check (char_length(category) between 1 and 60),
  description text not null check (char_length(description) between 1 and 300),
  general_area text check (general_area is null or char_length(general_area) <= 70),
  status text not null default 'open' check (status in ('open', 'closed')),
  moderation_status text not null default 'pending'
    check (moderation_status in ('pending', 'approved', 'hidden')),
  created_at timestamptz not null default now(),
  updated_at timestamptz not null default now()
);

create index if not exists p2p_requests_browse_idx
  on public.p2p_requests (moderation_status, status, created_at desc);
create index if not exists p2p_requests_owner_idx
  on public.p2p_requests (owner_id, created_at desc);

-- Manufacturer directory: public business details only; no private contact fields.
create table if not exists public.manufacturers (
  id uuid primary key default gen_random_uuid(),
  owner_id uuid not null references auth.users(id) on delete cascade,
  business_name text not null check (char_length(business_name) between 2 and 100),
  description text not null check (char_length(description) between 10 and 600),
  general_area text not null check (char_length(general_area) between 2 and 100),
  verification_status text not null default 'pending'
    check (verification_status in ('pending', 'approved', 'rejected')),
  status text not null default 'active' check (status in ('active', 'inactive')),
  created_at timestamptz not null default now(),
  updated_at timestamptz not null default now()
);

create index if not exists manufacturers_directory_idx
  on public.manufacturers (verification_status, status, business_name);
create index if not exists manufacturers_owner_idx
  on public.manufacturers (owner_id, created_at desc);

-- Products belong to a manufacturer and inherit its public visibility gate.
create table if not exists public.products (
  id uuid primary key default gen_random_uuid(),
  manufacturer_id uuid not null references public.manufacturers(id) on delete cascade,
  owner_id uuid not null references auth.users(id) on delete cascade,
  product_name text not null check (char_length(product_name) between 2 and 120),
  description text not null check (char_length(description) between 10 and 800),
  price_inr numeric(12,2) check (price_inr is null or price_inr >= 0),
  availability text not null default 'available'
    check (availability in ('available', 'limited', 'unavailable')),
  moderation_status text not null default 'pending'
    check (moderation_status in ('pending', 'approved', 'hidden')),
  created_at timestamptz not null default now(),
  updated_at timestamptz not null default now()
);

create index if not exists products_directory_idx
  on public.products (moderation_status, availability, product_name);
create index if not exists products_manufacturer_idx
  on public.products (manufacturer_id, created_at desc);
create index if not exists products_owner_idx
  on public.products (owner_id, created_at desc);

alter table public.profiles enable row level security;
alter table public.p2p_requests enable row level security;
alter table public.manufacturers enable row level security;
alter table public.products enable row level security;

drop policy if exists "Users read own profile" on public.profiles;
create policy "Users read own profile" on public.profiles
  for select to authenticated using (id = (select auth.uid()));
drop policy if exists "Users insert own profile" on public.profiles;
create policy "Users insert own profile" on public.profiles
  for insert to authenticated with check (id = (select auth.uid()));
drop policy if exists "Users update own profile" on public.profiles;
create policy "Users update own profile" on public.profiles
  for update to authenticated using (id = (select auth.uid()))
  with check (id = (select auth.uid()));

drop policy if exists "Browse approved open requests or own requests" on public.p2p_requests;
create policy "Browse approved open requests or own requests" on public.p2p_requests
  for select to authenticated using (
    (moderation_status = 'approved' and status = 'open')
    or owner_id = (select auth.uid())
  );
drop policy if exists "Users create own pending requests" on public.p2p_requests;
create policy "Users create own pending requests" on public.p2p_requests
  for insert to authenticated with check (
    owner_id = (select auth.uid()) and moderation_status = 'pending' and status = 'open'
  );
revoke update on public.p2p_requests from authenticated;
grant update (post_type, category, description, general_area, status, updated_at)
  on public.p2p_requests to authenticated;
drop policy if exists "Users update own requests" on public.p2p_requests;
create policy "Users update own requests" on public.p2p_requests
  for update to authenticated using (owner_id = (select auth.uid()))
  with check (owner_id = (select auth.uid()));

-- Manufacturers are visible only after manual approval. Owners can see their own drafts.
drop policy if exists "Read approved manufacturers or own" on public.manufacturers;
create policy "Read approved manufacturers or own" on public.manufacturers
  for select to authenticated using (
    (verification_status = 'approved' and status = 'active')
    or owner_id = (select auth.uid())
  );
drop policy if exists "Create own pending manufacturer" on public.manufacturers;
create policy "Create own pending manufacturer" on public.manufacturers
  for insert to authenticated with check (
    owner_id = (select auth.uid()) and verification_status = 'pending'
  );
revoke update on public.manufacturers from authenticated;
grant update (business_name, description, general_area, status, updated_at)
  on public.manufacturers to authenticated;
drop policy if exists "Update own manufacturer details" on public.manufacturers;
create policy "Update own manufacturer details" on public.manufacturers
  for update to authenticated using (owner_id = (select auth.uid()))
  with check (owner_id = (select auth.uid()));

-- A product can be added only under a manufacturer owned by the same signed-in user.
drop policy if exists "Read approved products or own" on public.products;
create policy "Read approved products or own" on public.products
  for select to authenticated using (
    (
      moderation_status = 'approved'
      and availability <> 'unavailable'
      and exists (
        select 1 from public.manufacturers m
        where m.id = manufacturer_id
          and m.verification_status = 'approved'
          and m.status = 'active'
      )
    )
    or owner_id = (select auth.uid())
  );
drop policy if exists "Create own pending products" on public.products;
create policy "Create own pending products" on public.products
  for insert to authenticated with check (
    owner_id = (select auth.uid())
    and moderation_status = 'pending'
    and exists (
      select 1 from public.manufacturers m
      where m.id = manufacturer_id and m.owner_id = (select auth.uid())
    )
  );
revoke update on public.products from authenticated;
grant update (product_name, description, price_inr, availability, updated_at)
  on public.products to authenticated;
drop policy if exists "Update own product details" on public.products;
create policy "Update own product details" on public.products
  for update to authenticated using (owner_id = (select auth.uid()))
  with check (owner_id = (select auth.uid()));

-- No anonymous access is granted. Approval/rejection must be performed by a
-- trusted server/admin workflow, never by ordinary client-side user updates.
-- Before launch add moderation tooling, rate limits, audit logs, reporting,
-- account deletion, retention rules, and test policies with separate accounts.
