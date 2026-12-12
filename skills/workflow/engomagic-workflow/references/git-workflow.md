Git Workflow
============

The Hard Rules in the skill's `SKILL.md` apply to everything here.

This file is the default. Before using it, read `## Git Workflow` and
`## Versions` in the project's settings. Where either is not `DEFAULT`, the
user's text there overrides what is here, see [settings.md](settings.md).

# Branches

| Branch | Purpose |
| :-- | :-- |
| `master` | Production. Receives merges from `staging` only, tagged `vX.Y.Z`. |
| `staging` | Release candidates. Receives merges from `development` only, tagged `vX.Y.Z-rcN`. |
| `development` | Integration. Receives task branch merges. |
| `feature-<id>-<name>` | Only when Feature Branches is `ON`. One per feature, branched from `development`. Receives the merges of its own tasks. |
| `task-<id>-<name>` | One per task, branched from `development`, or from its feature branch when it belongs to a feature. |
| `fix-<name>` | Small unplanned fix, branched from `development`. |

Merge order: task -> [feature ->] development -> staging -> master

- `<id>` is the task number from `.engomagic/tasks.md`, `<name>` is a short
  kebab case name, e.g. `task-12-m2-plan`.
- All merges are `git merge --no-ff` so each task shows as one merge commit.
- Merge commit messages:
  - `Merge task-<id>-<name> into development`
  - `Merge task-<id>-<name> into feature-<id>-<name>`
  - `Merge feature-<id>-<name> into development`
  - `Merge development into staging for vX.Y.Z-rcN`
  - `Merge staging into master for vX.Y.Z`
- Task commit messages start with the task: `Task <id>: <summary>`.
- After a task branch is merged it can be deleted with the user's approval.
  Delete stale branches that have no commits beyond `development` only after
  asking. To remove all the old branches at once, see [prune.md](prune.md).

# New Repo Setup
When the repo has only `master`:

1. Check the tree is clean and `master` has at least one commit. If there
   are no commits, make an initial commit of what exists with the user's
   approval.
2. Create the branches from `master`:
   ```sh
   git branch staging master
   git branch development master
   ```
3. If `.engomagic/` is missing any of the context files, create them on a
   `task-1-<name>` branch from `development`, see
   [context-files.md](context-files.md). Task 1 is usually the initial
   scope and plan.
4. Push the new branches to `origin` only if the user asks.

# Working Modes
The two modes, one at a time and batch, are set out in the skill's
`SKILL.md`. Both follow the Task Flow below and make the same commits and
merges. One at a time, each commit and each merge into a feature branch or
`development` waits for the user's word. In a batch they are made without
asking, see Batch Mode.

In both modes, merges into `staging` and `master`, tags and deployment need
human approval every time.

# Task Flow
The parent is `development`, or the task's feature branch when the task
belongs to a feature.

1. Branch from an up to date parent:
   ```sh
   git checkout <parent>
   git checkout -b task-<id>-<name>
   ```
2. Do the work. Work can be committed as it goes, as
   `Task <id>: <summary>`.
3. End the task with the Task Commits below, in order.
4. Merge into the parent:
   - External Forge `ON`: hand over to the adapter skill, which follows the
     forge's merge request rules. Do not merge locally.
   - Otherwise:
     ```sh
     git checkout <parent>
     git merge --no-ff task-<id>-<name> -m "Merge task-<id>-<name> into <parent>"
     ```
5. Start the next task's branch from the parent, see After the Merge in
   [end-task.md](end-task.md).

