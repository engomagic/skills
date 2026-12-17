Git Workflow
============

The Hard Rules in the skill's `SKILL.md` apply to everything here.

This file is the default, used when `git-workflow` and `versions` are
`default` in the settings. Where either is `custom`, the user's
instructions under that setting override what is here, see
[settings.md](settings.md).

# Branches
Three branches are permanent. Every other branch is short lived. Three
types start from `development`: a milestone's feature branch, a fix and a
release. Task branches and nested feature branches start from the feature
branch of their parent.

| Branch | From, and merges back into | Purpose |
| :-- | :-- | :-- |
| `master` | | Production. Receives merges from `staging` only, tagged `vX.Y.Z`. |
| `staging` | | Release candidates. Receives merges from `development` only, tagged `vX.Y.Z-rcN`. |
| `development` | | Integration. Receives milestone, fix and release branches, each with human approval. |
| `feature-milestone-<n>-<thing>` | `development` | One for each milestone. All the work of the milestone is gathered here. |
| `feature-<id>-<name>` | Its parent's feature branch | One for each task that has child tasks. |
| `task-<id>-<name>` | Its parent's feature branch | One for each task with no child tasks. The work is done here. |
| `fix-<id>-<name>` | `development` | A small unplanned fix. Rare. |
| `release-task-<id>-<name>` | `development` | The release task of a milestone. |

Merge order: task -> feature -> milestone feature -> development -> staging -> master

- `<n>` is the milestone number. `<thing>` is a short name for the
  milestone and is optional, `feature-milestone-1` is a complete name. If
  the user gives the name later, rename the branch only when asked.
- `<id>` is the number of the task or fix in `.engomagic/plan.md`, and
  `<name>` is a short kebab case name, e.g. `task-12-uart-driver`,
  `release-task-14-v0.2.0-rc1`.

## Parents And Children
The branches mirror the parents and children in `plan.md`, and nothing
else creates a branch.

- A milestone is the top parent. Its tasks are its children and branch
  from `feature-milestone-<n>-<thing>`.
- A task with child tasks is a parent. It has the branch
  `feature-<id>-<name>`, from its own parent's feature branch, and its
  children branch from it. This repeats to any depth.
- A task with no children has a task branch, from its parent's feature
  branch.
- The structure grows as the work does. When a task turns out to need
  child tasks, add them to the plan with the user's word and rename its
  branch from `task-<id>-<name>` to `feature-<id>-<name>`.

Every merge is `git merge --no-ff`. A feature branch then has one merge
commit for each child, in which that child's commits can be seen, and the
merge of the milestone into `development` shows the whole milestone.

Merge commit messages:
- `Merge <branch> into <parent>`, for a task, feature, fix or release
  branch
- `Merge development into staging for vX.Y.Z-rcN`
- `Merge staging into master for vX.Y.Z`

After a branch is merged it can be deleted with the user's approval,
except a milestone's feature branch that still has work to come. To
remove all the old branches at once, see [prune.md](prune.md).

# New Repo Setup
When the repo has only its first branch:

1. Check the tree is clean and the branch has at least one commit. If there
   are no commits, make an initial commit of what exists with the user's
   approval.
2. The production branch is `master`. If the repo's branch has another
   name, such as `main`, ask the user whether to rename it or to record the
   name as a custom instruction under `git-workflow` in the settings.
3. Create the branches from it:
   ```sh
   git branch staging master
   git branch development master
   git branch feature-milestone-1 development
   ```
4. Set up the context files, see Setting Up A New Project in
   [curate-context.md](curate-context.md).
5. Push the new branches only if the user asks.

# Working Modes
The user chooses how tasks are worked. Both modes make the same commits and
merges. They differ in what waits for the user.

| Mode | When | Commits, and merges into a feature branch |
| :-- | :-- | :-- |
| One at a time | The default. The user reviews each task. | Each waits for the user's word. |
| Batch | The user names a set of tasks to be completed. | Made without asking, one task after another, in order. |

In both modes, merges into `development`, `staging` and `master`, tags and
deployment need human approval every time. They are never part of a batch.

# Task Flow
The parent is the feature branch the task belongs to: the milestone's, or
that of its parent task.

1. Branch from the parent, and mark the task `[/]` in `plan.md`:
   ```sh
   git checkout <parent>
   git checkout -b task-<id>-<name>
   ```
2. Do the work, until the task's `Done when` line in `tasks.md` is met or
   the user says the task is complete. An attempt that fails can be committed
   before trying again, see Failed Attempts.
3. End the task with the Task Commits below, in order.
4. Merge into the parent:
   - `forge` is `on`: hand over to the `engo-forge` skill, which follows
     the forge's merge request rules. Do not merge locally. Once it
     reports the request merged, update the parent from the remote.
   - Otherwise:
     ```sh
     git checkout <parent>
     git merge --no-ff task-<id>-<name> -m "Merge task-<id>-<name> into <parent>"
     ```
5. Start the next task's branch from its parent, see After the Merge in
   [project-workflow.md](project-workflow.md).

Iterative tasks are driven by the user's notes in real time: make changes
as directed, commit only when told, and record each decision in `notes.md`
as you go. The task is complete when the user says so. An iterative task
is never part of a batch.

