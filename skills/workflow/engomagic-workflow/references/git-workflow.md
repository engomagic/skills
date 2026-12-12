Git Workflow
============

The Hard Rules in the skill's `SKILL.md` apply to everything here.

This file is the default. Before using it, read `## Git Workflow` and
`## Versions` in the project's settings. Where either is not `DEFAULT`, the
user's text there overrides what is here, see [settings.md](settings.md).

# Branches
The branches and the merge order are in the Version Control table in the
skill's `SKILL.md`.

- `<id>` is the task or feature number from `.engomagic/plan.md`, `<name>`
  is a short kebab case name, e.g. `task-12-m2-plan`.
- All merges are `git merge --no-ff` so each branch shows as one merge
  commit.
- Merge commit messages:
  - `Merge <branch> into <parent>`, for a task, fix or feature branch
  - `Merge development into staging for vX.Y.Z-rcN`
  - `Merge staging into master for vX.Y.Z`
- After a branch is merged it can be deleted with the user's approval.
  Delete stale branches that have no commits beyond `development` only
  after asking. To remove all the old branches at once, see
  [prune.md](prune.md).

# New Repo Setup
When the repo has only its first branch:

1. Check the tree is clean and the branch has at least one commit. If there
   are no commits, make an initial commit of what exists with the user's
   approval.
2. The production branch is `master`. If the repo's branch has another
   name, such as `main`, ask the user whether to rename it or to record the
   name as an override under `## Git Workflow` in the settings.
3. Create the branches from it:
   ```sh
   git branch staging master
   git branch development master
   ```
4. Set up the context files, see Setting Up A New Project in
   [context-files.md](context-files.md).
5. Push the new branches only if the user asks.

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

1. Branch from an up to date parent, and mark the task `[/]` in `plan.md`:
   ```sh
   git checkout <parent>
   git checkout -b task-<id>-<name>
   ```
2. Do the work, until the task's `Done when` line in `tasks.md` is met or
   the user says the task is complete. Work in progress can be committed
   on the branch as `Task <id>: <summary>`, when the user says so one at a
   time, or freely in a batch.
3. End the task with the Task Commits below, in order.
4. Merge into the parent:
   - External Forge `ON`: hand over to the adapter skill, which follows the
     forge's merge request rules. Do not merge locally. Once the adapter
     reports the request merged, update the parent from the remote.
   - Otherwise:
     ```sh
     git checkout <parent>
     git merge --no-ff task-<id>-<name> -m "Merge task-<id>-<name> into <parent>"
     ```
5. Start the next task's branch from the parent, see After the Merge in
   [end-task.md](end-task.md).

Iterative tasks are driven by the user's notes in real time: make changes
as directed, commit only when told, and record each decision in `notes.md`
as you go. The task is complete when the user says so. An iterative task
is never part of a batch.

## Task Commits
Each is a commit of its own, so the merge shows the work, the systems
engineering and the documentation together and each can be reviewed.

| Order | Commit | Holds | Message |
| :-- | :-- | :-- | :-- |
| 1 | Work and context | The task's file changes, with the context updated as in [end-task.md](end-task.md): the notes cleaned up, the task marked `[x]` in `plan.md`, and the smoke test. | `Task <id>: <summary>` |
| 2 | Systems engineering | Only when Systems Engineering is `ON`. What the `engomagic-sys-eng` skill changes at the hand over. | `Task <id>: systems engineering` |
| 3 | Documentation | Only when Documentation is `ON`. What the `engomagic-documentation` skill changes at the hand over. | `Task <id>: documentation` |
| 4 | Merge notes | The task's entry in `merges.md`. When this task completes its milestone, the milestone is marked `[x]` in `notes.md`. | `Task <id>: merge notes` |

## Fix Branches
A fix is small unplanned work with no task in `plan.md` or `tasks.md`. It
follows the Task Flow on a `fix-<name>` branch from `development`, with
`Fix:` in place of `Task <id>:` in the commit messages. Its entry in
`merges.md` is headed `# Fix: <Title>`, and it has a summary and smoke test
in `notes.md` like a task.

# Feature Branches
Off by default. It is turned on with `Feature Branches is ON` under
`## Git Workflow` in the settings.

A feature is a larger piece of work made of several tasks, the same as an
issue with child issues on a forge. Its tasks reach `development`
together, through the feature branch: task -> feature -> development.

