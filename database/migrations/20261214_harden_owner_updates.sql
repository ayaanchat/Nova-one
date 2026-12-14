-- NOVA ONE security hardening proposal.
-- Apply ONLY to a disposable Supabase staging project after owner review.
-- This migration is not applied by this repository change.
--
-- 1) Operators retain control of manufacturer.status. Ordinary owners cannot
--    reactivate a listing that an operator has disabled.
-- 2) Clients cannot forge updated_at on P2P, manufacturer, or product rows.
--    A trigger supplies the timestamp on insert and update.
--
-- Note: removing owner UPDATE access to manufacturers.status also means the
-- owner cannot pause their own listing through this column. If that feature is
-- required, add a separate owner_paused field and keep operator status distinct.

revoke update (status, updated_at)
  on table public.manufacturers
  from authenticated;

revoke update (updated_at)
  on table public.p2p_requests
  from authenticated;

revoke update (updated_at)
  on table public.products
  from authenticated;

-- SECURITY INVOKER is intentional: the trigger only stamps the row being
-- written and does not grant callers any additional table privileges.
create or replace function public.set_updated_at()
returns trigger
language plpgsql
security invoker
set search_path = pg_catalog
as $$
begin
  new.updated_at := pg_catalog.now();
  return new;
end;
$$;

drop trigger if exists p2p_requests_set_updated_at on public.p2p_requests;
create trigger p2p_requests_set_updated_at
before insert or update on public.p2p_requests
for each row execute function public.set_updated_at();

drop trigger if exists manufacturers_set_updated_at on public.manufacturers;
create trigger manufacturers_set_updated_at
before insert or update on public.manufacturers
for each row execute function public.set_updated_at();

drop trigger if exists products_set_updated_at on public.products;
create trigger products_set_updated_at
before insert or update on public.products
for each row execute function public.set_updated_at();

-- STAGING VERIFICATION REQUIRED (run as authenticated client accounts):
-- A. Operator disables an approved manufacturer; its owner attempts
--    UPDATE status='active'. Expect a permission error / no successful update.
-- B. Owner updates allowed business fields; updated_at is set by the database.
-- C. Attempt to supply a forged updated_at on INSERT and UPDATE for all three
--    tables; the stored timestamp must be database-generated.
-- D. Confirm approved directory visibility remains blocked for inactive
--    manufacturers and their products.
-- E. Inspect effective table/column grants; verify no inherited table-level
--    UPDATE grant reintroduces access to the revoked columns.
--
-- This migration does not implement a trusted moderator role, moderation
-- audit log, owner pause feature, signup profile lifecycle, or runtime tests.
