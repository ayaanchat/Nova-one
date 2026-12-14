# NOVA ONE — authorised provider adapter policy

**Status:** Design proposal only. No provider is connected, no credentials are held, and no commercial agreement is implied.

## 1. Purpose

NOVA ONE is a neutral discovery and hand-off layer. It may help a customer compare available choices, but it must not claim to book, order, dispatch, or transact through a provider unless that provider has explicitly authorised the exact integration and the feature has passed testing.

The policy supports the project's public-first model:
- Customer discovery remains free during the pilot.
- Basic manufacturer listings remain free during the pilot.
- Direct manufacturer enquiries carry 0% NOVA ONE commission during the pilot.
- Any referral compensation is permitted only by the provider's programme/contract and disclosed before the customer proceeds.
- No provider fee, discount, availability, or delivery estimate is invented.

## 2. Integration levels

Use one visible status per provider and service area:

| Level | Meaning | Permitted UI |
|---|---|---|
| L0 — Research | Provider identified; no permission or technical access confirmed | Do not display as an active integration. Internal planning only. |
| L1 — External hand-off | Provider permits a public link or ordinary customer navigation | Clearly labelled “Continue on provider site/app”; no claim of live price or booking. |
| L2 — Approved referral | Written/official affiliate or referral programme permits the placement and tracking | Disclose referral relationship; show provider-sourced terms; never change provider checkout. |
| L3 — Authorised API | Provider has approved API access and permitted use cases | Show only fields and actions allowed by the contract and API; attribute source and freshness. |
| L4 — Transactional partner | Provider explicitly authorises booking/order actions and operational responsibilities are documented | Enable only the approved transaction flow, support, cancellation, refund and dispute responsibilities. |

A provider's public website or consumer mobile app is not, by itself, permission for scraping, automated login, API use, or transaction placement.

## 3. Provider adapter contract (conceptual)

Each adapter should expose a small provider-neutral interface. These are design shapes, not deployed endpoints.

```ts
type IntegrationLevel = "L0" | "L1" | "L2" | "L3" | "L4";

type ProviderCapability = {
  providerId: string;
  serviceCategory: "mobility" | "food" | "shopping" | "other";
  serviceArea: string;
  integrationLevel: IntegrationLevel;
  status: "planned" | "testing" | "live" | "paused";
  permittedActions: string[];
  sourceLabel: string;
  termsUrl?: string;
  lastVerifiedAt?: string;
};

type DiscoveryQuery = {
  category: string;
  serviceArea?: string;
  locale?: string;
  currency?: string;
};

type ProviderOption = {
  providerId: string;
  title: string;
  destinationUrl?: string;
  displayedPrice?: number;
  currency?: string;
  availability?: "available" | "unavailable" | "unknown";
  estimatedTime?: string;
  sourceLabel: string;
  retrievedAt: string;
  disclosure?: string;
};

interface ProviderAdapter {
  getCapabilities(): Promise<ProviderCapability>;
  discover(query: DiscoveryQuery): Promise<ProviderOption[]>;
  buildHandoff?(option: ProviderOption): Promise<string>;
}
```

Rules:
- L0 adapters return no customer-facing option.
- L1 may return a verified destination URL only; price and availability remain unknown unless the provider explicitly publishes a permitted feed.
- L2 tracking must use only approved referral parameters and the required disclosure.
- L3/L4 fields and actions must match the provider's written/API permission; never infer unsupported capability.
- Every price, availability, estimate, and policy field must include its source and retrieval time.
- If the provider is down, rate-limited, stale, or returns an error, show “currently unavailable” or omit the field; never fabricate a fallback value.

## 4. Approval checklist before enabling any provider

Record and have the owner approve:
1. Legal provider name, official domain, service category, and supported service areas.
2. Evidence of permission: API agreement, affiliate programme terms, or written approval; include the exact permitted use cases.
3. Brand/logo/display rules, attribution, caching limits, data retention and deletion rules.
4. Credential owner, least-privilege scopes, rotation and revocation process. Store secrets only in a trusted server secret manager; never in Git, browser code, issue comments, or screenshots.
5. Permitted query volume, rate limits, timeout, retries, webhook verification and incident contact.
6. Customer support ownership, cancellation/refund responsibility, dispute route, taxes and fee disclosure.
7. Data fields shared with provider, purpose, consent text/version, retention period and user deletion process.
8. Test evidence for correct attribution, stale-data handling, errors, unavailable regions and hand-off destination.
9. Owner's explicit approval to activate the integration and any commercial arrangement.

## 5. Customer-facing transparency

For every option, clearly distinguish:
- Direct NOVA ONE listing vs external third-party provider.
- Provider-confirmed price vs “price shown on provider site”.
- Provider-confirmed availability vs unknown/not checked.
- Referral/sponsored placement vs organic ordering.
- Last-updated time where live data is shown.
- Who takes payment, fulfils the service, handles cancellation/refunds and customer support.

Do not say “cheapest”, “best price”, “instant booking”, “confirmed ride”, or “order placed” unless current comparable evidence or a completed authorised transaction supports the exact claim.

## 6. Failure and safety handling

- Apply timeouts and conservative retry limits; do not loop or overload provider systems.
- Do not store consumer account passwords, OTPs, cookies, or session tokens for external services.
- Do not automate consumer apps, scrape restricted content, bypass CAPTCHAs, or impersonate a user.
- Validate destination URLs against the approved provider domain list to prevent open redirects and phishing.
- Do not pass personal data to a provider until the customer sees the recipient and purpose and gives affirmative consent.
- Provide a clear exit/handoff and an option to return to NOVA ONE without claiming the external action succeeded.
- Pause an adapter immediately if permission expires, credentials are compromised, data becomes unreliable, or the provider requests suspension.

## 7. Initial MVP recommendation

For Phase 1, do not build live ride, food, or shopping integrations. Keep the first real backend journey limited to approved manufacturer/product listings and consent-based enquiries. For third-party categories, use a curated directory of clearly labelled external links only where link use is permitted and the destination is verified. Do not show live provider prices or availability in this phase.

## 8. Current implementation status

This document is a policy and interface proposal only. It does not connect Ola, Uber, Rapido, Amazon, Flipkart, Zomato, or any other service. No provider permission, API credential, affiliate approval, booking capability, or transaction flow is confirmed. All real integrations require separate owner approval and provider authorisation.
