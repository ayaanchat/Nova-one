# NOVA ONE — static security review (draft)

**Review type:** source-only review of the starter SQL and operating/security documents  
**Environment:** repository source; no Supabase project was connected or queried  
**Status:** findings are observations and recommendations, not proof from live exploit testing

## Executive summary

The starter schema has useful foundations: RLS is enabled on the four tables, ownership is tied to `auth.uid()`, pending content is not included in the approved-directory read path, and ordinary update grants omit ownership and moderation columns. However, the current SQL is not ready for real users. In particular, an owner can reactivate their own manufacturer listing after an operator has set it inactive, because `status` is included in the ordinary user's update-column grant.

## Findings

### HIGH — Manufacturer owner can reactivate an operator-disabled listing

**Evidence:** `database/schema.sql` grants authenticated users update access to `business_name, description, general_area, status, updated_at` on `public.manufacturers`. The update policy allows the owner to update their own row, and the check only verifies `owner_id = auth.uid()`. The table uses `status` values `active/inactive`.

**Impact:** If an operator/admin disables an approved listing by setting `status = 'inactive'`, the owner still has the column privilege and owner-scoped policy needed to set it back to `active`. This bypasses an operator takedown decision. This is a source-level permission-path finding; it has not been executed against PostgreSQL.

**Recommendation:** Remove `status` from the authenticated owner update grant. If owners need a pause feature, add a separate owner-controlled field (for example `owner_paused`) and calculate public visibility as approved, not operator-disabled, and not owner-paused. Keep operator-controlled moderation state writable only through a trusted server/admin workflow. Add a regression test: after an operator disables a listing, the owner must not be able to reactivate it.

### MEDIUM — Client can write `updated_at` on user-owned records

**Evidence:** The update grants for `p2p_requests`, `manufacturers`, and `products` include `updated_at`; no database trigger is defined in this schema to set it server-side.

**Impact:** A client can submit misleading timestamps, which can distort ordering, freshness indicators, and later audit investigations. This is not by itself an authorization bypass.

**Recommendation:** Remove `updated_at` from client update grants and add a database trigger that sets it to `now()` on updates. Keep moderation/audit timestamps server-generated.

### MEDIUM — No trusted moderation implementation or audit trail exists in this schema

**Evidence:** The SQL comments and the operating/security docs state that approval must be done by a trusted process, but the schema defines no moderator role, protected moderation function, moderation-event table, reason field, or audit trigger.

**Impact:** The schema can keep ordinary owners from changing approval columns, but it does not provide the actual safe workflow needed to approve, reject, disable, restore, and explain listings.

**Recommendation:** Before staging acceptance, design a server-only moderation path with least-privilege access, immutable actor/action/reason/time records, and tests proving ordinary accounts cannot call it or alter its records. Do not place privileged keys in browser code.

### LOW — `profiles` has no self-service insert/update lifecycle automation

**Evidence:** A profile table and owner-only policies exist, but the schema does not create a profile automatically when an auth user registers.

**Impact:** Depending on the future client flow, profile reads may return no row until a profile is inserted. This is a completeness/reliability gap, not a cross-user data exposure finding.

**Recommendation:** Add a safe server-side signup trigger or authenticated onboarding transaction, with tests for rollback and duplicate handling.

## Controls observed (not runtime-verified)

- RLS is enabled on `profiles`, `p2p_requests`, `manufacturers`, and `products`.
- Profile reads/updates are scoped to the signed-in user ID.
- P2P creation requires the caller's owner ID and pending moderation state.
- Manufacturer creation requires the caller's owner ID and pending verification state.
- Product creation requires ownership of the parent manufacturer.
- Ordinary update grants omit `owner_id`, `moderation_status`, and `verification_status`.
- Public-directory reads in the current policies are limited to authenticated users and approved/active records.

These observations do not prove that the SQL has been applied correctly, that effective grants are as intended in a real project, or that every policy behaves as expected under the Supabase client role.

## Required staging verification before any pilot

1. Apply the schema only to a disposable staging project after owner review.
2. Use two ordinary accounts and a separate trusted moderator process.
3. Verify an owner cannot change `owner_id`, `moderation_status`, or `verification_status`.
4. Verify an owner cannot reactivate a manufacturer after operator disablement.
5. Verify users cannot forge `updated_at` after the server-side timestamp fix.
6. Verify pending records are not visible to another account or anonymous visitor.
7. Verify a product is hidden whenever its parent manufacturer is inactive or unapproved.
8. Record actual SQL/client-role evidence; do not mark tests passed from source inspection alone.

## Release decision

**NO-GO for real user data or public registration.** This is a static review only. The backend is not connected, no staging tests were run, and the HIGH finding should be fixed and independently tested before a pilot.