Iterative tasks (driven by the user's notes in real time): keep the dev
server running, make changes as directed, commit only when told, and
record each decision in `notes.md` as you go. The task is complete when
the user says so.

## Task Commits
Each is a commit of its own, so the merge shows the work, the systems
engineering and the documentation together and each can be reviewed.

| Order | Commit | Holds | Message |
| :-- | :-- | :-- | :-- |
| 1 | Work and context | The task's file changes, with the context updated as in [end-task.md](end-task.md): the notes cleaned up, the task marked in `plan.md`, and the smoke test. | `Task <id>: <summary>` |
| 2 | Systems engineering | Only when Systems Engineering is `ON`. What the `engomagic-sys-eng` skill changes at the hand over. | `Task <id>: systems engineering` |
| 3 | Documentation | Only when Documentation is `ON`. What the `engomagic-documentation` skill changes at the hand over. | `Task <id>: documentation` |
| 4 | Merge notes | The task's entry in `merges.md`. Any milestone that is now complete is marked in `plan.md` and `notes.md`. | `Task <id>: merge notes` |

# Feature Branches
Off by default. It is turned on with `Feature Branches is ON` under
`## Git Workflow` in the settings.

A feature is a larger piece of work made of several tasks, the same as an
issue with child issues or child tasks on a forge. Its tasks reach
`development` together, through the feature branch, and not one at a time.

task -> feature -> development

- **In the context files.** A feature has its own number and description
  in `tasks.md`, with its tasks nested under it. `plan.md` nests the tasks'
  checklist under the feature in the same way. A feature is `[x]` only
  when every task in it is.
- **Branches.** The feature branch is `feature-<id>-<name>`, branched from
  `development`. Each of its tasks is `task-<id>-<name>`, branched from the
  feature branch.
- **Tasks.** Each task follows the Task Flow with the feature branch as its
  parent, including its own Task Commits and its own entry in `merges.md`.
- **The feature.** Once every task in it is merged, make one final commit
  on the feature branch, `Feature <id>: merge notes`. It holds the
  feature's entry in `merges.md`, which summarises its tasks' entries, the
  feature marked `[x]` in `plan.md`, and any milestone that is now
  complete. Then merge it, through the adapter when External Forge is
  `ON`, otherwise:
  ```sh
  git checkout development
  git merge --no-ff feature-<id>-<name> -m "Merge feature-<id>-<name> into development"
  ```
- **Tasks with no feature** branch from `development` and merge back to it
  as before. Not every task has to be in a feature.
- **Falling behind.** A feature branch that runs for a long time falls
  behind `development`. Bring it up to date by merging `development` into
  it. Never rebase it.
- **Depth and naming.** By default there is one level: a feature holds
  tasks, and a feature does not hold other features. The user can set a
  different depth, and different branch names, in the text under
  `## Git Workflow` in the settings. Each level works the same way: its
  final commit summarises the merge notes of the level below.

When planning, if the work is complex enough to warrant it, offer to turn
Feature Branches `ON`: for example when several tasks only make sense
delivered together, or when a piece of work is big enough that its tasks
should be reviewed as one before reaching `development`. The user decides.

# Batch Mode
The user names a set of tasks to be completed. Do them in order, each one
through the whole Task Flow: the work, the Task Commits, the merge, and the
next task's branch. Commits and merges into a feature branch or
`development` are made without asking.

A batch stops, and the user is told why, when:

- The next task is a release. A release is never part of a batch.
- A task fails: the build breaks, a Hard Rule would be broken, the task is
  not clear enough to do, or there are three errors in a row for the same
  issue. Leave the branch as it is, unmerged.
- External Forge is `ON` and a merge request is waiting. The batch pauses
  until the adapter reports the request merged, or reports that it will
  not merge on its own.

When the batch ends, report each task: what was done, what was committed
and merged, and its smoke test.

## Subagents
If the user asks for it, do each task of the batch in a subagent. This
keeps the main context small.

- One task for each subagent, IN ORDER. Never in parallel, each task
  starts from the merge of the one before.
- The subagent does the task through to its merge, reports what it did and
  the smoke test, and is ended.
- Check the report and the branch before starting the next subagent.

# Release Flow
A release is its own task with its own branch, e.g. `task-11-release`. It
is never part of a batch: it is reviewed, and each step is made at the
user's direction.

1. Branch the release task from `development` once every task in the
   milestone is merged.
2. On the release branch:
   - Write the release notes in `.engomagic/releases.md`, newest at the top.
     Build them from the entries in `.engomagic/merges.md` for the merges
     into `development` made since the last release.
   - Set `version` in `package.json` (or the project's version file) to
     `X.Y.Z`, without the `-rcN`.
   - Hand over to each skill that is switched on in the settings, see Hand
     Over Points in the skill's `SKILL.md`.
   - Commit as `Task <id>: release notes for vX.Y.Z-rcN`.
3. The release branch is NOT merged until all reviews are done. Human
   review is usually a click through in a local preview of the build.
4. After review, on the release branch, mark the release task complete in
   `plan.md`, mark the milestone in `plan.md` and `notes.md` if it is now
   complete, and commit.
5. With human approval:
   ```sh
   git checkout development
   git merge --no-ff task-<id>-release -m "Merge task-<id>-release into development"
   git checkout staging
   git merge --no-ff development -m "Merge development into staging for vX.Y.Z-rcN"
   git tag -a vX.Y.Z-rcN -m "vX.Y.Z-rcN <release title>"
   ```
6. A failed review or a fix after tagging means a new release candidate:
   fix on a task or fix branch, merge to `development`, then to `staging`,
   and tag `vX.Y.Z-rc(N+1)` with its own entry in `releases.md`.
7. Production, with human approval and only once the release candidate has
   been accepted on staging:
   ```sh
   git checkout master
   git merge --no-ff staging -m "Merge staging into master for vX.Y.Z"
   git tag -a vX.Y.Z -m "vX.Y.Z <release title>"
   ```
   The `releases.md` entry for `vX.Y.Z` must be current in the tagged commit.
   Add it on a release task branch before the merges, the same as for a
   release candidate.

## Versions
Semantic versions: `v[major].[feature].[patch]`.
- `staging` tags: `vX.Y.Z-rcN`, `N` starting at 1.
- `master` tags: `vX.Y.Z`.
- A milestone usually bumps the feature number. Pre 1.0 the major is 0.
  Patch is for fixes only.

## Release Notes Format
```markdown
# vX.Y.Z-rcN <Release Title>
Tagged on `staging` after human review. Not deployed.

<One paragraph summary.>

## Added
## Changed
## Fixed
## Not functional yet
## Known issues
```
Leave out sections that are empty.
