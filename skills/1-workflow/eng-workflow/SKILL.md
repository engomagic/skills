---
name: eng-workflow
description: eng-workflow provides a project workflow and a git workflow, and curates a local context in an .engomagic/ directory that is committed with the project and records the need, plan, tasks, notes, merge notes and release notes. Use in any project with an .engomagic/ directory at its root, at the start of a session, when planning, starting or ending a task, and before committing, branching, merging, tagging or releasing. Use when asked to set the workflow up in a new project.
---

ENGOMAGIC WORKFLOW
==================

# Reference Files
Read the reference before doing the work it covers.

- [references/project-workflow.md](references/project-workflow.md) : How the project is worked. Use when planning a milestone, starting, working or ending a task, working a batch, reviewing a milestone, making a fix or a release, or pruning branches, for the order of things and what waits for the user.
- [references/git-workflow.md](references/git-workflow.md) : How to use git. Use when creating a branch, committing, merging, tagging or deleting branches, for the branch names, commit messages, commands and version numbers.
- [references/curate-context.md](references/curate-context.md) : How to read and update files. Use when reading, updating or creating the local context files in .engomagic/, for how much of the context to read for the work in hand, when handing work to a subagent, and for the clean up at the end of a task.
- [references/settings.md](references/settings.md) : Use when the <engomagic> settings block in the AGENTS.md file is missing, when a setting is custom, and to create or change the settings. The default settings are in [assets/settings-default.md](assets/settings-default.md).
- [references/start.md](references/start.md) : Use when the project is not a git repository, has no .engomagic/ directory, or the directory is missing context files, to offer and set up the workflow for the first time.

# Hard Rules
- Merging into `development`, `staging` or `master`, releasing (tagging) and
    deploying MUST have human approval before going ahead. Ask every time, an
    approval for one does not cover the next. The one exception is the
    approval of a reviewed release, which covers its merges into
    `development` and `staging` and its release candidate tag, see Release
    in [references/project-workflow.md](references/project-workflow.md).
    Production is always a separate approval: a release to production is
    reviewed and approved on its own, and that approval covers its merges
    into `development`, `staging` and `master` and its `vX.Y.Z` tag.
- Never commit to `master` or `staging` directly, they only receive merges.
- A release or a fix is never part of a batch of tasks, each is its own
    separate branch from `development`.
- Never push or deploy unless asked. When `forge` is `on`, the
    `eng-forge` skill pushes what its merge requests need.
- If the repository has no remote set, do not guess one, and do not add
    one or look for one on a forge. Tell the user there is no remote and ask
    what they want to do.
- Commits on a task, rig, feature or milestone branch, and merges into a
    task, feature or milestone branch follow the working mode. One at a time they wait for
    the user's word. In a batch they go ahead for the tasks in the batch.
    Only work in a batch when the user asks for it.
- Never force push, rebase shared branches, or delete tags.
- Never delete a branch that is not merged without the user confirming that
    branch by name.
- The user controls `need.md`. Change it only as they state or agree, and
    never to make it match what was built.
- Never edit `releases.md` outside a release task.
- Never change a setting in the `<engomagic>` block on your own. The user
    sets them.
- Stop if there are three failed attempts in a row at the same task.
    Record what was tried in `notes.md` and report.

# Start Up
At the start of a session, or when the workflow is first invoked:

1. If the project is not a git repository, has no `.engomagic/`
   directory, or the directory is missing any of its context files, follow
   [references/start.md](references/start.md) and do nothing else from
   this skill until the user accepts the set up.
2. Read the project's `AGENTS.md` and its `<engomagic>` settings. Where
   `AGENTS.md` and this skill disagree, `AGENTS.md` wins. If the block is
   missing, see [references/settings.md](references/settings.md).
3. Read the context, enough to get rolling: the README, the Description
   and headings of `need.md`, the current milestone in `plan.md`, the
   current task in `tasks.md`, all of `notes.md`, and any file the
   `curate-context` instructions add. What to read for other work is in
   What To Read When in
   [references/curate-context.md](references/curate-context.md).
