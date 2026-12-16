---
name: engo-workflow
description: "[Engomagic] engo-workflow provides a task based workflow maintaining an .engomagic/ project local context containing the need, plan, notes, task, merge, and release files. Use this at the start of a session or when commanded and throughout the project flow to curate those files and manage the git workflow, commits, merges and releases. Reads the <engomagic> settings in the project's AGENTS.md and, when they are switched on, hands over to the engo-syseng skill for requirements, design and traceability, to the engo-doco skill for documentation, and to the engo-forge skill to sync the context with GitHub or GitLab. Use in any project that has an .engomagic/ directory in its root, at the start of a session, before creating branches, committing, merging, tagging or releasing, when planning or ending a task, and when the user asks to change the Engomagic settings. In a project with no .engomagic/ directory, offer to set the workflow up, unless the project's AGENTS.md says not to ask."
---

ENGOMAGIC WORKFLOW
==================

Applies to projects with an `.engomagic/` directory in the root. The
project's `AGENTS.md` overrides anything here, or in the reference files,
if they disagree.

If the project has no `.engomagic/` directory, offer to set the workflow
up, and do nothing else from this skill until the user accepts. Do not
offer if the project's `AGENTS.md` says not to ask. If the user accepts,
see [references/context-files.md](references/context-files.md). If the
user declines, do not offer again in the session, and tell them that a
line in `AGENTS.md` saying not to ask stops the offer in later sessions.

# Forge Agnostic
Everything needed to run the project is kept in the repo. The context
files hold what a forge such as GitHub or GitLab would otherwise hold:
milestones, issues (the tasks, and features with child tasks), merge
request descriptions (the merge notes) and release notes.

The repo is the record, and this workflow works in full with no forge and
no network. Connecting out is a choice: when External Forge is `ON`, the
`engo-forge` skill syncs the context with the forge. The other Engomagic skills
follow the same rule.

# Hard Rules
- Merging into `staging` or `master`, releasing (tagging) and deploying
  MUST have human approval before going ahead. Ask every time, an approval
  for one does not cover the next.
- Commits on a task or feature branch, and merges into a feature branch or
  `development`, follow the working mode. One at a time they wait for the
  user's word. In a batch they go ahead for the tasks in the batch.
- A release is never part of a batch.
- Never commit to `master` or `staging` directly, they only receive merges.
- Never push or deploy unless asked. When External Forge is `ON`, the
  `engo-forge` skill pushes what its merge requests need.
- If the repository has no remote set, do not guess one, and do not add
  one or look for one on a forge. Tell the user there is no remote and ask
  what they want to do.
- Never force push, rebase shared branches, or delete tags.
- Never delete a branch that is not merged without the user confirming that
  branch by name.
- Never edit `need.md` on your own. Never edit `releases.md` outside a
  release task.
- Never change a setting in the `<engomagic>` block on your own. The user
  sets them.
- Stop if there are three errors in a row for the same task and report.

# Settings
The settings for the Engomagic skills are in the project's `AGENTS.md`,
between `<engomagic>` and `</engomagic>` tags. The defaults are:

```markdown
<engomagic>
# Engomagic Skills Settings

## Workflow
Systems Engineering is OFF
Documentation is OFF
External Forge is OFF

## Systems Engineering
Systems Engineering Rigor level is LOW

## Documentation
User Documentation is OFF
Engineering Manuals is OFF

## Forge
Forge Location is GITHUB

## Git Workflow
Feature Branches is OFF
DEFAULT

## Versions
DEFAULT
</engomagic>
```

| Setting | Values | Meaning |
| :-- | :-- | :-- |
| Systems Engineering | `OFF`, `ON` | `OFF`: this workflow runs on its own, with a need, milestones and tasks, and no requirements, traceability or test records. `ON`: the `engo-syseng` skill is used. |
| Documentation | `OFF`, `ON` | `ON`: the `engo-doco` skill is used, with Systems Engineering `ON` or `OFF`. |
| External Forge | `OFF`, `ON` | `OFF`: the repo is the only record. `ON`: the `engo-forge` skill is used, with its reference for the Forge Location. |
| Feature Branches | `OFF`, `ON` | `OFF`: every task branches from `development` and merges back to it. `ON`: tasks can be grouped into features, each with its own branch. |
| Git Workflow, Versions | `DEFAULT`, or the user's text | `DEFAULT`: the branches, merges, messages, version numbers and tags in this skill apply. Otherwise the text under the heading overrides them. |

The other settings under `## Systems Engineering`, `## Documentation` and
`## Forge` are read by those skills, and have no effect while their switch
under `## Workflow` is `OFF`.

If the block is missing, create it with the defaults and tell the user, see
[references/settings.md](references/settings.md).

# Hand Over Points
At each point below, do this workflow's own part, then hand over to each
skill named that is switched on. That skill defines what it does there.

| Point | When | Hand over to |
| :-- | :-- | :-- |
| Start up | At the end of the Start Up Check. | All that are on. |
| Planning | When a milestone's tasks are drafted or a task's scope changes, before the plan is presented to the user. | All that are on. |
| Ending a task | After the task's work and context commit. What each skill changes goes in a commit of its own. | Systems engineering, then documentation. |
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
- If a setting is `ON` and its skill is not available, stop at the hand
  over point and tell the user. Do not do that skill's work in its place.

