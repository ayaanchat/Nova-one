# NOVA ONE Education MVP — Live Launch Gates

**Goal:** launch a small, honest, low-cost education pilot before expanding to every class, syllabus, and competitive exam.

## What exists today

- `study.html` is a mobile-first study-request prototype.
- A learner can choose a level, board, subject, and response language.
- The page prepares a teaching prompt that the learner copies into ChatGPT.
- It links to DIKSHA, NCERT ePathshala, SWAYAM, and Khan Academy.
- It includes a basic practice question.

This is **not** an embedded AI tutor. The page does not currently authenticate learners, store progress, call an AI API, or provide 24×7 automated answers inside NOVA ONE.

## Fast, safe delivery sequence

### Gate 1 — Publish the static pilot

- [ ] Enable GitHub Pages for the repository's `main` branch and root folder.
- [ ] Confirm HTTPS and test the home page and `study.html` on Android.
- [ ] Test all study links, prompt preparation, copy fallback, and quiz feedback.
- [ ] Add a visible feedback/contact route before inviting a public pilot.
- [ ] Keep the page free; do not collect children's names, phone numbers, or school details.

**Exit condition:** the public HTTPS page loads on a phone and every displayed action behaves as described.

### Gate 2 — Validate learning usefulness

- [ ] Invite a small, supervised pilot group of adult learners/teachers first.
- [ ] Test Hindi, Marathi, and English explanations across a small set of subjects.
- [ ] Ask teachers to review factual accuracy, age suitability, and curriculum alignment.
- [ ] Record only anonymous feedback and bugs; do not collect student personal data.
- [ ] Fix confusing instructions and broken links before widening access.

**Exit condition:** teachers can reproduce the learning flow and report no unresolved high-severity safety or accuracy issue.

### Gate 3 — Add real AI answers

- [ ] Choose an AI provider and confirm its current API terms, pricing, and age-related requirements.
- [ ] Create a backend endpoint; never put an API key in HTML, JavaScript, or a public GitHub repository.
- [ ] Add server-side rate limits, request-size limits, abuse controls, and a clear privacy notice.
- [ ] Add age-appropriate safeguards, teacher/guardian guidance for minors, and a way to report unsafe output.
- [ ] Test costs per lesson and set a hard usage budget before public access.

**Exit condition:** a server-mediated AI answer works without exposing secrets, with documented cost limits and safety checks.

### Gate 4 — Accounts and progress (only when justified)

- [ ] Select and configure a backend such as Supabase only after reviewing its free-tier limits and data terms.
- [ ] Design minimum data collection and role-based access before creating student accounts.
- [ ] Test row-level security with separate learner and administrator accounts.
- [ ] Provide account deletion, data export where appropriate, and a privacy contact.
- [ ] Do not launch subscriptions until real usage costs and willingness to pay are measured.

**Exit condition:** independent security tests pass and the privacy/data-handling process is documented.

## Zero-investment operating rules

- Start with static hosting and existing free educational resources.
- Do not promise unlimited or 24×7 AI usage until capacity and costs are funded.
- Do not claim syllabus coverage until each course/board is reviewed.
- Do not accept payments or sensitive learner information in the prototype.
- Keep third-party partnerships and revenue projections labelled as proposals until agreements exist.

## Immediate owner checklist

1. Enable GitHub Pages in **Settings → Pages** (deploy from `main`, root).
2. Open the generated HTTPS URL on an Android phone.
3. Send the owner the public URL and any visible error; no password or API key is needed.
4. Approve the next backend/API spend only after a costed, tested proposal.

**Current status:** prototype files are in the repository; public hosting, embedded AI, accounts, and live learner operations must each be verified separately.
