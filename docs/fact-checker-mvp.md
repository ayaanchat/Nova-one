# NOVA ONE — AI Fact Check Desk MVP

## Goal
Provide a mobile-first evidence research workflow for viral claims. The first release is a transparent research assistant, not an automated truth oracle.

## Current implementation
- `fact-checker.html` accepts a claim and an optional original-post URL.
- It creates separate searches for the exact claim, Google Fact Check Explorer, official/primary sources, and independent reporting.
- It displays an evidence checklist and makes "Not yet verified" the default.
- It does not send user text to a server, save claims, call an AI model, or claim to have verified anything.

## Verdict vocabulary
1. **Supported** — strong primary evidence and independent corroboration support the material claim.
2. **Misleading / missing context** — a true element is presented without material context, or the wording overstates the evidence.
3. **Contradicted** — reliable primary evidence directly conflicts with the material claim.
4. **Insufficient evidence** — evidence is missing, inaccessible, conflicting or too weak to decide.

Every published result should include the exact claim, claimant/source, date, review timestamp, evidence links, source type, reasoning, uncertainty, and reviewer.

## Source hierarchy
- Primary: official statements, original datasets, court or regulator records, technical status pages, original research and direct documents.
- Independent secondary: reputable newsrooms and specialist publications that independently verify the primary material.
- Existing fact checks: useful discovery leads, but inspect the cited evidence and publisher methodology.
- Social posts and screenshots: leads only, never proof by themselves.

## Proposed technical phases
### Phase 1 — no-key research prototype (current)
Static page generates external search links. No data collection and no verdict automation.

### Phase 2 — fact-check search integration
Use Google's Fact Check Tools API `claims.search` to find ClaimReview records. Keep the API key on a server-side function or secret manager; never expose it in browser JavaScript. Treat no result as "not found in this index", not proof that a claim is true. Review publisher, date, exact wording and cited evidence.

### Phase 3 — evidence workspace
Backend stores user-submitted claim only with explicit consent; source URL, publisher, publication date, quoted evidence, reviewer notes, and verdict history. Add rate limits, deletion controls, abuse prevention and privacy notice. Do not ingest private messages or scrape sites against their terms.

### Phase 4 — assisted synthesis
An AI model may summarise retrieved sources and identify conflicts, but it must cite each factual statement, distinguish primary from secondary evidence, state uncertainty, and never invent citations. Human review is required before a public verdict.

## Safety and quality gates
- No automated "true/false" verdict based only on a language-model response.
- No conclusion from a single social post, screenshot, anonymous account or token price movement.
- Preserve timestamps and original URLs; note when a source is unavailable.
- Distinguish "no evidence found" from "evidence of falsehood".
- Do not collect passwords, authentication tokens, sensitive personal data or private account content.
- Keep API keys and service credentials server-side.
- Test Hindi and English claims, misspellings, satire, old footage, manipulated images, and breaking-news uncertainty.

## Acceptance criteria for the current page
- Mobile layout works at narrow widths.
- Empty claims are rejected.
- Search links encode the claim safely and open in a new tab with `noopener noreferrer`.
- Supplied URL is only shown as an external source to inspect; it is not represented as verified.
- The page clearly discloses that no API or automatic verdict is active.

## Official technical reference
- Google Fact Check Tools API: https://developers.google.com/fact-check/tools/api/reference/rest
- Claims search method: https://developers.google.com/fact-check/tools/api/reference/rest/v1alpha1/claims/search
- Google Fact Check Explorer overview: https://toolbox.google.com/factcheck/about

## Status
The browser-only research prototype is implemented. API integration, server, persistent storage, automated synthesis and human-review operations are not implemented.
