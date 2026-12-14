# NOVA ONE — Prototype audit (14 December 2026)

**Scope:** source review of `index.html`, `manufacturers.html`, `products.html`, and `connect.html`.
**Status:** source review only; no live backend or end-to-end browser test was performed.

## What works in the current prototype

- Home page category filters and text search operate in the browser.
- Manufacturer interest form displays a local preview only.
- Product form creates a local product preview and formats an optional INR price.
- People Connect supports a local request/offer preview and performs basic client-side checks for obvious contact details.
- The pages consistently disclose that previews are not submitted, published, or stored on a server.

## Changes made in this branch

- Added accessible names to the home-page service search and request form controls.
- Added the `search` input type and name autocomplete hint to improve mobile form usability.

## Important gaps before real users

1. **No persistence:** refreshing or leaving the page loses every preview. Do not describe a preview as a submitted listing or request.
2. **No accounts or permissions:** manufacturer ownership, private drafts, and moderator-only approval do not exist yet.
3. **No moderation/reporting:** no server-side review queue, report/block flow, or audit trail exists.
4. **Client-only validation:** browser checks can be bypassed; all validation and abuse controls must be repeated on a trusted server.
5. **No contact handoff:** the prototype does not send an enquiry to a manufacturer or another person.
6. **No live provider integrations:** mobility, food, shopping, payments, and delivery providers are not connected.
7. **Language consistency:** home, manufacturer, and P2P pages are English while the product page is Hindi. The MVP should offer a consistent Hindi/English language choice.

## Recommended next implementation sequence

- Keep the public pages as a demo until a backend and privacy/complaint contact are approved.
- Choose the backend under the repository owner's account; create a staging environment, not production.
- Implement authentication and private manufacturer drafts.
- Add server-side schema validation and owner-scoped access rules.
- Add moderator approval before a listing can become public.
- Add a consent-first customer enquiry that shares only the minimum details.
- Test with two separate accounts and record pass/fail results before inviting pilot users.

## Manual smoke-test checklist

- [ ] Open each page on a narrow mobile viewport; verify no horizontal overflow.
- [ ] Navigate home categories and confirm each filter shows the expected rows.
- [ ] Search for a category term and confirm the result count is correct.
- [ ] Submit each demo form with valid sample data; confirm the page explicitly says nothing was sent or saved.
- [ ] Try empty required fields and confirm browser validation appears.
- [ ] On People Connect, try a phone number, email, URL, and OTP-like/private detail; confirm the client-side warning appears.
- [ ] Use keyboard Tab/Shift+Tab and confirm controls have meaningful accessible names.
- [ ] Refresh after a preview and confirm no one is led to believe it was persisted.

## Release gate

This audit is not a security certification. No real personal, payment, identity, or manufacturer data should be collected until backend access controls, moderation, privacy notice, deletion, reporting, and security tests are implemented and reviewed.
