# NOVA ONE — Beginner-Friendly Education Tutor Pilot

**Status:** Development plan only. This document does not create a live AI tutor, backend, account system, or deployment.

## Goal

Build the smallest safe learning test for NOVA ONE: a learner selects a level, subject, and language, asks one text question, receives a clearly labelled AI-generated explanation, and can rate or report the answer.

## Keep the first pilot narrow

Start with:
- Classes 6–8 mathematics and science.
- Hindi first, then Marathi and English after review.
- Text questions only.
- A small invited test group with adult supervision where children are involved.

Do not advertise full syllabus coverage, 24×7 availability, guaranteed correctness, or unlimited questions.

## Beginner sequence

1. **Test the current static page.** Open `study.html` on an Android browser. Check every selector, prompt generation, copy button, quiz feedback, and layout at phone width. Record defects before changing code.
2. **Improve the offline demo first.** Make labels and error messages clear, add a visible “demo only” notice, and make the quiz keyboard/screen-reader friendly. No account or student data is needed for this stage.
3. **Prepare reviewed sample lessons.** Create 10 short questions for the chosen subjects. Have a qualified teacher or subject reviewer check each explanation and answer key. Use original content or properly licensed/public-domain sources.
4. **Choose an AI provider only after a cost check.** Compare free trial limits, per-token pricing, data handling, age restrictions, and regional availability. A free tier can change or end; do not promise zero running cost.
5. **If using an AI API, call it only from a server.** Never place a secret API key in `study.html`, JavaScript, GitHub, or a public browser bundle. Use server-side environment secrets, strict rate limits, request-size limits, abuse controls, and a small spending cap.
6. **Keep the first test data-minimal.** Do not ask for a child's full name, phone number, school, exact address, or sensitive information. Avoid persistent student accounts until guardian/child privacy requirements and retention rules are reviewed.
7. **Add answer feedback.** Offer “Helpful”, “Not helpful”, and “Report a problem”. For the first pilot, feedback can be collected without identifying details and reviewed manually.
8. **Test before inviting learners.** Check correct answers, uncertain answers, harmful requests, prompt injection, rate limits, API failure, slow network, and mobile accessibility. Do not launch if safety or cost controls fail.

## Minimum acceptance checklist

- [ ] Page works at common Android phone widths.
- [ ] Level, subject, and language are included in the generated request.
- [ ] Empty questions produce a clear validation message.
- [ ] Copy failure has a usable manual-copy fallback.
- [ ] Sample explanations and answer keys are teacher-reviewed.
- [ ] AI responses are labelled as AI-generated and may be wrong.
- [ ] The page tells learners not to enter personal or sensitive details.
- [ ] Any API key remains server-side and is absent from repository history.
- [ ] Rate limits and a hard spending cap are tested before external access.
- [ ] Privacy notice, child-safety review, and support/reporting route are ready before any child-facing live pilot.

## Android-first workflow

Use GitHub's mobile website or app to review files and this checklist. Make one small change at a time, preview the page in a mobile browser, and keep a short list of observed bugs. Avoid editing large HTML files on a phone when a small, isolated change will do.

## What this pilot does not include

No live AI integration, login, database, saved learning history, payment, subscription, teacher marketplace, voice/image input, or promise of continuous availability. Those are later milestones that require separate design, security, cost, and testing work.

## Next decision gate

Proceed to a live AI test only after the static page and reviewed sample lessons pass the checklist, and after a provider and server option have been selected with a documented maximum monthly spend. If no budget is available, continue with the static, copy-to-ChatGPT learning flow and user testing rather than exposing a secret key.
