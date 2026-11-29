---
name: add
description: >
  Capture a task with routing. Use only when `pos add` cannot route it: the input is
  ambiguous, spans blocks, or needs a due date inferred. Otherwise tell the user to run `pos add`.
---

## First: should this run at all?

`pos add "text"` and `pos add <block> "text"` are plain shell and cost nothing. If the input is unambiguous, say so and use that instead. This skill is for what shell cannot do:

- the block is unclear ("sort out the lease paperwork")
- a due date is implied but not stated ("before registration closes")
- the sentence holds several tasks
- the task belongs inside a project, not the daily file

## Then
1. Pick the block: Home, Money, Build or Self.
2. Resolve an implied due date. Deadline items (taxes, insurance, medical, legal) are exempt from the Start Here cap.
3. Split compound input into separate items.
4. Append each to today's `tasks/YYYY-MM-DD.md` under its block. Create the file with the standard skeleton if it is missing.
5. If it belongs to a project, add one line that names the project and let that project's own notes hold the detail.

Confirm in one line, for example `→ Money · due Jan 20`.
