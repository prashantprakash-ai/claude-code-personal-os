# Claude Code personal operating system: CLAUDE.md, memory and skills template

A starting point for running your own week through Claude Code. It gives Claude a memory that loads at the start of every session, a daily plan it writes and you edit, and a weekly pass that turns your corrections into rules.

I built it to give Claude a memory that grows with you. Each tool you use day to day, a calendar, your insurance cards, a tax portal, gets a short markdown file that tells Claude how to connect to it and what to do with it. The more tools you add, the more Claude can handle for you, so you stay on top of the things that are easy to miss: what is on your calendar this week, which policy covers what, when state tax is due. This repo is the shape of that setup with a made-up user, so you can replace the contents and keep the structure.

## Try it in two minutes

macOS with zsh, and [Claude Code](https://claude.com/claude-code) installed.

```bash
git clone https://github.com/prashantprakash-ai/claude-code-personal-os.git my-os
cd my-os
./tests/smoke.sh                                  # checks the task CLI against a temp folder
./scripts/pos.sh add money "renew car insurance"  # no model call; add `alias pos="$PWD/scripts/pos.sh"` to your shell rc to type `pos`
./scripts/pos.sh status
claude                                            # then type /morning
```

Edit `CLAUDE.md` and `memory/MEMORY.md` next. They hold sample content for "Sam Rivera", and every line is yours to replace.

## What is in it

```
CLAUDE.md                 rules Claude reads every session, and the import that loads memory
MEMORY-GUIDE.md           how the two memory tiers work, and what never to save
memory/MEMORY.md          L1 index, loaded every session (sample content)
memory/projects.md        L2 topic file, loaded only when a task needs it
memory/feedback_*.md      two sample corrections, each with Why and How to apply
memory/tools/*.md         one file per tool or site Claude can use: calendar, insurance cards, a tax portal, and a work example (Jira)
.claude/skills/morning    writes today's plan from yesterday's, applying your inline notes
.claude/skills/add        routes a task the shell command cannot
.claude/skills/wrap       closes the day into memory
.claude/skills/retro      weekly: reads corrections, edits the skills
scripts/pos.sh            add, done, defer and status for task files, with no model call
examples/2026-01-15.md    what a plan file looks like
```

## How a day goes

`/morning` reads your last plan and writes today's in topic blocks: Start Here (three items at most), then Home, Money, Build and Self. You edit that file by hand and leave notes in it. "Done", "waiting on the vendor", "will do Monday" and "not doing this" are all instructions, and the next `/morning` follows them.

During the day, `pos add`, `pos done` and `pos defer` change the plan without calling a model. When a thought needs routing or a date, `/add` handles it. At the end, `/wrap` appends the day to `memory/daily/`, updates the week, and refreshes your open loops.

## Memory in two tiers

The first tier is `memory/MEMORY.md`. It loads every session, so it stays under about 80 lines, one fact or pointer per line. The test for a line: would it be embarrassing if Claude got this wrong?

The second tier is topic files such as `projects.md`. They load only when a session is about that topic, so they can be as long as they need to be.

`CLAUDE.md` pulls in the first tier with `@memory/MEMORY.md`, which Claude Code expands at session start. It tells Claude not to read anything else until a task needs it.

## Tools are the part that compounds

A tool file is a short note about one app, site or folder: how Claude connects to it, what it should do there, and what it must ask about first. The three samples in `memory/tools/` show the shape. When a task involves a tool, Claude reads that file first. When it learns how to use a new one, it writes the file, so the next session starts with it.

"Connect" means whatever route Claude Code already has to the thing: a connected app (MCP), a command-line tool, or the browser. The file does not create access. It records how to use access you have set up, and where to stop and ask. Keep passwords and card numbers out of these files. Name the environment variable or the folder instead.

The same pattern works for work. Your workspace tools, such as Jira, ServiceNow, GitHub or GitLab, email and chat, each get their own file: how Claude reaches it, what it may read, and what it must ask before changing. `memory/tools/jira.md` is a sample.

Work comes with rules, so read them first. Check your employer's policy on AI tools and on connecting company systems before you connect any. Keep work data out of any repo you publish. Keep a separate copy of this folder for work, so personal and work notes never mix.

Because the files are plain markdown, you can read and edit every one of them. A tool file can be wrong, so check what Claude wrote before you rely on it for something with a deadline.

## Corrections become rules

When you correct Claude, it saves the correction as `memory/feedback_*.md` with two lines: **Why** (what happened) and **How to apply** (when to act on it). Once a week, `/retro` reads those files and edits the skills so the correction becomes default behaviour. The two samples show the format.

The reason line matters most. Without a reason, Claude cannot tell when the rule applies.

## Cost

I built this to stay inside a $20 Claude plan, so the default path keeps cost low:

- Anything mechanical is a shell command, not a model call.
- No subagents in `/morning`, `/add` or `/wrap`.
- Skills tell Claude to read only the files a task needs.
- `/retro` is the one pass allowed to read the whole week, and the one worth running on a stronger model.

## Make it yours

1. Rewrite "Who this is for" in `CLAUDE.md`: your name, timezone, and the hours you really work.
2. Replace `memory/MEMORY.md` and delete the sample `feedback_*.md` files.
3. Rename the four blocks (Home, Money, Build, Self) if they do not fit your life. They appear in `scripts/commands/_lib.sh`, in `scripts/commands/status.sh`, and in the skill templates.
4. Add a tool file the first time you ask Claude to use a new app or site. Connect mail or a calendar if you want `/morning` to use them. The skill works without either.

## Limits

- macOS and zsh only. The CLI uses `sed -i ''` and `date -v`, which differ on Linux.
- The skills are prompts, so results vary with the model and with how much you have written into memory.
- `/retro` is the newest part and has the fewest runs behind it. Read what it changes before you keep it.
- Tool files can hold paths and site addresses, so keep `memory/` out of any public repo. Nothing here syncs between machines. Put the folder in git or a synced drive if you need that, and keep `memory/` out of any public repo. It will hold personal details.

## License

MIT. See `LICENSE`.
