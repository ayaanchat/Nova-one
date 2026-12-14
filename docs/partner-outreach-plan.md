# NOVA ONE — Partner outreach and integration plan

## Purpose
Build a lawful partner directory and pursue integrations only through official developer, affiliate, merchant, or partner programs. Listing a company here does not mean it has approved NOVA ONE.

## Initial shortlist (official entry points)
- Google Play Console — Android distribution and app review: https://play.google.com/console/about/
- Google Maps Platform — Maps, Places, Routes: https://developers.google.com/maps/documentation
- Google Pay India — UPI merchant integration; merchant/PSP prerequisites and business approval apply: https://developers.google.com/pay/india/api
- Uber Developer — mobility developer portal; available products and access depend on region/approval: https://developer.uber.com/
- Amazon SP-API — seller/vendor operations; public developers need Solution Provider Portal registration, seller/vendor authorization and Appstore compliance: https://developer-docs.amazon/sp-api/docs/register-as-a-public-developer
- Flipkart Affiliate API — product/offer information for registered affiliates; not a general checkout API: https://affiliate.flipkart.com/api-docs/af_overview.html
- DoorDash Developer — delivery/marketplace APIs; access is limited and approval-based: https://developer.doordash.com/

## Contact readiness checklist
1. Complete a working public website and real privacy policy, terms, support contact, and company/founder identity details.
2. Prepare product architecture, data-flow diagram, security controls, expected usage, regions and user benefits.
3. Create partner accounts in the owner's name; complete identity/business verification honestly.
4. Apply separately for each partner program; request only the scopes actually needed.
5. Store API credentials in a server-side secret manager. Never put secret keys in browser code or commit them to Git.
6. Test in sandbox, complete partner certification, and get written production approval before enabling live services.
7. Track each partner's owner, application date, status, costs, restrictions, and renewal date.

## Play Store readiness
- Produce a signed Android App Bundle from a real Android application package (the current app is a web/PWA prototype, not yet a native Android release).
- Confirm Play Console developer account, identity verification and applicable account testing requirements.
- Prepare store description, icon, screenshots, content rating, privacy policy, data safety disclosures, support URL and release notes.
- Run internal/closed testing and resolve policy, accessibility, security and crash issues before requesting production release.

## Current status
No partner has been contacted or approved. No API credentials are connected. Google Play publication has not been submitted. This directory is a planning artifact, not an endorsement or partnership claim.
