# Global-first architecture and rollout

## Product decision

NOVA ONE should be designed as a global-ready digital platform, not as a product tied to one country, state, or district. This is an architecture direction; it does not mean every service can launch everywhere immediately. Physical fulfilment, provider availability, consumer law, taxes, privacy rules, payments, and language support remain location-dependent.

## Design principles

1. **Global core, regional configuration:** keep accounts, listings, search, enquiries, moderation, and audit concepts common. Store country- and region-specific settings as configuration rather than hard-coding one geography into the core.
2. **Locale-aware experience:** plan for language, time zone, date/number formats, currency display, and accessible mobile layouts. Never assume a user's currency or language from their IP address alone; let them choose or confirm.
3. **Location as optional context:** ask for only the location precision needed for a feature. A broad service area is usually enough for discovery; do not expose a person's precise home address publicly.
4. **Provider adapters:** each external mobility, shopping, or delivery partner must be integrated only through its authorised API, affiliate route, or approved link. Availability and prices must come from that provider and be clearly attributed.
5. **Direct connection with safeguards:** direct enquiries should not reveal private contact details by default. Add consent, reporting, blocking, rate limits, moderation, and abuse handling before enabling real user-to-user contact.
6. **Public-first economics:** keep basic discovery accessible; disclose any referral fee or paid placement; do not imply that a third-party price is the cheapest unless current comparable data supports it.
7. **Owner-controlled operations:** repository, domains, accounts, keys, and final approval remain under the project owner's control. Use least-privilege access and never put secrets or OTPs in source code.

## Region and provider configuration

A future backend can use configuration records such as:

- country: ISO country code, supported languages, currency, legal/privacy checklist status.
- region: country-scoped state/province or equivalent.
- service_area: optional city/district/operating-zone identifier and service coverage.
- provider: provider identity, category, approved integration method, supported service areas, attribution and commercial terms.
- feature_availability: feature, service area, status (planned, testing, live, paused) and public explanation.

These are conceptual fields, not deployed database tables. Before implementation, review the existing schema and design migrations with access controls and tests.

## Rollout without a geography lock-in

1. **Now — global-ready prototype:** keep the demo usable without requiring a country or district; add language/currency/location selection only when it helps the user.
2. **Validation — remote discovery:** test the core journeys with users and manufacturers from different locations using demo data. Do not collect unnecessary personal data.
3. **Controlled service activation:** activate a real-world service only in areas where provider coverage, legal requirements, support, safety, and operational ownership have been checked.
4. **Expansion — repeatable checklist:** add another area or country by completing the same provider, legal, language, privacy, support, and safety checks rather than changing the core application.

## Go-live gates for each service area

- A named and authorised provider or a clearly labelled direct-listing workflow.
- Verified coverage, current availability, pricing source, fees, cancellation/refund responsibility, and customer support route.
- Applicable legal, tax, privacy, consumer-protection, and accessibility review.
- Secure authentication, server-side validation, rate limiting, data retention/deletion, backups, and access logging.
- Tested moderation, reporting, blocking, incident response, and owner escalation.
- Clear disclosure that NOVA ONE is an independent discovery/connection layer unless a formal partnership says otherwise.

## Current implementation status

This document is a product and architecture plan only. The current NOVA ONE repository remains a front-end prototype. It has no deployed global backend, live country/region configuration, provider APIs, payment processing, real user messaging, or operational coverage. No geography or provider should be described as live until the relevant gates have been completed and tested.