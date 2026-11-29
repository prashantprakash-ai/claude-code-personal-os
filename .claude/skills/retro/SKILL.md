---
name: retro
description: >
  Weekly self-improvement pass. Reads the week's corrections and logs, then edits the
  other skill files so corrections become default behaviour. Appends to the Learning Log.
  Use on /retro or "weekly retro".
---

This skill edits the other skills from the week's corrections. It runs once a week and rewrites them, so it is worth running on a stronger model.

## Read first, in this order
1. The Learning Log at the bottom of this file. What was already tried? Do not repeat a change that was made and reverted.
2. `memory/feedback_*.md`: every correction you gave. These are the spec.
3. `memory/daily/` for the last 7 days.
4. `memory/weekly/YYYY-W##.md` for the current week.
5. `tasks/` for the last 7 days: what got done and what was carried.

## Produce four things

### 1. Did the week move?
Per metric you track: direction and size. If nothing was reported, write "not reported" and move on.

### 2. Where did the setup fail?
Concrete, from the files:
- Tasks carried 3 or more days with no action: wrong task, wrong framing or wrong block.
- Items dropped that should not have been.
- Tasks created from noise that should have been filtered.
- Start Here over 3 most days: the cap is ignored, or it is wrong.

### 3. Edit the skills
For each correction in `feedback_*.md` that is not yet reflected in behaviour, edit the relevant `SKILL.md` so it becomes the default. Examples:
- You keep moving Home items to Money: fix the block keywords.
- You keep deleting a section from the task file: remove it from `morning/SKILL.md`.
- The same recurring item gets added by hand: add it to Recurring.

Rules for editing:
- One change per observed pattern. No speculative edits.
- Change the skill, not only a memory note.
- If a correction contradicts an earlier entry in the Learning Log, say so and ask. Do not flip back and forth.

### 4. One capability, at most
Propose at most one addition for the coming week. The usual failure of a setup like this is building ten things and using none.

## Cost note
This is the only skill allowed to read broadly across the week. Read the 7 daily files and the task files, not the whole repo. No subagents.

## Then append to the Learning Log
Newest entry at the bottom, four lines each.

---

# Learning Log

<!--
## YYYY-MM-DD (week YYYY-W##)
- **Observed:** the pattern seen in the data
- **Changed:** exact file and what was edited
- **Watch:** what should look different next week
-->
