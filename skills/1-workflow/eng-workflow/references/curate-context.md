Curate Context
==============

How to read and update the context files in `.engomagic/`: what each
holds, when it is updated, its format, how much of it to read, and the
clean up at the end of a task. The
order the project is worked in is in
[project-workflow.md](project-workflow.md). Setting up a new project is in
[start.md](start.md).

This file is the default, used when `curate-context` is `default` in the
settings. Where it is `custom`, the user's instructions under that setting
add to or override what is here, see [settings.md](settings.md).

# Directory Layout

```text
.engomagic/
├── need.md       The need for the project, in the user's words.
├── plan.md       The milestones, each with its task checklist.
├── tasks.md      The task descriptions.
├── notes.md      Current notes kept between sessions.
├── merges.md     Merge notes, one entry for each merge of a branch into its parent.
├── releases.md   Semantic version release notes.
├── syseng/       Only when syseng is on.
└── doco/         Only when doco is on.
```

- `syseng/` belongs to the `eng-syseng` skill, which defines its
  files. Its `syseng/needs.md` holds labelled needs that it derives from
  `need.md`. `need.md` is not moved and still belongs to this workflow.
- `doco/` belongs to the `eng-doco` skill, which defines its
  files.
- Do not create either directory from this workflow.

# When Each File Is Updated
The files carry the context between sessions. They are committed with the
project, and are up to date when a task's commits are made.

| File | Holds | Update when |
| :-- | :-- | :-- |
| `need.md` | The need for the project, described in the user's words. | The user states a new or changed need, or agrees to a change you suggest. Never to match what was built. |
| `plan.md` | The milestones, each with its description and its task checklist. | A milestone is planned, or a task changes status: `[/]` when its branch is started, `[x]` in its final commit before its merge. |
| `tasks.md` | The task descriptions, each with a `Done when` line. | A milestone is planned, or the user changes a task's scope. |
| `notes.md` | Current notes kept between sessions, with the milestone checklist. | Every task, in its implementation and context commit, and again when a parent task is ended or a milestone is merged into `development`, see Ending A Task. A milestone is marked `[x]` in the final commit of the release that completes it. |
| `merges.md` | Merge notes, one entry for each merge of a branch into its parent. | In the branch's final commit, immediately before it is merged. |
| `releases.md` | Semantic version release notes. | Only on a release task branch. |

- Task marks are in `plan.md` only. Milestone marks are in `notes.md` only,
  under Current Status.
- A task is complete when its `Done when` line in `tasks.md` is met, or
  the user says it is. A milestone is complete when every task in it is,
  its release included.
- This workflow keeps no test records. The summary of each completed task
  in `notes.md` has a brief smoke test for the user to run. Tests that are
  written down, tracked and traced belong to the `eng-syseng` skill.
- Keep the structure section of the project's `README.md` current when
  files or directories are added or removed.

# File Formats
Each file starts with its name in capitals as the title. Status marks are
`[ ]` not started, `[/]` in progress, `[x]` complete.

The layout of each file is its file in this skill's `assets/` directory,
which is copied into the project when the workflow is set up. Read the
asset for the layout, the rules for it are below.

- Text in `<angle brackets>` in an asset says what goes there. Replace it
  with the real content when there is some.
- A heading, entry or line that is all placeholder, such as
  `## Task <id> - <Title>`, is the pattern for the entries of that kind.
  Remove it from the project's file when the first real one is written.
- Never leave a placeholder beside real content, and never fill one in
  with content made up to remove it.

## need.md
The need for the project, described in the user's words. It is prose under
headings, not a list of labelled or numbered needs, and nothing in this
workflow traces to it.

The layout is [assets/need.md](../assets/need.md).

- `# Description` comes first: a concise but complete summary of the
  project's needs and features, in a few paragraphs.
- `# References` lists the paths and links the need refers to, each with
  what it is. Leave the section out when there are none.
- After that, one top level heading for each area of the need, named by
  the user, with sub headings as needed.
- The placeholders here are replaced by what the user states, never
  filled in for them: suggest what a section should cover and ask the
  user for it.

## plan.md
The milestones in order. Each has a description and, once it is planned,
its checklist of tasks.

The layout is [assets/plan.md](../assets/plan.md).

- Each milestone is a top level heading with its description, then its
  checklist, one line for each task: `- Task <id>: <Title> [ ]`. A
  milestone has no checklist until it is planned.
- Tasks are numbered in one series across the whole project. A number is
  never reused or changed.
- A milestone's description is the user's. Do not rewrite it.
- The last task of a milestone is normally its release, e.g.
  `- Task 4: Release v0.1.0-rc1 [ ]`. A release to production is a
  release task after it, e.g. `- Task 5: Release v0.1.0 [ ]`.
