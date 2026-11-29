---
name: wrap
description: >
  End-of-day close-out. Consolidates the day into memory, updates the weekly summary,
  and leaves tomorrow clean. Use on /wrap, "end session", "update memory" or "done for today".
---

One model pass. No subagents. Keep terminal output to three lines.

## 1. Read today
- `tasks/YYYY-MM-DD.md`
- `memory/daily/YYYY-MM-DD.md`, which may already hold notes from the session

## 2. Consolidate
- Append the day's substance to `memory/daily/YYYY-MM-DD.md`: decisions, people, projects touched, documents filed.
- Route durable facts to the right topic file in `memory/`. A fact goes to a topic file; a day's events stay in `daily/`.
- Add one line under "Daily context" in `memory/MEMORY.md`.
- Update `memory/weekly/YYYY-W##.md` (ISO week): add today under Days and refresh Topics and Projects active.
- If you corrected Claude's behaviour today, write or update a `memory/feedback_*.md` with **Why:** and **How to apply:** lines. `/retro` depends on these.

## 3. Leave tomorrow clean
- Mark what slipped and why, in one clause.
- Refresh "Open loops" in `memory/MEMORY.md`: things waiting on someone else, with dates.
- Keep `MEMORY.md` under about 80 lines. Past that, move detail to a topic file and keep the pointer.

## 4. Report
Three lines at most: what closed, what slipped, what is waiting on someone else.
