---
name: jira
description: Sample tool file for a work tool. How to read and update tickets. Read it before any ticket task.
type: reference
---
# Jira (work example)

- **Connection:** the Jira tool connected to Claude Code (check `claude mcp list`), or the browser if no tool is connected. Sign-in is yours. Claude never types or reads the password.
- **Read first:** search by ticket key (for example `DEMO-123`) or by "assigned to me, not done" before proposing any change.
- **Rules:** read only unless asked. Show the exact comment or status change and get a yes before posting or moving a ticket. Never paste ticket contents into a public place.
- **Notes:** the board's "Review" column means waiting on someone else, so carry it as a waiting item in `tasks/`.