4. `git status`, `git branch -a`, `git tag`. Note branches not merged into
   their parent, and stale ones with no commits beyond their parent. If
   the branch checked out is a rig branch, `rig-<id>_<harness>_<model>`,
   say so: the task is worked on it, see Rigs in
   [references/project-workflow.md](references/project-workflow.md).
5. Hand over to the skills that are switched on.
6. Report, in this order. Start with a short summary: what the project
   is, then its settings and any that are `custom`. The rest is lists
   under titles, with the status marks as check boxes, `[ ]`, `[/]` and
   `[x]`. Leave out a title that has nothing under it.
   - **Milestones.** Each milestone with its mark.
   - **Releases.** Only those that exist: the current `master` release,
     the newest `vX.Y.Z` tag; the current `staging` release, the newest
     `vX.Y.Z-rcN` tag, when it is not yet on `master`; and the planned
     release, the next release task in `plan.md` that is not complete,
     with whether it is for `staging` or `master`.
   - **Tasks.** Each task of the current milestone with its mark.
   - **The current task.** Its branch and state, its `Done when` line,
     then check boxes for what is done and what is left, and for what is
     to be decided with the user. Where there is more than one task in
     progress, one for each.
   - **Other notes.** Open questions and work carried forward for other
     tasks, anything this check created and what it means, any unmerged
     or stale branches, and anything in the repository that disagrees
     with the context.

# The Workflow
need -> milestones -> plan a milestone -> tasks -> milestone review -> release

- The user gives the need and the milestones. A milestone is planned into
  tasks, and no task starts until the user agrees the plan.
- Each milestone has a branch from `development`. Each task has a branch
  from its milestone's and merges back into it. Only a task with child
  tasks has a feature branch between.
- When the user asks, several harnesses or models can work the same task,
  each on a rig branch from the task's branch, and the user picks the one
  to merge into it.
- A task ends with one implementation and context commit, then a systems
  engineering commit and a documentation commit when those are on. A final
  commit marks it complete, immediately before its merge.
- The merge of a milestone into `development` is the user's review of the
  whole milestone to date. A release task then takes it to `staging` as
  a release candidate, and a second release task takes the accepted
  candidate to `master`, with release notes of its own.
- The context files in `.engomagic/` are kept current as this happens, so
  the repo is the whole record and a forge is a choice.

Merge order: [rig ->] task -> [feature ->] milestone -> development -> staging -> master

# Settings
The settings for the Engomagic skills are in the project's `AGENTS.md`,
between `<engomagic>` and `</engomagic>` tags. The default block is
[assets/settings-default.md](assets/settings-default.md).

| Setting | Default | Otherwise |
| :-- | :-- | :-- |
| `syseng` | `off` | `on`: the `eng-syseng` skill is used. |
| `syseng-rigor` | `low` | `medium` or `high`: the rigor level of the `eng-syseng` skill. |
| `syseng-lock-needs`, `syseng-lock-requirements`, `syseng-lock-design`, `syseng-lock-tests` | `none` | An item or a range: what the `eng-syseng` skill has locked. |
| `doco` | `off` | `on`: the `eng-doco` skill is used. |
| `forge` | `off` | `on`: the `eng-forge` skill is used. |
| `curate-context` | `default` | `custom`: the user's instructions under the setting add to or override how the context is curated. |
| `git-workflow` | `default` | `custom`: the user's instructions under the setting override the git workflow. |
| `project-workflow` | `default` | `custom`: the user's instructions under the setting override the project workflow. |
| `versions` | `default` | `custom`: the user's instructions under the setting override the version numbers and tags. |

When a setting is `custom`, read the user's instructions under it before
using the reference it varies.

# Other Skills
This workflow hands over to the skills that are switched on, at the Hand
Over Points in
[references/project-workflow.md](references/project-workflow.md).

| Skill | Owns |
| :-- | :-- |
| `eng-syseng` | `.engomagic/syseng/`, including the labelled needs it derives from `need.md`. `need.md` itself stays with this workflow. |
| `eng-doco` | `.engomagic/doco/`. |
| `eng-forge` | What is synced with the forge, and in which direction. |

Edit nothing in another skill's directory, and do not create it.
