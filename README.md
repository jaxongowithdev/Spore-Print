# Kelp Field

An offline memory-training pool for the shore. Build **pools** around one topic, file **specs** with an anchor picture, then run a **dive** that queues your weakest specs first.

**App Name:** Kelp Field
**Subtitle:** Tidepool memory, offline
**Category:** Education
**Bundle ID:** com.app.kelpfield.build
**Database:** `kelp_field.db`

## Shape of the app

A floating stadium dock with five labelled tabs. Content is laid out as round-cornered cards on salt-mint paper with faint waves — Literata for headings, Nunito Sans for body.

- **Shore** — dashboard: specs-in-pool hero, stat rings, pool strip, dive call-to-action, shore note
- **Pools** — grid of pool tickets with fill meters, filterable by track
- **Dive** — pick a source and run length, flip specs, grade yourself, get a run score
- **Tide** — recall spread, breakdown by track and spec type, total reps
- **Hut** — appearance, JSON export/restore, recall-level glossary, privacy

Secondary screens: dive queue (starred specs), shift log (reassign timeline), search, spec detail, pool detail, forms, onboarding.

## Domain

| Concept | Meaning |
| --- | --- |
| Pool | One themed set of specs (code, track, stage, target count) |
| Spec | One slip: front question, anchor answer, type, tags, photo |
| Recall level | Drift → Soak → Hold → Root, or Wash when missed |
| Reps | How many times the spec has been graded in a dive |
| Shift log | Every reassign of a spec between pools |

Listing copy lives in `meta-data-apple-store.txt`.

```bash
cd example
flutter run
```
