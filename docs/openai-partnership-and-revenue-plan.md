# NOVA ONE × OpenAI — Partnership and Revenue Roadmap

## Executive decision
NOVA ONE should remain an independently owned product. The practical route is to build selected features using OpenAI's developer platform and, when the product and organisation are ready, apply to the OpenAI Partner Network and submit a focused ChatGPT app. This is a technology and distribution strategy, not a merger, equity partnership, endorsement, or guaranteed approval.

## What "partner with ChatGPT" can mean
1. **Build with the OpenAI API:** NOVA ONE's own website/app calls an OpenAI model through a secured backend. API use is billed separately according to usage and model/tool rates; a ChatGPT subscription does not pay for API usage.
2. **Build a ChatGPT app:** Use the Apps SDK and MCP to expose a narrow NOVA ONE workflow inside ChatGPT. Test with a custom app, then submit for review and possible listing in the ChatGPT app directory. Approval and discovery are not guaranteed.
3. **Apply to the OpenAI Partner Network:** The official program has Services, Technology, and Marketplace tracks. It is an application and review process, not an automatic entitlement.
4. **Join OpenAI developer/startup community:** Learn, participate in events, and look for relevant builder resources. Startup credits are not guaranteed; published VC-related credits have eligibility conditions.

## Recommended first product
### NOVA ONE Evidence Desk
A focused Hindi/English fact-check research assistant:
- User pastes a public claim or public post URL.
- System extracts the claim and date, then searches for primary and independent sources.
- It separates confirmed facts, contradictions, context, and unknowns.
- It produces a cited report with confidence limitations.
- It never calls a claim true/false solely because a model says so; human review is required before public publication.

The existing `fact-checker.html` is a static research-link prototype only. It does not yet call an AI model or Fact Check API. Keep this limitation visible until real integrations are implemented and tested.

## Revenue options to validate, in order
1. **Paid research reports for organisations:** Offer a clearly scoped, human-reviewed misinformation/source-verification report to local publishers, schools, NGOs, community groups, or small businesses. Start with a few pilot customers and written consent; do not promise certainty or legal-grade investigation.
2. **Monthly team plan:** After repeat demand, charge organisations for a limited number of reports, saved case files, team access, and export. Price only after measuring source/API costs and support time.
3. **AI workflow setup services:** Help small organisations set up FAQ assistants, document search, multilingual content workflows, or internal knowledge assistants. Charge per agreed project; disclose that model/API and hosting usage may be recurring costs.
4. **Authorised referrals for NOVA ONE marketplace:** Later, earn disclosed referral fees or lead fees from service providers only where their affiliate/API/partner terms permit it. Never imply an official connection to ride, food, shopping or payment platforms without written approval.
5. **ChatGPT app discovery:** A ChatGPT app may bring users to NOVA ONE. Current OpenAI app materials describe linking out to the developer's own website/native app for physical-goods transactions in the early phase; broader digital-goods monetisation is still being developed. Do not build the business plan around a promised in-ChatGPT subscription payout.

## Low-cost execution sequence
### Stage A — validate before spending
- Publish the static demo and a simple explanation of the service.
- Interview 10 potential organisational users; ask what verification work they already do, how often, and what budget/approval they have.
- Deliver 2–3 manually researched sample reports using public sources only.
- Record time per report, source quality, customer feedback, and willingness to pay.
- Do not buy ads, paid API usage, domains, or hosting upgrades until a real pilot need is confirmed.

### Stage B — build a controlled AI-assisted pilot
- Add a backend proxy; never expose API keys in HTML/JavaScript or GitHub.
- Add rate limits, usage caps, privacy notice, consent, deletion, and basic abuse controls.
- Add source retrieval and citations; keep primary and secondary sources distinct.
- Add cost logging and a per-report budget ceiling.
- Keep human review before publishing verdicts.

### Stage C — ChatGPT integration
- Build an MCP server and Apps SDK interface around the Evidence Desk.
- Test in ChatGPT using the supported custom-app flow.
- Prepare app metadata, privacy policy, data minimisation, terms compliance, and test cases.
- Submit to the ChatGPT app directory when the app is stable and compliant.

### Stage D — partner application
Prepare the official Partner Network application with:
- Company/project name and working website.
- A concise product description and a working demo.
- Clear Technology and/or Marketplace track fit.
- Evidence of customer use, outcomes, delivery capability, privacy/security practices, and support process.
- Accurate legal entity, contact, address, and company-size information.
Do not submit guessed legal/company details. The application does not guarantee acceptance.

## Unit economics and safety gates
- API use is a variable cost, separate from ChatGPT subscription billing. Check current official pricing before choosing a model or setting a price.
- Calculate: revenue per customer minus API/search/hosting/payment costs, refunds, support time and taxes.
- Start with manual service delivery and strict usage limits; only automate after demand is proven.
- No guaranteed income, free API credits, OpenAI endorsement, or partner approval should be claimed.
- Do not use third-party logos or imply their endorsement without permission.
- Respect source website terms, copyright, privacy, and local laws. Do not ingest private messages or sensitive personal data for public fact-checking.

## Official OpenAI references
- Partner Network: https://openai.com/business/partners/
- Partner application: https://partners.openai.com/partner-application
- OpenAI API: https://openai.com/api/
- API pricing: https://platform.openai.com/pricing/
- Apps SDK overview: https://help.openai.com/en/articles/12515353-building-with-the-apps-sdk
- ChatGPT app submission and monetisation announcement: https://openai.com/index/developers-can-now-submit-apps-to-chatgpt/
- OpenAI for Startups: https://openai.com/startups

## Current status
This file is a strategy and readiness plan. No OpenAI partnership application has been submitted, no API key or billing account has been connected, no ChatGPT app has been submitted, and no revenue is being generated by these planned services yet.
