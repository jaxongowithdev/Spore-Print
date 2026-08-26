# Skip Morse

An offline memory-training shack for ham radio. Build **nets** around one topic, file **calls** with an anchor picture, then run a **key** that queues your weakest calls first.

**App Name:** Skip Morse
**Subtitle:** Ham memory, offline
**Category:** Education
**Bundle ID:** com.app.skipmorse.build
**Database:** `skip_morse.db`

## Shape of the app

A flush radio-faceplate dock with five labelled tabs. Content is laid out as chassis cards on panel cream with CRT scanlines — Oxanium for headings, IBM Plex Sans for body.

- **Shack** — dashboard: calls-on-the-net hero, stat stamps, net strip, key call-to-action, shack note
- **Nets** — grid of net tickets with S-meter fill, filterable by track
- **Key** — pick a source and run length, flip calls, grade yourself, get a run score
- **Meter** — recall spread, breakdown by track and call type, total reps
- **Cabinet** — appearance, JSON export/restore, recall-level glossary, privacy

Secondary screens: key queue (starred calls), move log (reassign timeline), search, call detail, net detail, forms, onboarding.

## Domain

| Concept | Meaning |
| --- | --- |
| Net | One themed set of calls (code, track, stage, target count) |
| Call | One slip: front question, anchor answer, type, tags, photo |
| Recall level | Hash → Fade → Copy → Solid, or QRM when missed |
| Reps | How many times the call has been graded on the key |
| Move log | Every reassign of a call between nets |

Listing copy lives in `meta-data-apple-store.txt`.

```bash
cd example
flutter run
```
