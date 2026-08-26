# Quarry Card

An offline memory-training notebook for geology class. Build **sites** around one topic, file **chips** with an anchor picture, then run a **split** that queues your weakest chips first.

**App Name:** Quarry Card
**Subtitle:** Rock & mineral memory, offline
**Category:** Education
**Bundle ID:** com.app.quarrycard.build
**Database:** `quarry_card.db`

## Shape of the app

A flush granite tab bar with five labelled tabs. Content is laid out as stratum slips with a colour band on a field-notebook grid — Syne for headings, IBM Plex Sans for body.

- **Field** — dashboard: chips-in-notebook hero, stat blocks, site strip, split call-to-action, field note
- **Sites** — grid of site tickets with fill meters, filterable by track
- **Split** — pick a source and run length, flip chips, grade yourself, get a run score
- **Assay** — recall spread, breakdown by track and chip type, total reps
- **Shed** — appearance, JSON export/restore, recall-level glossary, privacy

Secondary screens: split queue (starred chips), shift log (reassign timeline), search, chip detail, site detail, forms, onboarding.

## Domain

| Concept | Meaning |
| --- | --- |
| Site | One themed set of chips (code, track, stage, target count) |
| Chip | One slip: front question, anchor answer, type, tags, photo |
| Recall level | Chip → Split → Face → Core, or Shatter when missed |
| Reps | How many times the chip has been graded in a split |
| Shift log | Every reassign of a chip between sites |

Listing copy lives in `meta-data-apple-store.txt`.

```bash
cd example
flutter run
```
