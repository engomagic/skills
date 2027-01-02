Project Workflow
================

How the project is worked: the order of things from the need to a release,
and what waits for the user. How to use git is in
[git-workflow.md](git-workflow.md). How to update the context files is in
[curate-context.md](curate-context.md).

This file is the default, used when `project-workflow` is `default` in
the settings. Where it is `custom`, the user's instructions under that
setting override what is here, see [settings.md](settings.md).

# The Flow
need -> milestones -> plan a milestone -> tasks -> milestone review -> release

| Step | What happens | Waits for the user |
| :-- | :-- | :-- |
| Need | The user states the need. | Always. |
| Milestones | The user gives the milestones, in order. | Always. |
| Plan a milestone | Its tasks are drafted. | The plan is agreed before a task starts. |
| Tasks | Each is worked on its own branch and merged into its parent. | Depends on the mode, see Modes. |
| Milestone review | The milestone is merged into `development`. | Always. |
| Release | A release task takes `development` to `staging` as a release candidate. A second release task takes it to `master`. | Always, at each. |

# Need
- The user controls `need.md`. When they state a new or changed need,
  record it in their words, then ask whether the plan changes with it.
- You may suggest a change to the need, and make it when the user agrees
  to it. Agreeing to a plan, or giving the word to commit or merge, is
  not agreeing to a change to the need.
- Never change the need to match what was built, so that the work can be
  called done. The project is measured against the need, not the need
  against the project.
- Where the project and the need differ, in the plan or in what is
  built, say so and suggest one of three ways to settle it. The choice is
  the user's:
  - The need changes. With the user's agreement you make the change.
  - The project changes to meet the need.
  - The difference is a known exception, to be settled later. Record it
    under Open Questions in `notes.md`.
- Ask once. With no answer, record the difference as a known exception
  and carry on. Raise it again when it matters: when the milestone is
  planned or reviewed, and at a release. Do not ask again at every step.
- Agreeing to a plan agrees to what the plan states, the assumptions it
  lists included. Record those under Decisions.
- The Description of `need.md` is read at start up, so the need is in
  context for all the work of the session. It is read in full when
  planning a milestone.

## Clarifying The Need
The `eng-clarify` skill finds what a need contradicts, leaves out or
implies, asks the user, and rewrites the need in place. Where it is
available, offer it at these points. Offer once at each, and do nothing
with it until the user accepts:

- When the need is first defined, at the start of a project.
- When the user adds a sizeable update to the need.
- When a sizeable change to the need comes out of design work.

Something smaller that is settled about the need, in design or in any
other work, is a clarification. Record it in the need when it happens, as
the `eng-clarify` skill says, and tell the user it was added.

If the `eng-clarify` skill is not available, carry on without it:
record what the user states in their words, as above.

# Planning A Milestone
A milestone has no tasks until it is planned. Planning is normally the
first task of the milestone, e.g. `Task 12: Milestone 2 Planning`.

1. Read wide, so the plan is a good one: the need, the plan and the notes
   in full, what has been merged, and the parts of the project the
   milestone will touch. See What To Read When in
   [curate-context.md](curate-context.md).
2. Draft the tasks in `tasks.md`, each with a `Done when` line, and any
   rules for every task in the milestone. A task is one piece of work that
   can be reviewed and merged on its own.
3. Add the checklist to the milestone in `plan.md`, numbered on from the
   last task in the project. End it with the release task if the milestone
   is completed by a release, and with a second release task after it if
   the release is to go to production.
4. Most tasks are direct children of the milestone. Where several only
   make sense delivered together, nest them under a parent task.
5. Hand over to the skills that are switched on, see Hand Over Points.
6. Present the plan to the user. No task in it is started until the user
   agrees to the plan.

# Modes
The user chooses how tasks are worked. Every mode makes the same commits
and merges. They differ in what waits for the user.

| Mode | When | Commits, and merges into a milestone or feature branch |
| :-- | :-- | :-- |
| One at a time | The default. The user reviews each task. | Each waits for the user's word. |
| Batch | The user names a set of tasks to be completed. | Made without asking, one task after another, in order. |
| Iterative | The user drives one task with notes in real time. | Changes are made as directed and committed only when told. The task is complete when the user says so. |

In every mode, merges into `development`, `staging` and `master`, tags and
deployment need the user's approval every time.

