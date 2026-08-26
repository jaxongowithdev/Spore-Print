# Kiln Slip

An offline memory-training studio for clay. Build **kilns** around one topic, file **wares** with an anchor picture, then run a **fire** that queues your weakest wares first.

**App Name:** Kiln Slip
**Subtitle:** Clay memory, offline
**Category:** Education
**Bundle ID:** com.app.kilnslip.build
**Database:** `kiln_slip.db`

## Shape of the app

A floating kiln-shelf dock with five labelled tabs. Content is laid out as kiln-box cards on grog clay with glaze drips — Cormorant Garamond for headings, Karla for body.

- **Studio** — dashboard: wares-in-the-kiln hero, stat stamps, kiln strip, fire call-to-action, studio note
- **Kilns** — grid of kiln tickets with arch fill, filterable by track
- **Fire** — pick a source and run length, flip wares, grade yourself, get a run score
- **Glaze** — recall spread, breakdown by track and ware type, total reps
- **Cupboard** — appearance, JSON export/restore, recall-level glossary, privacy

Secondary screens: fire queue (starred wares), move log (reassign timeline), search, ware detail, kiln detail, forms, onboarding.

## Domain

| Concept | Meaning |
| --- | --- |
| Kiln | One themed set of wares (code, track, stage, target count) |
| Ware | One slip: front question, anchor answer, type, tags, photo |
| Recall level | Leather → Bone → Bisque → Gloss, or Dunt when missed |
| Reps | How many times the ware has been graded in a fire |
| Move log | Every reassign of a ware between kilns |

Listing copy lives in `meta-data-apple-store.txt`.

```bash
cd example
flutter run
```
