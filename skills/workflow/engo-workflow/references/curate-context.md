Context Files
=============

When each file is updated is in the Context Files table in the skill's
`SKILL.md`. This file has the layout, the format of each file, new project
setup and planning.

# Directory Layout

```text
.engomagic/
├── need.md       The need for the project, in the user's words.
├── plan.md       The milestones, each with its task checklist.
├── tasks.md      The task descriptions.
├── notes.md      Current notes kept between sessions.
├── merges.md     Merge notes, one entry for each merge of a branch into its parent.
├── releases.md   Semantic version release notes.
├── syseng/       Only when Systems Engineering is ON.
└── doco/         Only when Documentation is ON.
```

- `syseng/` belongs to the `engo-syseng` skill, which defines its
  files. Its `syseng/needs.md` holds labelled needs that it derives from
  `need.md`. `need.md` is not moved and still belongs to this workflow.
- `doco/` belongs to the `engo-doco` skill, which defines its
  files.
- Do not create either directory from this workflow.

# File Formats
Each file starts with its name in capitals as the title. Status marks are
`[ ]` not started, `[/]` in progress, `[x]` complete.

## need.md
The need for the project, described in the user's words. It is prose under
headings, not a list of labelled or numbered needs, and nothing in this
workflow traces to it.

```markdown
NEED
====

<The need, stated in a few lines.>

# References
- `<path or link>` -> <what it is>.

# <Area> Needs
<Prose, with sub headings as needed.>
```

## plan.md
The milestones in order. Each has a description and, once it is planned,
its checklist of tasks.

```markdown
PLAN
====

Read @need.md
Read @notes.md

Task descriptions are in @tasks.md

Status: [ ] not started, [/] in progress, [x] complete

# Milestone 1 - <Title>
<What the milestone is to achieve and what completes it, such as a
release.>

- Task 1: Initial Scope and Plan [x]
- Task 2: <Title> [/]
- Task 3: <Title> [ ]
- Task 4: Release v0.1.0-rc1 [ ]

# Milestone 2 - <Title>
<Description. No task list until the milestone is planned.>
```

- Tasks are numbered in one series across the whole project. A number is
  never reused or changed.
- A milestone's description is the user's. Do not rewrite it.
- The last task of a milestone is normally its release.
- Only tasks carry a mark here. The milestone marks are in `notes.md`.
- A task with child tasks is a parent. Its children are nested under it,
  numbered from the same series, to any depth. The nesting is what the
  branches follow, see Parents And Children in
  [git-workflow.md](git-workflow.md):
  ```markdown
  - Task 5: <Title> [/]
    - Task 6: <Title> [x]
    - Task 7: <Title> [ ]
  ```
- A fix has one line under its milestone, `- Fix 8: <Title> [x]`, numbered
  from the same series.

## tasks.md
The description of every task in the plan, under its milestone.

```markdown
TASKS
=====

# Milestone 1

Rules for every task in this milestone:
- <Rule.>

## Task 2 - <Title>
<What is to be done, as prose or a list.>

Done when <the condition that makes the task complete>.
```

- The numbers and titles match `plan.md`.
- Every task has a `Done when` line. It is what makes the task complete,
  and it is what a batch goes by.
- The rules for a milestone are optional.
- A parent task is `## Task 5 - <Title>`, with its own description and
  `Done when` line, and its children are under it one heading level down,
  as `### Task 6 - <Title>`.
- A fix has no entry here.

## notes.md
What the next session needs that the README and the project's files do not
say.

```markdown
NOTES
=====

<A line or two on what is in the README and what these notes hold.>

# Current Status
- Milestone 1 [x] <Title>
  - `v0.1.0-rc1` tagged on `staging`
- Milestone 2 [/] <Title>
- Milestone 3 [ ] <Title>

# Completed Work
## Milestone 1 - <Title>
<A few lines, compressed from its tasks.>

## Task 6 - <Title>
<A few lines on what future tasks need to know.>

Smoke test: <a few steps the user can run to see the work is in place.>

# Carried Forward
## Task 7 - <Title>
- <Open work this task will do.>

# Decisions
- <A standing decision, with the reason where it is not obvious.>

# Open Questions
- <A question that is still open.>
```

- Current Status is the milestone checklist only, with one line under a
  milestone for the state of its release. The tasks are not listed, they
  are in `plan.md`.
- Completed Work has one summary for each completed task, ending with its
  smoke test. When a milestone is complete its task summaries are
  compressed into one summary for the milestone.
