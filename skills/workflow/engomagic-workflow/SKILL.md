---
name: engomagic-workflow
description: The Engomagic project workflow. Sets up and maintains the .engomagic/ context files that record the need, plans, tasks, notes, and merge and release notes between sessions, and defines the git branching, merging and release workflow. Reads the <engomagic> settings in the project's AGENTS.md and, when they are switched on, hands over to the engomagic-sys-eng skill for requirements, design and traceability, to the engomagic-documentation skill for documentation, and to a forge adapter skill to sync the context with GitHub or GitLab. Use in any project that has an .engomagic/ directory in its root, at the start of a session, before creating branches, committing, merging, tagging or releasing, when planning or ending a task, and when the user asks to change the Engomagic settings. In a project with no .engomagic/ directory, offer to set the workflow up, unless the project's AGENTS.md says not to ask.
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
files in `.engomagic/` hold what a forge such as GitHub or GitLab would
otherwise hold:

| In the repo | On a forge |
| :-- | :-- |
| Milestones in `plan.md` | Milestones |
| Tasks in `tasks.md` | Issues |
| Features with their tasks nested in `tasks.md`, when Feature Branches is `ON` | Issues with child issues or child tasks |
| Merge notes in `merges.md` | Pull request or merge request descriptions |
| Release notes in `releases.md` | Release notes |

The repo is the record. This workflow works in full with no forge and no
network. Connecting out is a choice: when External Forge is `ON`, an
adapter skill syncs the context with the forge through its API or command
line tool. The other Engomagic skills follow the same rule, what they need
is in the repo and connecting out is optional.

# Hard Rules
- Merging into `staging` or `master`, releasing (tagging) and deploying
  MUST have human approval before going ahead. Ask every time, an approval
  for one does not cover the next.
- Commits on a task or feature branch, and merges into a feature branch or
  `development`, follow the working mode. One at a time they wait for the
  user's word. In a batch they go ahead for the tasks in the batch.
- A release is never part of a batch.
- Never commit to `master` or `staging` directly, they only receive merges.
- Never push or deploy unless asked.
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
- Stop if there are three errors in a row for the same issue.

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
| Systems Engineering | `OFF`, `ON` | `OFF`: this workflow runs on its own. A need, milestones and tasks, with no requirements, no traceability and no test records. `ON`: the `engomagic-sys-eng` skill is used at the hand over points below. |
| Documentation | `OFF`, `ON` | `OFF`: no documentation skill is used. `ON`: the `engomagic-documentation` skill is used at the hand over points below. It works with Systems Engineering `ON` or `OFF`. |
| External Forge | `OFF`, `ON` | `OFF`: no forge is used, the repo is the only record. `ON`: the adapter skill for the Forge Location is used at the hand over points below. |
| Systems Engineering Rigor level | `LOW`, `MEDIUM`, `HIGH` | Read by the `engomagic-sys-eng` skill only, which defines the levels. It has no effect while Systems Engineering is `OFF`. |
| User Documentation | `OFF`, `ON` | Read by the `engomagic-documentation` skill only, which defines the documents. It has no effect while Documentation is `OFF`. |
| Engineering Manuals | `OFF`, `ON` | Read by the `engomagic-documentation` skill only, which defines the documents. It has no effect while Documentation is `OFF`. |
| Forge Location | `GITHUB`, `GITLAB` | Which adapter skill is used: `engomagic-github-adapter` or `engomagic-gitlab-adapter`. It has no effect while External Forge is `OFF`. |
| Feature Branches | `OFF`, `ON` | `OFF`: every task branches from `development` and merges back to it. `ON`: tasks can be grouped into features, each with its own branch between its tasks and `development`. The depth and the branch naming can be given in the text under the heading. |
| Git Workflow | `DEFAULT`, or the user's text | `DEFAULT`: the branches, merges and messages in this skill apply. Otherwise the text under the heading overrides them. |
| Versions | `DEFAULT`, or the user's text | `DEFAULT`: the version numbers and tags in this skill apply. Otherwise the text under the heading overrides them. |

If the block is missing, create it with the defaults and tell the user, see
[references/settings.md](references/settings.md).

# Hand Over Points
At each point below, do this workflow's own part, then hand over to each
skill that is switched on. That skill defines what it does at the point.
This workflow does not do that work itself.

| Point | When |
| :-- | :-- |
| Start up | At the end of the Start Up Check. |
| Planning | When a milestone's tasks are drafted or a task's scope changes, before the plan is presented to the user. |
| Ending a task | After the task's work and context commit. What each skill changes goes in a commit of its own. |
| Merging | When a branch is ready to merge into its parent. External Forge only: the adapter follows the forge's merge request rules in place of the local merge. |
| Release | On the release task branch, before the release notes are committed. |

- Systems Engineering `ON`: hand over to the `engomagic-sys-eng` skill.
- Documentation `ON`: hand over to the `engomagic-documentation` skill,
  after `engomagic-sys-eng` when both are on.
- External Forge `ON`: hand over to the adapter skill for the Forge
  Location, `engomagic-github-adapter` or `engomagic-gitlab-adapter`, after
  the other skills. The adapter defines what is synced and in which
  direction.
- If a setting is `ON` and its skill is not available, stop at the hand
  over point and tell the user. Do not do that skill's work in its place.
