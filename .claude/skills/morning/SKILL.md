---
name: morning
description: >
  Write today's plan. Carries forward open items from the last plan, applies your
  inline notes, and writes tasks/YYYY-MM-DD.md in topic blocks. Use on /morning,
  "plan my day" or "what's on today".
---

Write today's plan to `tasks/YYYY-MM-DD.md`. One model pass. No subagents.

If you work in the evening, run this in the evening. "Morning" is the name, not the time.

## Cost contract
- No subagents.
- Output at most 150 lines. Start Here at most 3 items.
- Do not read topic files unless a task needs that topic.

## Step 1: date and lookback
Run `date +%Y-%m-%d` for today's date. If `tasks/<today>.md` exists, this is a re-run: start from its `Updated:` time. Otherwise find the newest earlier file in `tasks/`, capped at 3 days back.

## Step 2: carry forward
Read the newest earlier task file and apply the annotation rules in `CLAUDE.md`:
- "ignoring", "not doing", "FYI only": drop it and list it under `✕ Dropped`.
- "done", "handled", "paid", "filed": `[x]`, do not carry it.
- "waiting on X": carry as `[ ]` and refresh the Action line.
- "will do Monday": defer to that date.

Prune hard. The file is a plan, not an archive. Anything untouched for 14 days goes to `archive/` with one line saying why.

## Step 3: optional inputs
If you have connected mail or calendar tools, make one search of each in a single turn. Create a task only for a real due date, a payment, an appointment, an enrollment, a renewal or a document request. Never create one from promotions, newsletters, social notifications, receipts or statements with nothing due. Log those under `✕ Dropped`.

Without connectors, skip this step. The plan still works from your own notes.

## Step 4: write the file

```markdown
# <Weekday> <Mon DD, YYYY>
*Updated: HH:MM*

## Start Here          <!-- at most 3; deadline items are exempt -->
- [ ] 🔴 **<task>** · <why it is today>
  *Action:* <the single next physical step>

## ◆ Home
## ◆ Money
## ◆ Build
## ◆ Self

## ✕ Dropped
| Item | Why dropped |

## Recurring
```

Every task gets exactly one block. Every Start Here item gets an `*Action:*` line that names the next physical step. A task that belongs to a project names the project and stops there.

## Step 5: close
Append one line to `memory/daily/YYYY-MM-DD.md`. Print the Start Here items and the count per block, and nothing else.
