# NOVA ONE — Phase 1 MVP build plan

**Status:** implementation plan; no live backend or public pilot is implied.
**Product principle:** public benefit first, low operating cost, fair manufacturer access, and authorised third-party partnerships only.

## Phase 1 decision

Build and validate one narrow workflow before attempting a super-app:

1. A manufacturer can prepare a business and product listing.
2. NOVA ONE reviews and approves it before publication.
3. A customer can discover approved products and send an enquiry only after seeing what information will be shared.
4. The manufacturer responds through an explicitly disclosed contact route.

The first release does not process payments, promise delivery, or take commission on direct manufacturer enquiries. Basic listings should remain free during the pilot. Any later referral revenue must be authorised, clearly disclosed, and secondary to user value.

## Why this comes first

- It gives manufacturers a low-cost way to reach customers directly.
- It creates a useful customer experience without needing a fleet, warehouse, payment wallet, or large staff.
- It is easier to review and support than open person-to-person matching.
- It avoids pretending that ride-hailing, food, shopping, or payment providers are already connected.

## Release boundaries

### Include in the first MVP
- Mobile-first public catalogue of approved manufacturers and products.
- Manufacturer-owned draft listings.
- Manual approval before a listing becomes public.
- Product name, description, general service area, price with currency, availability, and permitted images.
- Customer enquiry with explicit consent and minimum necessary data.
- Report, hide, correction, and account/data deletion procedures.
- Clear source labels and last-updated dates where applicable.
- Hindi and English interface copy, with room for additional locales.

### Keep out until separately validated
- Payments, wallet, escrow, delivery, refunds, and fulfilment guarantees.
- Public phone-number or precise-address exposure.
- Open P2P matching or direct messaging.
- Scraping or unofficial automation of third-party apps.
- Unapproved API integrations, affiliate links, or sponsored ranking.
- Claims of identity, product, certification, or quality verification without evidence.

## Build sequence and acceptance criteria

### Step 1 — prototype review
- Test the home, manufacturer, product, P2P, and request screens on a small phone and desktop.
- Confirm every button is either functional or clearly labelled as a demo.
- Check keyboard access, readable contrast, form labels, and error messages.
- Keep demo data local and never present it as a submitted application.

**Done when:** the demo can be navigated on mobile without broken links or misleading success messages.

### Step 2 — backend staging setup
- Create a staging backend under the owner's account.
- Keep privileged keys in the backend secret store, never in HTML, JavaScript, or Git.
- Apply the reviewed database schema only to staging first.
- Enable authentication, owner-scoped access, and server-side validation.

**Done when:** the owner can sign in, create a private draft, and cannot access another test user's private draft.

### Step 3 — moderation and privacy
- Add a protected review queue and audit trail.
- Add report and takedown handling, rate limits, retention rules, and account/data deletion.
- Ensure only an authorised moderator can approve or reject listings.
- Publish a plain-language privacy notice and complaint contact before public submissions.

**Done when:** approval actions are restricted and auditable, reports can be handled, and deletion is testable.

### Step 4 — two-account security tests
Use separate test accounts A and B. Verify that each can see its own pending records but not the other's; neither can change ownership or moderation fields; public users see only approved products under approved, active manufacturers.

**Done when:** every case in docs/security-test-plan.md has a recorded pass/fail result, and all required cases pass.

### Step 5 — small opt-in pilot
- Invite a small number of manually reviewed manufacturers.
- Start with one category and one clearly defined service area chosen by the owner.
- Keep basic listings free and direct enquiries commission-free.
- Collect only feedback needed to improve discovery and enquiries.
- Pause the pilot if moderation, privacy, or support cannot be handled reliably.

**Done when:** real users can discover accurate listings and contact a consenting manufacturer without NOVA ONE taking payment or promising fulfilment.

## Measures that matter

Prioritise customer and manufacturer outcomes over platform revenue:
- Number of approved, current listings.
- Share of enquiries successfully received by the intended manufacturer.
- Customer-reported usefulness and affordability.
- Manufacturer-reported quality of leads.
- Time to review a listing or resolve a report.
- Stale, misleading, or unsafe listing rate.

Do not optimise for raw registrations, clicks, or commission in the first pilot.

## Owner decisions needed before launch

These decisions must remain with the repository owner:
- First pilot geography and category.
- Backend provider and account.
- Public contact and complaint channel.
- Final privacy notice and retention period.
- Whether to invite each manufacturer and publish each listing.
- Approval of any third-party commercial agreement or public launch.

## Current truth

This plan does not mean the backend, authentication, moderation, or provider integrations are live. The current website and forms remain a front-end prototype. Do not collect real customer or manufacturer data until the staging security tests and launch gates are complete.
