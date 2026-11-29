---
name: calendar
description: Sample tool file. How to read and change the calendar. Read it before any scheduling task.
type: reference
---
# Calendar

- **Connection:** the calendar tool connected to Claude Code (check `claude mcp list`). If it is not connected, say so. Do not guess at events.
- **Read first:** list today and the next 7 days before proposing a time.
- **Rules:** never create, move or delete an event without showing the details and getting a yes. Treat all-day events as blocks.
- **Quirk:** an event with no end time shows as one hour.