- **Branches.** `feature-<id>-<name>` from `development`, and each of its
  tasks from the feature branch. A task with no feature still branches
  from `development`.
- **Tasks.** Each follows the Task Flow with the feature branch as its
  parent, with its own Task Commits and its own entry in `merges.md`.
- **The feature.** Once every task in it is merged, make one final commit
  on the feature branch, `Feature <id>: merge notes`. It holds the
  feature's entry in `merges.md`, which summarises its tasks' entries, the
  feature marked `[x]` in `plan.md`, and the milestone marked in `notes.md`
  when the feature completes it. Then merge the feature into `development`
  as in step 4 of the Task Flow.
- **Falling behind.** Bring a long running feature branch up to date by
  merging `development` into it. Never rebase it.
- **Depth and naming.** By default a feature holds tasks and not other
  features. A different depth, or different branch names, is written as an
  override under `## Git Workflow`. Each level works the same way.

How a feature is written in `plan.md` and `tasks.md` is in
[context-files.md](context-files.md).

# Batch Mode
The user names a set of tasks to be completed. Do them in order, each one
through the whole Task Flow: the work, the Task Commits, the merge, and the
next task's branch. Commits and merges into a feature branch or
`development` are made without asking. A task is complete when its
`Done when` line is met.

A batch stops, and the user is told why, when:

- The next task is a release or an iterative task. Neither is ever part of
  a batch.
- A task fails: its `Done when` line cannot be met or is missing, the
  build or checks break, a Hard Rule would be broken, or there are three
  errors in a row for the same issue. Leave the branch as it is, unmerged.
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
- The subagent does the task through to its merge, or to its merge request
  when External Forge is `ON`. It reports what it did and the smoke test,
  and is ended.
- Check the report and the branch, and that the merge is in the parent,
  before starting the next subagent.

# Release Flow
A release is a task, normally the last of its milestone, e.g.
`Task 11: Release v0.1.0-rc1` on the branch `task-11-release`. It follows
the Task Flow with the differences below. It is never part of a batch: it
is reviewed, and each step is made at the user's direction.

1. Branch the release task from `development` once every other task in the
   milestone is merged.
2. The work, on the release branch:
   - Write the release's entry in `.engomagic/releases.md`, see
     [context-files.md](context-files.md) for the format and what it is
     built from.
   - Set the version in the project's version file to `X.Y.Z`, without the
     `-rcN`.
3. Review. The release branch is NOT merged until the user has reviewed the
   release.
4. After review, make the Task Commits. The work and context commit is
   `Task <id>: release notes for vX.Y.Z-rcN`. The hand over is the Release
   point. The merge notes commit marks the milestone `[x]` in `notes.md`
   when the release completes it.
5. With human approval, merge and tag:
   ```sh
   git checkout development
   git merge --no-ff task-<id>-release -m "Merge task-<id>-release into development"
   git checkout staging
   git merge --no-ff development -m "Merge development into staging for vX.Y.Z-rcN"
   git tag -a vX.Y.Z-rcN -m "vX.Y.Z-rcN <release title>"
   ```
6. A failed review or a fix after tagging means a new release candidate.
   Fix on a task or fix branch and merge it to `development`. Then a new
   release task, added to the plan with the user's word, writes the entry
   for `vX.Y.Z-rc(N+1)` and follows this flow again.
7. Production, with human approval and only once the release candidate has
   been accepted on staging:
   ```sh
   git checkout master
   git merge --no-ff staging -m "Merge staging into master for vX.Y.Z"
   git tag -a vX.Y.Z -m "vX.Y.Z <release title>"
   ```
   The `releases.md` entry for `vX.Y.Z` must be in the tagged commit. It is
   written on a release task and reaches `master` through `development` and
   `staging`, the same as for a release candidate.

When External Forge is `ON`, the merges into `staging` and `master` and the
tags are made through the adapter skill, which gets the approval on the
forge.

## Versions
Semantic versions: `v[major].[feature].[patch]`.
- `staging` tags: `vX.Y.Z-rcN`, `N` starting at 1.
- `master` tags: `vX.Y.Z`.
- A milestone usually bumps the feature number. Pre 1.0 the major is 0.
  Patch is for fixes only.
