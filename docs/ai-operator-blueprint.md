# NOVA ONE — AI operator and connected-app blueprint

## Purpose
Make ChatGPT the primary AI-assisted operations desk for NOVA ONE while the founder keeps ownership, account control, and final approval of sensitive actions.

## What the AI operator can coordinate
- Product work: turn approved priorities into issues, code changes, documentation, and test checklists in the NOVA ONE GitHub repository.
- Community content: prepare platform-specific Facebook, Instagram, and X posts, replies, captions, and monthly content plans.
- Support: draft answers to common questions, classify incoming feedback, and prepare escalation summaries.
- Manufacturer onboarding: prepare application checklists, listing descriptions, and review queues. A human must verify businesses and approve public listings.
- Operations: prepare daily status reports, detect incomplete launch tasks, and recommend the next low-cost action.

## Connected-app model
1. ChatGPT is the operator interface, not the owner of third-party accounts.
2. Connect only official, supported app integrations or approved APIs. Use OAuth and least-privilege scopes where available.
3. Keep passwords, OTPs, access tokens, API secrets, and payment credentials out of chat messages, browser code, GitHub, and public documents.
4. Store server-side secrets only in a protected backend secret manager. Never expose privileged keys in the frontend.
5. Every integration must identify its data source, permissions, actions, and failure behavior.
6. If a platform does not provide an authorised integration, ChatGPT can prepare the content and instructions, but the account owner must publish or approve it manually.

## Approval boundaries
- Can be prepared automatically: drafts, captions, FAQs, code proposals, test plans, and internal reports.
- Requires owner approval: publishing public posts, sending bulk messages, changing account settings, accepting commercial terms, spending money, or making commitments on behalf of NOVA ONE.
- Requires human review: manufacturer verification, product claims, safety reports, disputes, and takedown decisions.
- Never automate collection of passwords, OTPs, bank details, private identity documents, or precise home locations.

## Social media operating workflow
1. Founder creates and owns the Facebook Page, Instagram account, and X account using an email and phone they control.
2. Use one consistent NOVA ONE logo, tagline, and public-first description across all profiles.
3. ChatGPT prepares a weekly content calendar and platform-specific drafts.
4. Publish only after the founder approves the post and any attached claims or images.
5. Review comments and messages through authorised connected tools where available; otherwise the founder can provide exported text or screenshots with private details removed.
6. Track only useful aggregate measures: reach, engagement, questions received, and genuine manufacturer/customer leads.

## Phased implementation

### Phase 1 — available now
- Keep the mobile-first website prototype and GitHub repository as the source of truth.
- Maintain a clear task list and release notes.
- Prepare social profiles, launch posts, FAQs, and manufacturer invitation copy.
- Do not imply that accounts, live provider connections, or user registrations are active until verified.

### Phase 2 — owner-controlled connections
- Select the first launch geography and one pilot category.
- Create the official social accounts and connect supported official integrations.
- Create a secure backend and private secrets configuration.
- Add an authenticated admin review queue and audit log.

### Phase 3 — limited pilot
- Start with a small, manually verified manufacturer cohort.
- Enable reporting, blocking, moderation, deletion, backups, and rate limits before accepting public submissions.
- Measure user benefit and manufacturer outcomes before considering revenue.

### Phase 4 — approved service integrations
- Integrate third-party providers only through permitted APIs, affiliate programs, or written partner approval.
- Disclose referral relationships and any fees clearly.
- Do not scrape, impersonate users, bypass platform controls, or promise third-party availability or prices.

## Immediate next actions
- [ ] Founder confirms the first pilot city/area and first category.
- [ ] Founder creates and secures the social accounts.
- [ ] Review the prototype on a phone.
- [ ] Choose and configure a backend test project without putting secrets in the repository.
- [ ] Test authentication and row-level security with separate test accounts.
- [ ] Add the first approved manufacturer only after the review workflow is ready.

## Current truth
This blueprint is an implementation plan, not proof of live integrations. The current NOVA ONE repository is still a frontend prototype with draft backend documents. ChatGPT can assist through tools and integrations that are actually connected and authorised; it cannot silently open every app on the founder's phone or operate accounts without access and approval.
