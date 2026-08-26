# Crumb Bench

An offline memory-training bench for bakers. Build **batches** around one topic, file **cards** with an anchor picture, then run the **oven** that queues your weakest cards first.

**App Name:** Crumb Bench
**Subtitle:** Bread & bake memory, offline
**Category:** Education
**Bundle ID:** com.app.crumbbench.build
**Database:** `crumb_bench.db`

## Shape of the app

A grounded baker's-shelf tab bar with five labelled tabs. Content is laid out as ticket-style slips with a colour stripe on a flour-paper background — Fraunces for headings, Figtree for body.

- **Bench** — dashboard: cards-on-bench hero, stat tickets, batch strip, oven call-to-action, baker’s note
- **Batches** — grid of batch tickets with fill meters, filterable by track
- **Oven** — pick a source and run length, flip cards, grade yourself, get a run score
- **Yield** — recall spread, breakdown by track and card type, total reps
- **Pantry** — appearance, JSON export/restore, recall-level glossary, privacy

Secondary screens: oven queue (starred cards), shift log (reassign timeline), search, card detail, batch detail, forms, onboarding.

## Domain

| Concept | Meaning |
| --- | --- |
| Batch | One themed set of cards (code, track, stage, target count) |
| Card | One slip: front question, anchor answer, type, tags, photo |
| Recall level | Mix → Proof → Bake → Crumb, or Collapsed when missed |
| Reps | How many times the card has been graded in the oven |
| Shift log | Every reassign of a card between batches |

Listing copy lives in `meta-data-apple-store.txt`.

```bash
cd example
flutter run
```
