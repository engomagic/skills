eng-workflow
============

The project and git workflow: how a project goes from a need to a
release, the files that record it, and what waits for you.

# What It Is For
`eng-workflow` gives the agent one way of working on your project, and
keeps the project's context in the repository so a new session starts
where the last one ended. Start it with the `eng` entry point, see
[Quick Start](../introduction/quick-start.md).

# The Flow
need -> milestones -> plan a milestone -> tasks -> milestone review -> release

| Step | What happens | Waits for you |
| :-- | :-- | :-- |
| Need | You state the need. | Always. |
| Milestones | You give the milestones, in order. | Always. |
| Plan a milestone | Its tasks are drafted, each with a `Done when` line. | The plan is agreed before a task starts. |
| Tasks | Each is worked on its own branch and merged into its milestone's branch. | Depends on the mode, see Modes. |
| Milestone review | The milestone is merged into `development`. | Always. |
| Release | A release task takes `development` to `staging` as a release candidate. A second release task takes it to `master`. | Always, at each. |

# The Context Files
The workflow keeps these in `.engomagic/`, committed with your project.

| File | Holds |
| :-- | :-- |
| `need.md` | The need for the project, in your words. |
| `plan.md` | The milestones, each with its checklist of tasks. |
| `tasks.md` | The description of each task, with its `Done when` line. |
| `notes.md` | Where the project is up to: the milestone checklist, a summary of each completed task with a smoke test, work carried forward, your decisions and open questions. |
| `merges.md` | One entry for each merge of a branch into its parent, written as a merge request description would be. |
| `releases.md` | The release notes. |

Status marks are `[ ]` not started, `[/]` in progress and `[x]`
complete.

# At The Start Of A Session
Run the entry point. The workflow reads the context and the state of the
repository and reports: the project and its settings, the milestones, the
releases, the tasks of the current milestone, the current task with what
is done and what is left, and anything else you should know, such as
open questions and branches that are not merged.

# Modes
You choose how tasks are worked. Every mode makes the same commits and
merges. They differ in what waits for you.

| Mode | When | Commits and task merges |
| :-- | :-- | :-- |
| One at a time | The default. You review each task. | Each waits for your word. |
| Batch | You name a set of tasks to be completed. | Made without asking, one task after another. |
| Iterative | You drive one task with notes in real time. | Committed only when you say. |

A batch stops before a merge into `development`, before a release or a
fix, and when a task fails.

# What Always Waits For You
- A change to the need. It is changed only as you state or agree, and
  never to match what was built.
- A merge into `development`, `staging` or `master`, a tag and a
  deployment. Each is asked for every time.
- A push. Nothing is pushed unless you ask.
- Deleting a branch that is not merged. You confirm it by name.
- A change to a setting. You set them.

The agent stops and reports after three failed attempts in a row at the
same task.

# Branches
| Branch | For |
| :-- | :-- |
| `master` | Production. Receives `staging` only, tagged `vX.Y.Z`. |
| `staging` | Release candidates. Receives `development` only, tagged `vX.Y.Z-rcN`. |
| `development` | Integration. Receives milestone, fix and release branches. |
| `milestone-<n>-<thing>` | One for each milestone. |
| `task-<id>-<name>` | One for each task. The work is done here. |
| `feature-<id>-<name>` | Only for a task that has child tasks. |
| `rig-<id>_<harness>_<model>` | Only when several harnesses or models work the same task. |
| `fix-<id>-<name>` | A small unplanned fix, from `development`. |
| `release-task-<id>-<name>` | A release task, from `development`. |

Every merge keeps its merge commit, so each task can be seen in its
milestone's history.

# What A Task Leaves
A task ends with these commits on its branch, in order:

| Commit | Holds |
| :-- | :-- |
| `Task <id>: <summary>` | The task's changes and the context update, together. |
| `Task <id>: systems engineering` | Only when `syseng` is `on`. |
| `Task <id>: documentation` | Only when `doco` is `on`. |
| `Task <id>: complete` | The task marked `[x]` and its entry in `merges.md`, immediately before the merge. |

# Rigs
You can ask for several harnesses or models to work the same task. Each
works on its own rig branch, in a worktree of its own, and you pick the
one to merge into the task's branch. The others are deleted only when you
confirm each by name.

# Releases
A release is a task in the plan, normally the last of its milestone. The
agent writes the release notes and sets the version, then stops for your
review with nothing committed. Your approval of the reviewed release
covers the release candidate: its commits, the merges into
`development` and `staging`, and the `vX.Y.Z-rcN` tag.

Production is a release task of its own, started once you accept the
release candidate on `staging`. The agent writes a `vX.Y.Z` entry in
`releases.md`, above the entries of its release candidates, and stops
for your review. That entry is the description of the merge into
`master`. Your approval covers the merges into `development`, `staging`
and `master` and the `vX.Y.Z` tag, and the entry is in the commit that is
tagged. It is always a separate approval from that of the release
candidate.

# Pruning
Ask the workflow to prune and it deletes the short lived branches that
are merged, locally and on `origin`. It shows you what will go first.
Tags are never touched.

# Changing How It Works
The workflow, the git rules, how the context is kept and the version
numbers can each be varied for a project, see
[Settings](../reference/settings.md).