## Batch
Do the tasks in order, each one through the whole of Working A Task. A
task is complete when its `Done when` line is met. A batch stops, and the
user is told why, when:

- The next step is a merge into `development`. A batch ends on the
  milestone branch at the latest.
- The next task is a release, a fix or an iterative task. None is ever
  part of a batch.
- A task fails: its `Done when` line cannot be met or is missing, the
  build or checks break, a Hard Rule would be broken, or there are three
  failed attempts in a row. Leave the branch as it is, unmerged.
- `forge` is `on`, the user has asked for task merges to go through it,
  and a merge request is waiting. The batch pauses until
  the `eng-forge` skill reports the request merged, or reports that it
  will not merge on its own.

If the user asks for it, do each task of the batch in a subagent, to keep
the main context small. One task for each subagent, in order and never in
parallel, since each task starts from the merge of the one before. Give
it the files and sections to read and the notes it needs, see Curating
in [curate-context.md](curate-context.md). The subagent does the task
through to its merge and reports. Check the report
and that the merge is in the parent before starting the next.

# Working A Task
The parent is the branch the task belongs to: the milestone's, or the
feature branch of its parent task.

1. **Start.** Branch from the parent and mark the task `[/]` in `plan.md`.
   If it is the first task of its milestone, mark the milestone `[/]` in
   `notes.md`. Read narrow, but enough to do the work without guessing: the
   task's description, its Carried Forward notes, and the parts of the
   need it serves. Tell the user what is ready to start and what it waits
   on from them.
2. **Work**, until the task's `Done when` line in `tasks.md` is met or the
   user says the task is complete.
3. **Failed attempts.** When an attempt fails its build, checks or
   `Done when` line, it can be committed as it stands before trying again,
   so the branch shows what was tried. After three in a row, stop. Write
   what was tried and why each failed under the task in Carried Forward in
   `notes.md`, commit that, and report. Leave the branch unmerged.
4. **End.** Once the work passes, update the context, see Ending A Task in
   [curate-context.md](curate-context.md). One at a time, present the
   clean up for review. Then make the implementation and context commit:
   the file changes and the context update together, so that one commit
   shows what the task changed and, from its smoke test, how to check it.
   The task is still `[/]`.
5. **Hand over** to the skills that are switched on, systems engineering
   then documentation. What each changes is a commit of its own.
6. **Complete.** Once the merge is going ahead, which one at a time is
   when the user gives the word, make the final commit. It marks the task
   `[x]` in `plan.md` and writes its entry in `merges.md`, and holds
   nothing else. If the merge does not go ahead, do not make it.
7. **Merge** into the parent. This merge is local, with `forge` `on` or
   `off`, unless the user has asked for task merges to go through the
   forge. See With A Forge in [git-workflow.md](git-workflow.md).
8. **After the merge.** Run the build or checks on the parent to confirm
   the merge is sound, then go on to the next task. Pushing waits for the
   user's word. The finished branch can be deleted with their approval.

The commits and their messages are in Commits in
[git-workflow.md](git-workflow.md).

## Parent Tasks
A task with child tasks is a parent, and has a feature branch that its
children branch from and merge into. A task can become a parent as the
work grows: add the children to the plan with the user's word.

A parent is ended once every child is merged into its feature branch.
Clean up the notes over all its children, see Ending A Parent Task Or A
Milestone in [curate-context.md](curate-context.md). Make its final
commit, which holds that clean up, marks it `[x]` and writes its
`merges.md` entry summarising its children, then merge it into its own
parent. This follows
the mode, the same as a task.

## Rigs
The user can have several harnesses or models work the same task and pick
the one to keep. Each works on a rig branch from the task's branch, in a
worktree of its own. Rigs are only used when the user asks for them, and a
task worked by rigs is never part of a batch.

- **Setting up.** Start the task as usual, so it has its branch and is
  `[/]`. Then make a rig branch and worktree for each harness and model
  the user names.
- **On a rig branch.** When the branch checked out is a rig branch, work
  the task on it: steps 2 to 5 of Working A Task. Do not make a task
  branch, do not make the complete commit and do not merge. Report, and
  say the rig is ready to be compared.
- **Picking.** The user picks the rig to keep. With their word, merge it
  into the task's branch, then complete and merge the task as usual, steps
  6 to 8.
- **The others** are never merged. Each is deleted, with its worktree,
  only when the user confirms it by name.

