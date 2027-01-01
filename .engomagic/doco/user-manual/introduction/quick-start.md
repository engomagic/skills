Quick Start
===========

From nothing to a project with the workflow set up and a first plan.

# 1. Install The Skills
Install the skills in your harness, see [Install](install.md). The entry
point and the workflow, `eng` and `eng-workflow`, are the least you
need.

# 2. Start The Workflow
Open a new session in your project's directory and run the entry point:

| Harness | Type |
| :-- | :-- |
| Claude Code, installed as a plugin | `/engomagic:eng` |
| Claude Code and Cursor, installed with the skills CLI | `/eng` |
| Pi | `/skill:eng` |
| Opencode | `Run the eng skill`, or add the `/eng` command, see [Install](install.md#opencode) |

# 3. Accept The Set Up
In a project with no `.engomagic/` directory the workflow offers to set
itself up, and does nothing else until you accept. When you do, it:

1. Makes the project a git repository if it is not one, with your
   approval, and creates the `staging`, `development` and
   `milestone-1` branches beside `master`.
2. Adds the settings to your project's `AGENTS.md`, between
   `<engomagic>` tags, every one at its default.
3. Creates `.engomagic/` with its six context files, on a branch for
   Task 1.

If you decline, it does not offer again in that session.

# 4. State The Need
The workflow asks you to describe what the project is for. Say it in your
own words, at any length. It is recorded in `.engomagic/need.md` as you
state it. If `eng-clarify` is installed, the workflow offers to clarify
the need with you.

# 5. Give The Milestones And Agree The Plan
Give the milestones in order. The workflow writes them into
`.engomagic/plan.md`, drafts the tasks of the first milestone, each with
a line that says when it is done, and presents the plan. No task starts
until you agree it.

# 6. Check It Worked
- `ls .engomagic` lists `need.md`, `plan.md`, `tasks.md`,
  `notes.md`, `merges.md` and `releases.md`.
- `git branch` lists `master`, `staging`, `development` and
  `milestone-1`, with the branch of the first task.
- `AGENTS.md` ends with the `<engomagic>` block.

# What Next
- Ask the workflow to start the next task. It works one task at a time,
  and each commit and merge waits for your word.
- At the start of every later session, run the entry point again. It
  reads the context and reports where the project is up to.
- For the whole path, see
  [From Need To Release](../guides/need-to-release.md).
