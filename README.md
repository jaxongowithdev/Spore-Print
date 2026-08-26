# Hive Comb

An offline memory-training yard for the apiary. Build **hives** around one topic, file **cells** with an anchor picture, then run a **smoke** that queues your weakest cells first.

**App Name:** Hive Comb
**Subtitle:** Apiary memory, offline
**Category:** Education
**Bundle ID:** com.app.hivecomb.build
**Database:** `hive_comb.db`

## Shape of the app

A floating honeycomb pill dock with five labelled tabs. Content is laid out as round wax cards on wax paper with a comb wash — Fraunces for headings, Nunito for body.

- **Yard** — dashboard: cells-in-the-hive hero, stat stamps, hive strip, smoke call-to-action, yard note
- **Hives** — grid of hive tickets with fill hexes, filterable by track
- **Smoke** — pick a source and run length, flip cells, grade yourself, get a run score
- **Flow** — recall spread, breakdown by track and cell type, total reps
- **Shed** — appearance, JSON export/restore, recall-level glossary, privacy

Secondary screens: smoke queue (starred cells), move log (reassign timeline), search, cell detail, hive detail, forms, onboarding.

## Domain

| Concept | Meaning |
| --- | --- |
| Hive | One themed set of cells (code, track, stage, target count) |
| Cell | One slip: front question, anchor answer, type, tags, photo |
| Recall level | Drawn → Nectar → Capped → Cured, or Rob when missed |
| Reps | How many times the cell has been graded in a smoke |
| Move log | Every reassign of a cell between hives |

Listing copy lives in `meta-data-apple-store.txt`.

```bash
cd example
flutter run
```
