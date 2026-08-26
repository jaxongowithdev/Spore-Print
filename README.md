# Quoin Press

An offline memory-training shop for type. Build **galleys** around one topic, file **sorts** with an anchor picture, then run a **proof** that queues your weakest sorts first.

**App Name:** Quoin Press
**Subtitle:** Type memory, offline
**Category:** Education
**Bundle ID:** com.app.quoinpress.build
**Database:** `quoin_press.db`

## Shape of the app

A flush chase rail with five labelled tabs. Content is laid out as galley cards on cotton paper with hairline rules — Libre Bodoni for headings, IBM Plex Sans for body.

- **Stone** — dashboard: sorts-on-the-stone hero, stat slugs, galley strip, proof call-to-action, shop note
- **Galleys** — grid of galley tickets with platen fill, filterable by track
- **Proof** — pick a source and run length, flip sorts, grade yourself, get a run score
- **Impression** — recall spread, breakdown by track and sort type, total reps
- **Chase** — appearance, JSON export/restore, recall-level glossary, privacy

Secondary screens: proof queue (starred sorts), move log (reassign timeline), search, sort detail, galley detail, forms, onboarding.

## Domain

| Concept | Meaning |
| --- | --- |
| Galley | One themed set of sorts (code, track, stage, target count) |
| Sort | One slip: front question, anchor answer, type, tags, photo |
| Recall level | Fresh → Set → Proofed → Printed, or Pied when missed |
| Reps | How many times the sort has been graded in a proof |
| Move log | Every reassign of a sort between galleys |

Listing copy lives in `meta-data-apple-store.txt`.

```bash
cd example
flutter run
```
