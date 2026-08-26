# Lumen Tray

An offline memory-training lab for the darkroom. Build **trays** around one topic, file **frames** with an anchor picture, then run an **expose** that queues your weakest frames first.

**App Name:** Lumen Tray
**Subtitle:** Darkroom memory, offline
**Category:** Education
**Bundle ID:** com.app.lumentray.build
**Database:** `lumen_tray.db`

## Shape of the app

A floating film-strip dock with five labelled tabs. Content is laid out as film-window cards on gelatin paper with grain — DM Serif Display for headings, Atkinson Hyperlegible for body.

- **Lab** — dashboard: frames-in-tray hero, stat stamps, tray strip, expose call-to-action, lab note
- **Trays** — grid of tray tickets with fill arcs, filterable by track
- **Expose** — pick a source and run length, flip frames, grade yourself, get a run score
- **Density** — recall spread, breakdown by track and frame type, total reps
- **Locker** — appearance, JSON export/restore, recall-level glossary, privacy

Secondary screens: expose queue (starred frames), shift log (reassign timeline), search, frame detail, tray detail, forms, onboarding.

## Domain

| Concept | Meaning |
| --- | --- |
| Tray | One themed set of frames (code, track, stage, target count) |
| Frame | One slip: front question, anchor answer, type, tags, photo |
| Recall level | Latent → Dip → Rinse → Print, or Burn when missed |
| Reps | How many times the frame has been graded in an expose |
| Shift log | Every reassign of a frame between trays |

Listing copy lives in `meta-data-apple-store.txt`.

```bash
cd example
flutter run
```