# Milestone Review
The merge of a milestone branch into `development` is the merge request
for the milestone and the user's point of review. In that one request they
see every implementation change, the context at its latest, the systems
engineering and the documentation, and decide whether it is fit to be on
`development` and ready for release.

When the milestone's tasks are merged, clean up the notes over the whole
milestone, see Ending A Parent Task Or A Milestone in
[curate-context.md](curate-context.md). Make the milestone's merge notes
commit, which holds that clean up and the milestone's `merges.md` entry.
Then tell the user it is ready, and give them what they need to decide:
- The milestone's entry in `merges.md`, which is the description of the
  merge request.
- Tested: the smoke test of each task, and the test records when `syseng`
  is `on`.
- Traceable: what the `eng-syseng` skill reports, when `syseng` is `on`.
- Documented: what the `eng-doco` skill produced, when `doco` is `on`.
- Anything not done: tasks left `[/]`, failed attempts, and what is
  carried forward.
- How to see it, see Merge in [git-workflow.md](git-workflow.md).

When the user asks for the merge outright, such as "merge it into
`development`", that is the approval and the merge goes ahead. The
review is still given: the reply that reports the merge shows the
milestone's entry, the smoke tests and anything not done, and does not
only say where they are.

Merge only with the user's approval. This is the point a forge is expected
to be used: when `forge` is `on`, the `eng-forge` skill opens the merge
request there, and the forge's own merge rules are the guard rails for the
review, the merge and the deployment that follows.

## Before The Milestone Is Complete
The user can ask for a milestone to be merged into `development` while
tasks of it are still in progress, so that what is finished can be
released without waiting for the rest. Long running features are the usual
reason. Each such merge is a Milestone Review of its own.

- Only what is merged into the milestone branch goes out. Tell the user
  which tasks are included and which are not.
- The `merges.md` entry and the notes clean up cover what was merged into
  the milestone branch since its last merge into `development`.
- The milestone branch is kept and work carries on from it. After a
  release, merge `development` into it so the work that continues has the
  release notes and version.
- The milestone stays `[/]` until every task in it is `[x]` and its last
  release is made.

# Fixes
A fix is small unplanned work found outside a milestone branch, such as a
fault in a release candidate. It should be rare: work that belongs to a
milestone is a task on that milestone.

- It takes the next number in the task series and one line in `plan.md`.
  It has no entry in `tasks.md`.
- It is worked as a task, on a fix branch with `development` as its
  parent. Its merge needs the user's approval, so a fix is never part of a
  batch.
- A fix reaches `staging` only through a release. After the merge, ask the
  user whether to add a release task for the next release candidate or
  patch version.

# Release
A release is a task in the plan, normally the last of its milestone. It is
worked as a task on a release branch, with `development` as its parent and
the differences below. It is never part of a batch: it waits for the
user's review, and what their approval covers is in step 4. When `forge`
is `on`, every merge and tag of a
release goes through the `eng-forge` skill, and none is made locally.

The steps below are for a release candidate, which goes to `staging`. A
release to production is a release task of its own and follows the same
steps, with the differences in Production.

1. Start once the user has merged into `development` what the release is
   to hold: the milestone, or the fixes since the last release.
2. Write the release's entry in `releases.md`, and set the version in the
   project's version file.
3. Review. Stop here, with nothing committed, and present the release
   for review. Being told to do or to start the release is not its
   approval: the approval comes after the user has seen the release
   notes and the version. When presenting it, say what the approval will
   cover.
4. The user's approval of the reviewed release, such as "go ahead",
   covers the whole of the release candidate: steps 5 to 7, the commits,
   the merges into `development` and `staging` and the release candidate
   tag. Do not stop to ask for each. It covers less only where the user
   says so. It never covers production.
5. After review, make the implementation and context commit and hand over
   at the Release point. The release task is still `[/]`.
6. Make the final commit. It marks
   the release: the release task `[x]` in `plan.md`, the release's line
   under its milestone in Current Status in `notes.md`, the milestone
   `[x]` there when the release completes it, and the one line entry in
   `merges.md`.
7. Merge the release branch into `development`, merge `development` into
   `staging`, and tag the release candidate.
8. A failed review, or a fault found after tagging, means a new release
   candidate: a fix, then a new release task added to the plan with the
   user's word.