# When To Read The References
Read the reference file before doing the work it covers.

| Before | Read |
| :-- | :-- |
| Creating the settings block, changing a setting, or when Git Workflow or Versions is not `DEFAULT` | [references/settings.md](references/settings.md) |
| Setting up the workflow in a new project, planning a milestone, or writing or restructuring a context file | [references/context-files.md](references/context-files.md) |
| Creating a branch, committing, working a batch of tasks, merging, tagging or releasing | [references/git-workflow.md](references/git-workflow.md), as changed by any Git Workflow or Versions override in the settings |
| Ending a task | [references/end-task.md](references/end-task.md) |
| Pruning or cleaning up old branches | [references/prune.md](references/prune.md) |

# Start Up Check
At the start of a session:
- Read the project's `AGENTS.md` and the settings between the `<engomagic>`
  tags. If the block is missing, create it with the defaults.
- `git status`, `git branch -a`, `git tag`, and the current branch.
- Note any task or feature branches not merged into their parent, and any
  branches with no commits beyond `development` that look stale.
- Read `plan.md` and `notes.md` to find the current milestone and task.
- Hand over to the skills that are switched on, see Hand Over Points.
- Report to the user: the settings and any overrides in force, anything
  this check created and what it means, the current branch, the current
  milestone and task, and any unmerged or stale branches.

# Context Files
The files in `.engomagic/` carry the context between sessions. They are
committed with the project, and are up to date when a task's commits are
made. Status marks: `[ ]` not started, `[/]` in progress, `[x]` complete.
The format of each file is in
[references/context-files.md](references/context-files.md).

| File | Holds | Update when |
| :-- | :-- | :-- |
| `need.md` | The need for the project, described in the user's words. | The user states a new or changed need. Never on your own. |
| `plan.md` | The milestones, each with its description and its task checklist. | A milestone is planned, or a task changes status: `[/]` when its branch is started, `[x]` in its work and context commit. |
| `tasks.md` | The task descriptions, each with a `Done when` line. | A milestone is planned, or the user changes a task's scope. |
| `notes.md` | Current notes kept between sessions, with the milestone checklist. | Every task, in its work and context commit: what was built that the next session needs, decisions, open questions, and notes that are no longer true removed. A milestone is marked `[x]` in the merge notes commit of the task that completes it. |
| `merges.md` | Merge notes, one entry for each merge of a branch into its parent. | In the branch's merge notes commit, before it is merged. |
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
  [references/context-files.md](references/context-files.md).

# Version Control

| Branch | Purpose |
| :-- | :-- |
| `master` | Production. Receives merges from `staging` only, tagged `vX.Y.Z`. |
| `staging` | Release candidates. Receives merges from `development` only, tagged `vX.Y.Z-rcN`. |
| `development` | Integration. Receives task branch merges. |
| `feature-<id>-<name>` | Only when Feature Branches is `ON`. One per feature, branched from `development`. Receives the merges of its own tasks. |
| `task-<id>-<name>` | One per task, branched from `development`, or from its feature branch when it belongs to a feature. |
| `fix-<name>` | Small unplanned fix, branched from `development`. |

Merge order: task -> [feature ->] development -> staging -> master

All merges are `git merge --no-ff`. Commit messages start with the task,
`Task <id>: <summary>`, or with `Fix: <summary>` on a fix branch.

Feature Branches is `OFF` by default. When it is `ON`, a feature is a
larger piece of work made of several tasks, its tasks are nested under it
in `tasks.md` and `plan.md`, and they merge into the feature branch before
the feature merges into `development`. When planning, if the work is
complex enough to warrant it, offer to turn Feature Branches `ON`. The
user decides, do not turn it on yourself.

This is the default. A project can override the git workflow and the
version numbers and tags under `## Git Workflow` and `## Versions` in the
settings, see [references/settings.md](references/settings.md).

# Working Modes
The user chooses how tasks are worked. Both modes make the same commits and
merges. They differ in what waits for the user.

| Mode | When | Commits, and merges into a feature branch or `development` |
| :-- | :-- | :-- |
| One at a time | The default. The user reviews each task. | Each waits for the user's word. |
| Batch | The user names a set of tasks to be completed. | Made without asking, one task after another, in order. |

Batch mode, its stops, and doing the tasks with subagents are in
[references/git-workflow.md](references/git-workflow.md).

# Ending A Task
A complete task ends with the Task Commits on its branch, in order, and
then the merge into its parent:

1. **Work and context.** The task's file changes, with the context cleaned
   up so the parent receives current context and not working notes.
2. **Systems engineering**, only when it is `ON`. What that skill changes.
3. **Documentation**, only when it is `ON`. What that skill changes.
4. **Merge notes.** The entry in `merges.md`, and the milestone marked in
   `notes.md` when this task completes it.

The merge then shows the work, the systems engineering and the
documentation together for review. The context clean up is in
[references/end-task.md](references/end-task.md), the commits and the
merge in [references/git-workflow.md](references/git-workflow.md).
