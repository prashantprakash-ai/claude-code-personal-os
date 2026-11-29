# How memory works here

## Two tiers

**L1: `memory/MEMORY.md`.** Loads at the start of every session. One line per fact or pointer, under about 80 lines. The test: would it be embarrassing if Claude got this wrong? If yes, it goes here.

**L2: topic files.** Loaded only when a session is about that topic. Examples live in `memory/`: `projects.md` shows the shape. Add `home.md`, `money.md`, `health.md` and so on as you need them.

## Corrections: `feedback_*.md`

Every time you correct how Claude works, save it in this shape:

```markdown
---
name: short-name
description: one line
type: feedback
---
The rule.

**Why:** what happened that made you say it.
**How to apply:** when and how to act on it.
```

`/retro` reads these once a week and edits the skill files, so a correction turns into default behaviour. The "Why" matters most. A rule with no reason gets applied badly at the edges.

## Daily and weekly

- `memory/daily/YYYY-MM-DD.md` is appended during the session.
- `memory/weekly/YYYY-W##.md` is added to by `/wrap` and summarised by `/retro`.
- `MEMORY.md` gets one pointer line per day under "Daily context".

## What not to save

- Anything the repo already records: folder layout, file contents, git history.
- Anything that only matters to the current conversation.
- Work or employer data.
- Secret values. Save the variable name.
- Whole documents. Save the fact and the path.

## Maintenance

- A wrong memory gets deleted, not corrected beside the old one.
- A duplicate gets merged into the older file.
- L1 over 80 lines: push detail down to L2 and keep the pointer.
- Files untouched for a year go to `archive/`.
