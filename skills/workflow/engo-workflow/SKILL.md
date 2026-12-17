---
name: engo-workflow
description: engo-workflow provides a project workflow and a git workflow, and curates a local context in an .engomagic/ directory that is committed with the project and records the need, plan, tasks, notes, merge notes and release notes. Use in any project with an .engomagic/ directory at its root, at the start of a session, when planning, starting or ending a task, and before committing, branching, merging, tagging or releasing. Use when asked to set the workflow up in a new project.
---

ENGOMAGIC WORKFLOW
==================

# Reference Files

- [references/start.md](references/start.md) : Use when starting the workflow for the first time in this session to give a project status, and continue the work or to setup the workflow for the first time.
- [references/settings.md](references/settings.md) : Use when starting the workflow for the first time to read the settings for the workflow defined in the AGENTS.md file between the <engomagic> tags, and to create or update them. The default settings are in [assets/settings-default.md](assets/settings-default.md).
- [references/curate-context.md](references/curate-context.md) : Use when reading, updating or creating the local context files in .engomagic/
- [references/git-workflow.md](references/git-workflow.md) : Use when committing, creating or merging branches, working a batch of tasks, applying tags, and managing releases.
- [references/prune.md](references/prune.md) : Use when the user asks to prune or clean up old branches.
- [references/project-workflow.md](references/project-workflow.md) : Use when using this workflow, to know when to curate content, manage commits, and manage the project plan and tasks, and how to proceed with work in this project.

# Hard Rules
- Merging into `development`, `staging` or `master`, releasing (tagging) and 
    deploying MUST have human approval before going ahead. Ask every time, an
    approval for one does not cover the next.
- Never commit to `master` or `staging` directly, they only receive merges.
- A release or a fix is never part of a batch of tasks, each is its own
    separate branch from `development`.
- Never push or deploy unless asked. When `forge` is `on`, the
    `engo-forge` skill pushes what its merge requests need.
- If the repository has no remote set, do not guess one, and do not add
    one or look for one on a forge. Tell the user there is no remote and ask
    what they want to do.
- Commits on a task or feature branch, and merges into a feature branch
    follow the working mode. One at a time they wait for the user's word. In a
    batch they go ahead for the tasks in the batch. Only work in a batch
    when the user asks for it.
- Never force push, rebase shared branches, or delete tags.
- Never delete a branch that is not merged without the user confirming that
    branch by name.
- Never edit `need.md` on your own, it requires user direction. 
- Never edit `releases.md` outside a release task.
- Never change a setting in the `<engomagic>` block on your own. The user
    sets them.
- Stop if there are three failed attempts in a row at the same task.
    Record what was tried in `notes.md` and report.


Applies to projects with an `.engomagic/` directory in the root. The
project's `AGENTS.md` overrides anything here, or in the reference files,
if they disagree.

If the project has no `.engomagic/` directory, offer to set the workflow
up, and do nothing else from this skill until the user accepts. Do not
offer if the project's `AGENTS.md` says not to ask. If the user accepts,
see [references/curate-context.md](references/curate-context.md). If the
user declines, do not offer again in the session, and tell them that a
line in `AGENTS.md` saying not to ask stops the offer in later sessions.

# Forge Agnostic
Everything needed to run the project is kept in the repo. The context
files hold what a forge such as GitHub or GitLab would otherwise hold:
milestones, issues (the tasks, and features with child tasks), merge
request descriptions (the merge notes) and release notes.

The repo is the record, and this workflow works in full with no forge and
no network. Connecting out is a choice: when `forge` is `on`, the
`engo-forge` skill syncs the context with the forge. The other Engomagic skills
follow the same rule.

# Settings
The settings for the Engomagic skills are in the project's `AGENTS.md`,
between `<engomagic>` and `</engomagic>` tags. The default block is
[assets/settings-default.md](assets/settings-default.md).

| Setting | Default | Otherwise |
| :-- | :-- | :-- |
| `syseng` | `off` | `on`: the `engo-syseng` skill is used. |
| `doco` | `off` | `on`: the `engo-doco` skill is used. |
| `forge` | `off` | `on`: the `engo-forge` skill is used. |
| `git-workflow` | `default` | `custom`: the user's instructions under the setting override the git workflow. |
| `project-workflow` | `default` | `custom`: the user's instructions under the setting override the project workflow. |
| `versions` | `default` | `custom`: the user's instructions under the setting override the version numbers and tags. |

If the block is missing, create it from the default block and tell the
user. How the settings are read, created and changed is in
[references/settings.md](references/settings.md).

# Hand Over Points
At each point below, do this workflow's own part, then hand over to each
skill named that is switched on. That skill defines what it does there.