- If a setting is `OFF`, do none of that skill's work and do not create
  its directory.

## What The Other Skills Own
- `.engomagic/syseng/` belongs to `engomagic-sys-eng`. It derives its own
  labelled needs, in `.engomagic/syseng/needs.md`, from this workflow's
  `need.md`. `need.md` stays where it is and still belongs to this
  workflow. This workflow edits nothing in `.engomagic/syseng/`.
- `.engomagic/doc/` belongs to `engomagic-documentation`.
- The other skills may add lines to a task in `tasks.md` and `plan.md`,
  such as links to requirements. Keep those lines when editing a task, and
  do not change them.

# When To Read The References
Read the reference file before doing the work it covers.

| Before | Read |
| :-- | :-- |
| Creating the settings block, when the user asks to change a setting, or when Git Workflow or Versions is not `DEFAULT` | [references/settings.md](references/settings.md) |
| Setting up the workflow in a new project, or creating or restructuring a context file | [references/context-files.md](references/context-files.md) |
| Creating a branch, committing task work, working a batch of tasks, merging, tagging or releasing | [references/git-workflow.md](references/git-workflow.md), as changed by any Git Workflow or Versions override in the settings |
| Ending a task, or merging any child branch into its parent | [references/end-task.md](references/end-task.md) |
| Pruning or cleaning up old branches | [references/prune.md](references/prune.md) |

# Start Up Check
At the start of a session:
- Read the project's `AGENTS.md` and the settings between the `<engomagic>`
  tags. If the block is missing, create it with the defaults and tell the
  user what was added and what it means.
- `git status`, `git branch -a`, `git tag`, and the current branch.
- Note any task or feature branches not merged into their parent, and any branches
  with no commits beyond `development` that look stale.
- Read `plan.md` and `notes.md` to find the current task.
- Hand over to the skills that are switched on, see Hand Over Points.

# Context Files
The files in `.engomagic/` carry the context between sessions. They are
committed with the project and must be up to date in every task commit
that completes a task. Status marks: `[ ]` not started, `[/]` in progress,
`[x]` complete.

| File | Holds | Update when |
| :-- | :-- | :-- |
| `need.md` | The need for the project, described in the user's words. | The user states a new or changed need. Never on your own. |
| `plan.md` | Milestones, tasks and releases with checklists. | A planning task adds a milestone's task list, or a task changes status. The task is marked `[x]` in its work and context commit, a completed milestone in the merge notes commit, and a milestone is `[/]` while it runs. |
| `tasks.md` | Individual task descriptions. | A planning task drafts the milestone's tasks, or the user changes a task's scope. |
| `notes.md` | Current notes kept between sessions. | Every task: the milestone checklist in Current Status, notes on what was built that the next session needs, decisions in Decisions, unknowns in Open Questions. Remove notes that are no longer true. |
| `merges.md` | Merge notes, one entry for each merge of a branch into its parent. | In the branch's merge notes commit, before it is merged. |
| `releases.md` | Semantic version release notes. | Only on a release task branch. |

The task checklists are in `plan.md` only. `notes.md` has the milestone
checklist and does not repeat the tasks.

This workflow keeps no test records. The summary of each completed task in
`notes.md` has a brief smoke test for the user to run. Tests that are
written down, tracked and traced belong to the `engomagic-sys-eng` skill.

Also keep the project `README.md` structure section current when files or
directories are added or removed.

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

All merges are `git merge --no-ff`. Task commit messages start with the
task: `Task <id>: <summary>`.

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
A task ends with these commits on its branch, in order, and then the merge
into its parent:

| Commit | Holds |
| :-- | :-- |
| Work and context | The task's file changes, with the context cleaned up so the parent receives current context and not working notes: `notes.md` compressed, settled facts moved to the README, the task marked in `plan.md`, and the summary and smoke test under Completed Work. |
| Systems engineering | Only when Systems Engineering is `ON`. What that skill changes. |
| Documentation | Only when Documentation is `ON`. What that skill changes. |
| Merge notes | The entry in `merges.md`, and any milestone that is now complete marked off. |

The merge then shows the work, the systems engineering and the
documentation together for review.

# File Expansion
A context file in `.engomagic/` that grows above 500 lines is split, so no
single file has to be read in full to find one part of it.

- The file stays where it is and becomes an index. `tasks.md` is still
  `tasks.md`, so everything that names the file still finds it.
- Its content moves into files in a directory of the same name beside it,
  e.g. `.engomagic/tasks/`. Split on logical boundaries, such as one file
  per milestone or per release, and name each file for what it holds.
- The index is markdown: a short description of the whole, then a link to
  each file with one line on what is in it. Keep it up to date whenever a
  file is added, renamed or removed.
- This is recursive. A file in the directory that grows above 500 lines is
  split the same way, into an index and a directory of its own.
- Moving text is not editing it. Do not reword anything while splitting,
  the need least of all.
- Check the sizes when ending a task, not in the middle of one.

`notes.md` is never split. It is kept short by curating it before the
commit at the end of each task: remove what is no longer relevant, and
compress what is only needed for hand over, see
[references/end-task.md](references/end-task.md).

This does not apply to `.engomagic/syseng/` and `.engomagic/doc/`. The
skills that own those directories control how their own files expand.
