---
name: state-tax-portal
description: Sample tool file. How to check state tax due dates in the browser. Read it before any state tax task.
type: reference
---
# State tax portal

- **Connection:** the browser. The URL is in the environment variable `STATE_TAX_URL`. You sign in. Claude never types or reads the password.
- **Job:** find the next due date and amount, then add it to `tasks/` as a Money item with that date.
- **Rules:** look dates up on the portal each time and do not rely on memory. Stop before any payment or submit button and ask.
- **Quirk:** the portal times out after 15 minutes, so ask for the date first and save the page for later.