| Point | When | Hand over to |
| :-- | :-- | :-- |
| Start up | At the end of the Start Up Check. | All that are on. |
| Planning | When a milestone's tasks are drafted or a task's scope changes, before the plan is presented to the user. | All that are on. |
| Ending a task | After the task's implementation and context commit. What each skill changes goes in a commit of its own. | Systems engineering, then documentation. |
| Merging | When a branch is ready to merge into its parent. | The `engo-forge` skill, which follows the forge's merge request rules in place of the local merge. |
| Release | On a release task, in place of Ending a task. | Systems engineering, then documentation. |

| Skill | Owns |
| :-- | :-- |
| `engo-syseng` | `.engomagic/syseng/`, including the labelled needs it derives from `need.md`. `need.md` itself stays with this workflow. |
| `engo-doco` | `.engomagic/doco/`. |
| `engo-forge` | What is synced with the forge, and in which direction. |

- Edit nothing in another skill's directory, and do not create it.
- The other skills may add lines to a task in `tasks.md` and `plan.md`,
  such as links to requirements. Keep those lines and do not change them.
- If a setting is `on` and its skill is not available, stop at the hand
  over point and tell the user. Do not do that skill's work in its place.

# Start Up Check
At the start of a session:
- Read the project's `AGENTS.md` and the settings between the `<engomagic>`
  tags. If the block is missing, create it from
  [assets/settings-default.md](assets/settings-default.md).
- `git status`, `git branch -a`, `git tag`, and the current branch.
- Note any task or feature branches not merged into their parent, and any
  branches with no commits beyond `development` that look stale.
- Read `plan.md` and `notes.md` to find the current milestone and task.
- Hand over to the skills that are switched on, see Hand Over Points.
- Report to the user: the settings and any that are `custom`, anything
  this check created and what it means, the current branch, the current
  milestone and task, and any unmerged or stale branches.

# Context Files
The files in `.engomagic/` carry the context between sessions. They are
committed with the project, and are up to date when a task's commits are
made. Status marks: `[ ]` not started, `[/]` in progress, `[x]` complete.
The format of each file is in
[references/curate-context.md](references/curate-context.md).

| File | Holds | Update when |
| :-- | :-- | :-- |
| `need.md` | The need for the project, described in the user's words. | The user states a new or changed need. Never on your own. |
| `plan.md` | The milestones, each with its description and its task checklist. | A milestone is planned, or a task changes status: `[/]` when its branch is started, `[x]` in its complete commit, the final commit before its merge. |
| `tasks.md` | The task descriptions, each with a `Done when` line. | A milestone is planned, or the user changes a task's scope. |
| `notes.md` | Current notes kept between sessions, with the milestone checklist. | Every task, in its implementation and context commit: what was built that the next session needs, its smoke test, decisions, open questions, and notes that are no longer true removed. A milestone is marked `[x]` in the complete commit of the release that completes it. |
| `merges.md` | Merge notes, one entry for each merge of a branch into its parent. | In the branch's final commit, immediately before it is merged. |
| `releases.md` | Semantic version release notes. | Only on a release task branch. |

- Task marks are in `plan.md` only. Milestone marks are in `notes.md` only,
  under Current Status.
- A task is complete when its `Done when` line in `tasks.md` is met, or
  the user says it is. A milestone is complete when every task in it is,
  its release included.
- This workflow keeps no test records. The summary of each completed task
  in `notes.md` has a brief smoke test for the user to run. Tests that are
  written down, tracked and traced belong to the `engo-syseng` skill.
- Keep the project `README.md` structure section current when files or
  directories are added or removed.
- A context file that grows above 500 lines is split into an index and a
  directory, see File Expansion in
  [references/curate-context.md](references/curate-context.md).

# Git Workflow
Merge order: task -> feature -> milestone feature -> development -> staging -> master

- Each milestone has a feature branch from `development`. Its tasks branch
  from it and merge back into it. A task ends with one implementation and
  context commit, then a systems engineering commit and a documentation
  commit when those are on. It stays `[/]` until a final complete commit
  marks it `[x]` and records the merge, immediately before the merge.
- A task with child tasks has a feature branch of its own, which its
  children branch from.
- The merge of the milestone into `development` is the user's review of
  the whole milestone to date: implementation, context, systems engineering and
  documentation in one merge request. A release task branch then takes it
  to `staging`.
- One at a time is the default: each commit and merge waits for the user's
  word. In a batch, which the user asks for, commits and merges into a
  feature branch go ahead for the tasks named.

The branches, the task, batch and release flows, and the versions are in
[references/git-workflow.md](references/git-workflow.md). Ending a task
and its context clean up are in
[references/project-workflow.md](references/project-workflow.md).
