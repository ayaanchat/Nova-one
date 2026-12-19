# NOVA ONE

**One window. Many possibilities.**

NOVA ONE is an early-stage, mobile-first concept for bringing everyday services and person-to-person connections into one simple starting point.

## Current product direction — education first

NOVA ONE's active product direction is now **education only**: a mobile-first learning assistant for students who need clear explanations, practice questions, revision support and guided learning in Hindi, English and Marathi.

Earlier mobility, shopping, food, marketplace and person-to-person screens are legacy concept prototypes. They are not part of the current education MVP, and no third-party service integrations are being represented as active.

### Honest implementation status

- The current study experience is a static front-end prototype. It helps a learner prepare a structured question prompt and open an external AI service; it is **not** an AI tutor running inside NOVA ONE.
- Student accounts, saved learning history, an in-app AI model, voice/image tutoring, teacher dashboards, payments and 24×7 service operations are not yet implemented.
- Course coverage, language quality, child-safety controls, privacy protections and per-learner operating costs must be validated before a public launch.
- Development should proceed in small, reviewable changes on feature branches and draft pull requests. No paid service, public launch or production data collection should be enabled without explicit owner approval.

## Bharat 24×7 education model

The proposed national education-assistance model, learner pathways from Class 1 through postgraduate and professional study, teacher partnership, safety standards, phased delivery, and proposed ₹50/month introductory pricing are documented in [docs/bharat-education-model.md](./docs/bharat-education-model.md). This is a proposal, not a launched or fully available service. Course coverage will be phased and the ₹50 price must pass a real usage-cost pilot before paid launch.

## Education MVP launch gates

The practical, zero-investment sequence for publishing and validating the education pilot, then safely adding embedded AI and learner accounts, is in [docs/education-live-launch-gates.md](./docs/education-live-launch-gates.md). The checklist distinguishes what exists from what still needs deployment, testing, and approval.

## Current prototype

The evidence-first Fact Check Desk is available at [fact-checker.html](./fact-checker.html), with its scope and safety rules documented in [docs/fact-checker-mvp.md](./docs/fact-checker-mvp.md). It generates research links only; live API and automated verdicts are not enabled.

The first front-end prototype is available in [index.html](./index.html), with the P2P concept at [connect.html](./connect.html), the manufacturer concept at [manufacturers.html](./manufacturers.html), and product listing preview at [products.html](./products.html).

It includes:
- A responsive mobile-first landing page.
- Service categories for mobility, food, shopping, P2P connections, and daily help.
- Basic category filtering and keyword search.
- A local-only demo request form.
- A separate P2P concept page for requesting help or offering a service.
- A Manufacturer Direct concept page with a local-only listing preview.
- A Hindi mobile-first product listing preview with price and availability fields; it does not submit or save data.
- A public-first business policy proposal in [docs/business-model.md](./docs/business-model.md), including a proposed free basic pilot listing and 0% NOVA ONE commission on direct enquiries.
- A basic client-side safety check that blocks common contact/account details and requires acknowledgement before showing a P2P preview.
- A web app manifest and SVG app icon for installability on supported browsers.
- A service worker that caches the app shell for basic offline reopening.

## Important status

This is a front-end prototype only. Serve it over HTTPS (for example, GitHub Pages) to enable service workers and install prompts in supported browsers. It does **not** yet connect to Ola, Uber, Rapido, food delivery or shopping providers, payment gateways, or real P2P users. The P2P safety check is only a basic browser-side demo filter, not a security system or moderation service. No request form data is transmitted or stored. Live integrations will require provider approval/API access, backend services, privacy and security controls, and user-safety workflows.

The education model is currently a written product proposal. It is not yet a live 24×7 AI tutor, does not yet cover every listed syllabus, and does not currently accept ₹50 subscriptions.

## Core platform workflows

The user roles, customer/manufacturer/P2P journeys, enquiry consent, provider hand-off rules, conceptual API boundaries, and MVP sequence are documented in [docs/core-platform-workflows.md](./docs/core-platform-workflows.md). This is a specification only; the workflows and API routes are not live.

