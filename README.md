# Cedar Notch

An offline memory-training shop for joinery. Build **racks** around one topic, file **marks** with an anchor picture, then run a **plane** that queues your weakest marks first.

**App Name:** Cedar Notch
**Subtitle:** Joinery memory, offline
**Category:** Education
**Bundle ID:** com.app.cedarnotch.build
**Database:** `cedar_notch.db`

## Shape of the app

A flush stained-wood dock with five labelled tabs. Content is laid out as plank cards on kraft paper with a grain wash — Newsreader for headings, Manrope for body.

- **Shop** — dashboard: marks-on-the-rack hero, stat stamps, rack strip, plane call-to-action, shop note
- **Racks** — grid of rack tickets with fill diamonds, filterable by track
- **Plane** — pick a source and run length, flip marks, grade yourself, get a run score
- **Stock** — recall spread, breakdown by track and mark type, total reps
- **Loft** — appearance, JSON export/restore, recall-level glossary, privacy

Secondary screens: plane queue (starred marks), move log (reassign timeline), search, mark detail, rack detail, forms, onboarding.

## Domain

| Concept | Meaning |
| --- | --- |
| Rack | One themed set of marks (code, track, stage, target count) |
| Mark | One slip: front question, anchor answer, type, tags, photo |
| Recall level | Rough → Fair → Tight → True, or Slip when missed |
| Reps | How many times the mark has been graded in a plane |
| Move log | Every reassign of a mark between racks |

Listing copy lives in `meta-data-apple-store.txt`.

```bash
cd example
flutter run
```
