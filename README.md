# Nexus
BARC CSE and UPSC practice for three study partners. Sangami and Vasuki have both tracks; Priya has BARC only.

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
