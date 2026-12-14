# NOVA ONE

**One window. Many possibilities.**

NOVA ONE is an early-stage, mobile-first concept for bringing everyday services and person-to-person connections into one simple starting point.

## Current prototype

The first front-end prototype is available in [index.html](./index.html), with the P2P concept at [connect.html](./connect.html) and the manufacturer concept at [manufacturers.html](./manufacturers.html).

It includes:
- A responsive mobile-first landing page.
- Service categories for mobility, food, shopping, P2P connections, and daily help.
- Basic category filtering and keyword search.
- A local-only demo request form.
- A separate P2P concept page for requesting help or offering a service.
- A Manufacturer Direct concept page with a local-only listing preview.
- A public-first business policy proposal in [docs/business-model.md](./docs/business-model.md), including a free basic pilot listing and 0% NOVA ONE commission on direct enquiries.
- A basic client-side safety check that blocks common contact/account details and requires acknowledgement before showing a P2P preview.
- A web app manifest and SVG app icon for installability on supported browsers.
- A service worker that caches the app shell for basic offline reopening.

## Important status

This is a front-end prototype only. Serve it over HTTPS (for example, GitHub Pages) to enable service workers and install prompts in supported browsers. It does **not** yet connect to Ola, Uber, Rapido, food delivery or shopping providers, payment gateways, or real P2P users. The P2P safety check is only a basic browser-side demo filter, not a security system or moderation service. No request form data is transmitted or stored. Live integrations will require provider approval/API access, backend services, privacy and security controls, and user-safety workflows.

## Product direction

The intended model is **Direct connection + Third-party platforms**:
- Direct connection: enable people to discover and contact one another for appropriate requests.
- Third-party platforms: connect to external services only through their permitted APIs, affiliate programs, or approved partner routes.

## Public-first business model

NOVA ONE is designed to prioritise customer value, fair manufacturer access, and respectful third-party partnerships. The proposed pilot keeps basic customer access and manufacturer listings free, charges no NOVA ONE commission on direct manufacturer enquiries, and permits third-party referral fees only where authorised and disclosed. This is a policy proposal, not an active marketplace or a promise about third-party prices.

## Backend foundation draft\n\nA proposed Supabase/PostgreSQL schema and security-first backend plan are available in [database/schema.sql](./database/schema.sql) and [docs/backend-blueprint.md](./docs/backend-blueprint.md). These are un-deployed starter files; no backend service or user accounts are connected yet.\n\n## Next development milestones

1. Validate the prototype on mobile.
2. Choose one launch use case and one initial geography.
3. Design secure sign-in, consent, and request management.
4. Build a small backend and database.
5. Integrate one approved service provider.
6. Test privacy, safety, reliability, and operating costs before public launch.

## Ownership

This repository is maintained under the GitHub account that owns `ayaanchat/Nova-one`.
