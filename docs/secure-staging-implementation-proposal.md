# NOVA ONE — secure staging implementation proposal

**Status:** planning document only. No provider account, backend, credentials, database, or deployment has been created.

## 1. Purpose and non-negotiable boundaries

Build a private, disposable staging environment for the Phase 1 MVP: an approved manufacturer/product directory and a consent-based enquiry flow.

The first pilot should remain small and manually moderated. Keep customer browsing free, basic manufacturer listings free during the pilot, and direct manufacturer enquiries at 0% NOVA ONE commission. Any later referral fee must be authorised by the provider and clearly disclosed.

Do not add payments, wallets, delivery promises, open P2P matching, live location, identity-document uploads, or unofficial integrations in this stage. Do not use real customer or manufacturer data. Use synthetic test records only.

## 2. Recommended technical shape

The existing repository already contains a PostgreSQL/Supabase starter schema and RLS draft. Supabase is therefore the lowest-friction candidate to evaluate first, not a final vendor decision. Its current free-tier limits, regional availability, backup/restore options, and terms must be checked on the provider's official pricing and documentation pages immediately before the owner creates anything. A free tier is not a guarantee of zero cost or production suitability.

Proposed flow:

1. Mobile web frontend — public catalogue pages and authenticated owner dashboard.
2. Supabase Auth — sign-in; do not write or store passwords ourselves.
3. PostgreSQL with RLS — owner-scoped records and approved-only catalogue visibility.
4. Trusted server-side moderation — approve/reject manufacturer and product records; never expose a service-role key in browser code.
5. Consent-based enquiry — the user explicitly chooses to send an enquiry to a manufacturer. The recipient sees only the details the user agreed to share.
6. Operator review — manual moderation and takedown during the limited pilot.

No third-party ride, food, or shopping platform is connected by this proposal. Later integrations must use documented, authorised APIs, affiliate programmes, or partner routes; otherwise show a clearly labelled external hand-off link.

## 3. Staging setup sequence (owner-controlled)

Do these steps only after the repository owner has reviewed and approved the provider choice:

1. Confirm the owner-controlled email and account recovery method. Enable multi-factor authentication.
2. Create a separate project named for staging, not production. Choose a region only after checking data-location needs and provider availability.
3. Do not import any real users, business records, phone numbers, addresses, identity documents, or payment information.
4. Apply the schema to a disposable staging database after reviewing the SQL and migration order. Keep a copy of the starting schema and record the commit SHA.
5. Create two ordinary test users (A and B) and one separate trusted moderator identity. Use synthetic names and records.
6. Configure only the minimum client environment variables. Keep all secrets outside Git and outside the browser bundle.
7. Run the full two-account test matrix in `docs/security-test-plan.md`, plus the consent and moderation tests below.
8. Fix failures and repeat the complete test suite. Record evidence without passwords, tokens, or personal information.
9. Keep staging private. Do not announce registration, invite public users, or deploy a production service as part of this proposal.

## 4. Environment variable inventory

Use placeholders only; never commit real values.

| Variable | Where it may exist | Purpose |
|---|---|---|
| `PUBLIC_SUPABASE_URL` (or framework-specific public URL) | Browser build config | Project endpoint; not a secret |
| `PUBLIC_SUPABASE_ANON_KEY` (or framework-specific public anon key) | Browser build config | Public client key; must be protected by correct RLS |
| `SUPABASE_SERVICE_ROLE_KEY` | Trusted server environment only | Privileged server tasks; never expose to browser, logs, screenshots, or Git |
| `APP_ENV` | Server/build environment | Distinguish local, staging, and production |
| `APP_BASE_URL` | Server environment | Approved application origin for redirects |

Use the exact variable naming convention required by the selected framework. A public/anon key is not a substitute for RLS. If no trusted server runtime is selected, do not implement privileged moderation actions yet.

## 5. Required backend work before any real data