## Global-first architecture

The global-ready product direction, regional configuration model, provider-adapter rules, and rollout gates are documented in [docs/global-first-architecture.md](./docs/global-first-architecture.md). NOVA ONE is designed without a single-geography lock-in, while real-world services must still pass local coverage, legal, safety, and support checks before activation.

## Product direction

The intended model is **Direct connection + Third-party platforms**:
- Direct connection: enable people to discover and contact one another for appropriate requests.
- Third-party platforms: connect to external services only through their permitted APIs, affiliate programs, or approved partner routes.

## Public-first business model

NOVA ONE is designed to prioritise customer value, fair manufacturer access, and respectful third-party partnerships. The proposed pilot keeps basic customer access and manufacturer listings free, charges no NOVA ONE commission on direct manufacturer enquiries, and permits third-party referral fees only where authorised and disclosed. This is a policy proposal, not an active marketplace or a promise about third-party prices.

## Community outreach

The public contributor invitation is open at [GitHub Issue #25](https://github.com/ayaanchat/Nova-one/issues/25). The reusable invitation text and responsible outreach rules are in [docs/community-outreach-kit.md](./docs/community-outreach-kit.md).

## People-first earning roadmap

The first practical revenue-validation sequence, manufacturer pilot rules, education entry point, transparent monetisation options, and 30-day validation measures are documented in [docs/earning-first-roadmap.md](./docs/earning-first-roadmap.md). This is a plan, not a claim of current revenue or active partnerships.

## OpenAI partnership and revenue roadmap

The independent-ownership strategy, OpenAI API / ChatGPT Apps SDK / Partner Network pathways, revenue experiments, cost controls, and application-readiness checklist are documented in [docs/openai-partnership-and-revenue-plan.md](./docs/openai-partnership-and-revenue-plan.md). This is a roadmap only; no OpenAI partnership or revenue is claimed.

## AI operator and connected apps

The operating plan for using ChatGPT as NOVA ONE's AI-assisted operations desk is in [docs/ai-operator-blueprint.md](./docs/ai-operator-blueprint.md). It defines what can be drafted or coordinated, which actions need the owner's approval, how official app connections should be secured, and the phased path toward social media and service integrations. It does not claim that external accounts are already connected.

## Backend foundation draft

A proposed Supabase/PostgreSQL schema and security-first backend plan are available in [database/schema.sql](./database/schema.sql) and [docs/backend-blueprint.md](./docs/backend-blueprint.md). The draft includes manufacturer and product tables with owner-scoped policies and approval gates. These files are not deployed; no backend service or user accounts are connected yet.

## Pilot and security preparation

- [docs/pilot-operations.md](./docs/pilot-operations.md): manual manufacturer onboarding, product review, reporting, privacy rules, and a go-live checklist.
- [docs/security-test-plan.md](./docs/security-test-plan.md): two-account RLS test matrix and moderation checks. This is a plan only; no tests have been run against a live Supabase project.

## Phase 1 MVP build plan

The prioritised, public-first implementation sequence and acceptance criteria are in [docs/phase-1-mvp-plan.md](./docs/phase-1-mvp-plan.md). The first MVP focuses on an approved manufacturer catalogue and consent-based enquiries; payments and unapproved third-party integrations remain out of scope.

## Next development milestones

1. Validate the prototype on mobile.
2. Validate the core journeys remotely; activate each real-world service area only after its provider, legal, safety, and support checks pass.
3. Create and test a Supabase project and row-level security policies.
4. Build secure sign-in and a moderation workflow.
5. Connect manufacturer registration and product listing forms to authenticated backend APIs after testing.
6. Pilot with a small, manually verified local manufacturer group.
7. Integrate one approved service provider only after the core pilot is safe and reliable.

## Ownership

This repository is maintained under the GitHub account that owns `ayaanchat/Nova-one`.
