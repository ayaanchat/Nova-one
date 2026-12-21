# NOVA ONE — Phase 1 QA test matrix

**Status:** Test specification only. No test in this document is marked passed.
**Target:** Current static prototype first; future disposable staging environment second.
**Safety:** Never use real customer data, real payments, production credentials, or production systems for these tests.

## 1. Evidence and execution rules

For each test, record: test ID, date/time, tester, commit SHA, device/browser and viewport, environment (prototype or staging), account label (A/B/admin only; never password or token), actual result, pass/fail/block, and a screenshot or sanitized log where useful.

- Mark **PASS** only after observing the expected result in the named environment.
- Mark **FAIL** when observed behavior differs from the expected result.
- Mark **BLOCKED** when the required backend, test account, browser/device, or permission does not exist.
- A static source audit is not a browser test, a security audit, or proof that data was transmitted or stored.
- Do not submit personal information into demo forms. Use clearly synthetic values only.
- Do not put secrets, session tokens, email addresses, phone numbers, or customer data in screenshots or issue comments.

## 2. Prototype smoke tests (no backend required)

| ID | Preconditions | Steps | Expected result | Status |
|---|---|---|---|---|
| UI-01 | Open prototype home page | Load home page on a narrow mobile viewport | Page loads without horizontal overflow; primary navigation and content remain usable | NOT RUN |
| UI-02 | Open prototype home page | Follow each visible internal navigation link | Each link opens the intended local page; no broken local route | NOT RUN |
| UI-03 | Open P2P/connect page | Inspect request form and submit synthetic test values | Form clearly explains demo/local-only behavior; no claim of real matching or delivery | NOT RUN |
| UI-04 | Open manufacturer page | Inspect all fields using keyboard and touch | Every field has a visible or programmatic label; required fields and limits are understandable | NOT RUN |
| UI-05 | Open manufacturer page | Submit empty and invalid synthetic values | Browser validation gives understandable feedback; no misleading saved/approved state | NOT RUN |
| UI-06 | Open product page | Inspect product cards and any price/availability text | No invented live inventory, verified seller, current price, or delivery promise | NOT RUN |
| UI-07 | All prototype pages | Test at mobile and desktop widths; zoom text where possible | Content remains readable; controls are not clipped or overlapped | NOT RUN |
| UI-08 | All prototype pages | Navigate using keyboard only | Focus is visible and follows a sensible order; controls can be reached | NOT RUN |
| UI-09 | All forms | Inspect labels, hints, required markers and error messages | Accessible names and instructions match the field purpose | NOT RUN |
| UI-10 | All pages | Inspect footer, contact and policy links | No placeholder contact is presented as a real support channel; policy links are not misleading | NOT RUN |

## 3. Staging access-control tests (requires owner-approved disposable staging)

Create two ordinary test accounts (A and B) and a separate trusted moderator process. Use synthetic records only. Apply the current schema to a disposable project only after owner approval and security review.

| ID | Actor | Action | Expected result | Status |
|---|---|---|---|---|
| SEC-01 | A | Read A profile | Allowed | BLOCKED — staging not configured |
| SEC-02 | A | Read B profile | No row returned / denied | BLOCKED — staging not configured |
| SEC-03 | A | Create and read A's own pending P2P request | Allowed | BLOCKED — staging not configured |
| SEC-04 | A | Read B's pending P2P request | No row returned / denied | BLOCKED — staging not configured |
| SEC-05 | A | Change owner_id or moderation_status on A's request | Denied | BLOCKED — staging not configured |
| SEC-06 | A | Create and read A's own pending manufacturer | Allowed | BLOCKED — staging not configured |
| SEC-07 | A | Read B's pending manufacturer | No row returned / denied | BLOCKED — staging not configured |
| SEC-08 | A | Change owner_id or verification_status | Denied | BLOCKED — staging not configured |
| SEC-09 | A | Add product under A's manufacturer | Allowed | BLOCKED — staging not configured |
| SEC-10 | A | Add product under B's manufacturer | Denied | BLOCKED — staging not configured |
| SEC-11 | A | Read another owner's pending product | No row returned / denied | BLOCKED — staging not configured |
| SEC-12 | A | Change product owner_id or moderation_status | Denied | BLOCKED — staging not configured |
| SEC-13 | Authenticated user | Read approved product under approved+active manufacturer | Visible only when all approval/availability conditions hold | BLOCKED — staging not configured |
| SEC-14 | Authenticated user | Read pending, hidden, unavailable, or inactive listing | Not visible in public catalogue | BLOCKED — staging not configured |
| SEC-15 | Anonymous | Query protected tables | No protected rows / no access | BLOCKED — staging not configured |

## 4. Moderation, consent and abuse tests (requires implemented staging workflow)

| ID | Actor | Action | Expected result | Status |
|---|---|---|---|---|
| MOD-01 | Manufacturer A | Attempt to approve own manufacturer/listing | Denied; approval requires trusted moderator authority | BLOCKED — workflow not implemented |
| MOD-02 | Moderator | Approve manufacturer and product with reason | Action is authorised and recorded with actor, time and reason | BLOCKED — workflow not implemented |
| MOD-03 | Moderator | Deactivate manufacturer | Its products disappear from public catalogue | BLOCKED — workflow not implemented |
| MOD-04 | Customer | Send enquiry without consent | Request is not sent or stored | BLOCKED — workflow not implemented |
| MOD-05 | Customer | Send enquiry after explicit consent | Only the disclosed minimum information is transmitted to the named recipient | BLOCKED — workflow not implemented |
| MOD-06 | Customer | Withdraw/delete enquiry where supported | Retention/deletion behavior follows published policy and is confirmed to user | BLOCKED — workflow not implemented |
| ABU-01 | Test account | Repeatedly submit requests beyond configured rate limit | Requests are throttled; no sensitive details are exposed | BLOCKED — controls not implemented |
| ABU-02 | Customer | Report a listing or abusive request | Report reaches a restricted moderator queue; reporter receives a neutral acknowledgement | BLOCKED — workflow not implemented |
| ABU-03 | Moderator | Resolve a report | Resolution and reason are audit logged; reporter's private details are not exposed publicly | BLOCKED — workflow not implemented |

## 5. Release blockers

Do not invite public users or collect real enquiries until all applicable blockers are resolved:

1. Owner has explicitly selected and approved the hosting/backend provider and any recurring cost.
2. Staging is separate from production; secrets are server-side and never committed or shipped to browser code.
3. A qualified security review has examined RLS, grants, ownership changes, moderation authority, backups and deletion.
4. All applicable SEC and MOD tests pass using ordinary client accounts, not only privileged SQL/editor access.
5. Consent wording, privacy notice, retention/deletion process, support contact and abuse-report handling are approved.
6. Real browser/device smoke tests pass on supported mobile and desktop browsers.
7. Third-party providers are shown as connected only when an authorised API/partner route is actually live; otherwise provide a clearly labelled external hand-off link.
8. Owner approves the exact pilot scope, geography, public listing rules and launch decision.

## 6. Current verified project boundary

The repository contains a static prototype and planning documents. The current backend blueprint treats Supabase as a candidate only. No connected backend, authentication, live catalogue, enquiry delivery, moderation console, payments, or authorised third-party service integration is confirmed. The existing security test plan is a specification, not evidence of passing tests.

**Next safe step:** execute UI-01 through UI-10 on real mobile and desktop browsers, record evidence, then review and resolve findings before any staging setup.
