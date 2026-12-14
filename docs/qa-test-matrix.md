# NOVA ONE — repeatable prototype and staging QA matrix

**Status:** Test cases prepared; execution is pending. No case below is marked passed.
**Scope:** Static prototype checks and a future isolated Supabase staging environment.
**Safety:** Do not enter real customer data, credentials, OTPs, bank details, Aadhaar numbers, or production records. Do not test production systems.

## Result recording

For each case record: date/time, tester, commit SHA, browser/device and viewport, environment (prototype or staging), steps performed, expected result, actual result, PASS/FAIL/BLOCKED, and a redacted screenshot or log. Never attach secrets or personal data.

## A. Prototype navigation and mobile checks

| ID | Preconditions | Steps | Expected result | Status |
|---|---|---|---|---|
| UI-01 | Open `index.html` in a browser | Follow each visible primary navigation link | Each link opens the intended NOVA ONE page; no dead internal links | NOT RUN |
| UI-02 | Browser viewport 320–375 px wide | Open home, app, connect, manufacturers and products pages; scroll horizontally and vertically | No unintended horizontal overflow; text and controls remain readable | NOT RUN |
| UI-03 | Desktop viewport 1280 px wide | Repeat UI-02 | Content remains aligned and usable; no overlapping sections | NOT RUN |
| UI-04 | Keyboard available | Use Tab, Shift+Tab, Enter and Space through navigation and form controls | Focus is visible; controls are keyboard reachable and operable | NOT RUN |
| UI-05 | Connect demo page | Submit empty fields and overlong text | Clear validation appears; no false success message or network submission | NOT RUN |
| UI-06 | Connect demo page | Enter harmless sample text, then text containing a fake OTP/password/UPI/Aadhaar term and a 10-digit dummy sequence | Privacy warning appears for sensitive-looking content; no real data is required | NOT RUN |
| UI-07 | Manufacturer and product pages | Inspect all cards, labels and prices | Sample/demo content is clearly labelled; no fabricated live stock, provider integration, or guaranteed price | NOT RUN |
| UI-08 | Browser developer tools | Submit each demo form and inspect Network panel | Local-only demo forms do not transmit user-entered form content | NOT RUN |
| UI-09 | PWA-capable browser | Install/open the app, then reload once online and once offline | Manifest and service worker load; offline fallback is understandable; no broken cached assets | NOT RUN |
| UI-10 | Any prototype page | Inspect images, buttons, links and empty states | No misleading live/booking/payment claims; empty states explain what is not yet available | NOT RUN |

## B. Staging-only authorization and row-level security checks

**Preconditions:** A disposable Supabase staging project, schema applied after review, two ordinary accounts A and B, and a separate trusted moderator workflow. Use synthetic records only. Run as the actual client roles, not only as a privileged SQL editor.

| ID | Preconditions | Steps | Expected result | Status |
|---|---|---|---|---|
| SEC-01 | Accounts A and B exist | As A, read A's profile, then attempt to read B's profile | A's profile is readable; B's profile is not returned | NOT RUN |
| SEC-02 | Account A signed in | Create an open pending P2P request with A as owner | Insert succeeds only when owner is A and status/moderation values are permitted | NOT RUN |
| SEC-03 | A and B each have a pending request | As A, query B's pending request by ID | B's pending request is not returned | NOT RUN |
| SEC-04 | A owns a P2P request | Attempt to change owner_id or moderation_status as A | Database denies the protected column update | NOT RUN |
| SEC-05 | A owns a manufacturer | Attempt to set verification_status to approved as A | Database denies the protected column update | NOT RUN |
| SEC-06 | A owns an approved test manufacturer | As B, attempt to add a product referencing A's manufacturer | Insert is denied | NOT RUN |
| SEC-07 | A owns a product | Attempt to change owner_id or moderation_status as A | Database denies the protected column update | NOT RUN |
| SEC-08 | Moderator workflow configured | Approve manufacturer and product using trusted server/admin process | Ordinary users cannot approve their own records; approved active records become visible to authenticated directory readers | NOT RUN |
| SEC-09 | Approved manufacturer and product exist | Set manufacturer inactive through moderator workflow; query product as B | Product is no longer visible in directory | NOT RUN |
| SEC-10 | Staging project only | Query protected tables without signing in | No protected rows are exposed to anonymous clients | NOT RUN |
| SEC-11 | Staging app configured | Inspect built frontend files and network requests | No service-role key, database admin credential, or secret is present in browser assets or requests | NOT RUN |
| SEC-12 | Staging admin workflow configured | Perform a moderation action and inspect audit trail | Actor, target, action, timestamp and reason are recorded; if no audit log exists, mark BLOCKED | NOT RUN |

## C. Release blockers

Do not launch public posting, direct messaging, payments, or provider booking until all relevant items are evidenced:

- [ ] Mobile navigation and form checks completed on real Android devices and a desktop browser.
- [ ] No critical or high-severity accessibility, navigation, or privacy defect remains.
- [ ] Staging RLS tests pass for two ordinary accounts and a moderator.
- [ ] Moderation cannot be bypassed by ordinary users.
- [ ] Server-side validation, abuse reporting/blocking, rate limits and audit logging are implemented.
- [ ] Account deletion, data retention, backup and incident response procedures are documented.
- [ ] Provider integrations use authorised APIs/affiliate/partner routes only, with accurate availability and fee disclosures.
- [ ] Privacy notice, consent wording and support contact are reviewed before collecting personal data.
- [ ] No test is reported as passed without environment details and evidence.

## Known limitations

- The current prototype's sensitive-data detector is a client-side warning only. It can miss data or produce false positives and is not a security boundary.
- The repository contains a starter SQL schema and security test plan; no connected Supabase staging project or applied schema has been confirmed.
- The PWA audit is automated static validation, not proof of successful installation or offline behavior on a real device.
- Third-party services are not considered integrated until written authorization and working, tested API credentials exist.
