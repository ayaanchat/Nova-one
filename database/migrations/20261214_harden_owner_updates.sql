-- NOVA ONE security hardening proposal.
-- Apply ONLY to a disposable Supabase staging project after owner review.
-- This migration is not applied by this repository change.
--
-- Revoke table-level UPDATE first. A column-level REVOKE alone cannot
-- cancel an existing table-level UPDATE grant.

revoke update on table public.manufacturers from authenticated;
revoke update on table public.p2p_requests from authenticated;
revoke update on table public.products from authenticated;

-- Explicit allow-list. Timestamp and moderation fields are not client-writable.
grant update (business_name, description, general_area)
  on table public.manufacturers to authenticated;
grant update (post_type, category, description, general_area, status)
  on table public.p2p_requests to authenticated;
grant update (product_name, description, price_inr, availability)
  on table public.products to authenticated;

-- SECURITY INVOKER: this trigger only stamps the row being written.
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

-- STAGING VERIFICATION REQUIRED (two authenticated client accounts):
-- A. Confirm no table-wide UPDATE grant remains; only the allow-listed columns
--    are writable by authenticated users.
-- B. Owner attempts to set manufacturer status='active' or
--    verification_status='approved'. Expect permission denied.
-- C. Owner edits allowed fields; database, not client, sets updated_at.
-- D. Attempt to forge updated_at on INSERT and UPDATE for all three tables.
--    Expect permission denied or a database-generated timestamp.
-- E. Confirm owner A cannot modify owner B rows (RLS), and product creation
--    still requires ownership of the parent manufacturer.
-- F. Confirm inactive/unapproved manufacturers and products stay hidden.
--
-- Trade-off: owners cannot pause/reactivate manufacturers using status.
-- If self-pause is required, add owner_paused and enforce visibility using both
-- owner_paused=false and operator status='active'.
-- This does not implement moderator roles, audit logs, rate limits, reporting,
-- account deletion, or runtime tests.