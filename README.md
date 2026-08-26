# Brass Atlas

An offline memory-training chart for places. Build **sheets** around one topic, file **pins** with an anchor picture, then run a **plot** that queues your weakest pins first.

**App Name:** Brass Atlas
**Subtitle:** Place memory, offline
**Category:** Education
**Bundle ID:** com.app.brassatlas.build
**Database:** `brass_atlas.db`

## Shape of the app

A flush chart rail with five labelled tabs. Content is laid out as tight-cornered slips on aged paper with a map grid — Fraunces for headings, Figtree for body.

- **Chart** — dashboard: pins-on-sheet hero, stat stamps, sheet strip, plot call-to-action, chart note
- **Sheets** — grid of sheet tickets with fill meters, filterable by track
- **Plot** — pick a source and run length, flip pins, grade yourself, get a run score
- **Scale** — recall spread, breakdown by track and pin type, total reps
- **Desk** — appearance, JSON export/restore, recall-level glossary, privacy

Secondary screens: plot queue (starred pins), shift log (reassign timeline), search, pin detail, sheet detail, forms, onboarding.

## Domain

| Concept | Meaning |
| --- | --- |
| Sheet | One themed set of pins (code, track, stage, target count) |
| Pin | One slip: front question, anchor answer, type, tags, photo |
| Recall level | Fog → Bear → Fix → Survey, or Lost when missed |
| Reps | How many times the pin has been graded in a plot |
| Shift log | Every reassign of a pin between sheets |

Listing copy lives in `meta-data-apple-store.txt`.

```bash
cd example
flutter run
```
