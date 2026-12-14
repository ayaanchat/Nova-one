# NOVA ONE — core platform workflows

## Purpose

Define a small, reusable core that can support different countries and service categories without pretending that external services are already integrated. NOVA ONE begins as a discovery and enquiry layer; it does not take custody of customer money or guarantee fulfilment.

## User roles

- Visitor: browses public, approved information without creating an account where permitted.
- Customer: saves preferences, submits an enquiry, manages their own requests, and reports unsafe or misleading content.
- Manufacturer or service provider: manages its own business profile and listings, responds to enquiries, and requests corrections.
- Moderator: reviews reports and pending listings through a protected admin interface; cannot be a normal public client role.
- Platform owner: controls repository, domain, provider agreements, access policy, and release approval.

One person may hold more than one business role, but permissions must be granted separately and checked server-side.

## Core journeys

### 1. Discover
1. Visitor chooses a category and optionally a broad service area.
2. Search returns only published and approved records.
3. Every result shows its source, last-updated time where available, and whether it is a direct listing or an external provider link.
4. If no verified result exists, show that honestly rather than inventing availability.

### 2. Manufacturer or provider listing
1. Applicant submits minimum business details and agrees to the listing terms.
2. Server validates input and creates a pending application.
3. A moderator checks public business information, claims, contact consent, and image rights.
4. Approval publishes only the reviewed public fields; private evidence stays restricted and is deleted according to a defined retention schedule.
5. Owner can request edits or deactivate their own listing; sensitive changes may require re-review.

### 3. Customer enquiry
1. Customer selects a listing and chooses an enquiry action.
2. NOVA ONE explains what information will be shared and with whom.
3. Customer confirms consent; the platform sends the minimum enquiry data through a protected server process or approved contact route.
4. The provider responds through its own disclosed channel or a future secure in-platform inbox.
5. Customer can report spam, impersonation, or misleading information.

### 4. Person-to-person need or offer
1. Signed-in user creates a short need/offer post.
2. Server validates length, category, rate limits, and prohibited personal information.
3. Post remains pending until approved by the moderation workflow.
4. Other users can express interest without seeing private contact details by default.
5. Both parties choose whether to share a contact route; block/report controls remain available.

### 5. External provider hand-off
1. NOVA ONE identifies an approved integration method for that provider and region.
2. If no authorised API or partner route exists, show a clearly labelled external link rather than scraping or implying a live integration.
3. Provider availability, price, taxes, cancellation rules, and fulfilment remain attributed to the provider.
4. Any referral fee or sponsored placement is disclosed before the user leaves NOVA ONE.

## Minimum server-side capabilities before real users

- Authentication and account recovery using a supported identity provider.
- Server-side validation, rate limits, abuse controls, and secure file handling.
- Owner-scoped access to drafts and enquiries; public reads limited to approved records.
- Protected moderation queue, audit trail, report/block workflow, and incident escalation.
- Consent records for sharing customer enquiry details.
- Data export/deletion, retention limits, backups, and recovery procedure.
- Monitoring that avoids logging passwords, access tokens, OTPs, or unnecessary personal data.

## Suggested API boundaries (design only)

These are conceptual routes, not deployed endpoints:

- `GET /catalog`: approved public listings with category and optional broad-area filters.
- `POST /applications`: create a pending provider application for the authenticated owner.
- `POST /listings`: create a pending listing owned by the authenticated provider.
- `PATCH /my/listings/{id}`: update permitted owner-editable fields only.
- `POST /enquiries`: create an enquiry after explicit sharing consent.
- `POST /reports`: report a listing, post, or user with a reason.
- `POST /moderation/{id}/decision`: protected moderator-only approval, rejection, or hide action with audit record.

Do not expose moderator routes or privileged database keys in browser JavaScript. Enforce authorization on the server for every route.

## MVP sequence

1. Keep the current static prototype as a demo and label every nonfunctional action accurately.
2. Agree the first real journey: approved manufacturer catalogue and customer enquiry, without payments.
3. Implement authentication, owner-scoped data, moderation, reports, privacy/deletion, and audit logging in a test backend.
4. Run two-account and abuse-case tests before connecting any public form.
5. Invite a small, opt-in test cohort only after the go-live gates pass.
6. Add P2P messaging and external provider integrations only after their separate safety and partner requirements are met.

## Non-goals for the first MVP

- No universal super-app promise or claim that every provider is connected.
- No payment wallet, escrow, delivery fleet, or customer-money custody.
- No public display of personal phone numbers, exact home addresses, identity documents, or live locations.
- No scraping, credential sharing, unofficial automation, or bypassing provider terms.
- No automatic verification badge based only on an applicant's self-declaration.

## Current status

This is a workflow and API-boundary specification only. The current repository is still a front-end prototype with local-only forms. No routes, authentication, inbox, moderation console, external integrations, or payment features described here are live.