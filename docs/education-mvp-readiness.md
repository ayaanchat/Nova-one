# NOVA ONE Education MVP — Readiness Plan

## Purpose
Build NOVA ONE as a mobile-first learning companion for students. The first release should help a learner ask a question, understand an explanation, practise, and find trustworthy study material. This plan deliberately excludes transport, shopping, food delivery, payments, and unapproved provider integrations.

## Current verified prototype boundary
- `study.html` is a static browser prototype with education-level, board, subject, and language selectors.
- It prepares a tutoring prompt that the learner copies into ChatGPT. It does **not** call an AI model from NOVA ONE.
- A small client-side quiz and links to DIKSHA, NCERT ePathshala, SWAYAM, and Khan Academy are present.
- The page itself states that live AI tutoring, accounts, subscriptions, and full course coverage are not active.
- A Go API starter exists in a draft PR; it is not a deployed backend and must not receive real student data.

## MVP scope
1. Mobile-first student home and clear navigation to Study.
2. Question composer with class/level, board, subject, preferred language, and question.
3. Learning response format: simple explanation, step-by-step reasoning, worked example, key terms, common misconception, and three practice questions.
4. Practice flow with answer feedback and a retry path.
5. Curated links to official/free learning resources; label external resources clearly.
6. Clear status labels distinguishing prototype features from live services.

## Safety and privacy requirements before any live AI
- Do not put API keys, service-role keys, or other secrets in browser JavaScript or public repository files.
- Do not collect a child's name, phone number, precise location, school, or other unnecessary personal data in the MVP.
- Do not enable accounts, analytics, chat history, uploads, or payments until a documented privacy and security review is complete.
- If a live AI endpoint is later introduced, route requests through a server-side service with rate limits, abuse controls, minimal logging, and secret management.
- Add age-appropriate content safeguards and a clear way to report unsafe or incorrect educational output.
- Medical and legal subjects must be labelled as educational information, not professional advice.

## Quality gates
- Verify layout and keyboard/screen-reader basics at narrow mobile widths.
- Test form validation, copy fallback, language selection, quiz correct/incorrect feedback, and offline behaviour.
- Verify every local link and every service-worker precache entry exists.
- Run repository static audits and automated tests; record exact workflow run links.
- Test installation and offline behaviour on at least one real Android device before describing the PWA as device-verified.
- Do not claim 24×7 availability, curriculum completeness, AI-generated answers inside the app, or production readiness until those capabilities have been implemented and tested.

## Proposed staged delivery
- **Stage A — Prototype clarity:** keep the current copy-and-paste AI handoff explicit; improve accessibility, error states, and mobile QA.
- **Stage B — Safe backend design:** document API contract, data minimisation, rate limiting, retention, and threat model before writing live AI integration code.
- **Stage C — Controlled AI pilot:** only after an authorised provider, budget limits, safeguards, and server-side secrets are in place; pilot with non-sensitive test prompts first.
- **Stage D — Public launch decision:** require security review, real-device QA, privacy notice, support/reporting path, and owner approval.

## Immediate next engineering step
Review the existing Study page and PWA branch together, resolve their base-branch dependency without merging automatically, and run the static audit against the proposed combined result. Keep all changes in reviewable pull requests.