The current SQL draft has profiles, P2P requests, manufacturers, products, and basic RLS. It does **not** yet implement a complete enquiry workflow, moderator audit log, rate limiting, reporting/blocking, account deletion, retention automation, or an admin console.

Add and review these pieces before any public pilot:

- **Enquiries:** a dedicated table with sender, manufacturer/product reference, message, consent timestamp, consent text/version, status, and minimal metadata. Users can create only their own enquiry. A manufacturer can read only enquiries addressed to its own approved listing. Do not expose a sender's private profile by default.
- **Consent:** before sending, show exactly what information will be shared and with whom. Require an affirmative action; store the consent version and timestamp. Provide a way to withdraw or request deletion where legally applicable.
- **Moderation:** trusted server-only actions for approve, reject, hide, and restore. Record actor, target, action, reason, and timestamp in a restricted audit table. Never accept moderation state from an ordinary browser request.
- **Validation and abuse controls:** server-side schema validation, length limits, rate limits, spam controls, report/takedown flow, and safe error messages.
- **Privacy:** publish a plain-language privacy notice, complaint contact, data retention period, deletion process, and clear listing disclaimer before launch.
- **Ownership:** preserve the repository and provider accounts under the owner's control; use least-privilege collaborators only when the owner explicitly authorises them.

## 6. Migration and rollback approach

1. Treat `database/schema.sql` as a draft baseline, not as a production migration.
2. Review every existing migration in order and check whether it is additive, reversible, and compatible with the baseline.
3. Apply changes only to a disposable staging project first. Record the exact Git commit and migration identifiers.
4. For each migration, document preconditions, expected schema changes, validation queries, and a rollback script or restore procedure.
5. Prefer additive changes first. Do not drop or rename columns until all app versions and data dependencies have been reviewed.
6. Take a provider-supported backup/snapshot before any destructive staging test. Prove that restore works before considering production.
7. If a migration fails, stop; do not continue with later migrations. Restore the staging snapshot or apply the reviewed rollback, then rerun from a clean state.
8. Never test rollback against production data as part of this phase.

## 7. Mandatory staging acceptance tests

Use account A and account B, plus a moderator. All records must be synthetic.

- A cannot read B's pending manufacturer, product, profile, or private enquiry.
- A cannot change owner IDs, verification status, moderation status, or another user's record.
- A can create a manufacturer listing only for A; it remains pending until moderator approval.
- A can add a product only under A's own manufacturer; product visibility requires both product approval and an approved, active manufacturer.
- B can see only approved and active catalogue records.
- An enquiry is not sent until the customer explicitly consents; the manufacturer receives only the approved fields.
- A manufacturer cannot read another manufacturer's enquiries.
- A normal user cannot approve, reject, or hide listings, including by direct API calls.
- Anonymous access returns no protected/private records.
- Rate limits, reporting, takedown, deletion, and audit logging work as designed.
- No secret is present in repository history, frontend assets, browser network responses, or logs.

A test is **not passed** until it is run in staging and evidence is recorded. Static code review alone is not proof of RLS or backend security.

## 8. Go/no-go decision

**Go to a small private pilot only when** the two-account RLS matrix passes, moderation is server-controlled and audited, enquiry consent is implemented, report/takedown and deletion workflows exist, privacy terms are published, and backup/restore has been tested.

**No-go** if any user can read another user's private/pending data, self-approve a listing, change ownership, or send an enquiry without informed consent.

## 9. Owner decisions still required

No decision is made on the owner's behalf. Before account creation or deployment, the owner must approve:

- The backend provider and its current pricing/region/terms.
- The initial pilot geography and one or two product categories.
- The owner-controlled account/recovery setup.
- The public complaints contact and privacy/retention wording.
- The moderator identity and verification evidence process.
- Any production deployment, external provider agreement, or spend.

## 10. Current reality

This proposal does not create a backend, authenticate users, transmit forms, verify manufacturers, or connect external service platforms. Existing prototype forms remain local-only. The next step is owner review of this proposal and the draft SQL; only then should a staging provider be selected and configured.