- Only tasks carry a mark here. The milestone marks are in `notes.md`.
- A task with child tasks is a parent. Its children are nested under it,
  numbered from the same series, to any depth. The nesting is what the
  branches follow, see Branches in [git-workflow.md](git-workflow.md):
  ```markdown
  - Task 5: <Title> [/]
    - Task 6: <Title> [x]
    - Task 7: <Title> [ ]
  ```
- A fix has one line under its milestone, `- Fix 8: <Title> [x]`, numbered
  from the same series.

## tasks.md
The description of every task in the plan, under its milestone.

The layout is [assets/tasks.md](../assets/tasks.md).

- The numbers and titles match `plan.md`.
- Every task has a `Done when` line. It is what makes the task complete,
  and it is what a batch goes by.
- The rules for a milestone are optional. Leave the lines out when there
  are none.
- A parent task is `## Task 5 - <Title>`, with its own description and
  `Done when` line, and its children are under it one heading level down,
  as `### Task 6 - <Title>`.
- A fix has no entry here.

## notes.md
What the next session needs that the README and the project's files do not
say.

The layout is [assets/notes.md](../assets/notes.md).

- Current Status is the milestone checklist only, one line for each
  milestone, with one line under a milestone for each of its releases,
  e.g. ``  - `v0.1.0-rc1` tagged on `staging` `` and, once it is in
  production, ``  - `v0.1.0` tagged on `master` ``. The tasks are not
  listed, they are in `plan.md`.
- Completed Work has one summary for each completed task, ending with its
  smoke test. When a milestone is complete its task summaries are
  compressed into one summary for the milestone, headed
  `## Milestone <n> - <Title>`.
- Carried Forward is grouped by the task or milestone that will do the
  work.
- Decisions holds what the user decided: what they stated, and what they
  agreed to, such as the assumptions listed in a plan they agreed. A
  suggestion of yours that has no answer is an open question.
- How the notes are cleaned up at the end of a task is in Ending A Task.

## merges.md
The merge notes. An entry describes one merge of a branch into its parent,
and is what the description of a pull request or merge request would be on
a forge: written for someone reviewing the merge who has not followed the
work.

The layout is [assets/merges.md](../assets/merges.md), which holds the
pattern for one entry.

- One entry for each task, fix, feature or milestone branch merged into
  its parent, newest at the top. Leave out sections that are empty.
- A fix branch is headed `# Fix <id>: <Title>`, the feature branch of a
  parent task `# Task <id>: <Title>`, and a milestone branch
  `# Milestone <n>: <Title>`.
- The entry is written in the branch's final commit, immediately before
  the merge, so it is merged with the work it describes.
- The entries build up in layers, each summarising the one below. Each
  task has its entry. A parent task's entry summarises its children's
  entries. The milestone's entry, written before the milestone is merged
  into `development`, summarises what the milestone has merged since its
  last merge into `development`.
- The entry of a release task is one line naming the release.
- Merges into `staging` and `master` have no entry here. They are releases
  and are described in `releases.md`: the entry for the version is the
  description of its merge.

## releases.md
The release notes, newest at the top. An entry is built from the entries
in `merges.md` for the merges into `development` made since the last
release, leaving out the entries of release tasks.

The layout is [assets/releases.md](../assets/releases.md), which holds
the pattern for an entry of each kind.

- A release candidate has an entry headed `# vX.Y.Z-rcN <Release Title>`.
- A release to production has an entry of its own, headed
  `# vX.Y.Z <Release Title>`, above the entries of its release
  candidates. It is built from those entries: everything the version
  holds, in full, so that it can be read without them. What is not
  functional and the known issues are as they stand at the release, not
  copied as they were.
- The entry for a version is in the commit that is tagged with it.
- The asset holds a pattern for each kind. Remove both from the
  project's file when its first entry is written.
- Leave out sections that are empty. Every entry is written on a release
  task branch, see Release in [project-workflow.md](project-workflow.md).

# What To Read When
How much of the context to read depends on what is being done. Read wide
to decide what to do, and narrow to do it. How to read part of a file is
in the `know-curate` skill, see Curating.

| Doing | Width | Read |
| :-- | :-- | :-- |
| Start up | Enough to get rolling. | `need.md`: its Description and its headings. `plan.md`: the current milestone. `tasks.md`: the current task. `notes.md`: all of it. |
| Planning a milestone, or design | Wide, so the plan is a good one. | `need.md`, `plan.md` and `notes.md` in full. In `tasks.md`, the tasks of the milestone before. In `merges.md`, the entries since the last release. The README, and the parts of the project the milestone will touch. |
| Working a task | Narrow, but enough to do the work without guessing. | The task's entry in `tasks.md`, with the rules for its milestone and its parent task's entry. Its notes under Carried Forward, and Decisions. The sections of `need.md` the task serves. |
| Handing a task to a subagent | As for working a task, passed on. | See Handing Off in the `know-curate` skill, under Curating. |
| Ending a task | The files being cleaned up, in full. | `notes.md`, `plan.md`, `tasks.md` and the README. |
| Milestone review | The milestone only. | In `merges.md`, the entries of the milestone's tasks. |
| Release | Since the last release. | In `merges.md`, the entries since the last release. In `releases.md`, the newest entry. |

