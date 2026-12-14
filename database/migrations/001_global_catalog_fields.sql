-- NOVA ONE migration 001: make catalogue geography and currency configurable.
-- REVIEW BEFORE APPLYING. This file is NOT deployed to any database.
-- Run only in a disposable Supabase test project after reviewing backups and RLS.

begin;

-- Keep legacy price_inr temporarily for backward compatibility; do not drop it here.
alter table public.products
  add column if not exists price_amount numeric(12,2),
  add column if not exists currency_code text,
  add column if not exists country_code text,
  add column if not exists region_code text;

alter table public.manufacturers
  add column if not exists country_code text,
  add column if not exists region_code text;

-- Preserve existing INR prices as explicit INR amounts.
update public.products
set price_amount = price_inr, currency_code = 'INR'
where price_amount is null and price_inr is not null;

-- Add format checks without assuming a country or currency for new records.
do $$
begin
  if not exists (select 1 from pg_constraint where conname = 'products_currency_code_format') then
    alter table public.products add constraint products_currency_code_format
      check (currency_code is null or currency_code ~ '^[A-Z]{3}$');
  end if;
  if not exists (select 1 from pg_constraint where conname = 'products_country_code_format') then
    alter table public.products add constraint products_country_code_format
      check (country_code is null or country_code ~ '^[A-Z]{2}$');
  end if;
  if not exists (select 1 from pg_constraint where conname = 'products_region_code_length') then
    alter table public.products add constraint products_region_code_length
      check (region_code is null or char_length(region_code) between 1 and 32);
  end if;
  if not exists (select 1 from pg_constraint where conname = 'manufacturers_country_code_format') then
    alter table public.manufacturers add constraint manufacturers_country_code_format
      check (country_code is null or country_code ~ '^[A-Z]{2}$');
  end if;
  if not exists (select 1 from pg_constraint where conname = 'manufacturers_region_code_length') then
    alter table public.manufacturers add constraint manufacturers_region_code_length
      check (region_code is null or char_length(region_code) between 1 and 32);
  end if;
end $$;

create index if not exists products_country_region_idx
  on public.products (country_code, region_code, moderation_status, availability);
create index if not exists manufacturers_country_region_idx
  on public.manufacturers (country_code, region_code, verification_status, status);

commit;

-- Follow-up required before using price_amount in production:
-- 1. Update server-side create/update validation to require a valid currency for non-null price_amount.
-- 2. Update the UI to display currency_code and never compare unlike currencies without conversion.
-- 3. Update RLS tests and API tests for the new fields.
-- 4. Backfill country/region only from user- or business-confirmed data; never infer exact location.
-- 5. After all clients migrate, plan a separately reviewed migration to retire legacy price_inr.