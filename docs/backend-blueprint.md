# NOVA ONE — Backend foundation blueprint

## Goal of this milestone
Prepare a small, low-cost backend foundation for the first real NOVA ONE use case: authenticated people creating and managing P2P help requests/offers.

## Suggested first backend
Use **Supabase** as a candidate backend because it combines managed PostgreSQL, authentication, and row-level security. This is a design choice, not a connected or deployed service. The repository currently has no Supabase project credentials.

## Files
- `database/schema.sql`: starter PostgreSQL schema and row-level security policies.
- `connect.html`: local-only P2P interaction prototype; it does not call a backend.

## Data model
- `profiles`: private profile basics linked to the authentication user ID.
- `p2p_requests`: need/offer, category, short description, optional general area, status, and moderation status.
- No phone number, precise address, payment details, or direct contact details are stored in this first version.

## Access rules in the starter SQL
- Anonymous/public access is not granted.
- Signed-in users can see approved/open posts and their own posts.
- Users can create only their own pending posts.
- Users cannot update ownership or moderation status through the normal authenticated table grant.
- Profiles are private to their owner.

## Before connecting a real app
1. Create a Supabase project and keep its keys private. Never commit service-role keys or passwords.
2. Apply `database/schema.sql` in a test project first and verify policies using two separate test accounts.
3. Add server-side input validation, rate limiting, moderation queue, report/block tools, account deletion, and data-retention rules.
4. Add authentication using the provider's supported client library; never implement password storage yourself.
5. Connect the frontend only after the database and policies pass tests.
6. Add logging that avoids storing passwords, tokens, or unnecessary personal data.

## Current limitations
This is a starter blueprint and SQL draft only. It has not been run against a Supabase project, security-audited, or deployed. The current P2P page remains local-only. No real sign-in, cross-user matching, messaging, notifications, payments, or provider integration is active.
