# Nexus
BARC CSE and UPSC practice for three study partners. Panda and Shih Tzu have both tracks; Bat has BARC only.

## Hosting
GitHub Pages: Settings → Pages → Deploy from a branch → main, / (root).
The browser saves scores and study logs locally. This site does not upload personal records, and profiles are selectors, not secure accounts. Shared cross-device scores will require a separate authenticated backend.

## Daily quiz updates
Append a quiz to daily-quizzes.json (do not remove or change previously published IDs, questions or keys, to preserve score history). Example:
```json
[{"id":"daily-2026-12-22-barc","title":"C practice","mode":"BARC","q":[["Topic","Question",["Option 1","Option 2","Option 3","Option 4"],0,"Explanation","Optional code"]]}]
```
Modes: BARC, GS, CSAT. Key is zero-based (0–3); blanks score zero. All questions should be original, accurate and based on confirmed learning updates. Do not commit personal scores, notes, credentials or private information.
New quizzes become available after Pages deployment. The original starter sets are embedded in index.html. Study log can generate topic-matched sets from the available library or import new JSON.

## Pre-quiz study resources
Each quiz opens a preparation screen. Add a resources array to daily quiz objects, for example `"resources":[{"title":"Relevant verified lesson","url":"https://..."}]`. Use real HTTPS links to free relevant materials, or `resources.html#c-basics`, `#c-types`, `#polity`, `#csat` on that resource page. The timer starts only when the student confirms the start. Existing quizzes without resource metadata get relevant starter links or an exam-specific fallback.

## Previous-year questions (PYQs)
Prioritize as many verified topic-relevant previous-year questions as possible in each new quiz, filling remaining slots with original questions. Prefer official UPSC GS I/CSAT papers for UPSC, and verified BARC memory-based or relevant GATE CSE papers for BARC preparation. Never label GATE questions as BARC questions. Do not introduce unstudied concepts merely to reach a PYQ count. Respect copyright; adapt/paraphrase when needed and label the adaptation accurately. Validate the year, paper, source, and answer; do not invent provenance.
For each sourced question append a seventh element, after the optional code string (use `""` if no code): `{"exam":"GATE CSE","year":2024,"paper":"CS","question":"Q number if known","kind":"adapted","url":"https://verified-source.example"}`. The example URL is illustrative only; replace it with the actual verified URL. Allowed kinds: `verified` (exact question, where reproduction is permitted), `adapted` (paraphrased or format-adapted from a verified question), `recalled` (verified memory-based attribution, not official). Omit metadata for original practice. Nexus shows exam/year/paper before answering and a clickable source during answer review. Leave earlier quiz IDs and questions unchanged to protect existing attempts.
