# NOVA ONE — pilot operations checklist

This document is the human operating procedure for a small, low-cost pilot. It does not mean the backend is deployed or that registrations are currently being accepted.

## 1. Pilot boundary

- Start in one small area and one or two categories only.
- Treat NOVA ONE as a discovery and introduction layer. Do not collect or hold customer payments in the first pilot.
- Keep the first cohort small enough for a person to review every new manufacturer and product.
- Do not promise delivery, product quality, refunds, warranties, or provider availability on another party's behalf.
- Use only contact details and business information that the business has agreed to publish.

## 2. Manufacturer onboarding

For every applicant:

1. Explain that the listing is a direct-discovery service and describe any fee before they join.
2. Collect only the minimum business information needed: business name, product category, public business description, general operating area, and a business contact channel with consent.
3. Ask for evidence that reasonably links the applicant to the business (for example, a business document or a public business profile). Do not request bank passwords, OTPs, card details, or personal account credentials.
4. Check the evidence manually. Record who checked it, when, and what was checked in a private admin log. Never publish identity documents.
5. Keep the listing pending until review is complete. Approve, reject, or request clarification; give a short reason.
6. Re-check a listing when a credible report is received or important business details change.

**Approval is not a guarantee** of product safety, authenticity, quality, legal compliance, or fulfilment. State this clearly to users.

## 3. Product listing review

Before a product is made visible, check:

- Product name and description are clear and not misleading.
- Price is in INR and says whether delivery, taxes, or other charges are extra where known.
- Availability is current.
- Photos and descriptions are supplied by the manufacturer or used with permission.
- Claims about health, safety, certification, origin, discounts, and warranties have evidence.
- No prohibited, illegal, counterfeit, recalled, or otherwise unsafe item is listed.
- The manufacturer has an approved, active profile.

If information is incomplete, leave the product pending and ask for a correction. Do not invent stock, prices, reviews, ratings, certifications, or delivery promises.

## 4. User reports and takedowns

1. Provide a visible way to report a listing before the public pilot begins.
2. Record the listing ID, report reason, time received, and action taken in a private log.
3. Temporarily hide a listing when there is a credible safety, fraud, impersonation, or legality concern.
4. Acknowledge the report and ask for only the evidence needed to assess it.
5. Restore only after review; reject or permanently remove listings that cannot be substantiated.
6. Escalate urgent threats or suspected crimes to the appropriate local authority. Do not investigate or confront people yourself.

## 5. Privacy and security rules

- Do not publish personal home addresses, identity documents, private phone numbers, bank details, or precise live locations.
- Do not ask users to share OTPs, passwords, payment-card details, or remote-access codes.
- Keep verification evidence separate from public listing data, restrict access, and define a deletion date before collecting it.
- Use HTTPS, authenticated accounts, row-level security (RLS), rate limits, backups, and audit logs before accepting real user data.
- Never put a Supabase service-role key or other secret in browser code, GitHub, screenshots, or a public repository.
- Provide a clear privacy notice, contact for complaints, and account/data deletion process before launch.

## 6. Daily operator checklist

- Review pending manufacturer applications.
- Review pending product listings and any user reports.
- Check a sample of live listings for stale prices and availability.
- Record moderation decisions and reasons in a private admin log.
- Check that no private documents or secrets were committed to the repository.
- Publish a short status note if a category is paused or a listing is removed.

## 7. Go-live gate

Do not invite the public to register until all are true:

- [ ] Supabase project exists and production schema has been reviewed and applied.
- [ ] RLS tests pass using at least two separate authenticated test accounts.
- [ ] A user cannot read another user's pending/private records.
- [ ] A user cannot change their own owner ID, verification status, or moderation status.
- [ ] Manufacturer approval is performed only by a trusted admin/server process.
- [ ] Product visibility requires both approved product status and an approved, active manufacturer.
- [ ] Reporting, moderation log, rate limiting, privacy notice, and deletion process exist.
- [ ] A backup and recovery test has been completed.
- [ ] The public pages clearly explain what NOVA ONE does and does not guarantee.

**Current repository status:** this is an operating checklist for planning. The current HTML forms are local previews only; they do not create accounts, transmit applications, or save listings. The SQL schema is a starter draft and has not been deployed or security-audited.
