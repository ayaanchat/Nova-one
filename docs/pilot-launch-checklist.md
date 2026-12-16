# NOVA ONE — pilot launch checklist

This checklist defines a safe first public demo, not a launch of the full multi-service marketplace.

## First release scope

- [ ] Publish the existing mobile-first static demo over HTTPS.
- [ ] Confirm the home page, P2P concept, manufacturer directory, product preview, and fact-check desk render on Android and desktop.
- [ ] Keep demo forms clearly labelled as local previews unless a secured backend is connected.
- [ ] Provide a visible contact/feedback route that does not request sensitive personal information.
- [ ] Add a short privacy notice explaining what the demo does and does not collect.
- [ ] Check keyboard access, readable contrast, page titles, and mobile layout.
- [ ] Confirm the service worker does not cache private or authenticated content.

## Explicitly out of scope for this pilot

The first demo does not provide live taxi bookings, food delivery, shopping checkout, payments, user-to-user messaging, identity verification, or real-time matching. No third-party platform is connected. Do not advertise these as available services.

## Before accepting real users or enquiries

1. Choose and deploy the backend architecture; the Go API branch is experimental and is not deployed.
2. Implement authentication, authorization, server-side validation, rate limiting, abuse reporting, moderation, and audit logging.
3. Test database row-level security with multiple accounts and negative permission tests.
4. Publish privacy, terms, support, retention, and account-deletion information appropriate to the actual data collected.
5. Secure secrets outside source control and configure backups, monitoring, and incident response.
6. Test the production build and restore procedure before enabling public submissions.

## Current engineering gate

- Go API starter and endpoint tests are in feat/go-api-foundation.
- GitHub Actions workflow checks formatting, tests, and build on relevant changes.
- Do not merge or call the backend production-ready until the workflow has a successful run and the changes have been reviewed.
- A successful static-demo publication must not be described as a full NOVA ONE service launch.
