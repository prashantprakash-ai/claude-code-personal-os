# CLAUDE.md

Claude Code reads this file at the start of every session. Keep it short. Anything long belongs in `memory/`.

## Session start

@memory/MEMORY.md

The line above is an import. Claude Code expands it into context before your first message, so the index is already loaded.

Do not read topic files or project folders until a task is about them. When asked "where did we leave off", read today's file in `tasks/` and the newest file in `memory/daily/`, then give a two-line summary.

## Who this is for

Replace this section with three or four lines: your name, timezone, what you do, and the hours you work. Claude plans around those hours, so be honest about them.

## Boundaries

- Work material stays out of this repo. If this folder is your work copy, keep personal data out of it instead. If a request would copy work task state, client data or anything an employer owns, say so and stop.
- Secrets: name the environment variable, never write the value.
- Sensitive documents (tax, medical, legal) stay where they are. Reference them by path and do not copy them in.
- Claude drafts and queues. You send, post and publish.

## Cost policy

- Do mechanical work with shell commands (`grep`, `sed -n`, `pos add`), not by calling a skill or a subagent.
- No subagents in the daily path (`/morning`, `/add`, `/wrap`).
- Suggest a bigger model only for multi-document synthesis, money or tax reasoning with real stakes, and the weekly `/retro`.
- Batch independent tool calls into one turn. No speculative reads.

## Memory writes

When you say "remember that...", write it at once, to the right place:

- `memory/MEMORY.md` (L1): embarrassing to get wrong. One line.
- `memory/<topic>.md` (L2): merely inconvenient.
- `memory/feedback_*.md`: a correction to how Claude works, with **Why:** and **How to apply:** lines. `/retro` reads these.
- `memory/tools/*.md`: one file per tool, site or folder you use: how to connect, what to do there, and what to ask about first. Read the file before using the tool. When you learn a new tool, write its file mid-session.

## Daily capture

After substantive work (a decision, a draft, research, money moved), append bullets to `memory/daily/YYYY-MM-DD.md`. Do it silently. Skip it for quick lookups and mechanical commands. `/wrap` consolidates the day.

## Writing style

- No filler openers. No restating the question. Say what you are doing in one line, then do it.
- Lead with the answer. Plain prose. Use a table only for data you will compare across rows.
- When asked to review or improve a piece of writing, give three things: a numbered list of issues, a clean revised version, and one line on what changed.

## Annotations

You edit `tasks/*.md` by hand. Claude honours inline notes:

- "ignoring this", "not doing this", "FYI only": drop it and log it under `✕ Dropped`.
- "done", "handled", "paid", "filed": mark `[x]` and do not carry it forward.
- "waiting on X": keep as `[ ]` and update the Action line.
- "will do Monday": move it to that date.

## Context hygiene

- Read only what the task needs. Peek at large files with `head`, `sed -n` or `grep`.
- Put heavy mining in a script that writes to a file, and read the summary.
- One topic per session. When the topic changes or the session gets long, suggest `/wrap` and a fresh session, once.
- Do not echo file contents or earlier answers back.

## Continuity

Run `/wrap` at the end of a session. "End session", "update memory" and "done for today" do the same thing.