9. Production is a release of its own, see Production. Being told the
   release candidate is accepted is not the approval of it.

## Production
A release to production takes the release candidate the user has accepted
on `staging` to `master`, and tags it `vX.Y.Z`. It has release notes of
its own, and a review and an approval of its own.

It is a release task in the plan, e.g. `- Task 5: Release v0.1.0 [ ]`,
on a release branch from `development`. Where the plan has none, add it
with the user's word. Being asked to release to production is that word.
The steps are those of Release, with these differences:

- **Start.** Only once the user says the release candidate is accepted.
  `development` is to hold nothing that is not on `staging`. If it does,
  stop and tell the user what: that work needs a release candidate of its
  own first, and the choice is theirs.
- **Step 2, the release notes.** Write the `vX.Y.Z` entry in
  `releases.md`, above the entries of its release candidates, see
  releases.md in [curate-context.md](curate-context.md). It is a full
  entry and not a line that points to a release candidate: what the
  version holds, from the entries of its release candidates, with what is
  not functional and the known issues as they stand now. The version file
  already holds `X.Y.Z`. Check it, and set it if it does not.
- **Step 3, the review.** Present the `vX.Y.Z` entry. It is the
  description of the merge into `master`: the user reviews that merge by
  it. Say what the approval will cover.
- **Step 4, the approval** covers the commits, the merges into
  `development`, `staging` and `master`, and the `vX.Y.Z` tag. It covers
  no deployment beyond them, and no push.
- **Step 6, the final commit.** The line under the milestone in Current
  Status is for `master`, e.g. ``  - `v0.1.0` tagged on `master` ``,
  beside the line of its release candidate.
- **Step 7, the merges.** Merge the release branch into `development`,
  `development` into `staging`, and `staging` into `master`, then tag
  `vX.Y.Z` on `master`. No release candidate tag is made: `staging`
  receives only the release notes. Before tagging, check that
  `releases.md` in the commit to be tagged has the `vX.Y.Z` entry. If it
  has not, stop and do not tag.
- **With a forge.** When `forge` is `on`, the `eng-forge` skill opens
  the merge request into `master` with the `vX.Y.Z` entry as its
  description, and puts the same entry on the release it makes for the
  tag. Neither is left empty or with a title only.
- **A version tagged without its entry.** A tag is never moved or
  deleted. Write the missing `vX.Y.Z` entry in the next release task, in
  its place in the order, and say in it that it was written after the
  tag.

# Hand Over Points
At each point, do this workflow's own part, then hand over to each skill
named that is switched on. That skill defines what it does there.

| Point | When | Hand over to |
| :-- | :-- | :-- |
| Start up | At the hand over step of Start Up in `SKILL.md`. | All that are on. |
| Planning | When a milestone's tasks are drafted or a task's scope changes, before the plan is presented to the user. | All that are on. |
| Ending a task | After the task's implementation and context commit. | Systems engineering, then documentation. |
| Merging | When a branch is ready to merge into `development`, `staging` or `master`, and for a tag. For a merge into any other branch, only when the user has asked for it to go through the forge. | The `eng-forge` skill. |
| Release | On a release task, in place of Ending a task. For a release candidate and again for a release to production. | Systems engineering, then documentation. |

If a setting is `on` and its skill is not available, stop at the hand over
point and tell the user. Do not do that skill's work in its place.

# Pruning
Task, rig, feature, fix and release branches are short lived. Prune them when
the user asks. A good time to offer is when a milestone is complete.

- Asking to prune approves deleting merged branches only, and only this
  once. An unmerged branch is deleted only when the user confirms it by
  name: for each, ask whether to merge it first, delete it or keep it.
- The branch of an unfinished milestone is kept, even when all its commits
  are in `development`.
- Before deleting, show the user the merged branches to go, the unmerged
  ones with what each would lose, and any uncommitted changes.
- Afterwards, report what was deleted, what was kept and anything that
  failed.

The commands are in Prune in [git-workflow.md](git-workflow.md).

# Reports
Keep each short. In a batch, hold the task reports for the end of the
batch.

- **A task:** what was done and its smoke test, what moved to the README
  or was deleted from the notes that the user might want back, what each
  skill handed over to did, what was committed and merged or is waiting
  for the user's word, and what the next task needs from them to start.
- **A batch:** each task as above, and why the batch stopped.