## Task Commits
A task ends with these commits on its branch, in this order. Each is a
commit of its own so each can be read on its own.

| Order | Commit | Holds | Message |
| :-- | :-- | :-- | :-- |
| 1 | Implementation and context | The task's file changes together with its context update, as in [project-workflow.md](project-workflow.md): the notes cleaned up and the smoke test. The task is still `[/]` in `plan.md`. | `Task <id>: <summary>` |
| 2 | Systems engineering | Only when `syseng` is `on`. What the `engo-syseng` skill changes in `.engomagic/syseng/` at the hand over, with any changes it makes to the notes. | `Task <id>: systems engineering` |
| 3 | Documentation | Only when `doco` is `on`. What the `engo-doco` skill changes in `.engomagic/doco/` at the hand over, with any changes it makes to the notes. | `Task <id>: documentation` |
| 4 | Complete | The task marked `[x]` in `plan.md`, and its entry in `merges.md`, which records the merge of this branch into its parent. Nothing else. | `Task <id>: complete` |

The implementation and context are one commit on purpose. Someone reading
that one commit sees what the task changed in the project, which files
changed, and from the smoke test in the notes how to check it. Do not
split the context update into a commit of its own.

The task stays `[/]` in every commit before the last, because until then
it is not done: an attempt can fail, and the hand overs can find more to
do. The complete commit is the final commit on the branch and is made
immediately before the merge, once the merge is going ahead: one at a
time, when the user gives the word to merge. If the merge does not go
ahead, do not make it.

## Failed Attempts
The implementation and context commit is made once the work passes: the
build, the checks and the task's `Done when` line. When an attempt fails,
it can be committed as it stands before trying again, as
`Task <id>: attempt <n>, <what failed>`, so the branch shows what was
tried. These commits come before the Task Commits.

Three failed attempts in a row at the same task is the limit in the Hard
Rules. Stop, write what was tried and why each attempt failed under the
task in Carried Forward in `notes.md`, commit that with the last attempt,
and report to the user. Leave the branch unmerged.

## Ending A Feature
A feature branch is ended once every child of it is merged into it.

1. Make the final commit on the feature branch, immediately before its
   merge. It holds the feature's entry in `merges.md`, which summarises
   its children's entries, and the parent task marked `[x]` in `plan.md`.
   The message is `Task <id>: complete`. On a milestone's feature branch
   it is `Milestone <n>: merge notes` and holds the entry only: the
   milestone is marked complete by its release.
2. A nested feature merges into its parent's feature branch as in step 4
   of the Task Flow, and follows the working mode.
3. A milestone's feature branch waits for the Milestone Review below. It
   can also be merged before every child is merged, see Merging Before
   The Milestone Is Complete.

Bring a long running feature branch up to date by merging its parent into
it. Never rebase it.

## Milestone Review
The merge of a milestone's feature branch into `development` is the merge
request for the milestone, and the user's point of review. In that one
request the user sees every implementation change, the project context at
its latest, the systems engineering and the documentation, and decides
whether the milestone is fit to be on `development` and ready for release.

When the feature branch is ended, tell the user it is ready for review and
give them what they need to decide:
- The milestone's entry in `merges.md`, which is the description of the
  merge request.
- Tested: the smoke test of each task, and the test records when `syseng`
  is `on`.
- Traceable: what the `engo-syseng` skill reports, when `syseng` is `on`.
- Documented: what the `engo-doco` skill produced, when `doco` is `on`.
- Anything not done: tasks left `[/]`, failed attempts, and what is
  carried forward.
- How to see it: `git diff development...feature-milestone-<n>-<thing>`
  for the changes, and `git log --first-parent` on the feature branch for
  one merge commit for each task.

The merge is made only with the user's approval:
```sh
git checkout development
git merge --no-ff feature-milestone-<n>-<thing> -m "Merge feature-milestone-<n>-<thing> into development"
```

### Merging Before The Milestone Is Complete
A milestone does not have to be complete to be merged. The user can ask
for its feature branch to be merged into `development` while features and
tasks of the milestone are still in progress, so that what is finished can
be released without waiting for the rest. Long running features are the
usual reason. The milestone's feature branch is then merged more than
once, and each merge is a Milestone Review of its own.

- Only what is merged into the milestone's feature branch goes out.
  Features and tasks still on their own branches stay there and are
  merged later. Tell the user which are included and which are not.
- Make the `Milestone <n>: merge notes` commit before each merge. Its
  entry in `merges.md` covers what has been merged into the feature branch
  since the last merge into `development`.
- The milestone's feature branch is kept after the merge and work carries
  on from it. Do not delete or prune it until the milestone is complete.
- After a release, merge `development` into the milestone's feature
  branch, so the work that continues has the release notes and version.
- A release made from such a merge does not complete the milestone. The
  milestone stays `[/]` until every task in it is `[x]` and its last
  release is made.

This is the point a forge is expected to be used. When `forge` is `on`,
the `engo-forge` skill opens the merge request on the forge, and the
forge's own merge rules are the guard rails for the review, the merge and
the deployment that follows. The forge then holds every branch, not only
this one. When `forge` is `off`, the review is made locally from the same
information.

