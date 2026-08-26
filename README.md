# Spore Print

An offline memory-training glade for fungi. Build **patches** around one topic, file **finds** with an anchor picture, then run a **key** that queues your weakest finds first.

**App Name:** Spore Print
**Subtitle:** Forage memory, offline
**Category:** Education
**Bundle ID:** com.app.sporeprint.build
**Database:** `spore_print.db`

## Shape of the app

A floating satchel-pill dock with five labelled tabs. Content is laid out as mushroom-cap cards on pale lichen with spore rings — Fraunces for headings, Figtree for body.

- **Glade** — dashboard: finds-in-the-glade hero, stat discs, patch strip, key call-to-action, glade note
- **Patches** — grid of patch tickets with ring fill, filterable by track
- **Key** — pick a source and run length, flip finds, grade yourself, get a run score
- **Print** — recall spread, breakdown by track and find type, total reps
- **Satchel** — appearance, JSON export/restore, recall-level glossary, privacy

Secondary screens: key queue (starred finds), move log (reassign timeline), search, find detail, patch detail, forms, onboarding.

## Domain

| Concept | Meaning |
| --- | --- |
| Patch | One themed set of finds (code, track, stage, target count) |
| Find | One card: front question, anchor answer, type, tags, photo |
| Recall level | Pin → Gill → Veil → Named, or False when missed |
| Reps | How many times the find has been graded in a key |
| Move log | Every reassign of a find between patches |

Listing copy lives in `meta-data-apple-store.txt`.

```bash
cd example
flutter run
```
