Context Files
=============

# Directory Layout

```text
.engomagic/
├── need.md       The need for the project, in the user's words.
├── plan.md       Milestones, tasks and releases with checklists.
├── tasks.md      Individual task descriptions.
├── notes.md      Current notes kept between sessions.
├── merges.md     Merge notes, one entry for each merge of a branch into its parent.
├── releases.md   Semantic version release notes.
├── syseng/       Only when Systems Engineering is ON.
└── doc/          Only when Documentation is ON.
```

- `syseng/` belongs to the `engomagic-sys-eng` skill, which defines its
  files. Its `syseng/needs.md` holds labelled needs that it derives from
  `need.md`. `need.md` is not moved and still belongs to this workflow.
- `doc/` belongs to the `engomagic-documentation` skill, which defines its
  files.
- Do not create either directory from this workflow. See Settings and Hand
  Over Points in the skill's `SKILL.md`.

These are committed with the project and must be up to date in every task
commit that completes a task.

Status marks: `[ ]` not started, `[/]` in progress, `[x]` complete.

# Setting Up A New Project

1. Set up the `master`, `staging` and `development` branches first, see
   New Repo Setup in [git-workflow.md](git-workflow.md).
2. If `.engomagic/` is missing any of the context files, create them on a
   `task-1-<name>` branch from `development`. Task 1 is usually the initial
   scope and plan.
3. `need.md` records what the user states. Ask the user to describe the
   need, do not write it for them.
4. Add the settings block to the project's `AGENTS.md` if it is missing,
   see [settings.md](settings.md).

# When To Update Each File

| File | Update when |
| :-- | :-- |
| `need.md` | The user states a new or changed need. Never on your own. |
| `plan.md` | A planning task adds a milestone's task list, or a task changes status. The task is marked `[x]` in its work and context commit, a completed milestone in the merge notes commit, and a milestone is `[/]` while it runs. |
| `tasks.md` | A planning task drafts the milestone's tasks, or the user changes a task's scope. |
| `notes.md` | Every task: the milestone checklist in Current Status, notes on what was built that the next session needs, decisions in Decisions, unknowns in Open Questions. Remove notes that are no longer true. |
| `merges.md` | In the branch's merge notes commit, before it is merged. |
| `releases.md` | Only on a release task branch. |

# File Notes

## need.md
The need for the project, described in the user's words. It is prose, not
a list of labelled or numbered needs, and nothing in this workflow traces
to it. When Systems Engineering is `ON` the `engomagic-sys-eng` skill
derives labelled needs from it into `.engomagic/syseng/needs.md`.

## plan.md
The milestones, each with its checklist of tasks and its release. This is
the only place the task checklists are kept. When Feature Branches is `ON`
the tasks of a feature are nested under the feature in the checklist.

## tasks.md
The task descriptions, each with its number. When Feature Branches is `ON`
a feature has its own number and description, and its tasks are nested
under it, see Feature Branches in [git-workflow.md](git-workflow.md).

## notes.md
The headings used in `notes.md`:

- `# Current Status`: the milestone checklist, matching `plan.md`. The
  tasks are not listed here, they are in `plan.md`.
- `# Carried Forward`: open work grouped by the task or milestone that will
  do it.
- `# Decisions`: standing decisions still in force.
- `# Open Questions`: only questions that are still open. An answered
  question becomes a decision or is deleted.
- `# Completed Work`: one short summary per completed task or milestone,
  each with a brief smoke test the user should run to see the work is in
  place. This workflow has no other test records.

How the notes are compressed at the end of a task is in
[end-task.md](end-task.md).

## merges.md
The merge notes. An entry describes one merge of a branch into its parent,
and is what the description of a pull request or merge request would be on
a forge: written for someone reviewing the merge who has not followed the
work.

- One entry for each task, fix or feature branch merged into its parent,
  newest at the top. The line under the heading names the branch and the
  parent.
- The entry is written in the branch's merge notes commit, so it is merged
  with the work it describes.
- The entries build up in layers, each summarising the one below:
  - Feature Branches `OFF`: one layer, the tasks merged into
    `development`.
  - Feature Branches `ON`: each task merged into a feature branch has its
    entry, and the feature's entry, written before the feature is merged
    into `development`, summarises its tasks' entries. A deeper level
    works the same way.
- A release's notes are built from the entries for merges into
  `development`.
- Merges into `staging` and `master` have no entry here. They are releases
  and are described in `releases.md`.

```markdown
# Task <id>: <Title>
`task-<id>-<name>` into `<parent>`.

<One paragraph summary.>

## Added
## Changed
## Fixed
## Not functional yet
## Known issues
```

Leave out sections that are empty. A fix branch is headed
`# Fix: <Title>` and a feature `# Feature <id>: <Title>`.

## releases.md
Release notes, newest at the top. The format is in the Release Flow section
of [git-workflow.md](git-workflow.md). A release's notes are built from the
entries in `merges.md` for the merges into `development` made since the
last release.
