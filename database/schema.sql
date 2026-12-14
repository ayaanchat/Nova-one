-- NOVA ONE starter schema for Supabase (PostgreSQL).
-- This file defines the database structure and access policies only.
-- It does NOT create a Supabase project or deploy anything.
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

alter table public.profiles enable row level security;
alter table public.p2p_requests enable row level security;

-- Profiles are private to their owner in this first milestone.
drop policy if exists "Users read own profile" on public.profiles;
create policy "Users read own profile"
  on public.profiles for select to authenticated
  using (id = (select auth.uid()));

drop policy if exists "Users insert own profile" on public.profiles;
create policy "Users insert own profile"
  on public.profiles for insert to authenticated
  with check (id = (select auth.uid()));

drop policy if exists "Users update own profile" on public.profiles;
create policy "Users update own profile"
  on public.profiles for update to authenticated
  using (id = (select auth.uid()))
  with check (id = (select auth.uid()));

-- Authenticated users can browse only approved, open posts.
-- Owners can also see their own pending/hidden posts.
drop policy if exists "Browse approved open requests or own requests" on public.p2p_requests;
create policy "Browse approved open requests or own requests"
  on public.p2p_requests for select to authenticated
  using (
    (moderation_status = 'approved' and status = 'open')
    or owner_id = (select auth.uid())
  );

drop policy if exists "Users create own pending requests" on public.p2p_requests;
create policy "Users create own pending requests"
  on public.p2p_requests for insert to authenticated
  with check (
    owner_id = (select auth.uid())
    and moderation_status = 'pending'
    and status = 'open'
  );

-- Users may edit only the content/status columns, never owner_id or moderation_status.
revoke update on public.p2p_requests from authenticated;
grant update (post_type, category, description, general_area, status, updated_at)
  on public.p2p_requests to authenticated;

drop policy if exists "Users update own requests" on public.p2p_requests;
create policy "Users update own requests"
  on public.p2p_requests for update to authenticated
  using (owner_id = (select auth.uid()))
  with check (owner_id = (select auth.uid()));

-- No public/anonymous access is granted. Add server-side moderation,
-- rate limits, reporting/blocking, and retention rules before public launch.
