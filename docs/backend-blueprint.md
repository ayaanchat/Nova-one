# NOVA ONE — Backend foundation blueprint

## Goal
Prepare a security-first backend design for two early use cases: P2P help requests/offers and a manufacturer-to-customer product directory.

## Suggested backend
Supabase is a candidate because it combines managed PostgreSQL, authentication, and row-level security. This is a design choice only. No Supabase project or credentials are connected.

## Repository files
- `database/schema.sql`: PostgreSQL starter schema and row-level security policies.
- `connect.html`: local-only P2P interaction prototype.
- `manufacturers.html`: local-only manufacturer listing preview.
- `docs/business-model.md`: proposed public-first business rules.

## Data model
- `profiles`: private profile basics linked to the authentication user ID.
- `p2p_requests`: need/offer, category, short description, optional general area, status, and moderation status.
- `manufacturers`: business name, short description, general area, owner, and manual verification status.
- `products`: manufacturer link, product name, description, optional INR price, availability, owner, and moderation status.
- No phone number, precise address, payment details, bank details, or private contact details are stored in this draft.

## Access and visibility rules
- Anonymous/public access is not granted in this starter.
- Signed-in users can see approved/open P2P posts and their own posts.
- Manufacturer directory entries appear only after approval and while active; owners can see their own entries.
- Products appear only after product approval and approval/activation of their parent manufacturer; owners can see their own products.
- Users can create only their own pending P2P requests, manufacturer records, and products.
- Ordinary users cannot edit ownership or moderation/verification status through the granted update columns.
- Product creation checks that the signed-in user owns the parent manufacturer record.

## Important moderation boundary
This SQL does not create an admin panel or a trusted approval process. Do not expose moderation credentials in a browser app. Approval/rejection must be implemented through a protected server-side/admin workflow with audit logging.

## Before connecting a real app
1. Create a Supabase project and keep all secret/service-role keys private. Never commit keys or passwords.
2. Apply the SQL in a disposable test project first.
3. Test visibility and update restrictions with at least two separate user accounts, including attempts to change owner IDs and approval states.
4. Add server-side input validation, rate limiting, moderation queue, report/block tools, account deletion, and data-retention rules.
5. Add authentication using the provider's supported client library; never implement password storage yourself.
6. Connect the frontend only after the database and policies pass tests.
7. Add logging that avoids storing passwords, tokens, or unnecessary personal data.

## Current limitations
This is a starter SQL and design document only. It has not been run against Supabase, security-audited, or deployed. The P2P and manufacturer pages remain local-only previews. There is no real sign-in, cross-user matching, product catalogue, messaging, notifications, payment, or provider integration active.
## Global catalogue migration draft

`database/migrations/001_global_catalog_fields.sql` is an additive, un-deployed draft that introduces optional country/region fields and amount/currency fields while preserving the legacy `price_inr` column for compatibility. It intentionally does not assume a user's country. Review and test it in a disposable database before any application; server validation, UI currency display, RLS tests, and a later legacy-column retirement plan are still required.