- Carried Forward is grouped by the task or milestone that will do the
  work.
- How the notes are compressed at the end of a task is in
  [project-workflow.md](project-workflow.md).

## merges.md
The merge notes. An entry describes one merge of a branch into its parent,
and is what the description of a pull request or merge request would be on
a forge: written for someone reviewing the merge who has not followed the
work.

```markdown
MERGES
======

# Task <id>: <Title>
`task-<id>-<name>` into `<parent>`.

<One paragraph summary.>

## Added
## Changed
## Fixed
## Not functional yet
## Known issues
```

- One entry for each task, fix or feature branch merged into its parent,
  newest at the top. Leave out sections that are empty.
- A fix branch is headed `# Fix <id>: <Title>`, the feature branch of a
  parent task `# Task <id>: <Title>`, and a milestone's feature branch
  `# Milestone <n>: <Title>`.
- The entry is written in the branch's final commit, immediately before
  the merge, so it is merged with the work it describes.
- The entries build up in layers, each summarising the one below. Each
  task merged into a feature branch has its entry. The feature's entry,
  written when the feature is ended, summarises its children's entries.
  The milestone's entry, written before the milestone is merged into
  `development`, summarises the whole milestone.
- The entry of a release task is one line naming the release.
- Merges into `staging` and `master` have no entry here. They are releases
  and are described in `releases.md`.

## releases.md
The release notes, newest at the top. An entry is built from the entries
in `merges.md` for the merges into `development` made since the last
release, leaving out the entries of release tasks.

```markdown
RELEASES
========

# vX.Y.Z-rcN <Release Title>
Tagged on `staging` after human review. <Deployed or not.>

<One paragraph summary.>

## Added
## Changed
## Fixed
## Not functional yet
## Known issues
```

Leave out sections that are empty. Every entry is written on a release
task branch, see Release Flow in [git-workflow.md](git-workflow.md).

# File Expansion
A context file that grows above 500 lines is split, so no single file has
to be read in full to find one part of it.

- The file stays where it is and becomes an index. `tasks.md` is still
  `tasks.md`, so everything that names the file still finds it.
- Its content moves into files in a directory of the same name beside it,
  e.g. `.engomagic/tasks/`. Split on logical boundaries, such as one file
  for each milestone or release, and name each file for what it holds.
- The index is a short description of the whole, then a link to each file
  with one line on what is in it. Keep it up to date.
- This is recursive. A file in the directory that grows above 500 lines is
  split the same way.
- Moving text is not editing it. Do not reword anything while splitting,
  the need least of all.
- Check the sizes when ending a task, not in the middle of one.
- `notes.md` is never split. It is kept short by the clean up at the end
  of each task.
- This does not apply to `.engomagic/syseng/` and `.engomagic/doco/`. The
  skills that own them control how their files expand.

# Setting Up A New Project

1. Set up the branches first, see New Repo Setup in
   [git-workflow.md](git-workflow.md).
2. Add the settings block to the project's `AGENTS.md`, see
   [settings.md](settings.md).
3. Create the context files on a `task-1-<name>` branch from
   `feature-milestone-1`. Task 1 is normally the initial scope and plan.
4. `need.md` records what the user states. Ask the user to describe the
   need, do not write it for them.
5. Ask the user for the milestones and write them into `plan.md` with
   their descriptions. Plan the first milestone as below.

# Planning A Milestone
A milestone has no tasks until it is planned. Planning is normally the
first task of the milestone, e.g. `Task 12: Milestone 2 Planning`.

1. Read `need.md`, the milestone's description in `plan.md`, and what is
   carried forward to it in `notes.md`.
2. Draft the tasks in `tasks.md`, each with a `Done when` line, and any
   rules for every task in the milestone. A task is one piece of work that
   can be reviewed and merged on its own.
3. Add the checklist to the milestone in `plan.md`, numbered on from the
   last task in the project. End it with the release task if the milestone
   is completed by a release.
4. Where several tasks only make sense delivered together, nest them
   under a parent task. Nest only where the work calls for it, most tasks
   are direct children of the milestone.
5. Hand over to the skills that are switched on, see Hand Over Points in
   the skill's `SKILL.md`.
6. Present the plan to the user. No task in it is started until the user
   agrees to the plan.

# Older Projects
A project set up with an earlier version of this workflow can have
`needs.md` in place of `need.md`, a `tests.md`, or task checklists in
`notes.md`. Tell the user what differs from the layout here and ask before
renaming, moving or removing anything.