## Fix Branches
A fix is small unplanned work found outside a milestone's feature branch,
such as a fault in a release candidate. It should be rare: work that
belongs to a milestone is a task on that milestone's feature branch.

- It takes the next number in the task series and one line in `plan.md`,
  `Fix <id>: <Title>`. It has no entry in `tasks.md`.
- It follows the Task Flow on `fix-<id>-<name>` with `development` as its
  parent, and `Fix <id>:` in place of `Task <id>:` in the commit messages.
  Its entry in `merges.md` is headed `# Fix <id>: <Title>`.
- Its merge into `development` needs human approval, so a fix is never
  part of a batch.
- A fix reaches `staging` only through a release. After the merge, ask the
  user whether to add a release task for the next release candidate or
  patch version, see Release Flow.

# Batch Mode
The user names a set of tasks to be completed. Do them in order, each one
through the whole Task Flow: the work, the Task Commits, the merge into its
feature branch, and the next task's branch. A nested feature is ended and
merged into its parent when its last child is. A task is complete when its
`Done when` line is met.

A batch stops, and the user is told why, when:

- The next step is a merge into `development`. A batch ends on the
  milestone's feature branch at the latest.
- The next task is a release, a fix or an iterative task. None is ever
  part of a batch.
- A task fails: its `Done when` line cannot be met or is missing, the
  build or checks break, a Hard Rule would be broken, or there are three
  failed attempts in a row, see Failed Attempts. Leave the branch as it
  is, unmerged.
- `forge` is `on` and a merge request is waiting. The batch pauses until
  the `engo-forge` skill reports the request merged, or reports that it
  will not merge on its own.

When the batch ends, report each task: what was done, what was committed
and merged, and its smoke test.

## Subagents
If the user asks for it, do each task of the batch in a subagent. This
keeps the main context small.

- One task for each subagent, IN ORDER. Never in parallel, each task
  starts from the merge of the one before.
- The subagent does the task through to its merge, or to its merge request
  when `forge` is `on`. It reports what it did and the smoke test, and is
  ended.
- Check the report and the branch, and that the merge is in the parent,
  before starting the next subagent.

# Release Flow
A release is a task in the plan, normally the last of its milestone, e.g.
`Task 14: Release v0.2.0-rc1` on the branch `release-task-14-v0.2.0-rc1`.
It follows the Task Flow with `development` as its parent and the
differences below. It is never part of a batch: it is reviewed, and each
step is made at the user's direction.

1. Branch the release task from `development`, once the user has merged
   into `development` what the release is to hold: the milestone's feature
   branch, or the fixes since the last release.
2. The work, on the release branch:
   - Write the release's entry in `.engomagic/releases.md`, see
     [curate-context.md](curate-context.md) for the format and what it is
     built from.
   - Set the version in the project's version file to `X.Y.Z`, without the
     `-rcN`.
3. Review. The release branch is NOT merged until the user has reviewed the
   release.
4. After review, make the Task Commits. The implementation and context
   commit is `Task <id>: release notes for vX.Y.Z-rcN`. The hand over is
   the Release point. The release task is still `[/]`.
5. With human approval for the merge, make the final commit on the release
   branch, `Task <id>: complete`. It marks the release: the release task
   `[x]` in `plan.md`, the release's line under its milestone in Current
   Status in `notes.md`, the milestone `[x]` there when the release
   completes it, and the one line entry in `merges.md`.
6. Then merge and tag:
   ```sh
   git checkout development
   git merge --no-ff release-task-<id>-<name> -m "Merge release-task-<id>-<name> into development"
   git checkout staging
   git merge --no-ff development -m "Merge development into staging for vX.Y.Z-rcN"
   git tag -a vX.Y.Z-rcN -m "vX.Y.Z-rcN <release title>"
   ```
7. A failed review or a fault found after tagging means a new release
   candidate. Fix it on a fix branch and merge that to `development`. Then
   a new release task, added to the plan with the user's word, writes the
   entry for `vX.Y.Z-rc(N+1)` and follows this flow again.
8. Production, with human approval and only once the release candidate has
   been accepted on staging:
   ```sh
   git checkout master
   git merge --no-ff staging -m "Merge staging into master for vX.Y.Z"
   git tag -a vX.Y.Z -m "vX.Y.Z <release title>"
   ```
   The `releases.md` entry for `vX.Y.Z` must be in the tagged commit. It is
   written on a release task and reaches `master` through `development` and
   `staging`, the same as for a release candidate.

When `forge` is `on`, the merges into `development`, `staging` and
`master` and the tags are made through the `engo-forge` skill, which gets
the approval on the forge.

## Versions
Semantic versions: `v[major].[feature].[patch]`.
- `staging` tags: `vX.Y.Z-rcN`, `N` starting at 1.
- `master` tags: `vX.Y.Z`.
- A milestone usually bumps the feature number. Pre 1.0 the major is 0.
- A fix to a release candidate that is not yet on `master` makes the next
  release candidate. A fix to a version that is on `master` bumps the
  patch number.