- `notes.md` is a lean file. It is always read in full and is never
  split. It is kept short by the clean up at the end of each task.
- Check the file sizes for splitting when ending a task, not in the
  middle of one.
- `.engomagic/syseng/` and `.engomagic/doco/` are read and split as the
  skills that own them say.

# Curating
How to read part of a file, hand context to another agent, split a file
that has grown and keep a lean file current is the same for every
Engomagic skill, and is in the `know-curate` skill: Reading Selectively,
Handing Off, Expanding A File and Lean Files.

- If the `know-curate` skill is available, use it.
- If it is not, read [curate-ref.md](curate-ref.md), which holds the same
  rules, and carry on. Do not stop, and do not ask for the skill to be
  installed.

What this workflow says about its own files:

| File | Kind | Splits |
| :-- | :-- | :-- |
| `need.md` | Expanding | On its top level headings, and only with the user's word. |
| `plan.md` | Expanding | One file for each milestone. |
| `tasks.md` | Expanding | One file for each milestone. |
| `merges.md` | Log | One file for each milestone. |
| `releases.md` | Log | One file for each minor version. |
| `notes.md` | Lean | Never. |

- The limit is 500 lines for each.
- The sizes are checked when ending a task.
- `notes.md` is cleaned up as Ending A Task says, which is where each
  of its notes goes.

# Ending A Task
The clean up that goes in a task's implementation and context commit. It
leaves `notes.md` clean, so the parent branch receives current context and
not the working notes of the task.

First read `notes.md`, `plan.md`, `tasks.md` and the `README.md` in full,
and `git log --oneline <parent>..HEAD` for what the task did.

## Notes
Go through `notes.md` one note at a time and put each in exactly one of
four places. Check a note against the project first: a note is only as
good as the last time it was true.

| Place | What goes there |
| :-- | :-- |
| The README | What is now built and settled, and that someone working on the project should find there: the directory structure, commands, conventions and gotchas, and how it is deployed. |
| The task summary | What future tasks need that the project's files do not say: decisions made with the user and why, things tried and removed, work left unfinished, and work carried forward. |
| Current notes | The milestone checklist under Current Status, open work under Carried Forward, standing Decisions, and Open Questions that are still open. |
| Deleted | Anything no longer true, anything the files, the git history or the README now record, accounts of how something was built, and notes that only mattered while the task ran. |

- **The README.** Write present tense facts, not history, and drop the
  task numbers. Fit them into the existing sections. Do not describe what
  a file contains or does, the file itself is the record.
- **The task summary.** One short summary under `# Completed Work`, a few
  lines, ending with a brief smoke test: a few steps the user can run to
  see the work is in place. Compress earlier summaries further each time,
  and those of a completed milestone into one.
- **Current notes.** An answered question becomes a decision or is
  deleted.
- **When unsure,** keep the note under Carried Forward or Open Questions
  and say so in the report. Do not keep it in its old form.

## Plan And Other Files
- Leave the task `[/]` in `plan.md`. It is marked `[x]` in its final
  commit. If its `Done when` line is not met and the user has not called
  it complete, say why.
- Check every other mark against reality and fix any that are wrong.
- Remove plan text that described work now done differently, and add work
  carried forward to the milestone that will do it.
- Do not rewrite task descriptions in `tasks.md`.
- Split any context file that is now above its limit, see Curating.
- Read the README top to bottom once. It must still read as one document,
  with nothing stated twice.
- Do not delete source files. List unused files for the user.

## Ending A Parent Task Or A Milestone
The same clean up is made once more when a parent task is ended, and each
time a milestone is merged into `development`, over everything that has
been merged into the branch. It goes in the branch's final commit, with
its `merges.md` entry, so `development` receives notes that describe the
milestone and not each task in it.

- Compress the summaries of its tasks under Completed Work into one
  summary, headed for the parent task or the milestone. Keep what future
  work needs, and one smoke test that covers the whole.
- For a milestone merged before it is complete, the one summary covers
  what has been merged so far, and is added to at the next merge.
- Go through the rest of `notes.md` as in Notes: move what is now settled
  to the README, delete what is no longer true or is recorded elsewhere,
  and turn answered questions into decisions.
- Read the README top to bottom once, as in Plan And Other Files.

## Checks
- Every note in the old `notes.md` went to exactly one of the four places.
- `notes.md` holds no task working notes.
- Nothing in the README or the notes contradicts the project's files.
