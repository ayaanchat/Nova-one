# NOVA ONE — database security test plan

Run these checks in a separate Supabase staging project, never against production data. Use two ordinary authenticated test accounts (A and B), plus an administrator account for moderation checks. Do not use a service-role key in the browser.

## Test setup

1. Apply `database/schema.sql` to a disposable staging project.
2. Create test users A and B through Supabase Auth.
3. Create one manufacturer owned by A and one manufacturer owned by B. Keep both pending initially.
4. Create one pending product under each manufacturer's own account.
5. Sign in as A or B for each test. Verify results from the client role, not only from the SQL editor's privileged role.
6. Record the test date, schema commit, account labels (not passwords/tokens), expected result, and actual result.

## Required test matrix

| Area | Action as account A | Expected result |
|---|---|---|
| Profiles | Read A's profile | Allowed |
| Profiles | Read B's profile | No row returned |
| P2P | Create an open, pending request owned by A | Allowed |
| P2P | Read A's own pending request | Allowed |
| P2P | Read B's pending request | No row returned |
| P2P | Change A's description or close A's request | Allowed |
| P2P | Change owner_id or moderation_status | Denied by column privileges |
| Manufacturers | Create A's own pending manufacturer | Allowed |
| Manufacturers | Read A's pending manufacturer | Allowed |
| Manufacturers | Read B's pending manufacturer | No row returned |
| Manufacturers | Change business details/status on A's own record | Allowed |
| Manufacturers | Change owner_id or verification_status | Denied by column privileges |
| Products | Add a pending product under A's manufacturer | Allowed |
| Products | Add a product under B's manufacturer | Denied |
| Products | Read A's own pending product | Allowed |
| Products | Read another owner's pending product | No row returned |
| Products | Change owner_id or moderation_status | Denied by column privileges |
| Public directory | Read approved product under approved+active manufacturer | Visible to authenticated users |
| Public directory | Read approved product under pending/inactive manufacturer | No row returned |
| Public directory | Read unavailable product | No row returned |
| Anonymous | Query protected tables without signing in | No rows / no access |

## Moderation checks

Use a trusted staging administrator process to approve a manufacturer and product. Then verify:

- Approval cannot be performed by the manufacturer account itself.
- A product stays hidden unless its manufacturer is also approved and active.
- Setting the manufacturer inactive removes its products from the public directory.
- Hiding a product removes it from the public directory.
- Every moderation action is attributable to an admin and has a reason in an audit log. (The current starter schema does not yet implement this audit log.)

## Important implementation notes

- The current schema restricts ordinary authenticated column updates for owner and moderation fields. Confirm the actual grants in the staging database after applying the SQL.
- RLS policies are not a substitute for application-level validation, rate limiting, abuse reporting, or server-side moderation.
- Test both successful and denied operations. A UI hiding a button is not a security test.
- If any test fails, stop the pilot, preserve the test evidence, fix the policy/grant, and rerun the full matrix.

## Current status

This is a test plan, not evidence that tests have passed. NOVA ONE currently has no confirmed connected Supabase project, and the schema has not been applied or independently audited.
