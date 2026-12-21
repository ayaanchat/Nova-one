# NOVA ONE — Research-backed education roadmap

**Status:** Internal planning document. This is not a claim that the listed features are live, legally reviewed, or curriculum-complete.

## 1. Product decision

Build NOVA ONE as an education-support product first. Do not activate the former mobility, food, shopping, marketplace, or person-to-person service concepts in the education MVP.

The first release should prove that a learner can:
1. Select a learning stage, board or course, subject, and preferred language.
2. Ask a study question without sharing unnecessary personal information.
3. receive a level-appropriate explanation, a worked example, and practice questions.
4. Check learning with a short quiz and report an incorrect or unsafe answer.
5. Find the official textbook or learning resource used to support the answer.

An AI assistant is a learning aid, not a replacement for teachers, accredited qualifications, official exam authorities, or professional advice.

## 2. Evidence and design implications

### National Education Policy 2020
The Ministry of Education's NEP 2020 describes a flexible, multilingual approach and supports learning materials in home, local, and regional languages where possible. It also describes the 5+3+3+4 school-stage structure.

**Product implication:** Hindi, Marathi, and English are sensible initial interface and explanation languages, but every language must be tested for subject accuracy. Do not translate technical terms mechanically; show the original term with a clear explanation when useful.

Official source: https://www.education.gov.in/sites/upload_files/mhrd/files/NEP_Final_English.pdf

### National Curriculum Framework for School Education 2023
NCERT's NCF-SE 2023 is the relevant national framework for school-stage curriculum goals, competencies, pedagogy, and assessment. It supports moving beyond rote memorisation toward conceptual understanding and competency-based learning.

**Product implication:** organise content by stage, board, subject, chapter, and learning outcome—not just by a generic subject dropdown. Any syllabus mapping must identify the exact edition/year and state-board variation. Do not label content "NCERT-aligned" or "Maharashtra Board-aligned" until it has been mapped and reviewed.

Official source: https://www.ncf.ncert.gov.in/ncf-se-2023

### Digital Personal Data Protection Act, 2023
Section 9 of the Act sets out special obligations for processing children's personal data, including verifiable parental consent before processing, restrictions related to a child's well-being, and restrictions on tracking/behavioural monitoring and targeted advertising, subject to statutory provisions and applicable rules/exemptions.

**Product implication:** do not collect student names, exact birth dates, phone numbers, school names, location, photos, voice recordings, or persistent learning profiles in the first public prototype. Before any child-facing account or data collection is enabled, obtain a current legal review of the Act, commencement notifications, rules, exemptions, and the product's exact data flows. This document is not legal advice.

Official Act: https://www.meity.gov.in/static/uploads/2024/02/Digital-Personal-Data-Protection-Act-2023.pdf

## 3. Recommended pilot scope

Start with a small, reviewable pilot rather than promising every course.

**Recommended first pilot:**
- Learners: Classes 6–8 initially, then Classes 9–10 after review.
- Subjects: Mathematics and Science.
- Languages: Hindi and Marathi first, with English available as a comparison/learning language.
- Geography/board: one clearly identified Maharashtra State Board syllabus edition for the first mapped content set.
- Input: text questions only.
- Output: explanation, one worked example, three practice questions, answer explanations, and source/uncertainty note.
- Access: invite-only test with adult/teacher-supervised participants; no public child accounts until privacy and consent design is reviewed.

This is a recommendation for validation, not a claim that the pilot has started or that the content is ready.

## 4. Learning answer quality standard

Every generated learning response should aim to include:
1. **Direct answer:** respond to the actual question.
2. **Level fit:** use vocabulary and depth appropriate to the selected class/course.
3. **Concept:** explain why the answer is correct, not only what it is.
4. **Worked example:** show each step and units where relevant.
5. **Practice:** give three questions of increasing difficulty.
6. **Feedback:** explain the correct answer and common misconception.
7. **Sources:** point to the relevant official textbook/chapter or reliable reference when available.
8. **Uncertainty:** say when the syllabus, source, or answer has not been verified.

For calculations, show the method and check the result. For science, distinguish established facts from simplified models. Never invent textbook page numbers, citations, exam dates, or official claims.

## 5. Safety, privacy, and trust gates

Before any public child-facing launch:
- Map every data field, purpose, storage location, retention period, and third-party processor.
- Minimise collection; do not use student data for targeted advertising.
- Obtain legal advice on parental consent and applicable DPDP requirements.
- Publish a plain-language privacy notice and a deletion/contact process.
- Add age-appropriate responses and safeguards for distress, abuse, self-harm, medical, and other high-risk topics.
- Provide a visible "report an incorrect or unsafe answer" path and a human review process.
- Do not use student prompts to train or fine-tune models unless a separate lawful basis, notice, and consent process has been reviewed.
- Do not expose API keys in browser code or public repositories.

## 6. Cost and technical gates

A zero-cost prototype can validate navigation and learning flows, but reliable live AI tutoring is not automatically free.

Before enabling live AI:
- Compare provider pricing and terms; estimate cost per question and per active learner.
- Set daily usage limits, abuse protection, and a spending ceiling.
- Keep provider credentials on a server-side component, never in client-side HTML/JavaScript.
- Test latency, failure handling, rate limits, backups, and support burden.
- Do not promise "24×7" availability until monitoring and service capacity have been demonstrated.
- Do not launch paid plans until actual unit economics, taxes, refunds, support, and cancellation are understood.

## 7. Pilot measurement

Use a small supervised sample and measure:
- Baseline quiz score and a comparable follow-up quiz score.
- Percentage of answers rated understandable by learners/teachers.
- Factual error and unsafe-answer reports per 100 responses.
- Completion of practice questions.
- Response time and failure rate.
- Cost per learner and cost per useful learning session.
- Teacher/parent feedback and accessibility issues.

Do not treat downloads, sign-ups, or question volume alone as proof of learning impact.

## 8. Work sequence

1. Confirm the first pilot class range, board, subjects, and languages with teachers/learners.
2. Create a syllabus map with official source links and edition/year.
3. Prepare a small set of teacher-reviewed benchmark questions and expected answer outlines.
4. Improve the prototype's course selection and answer-quality prompt against those benchmarks.
5. Run manual usability and accuracy reviews.
6. Design privacy, child-safety, and server-side AI architecture.
7. Estimate operating cost and decide whether a sustainable free/low-cost pilot is possible.
8. Only after the gates pass, request owner approval for a limited live pilot.

## 9. Current implementation boundary

The current repository contains a static study-page prototype that prepares a prompt for use in an external AI service. It is not an in-app AI tutor, does not provide persistent learner accounts or saved progress, and is not a 24×7 production service. Keep all public copy aligned with this reality until implementation and testing prove otherwise.

## 10. Reference sources

- Ministry of Education — National Education Policy 2020: https://www.education.gov.in/sites/upload_files/mhrd/files/NEP_Final_English.pdf
- NCERT — National Curriculum Framework for School Education 2023: https://www.ncf.ncert.gov.in/ncf-se-2023
- Ministry of Electronics and Information Technology — Digital Personal Data Protection Act, 2023: https://www.meity.gov.in/static/uploads/2024/02/Digital-Personal-Data-Protection-Act-2023.pdf
