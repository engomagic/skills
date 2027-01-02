Git Workflow
============

How to use git in this workflow: the branches, commits, merges, tags and
versions. When each is done, and what waits for the user, is in
[project-workflow.md](project-workflow.md). The Hard Rules in the skill's
`SKILL.md` apply to everything here.

This file is the default, used when `git-workflow` and `versions` are
`default` in the settings. Where either is `custom`, the user's
instructions under that setting override what is here, see
[settings.md](settings.md).

# Branches

| Branch | From, and merges back into | For |
| :-- | :-- | :-- |
| `master` | | Production. Receives `staging` only, tagged `vX.Y.Z`. |
| `staging` | | Release candidates. Receives `development` only, tagged `vX.Y.Z-rcN`. |
| `development` | | Integration. Receives milestone, fix and release branches. |
| `milestone-<n>-<thing>` | `development` | One for each milestone. |
| `task-<id>-<name>` | Its parent's branch | One for each task. The work is done here. |
| `feature-<id>-<name>` | Its parent's branch | Only for a task that has child tasks. |
| `rig-<id>_<harness>_<model>` | Its task's branch | Only when several harnesses or models work the same task. One attempt at the task. |
| `fix-<id>-<name>` | `development` | A small unplanned fix. |
| `release-task-<id>-<name>` | `development` | A release task. |

Merge order: [rig ->] task -> [feature ->] milestone -> development -> staging -> master

- A task with no parent task branches from its milestone branch and merges
  back into it. There is no feature branch between them.
- Only a task that has child tasks has a feature branch. Its children
  branch from it and merge into it, and it merges into its own parent's
  branch. This repeats to any depth.
- A rig branch is one harness and model's attempt at a task, from the
  task's branch, e.g. `rig-12_pi_opus-5-5`. The one the user picks merges
  into the task's branch and the others are deleted. The underscores keep
  the number, the harness and the model apart, since the names of
  harnesses and models have hyphens in them.
- The branches mirror the parents and children in `plan.md`. Nothing else
  creates a branch, except a rig when the user asks for one.
- `<n>` is the milestone number. `<thing>` is a short name and is
  optional, `milestone-1` is a complete name.
- `<id>` is the number of the task or fix in `plan.md`, and `<name>` a
  short kebab case name, e.g. `task-12-uart-driver`,
  `release-task-14-v0.2.0-rc1`, `release-task-15-v0.2.0`.

# New Repo
When the project is not a git repository yet, or the repo has only its
first branch:

1. If the project is not a git repository, which is when
   `git rev-parse --git-dir` fails, make it one with the user's approval:
   ```sh
   git init -b master
   ```
2. Check the tree is clean and the branch has a commit. If it has none,
   make an initial commit of what exists with the user's approval.
3. The production branch is `master`. If the repo's branch has another
   name, such as `main`, ask the user whether to rename it or to record
   the name as a custom instruction under `git-workflow`.
4. Create the branches:
   ```sh
   git branch staging master
   git branch development master
   git branch milestone-1 development
   ```

# Start A Branch
```sh
git checkout <parent>
git checkout -b task-<id>-<name>
```

- When a task turns out to need child tasks, rename its branch:
  `git branch -m task-<id>-<name> feature-<id>-<name>`.
- Rename a milestone branch to add its `<thing>` only when the user asks.
- Bring a long running branch up to date by merging its parent into it.
  Never rebase it.

A rig branch has a worktree of its own, beside the repo, so each harness
works in its own directory:
```sh
git worktree add ../<directory> -b rig-<id>_<harness>_<model> task-<id>-<name>
```

# Commits
A task branch holds these commits, in this order:

| Order | Commit | Holds | Message |
| :-- | :-- | :-- | :-- |
| 0 | Failed attempt | Only when an attempt failed. The attempt as it stands. | `Task <id>: attempt <n>, <what failed>` |
| 1 | Implementation and context | The task's file changes and its context update, together. | `Task <id>: <summary>` |
| 2 | Systems engineering | Only when `syseng` is `on`. What the `eng-syseng` skill changes. | `Task <id>: systems engineering` |
| 3 | Documentation | Only when `doco` is `on`. What the `eng-doco` skill changes. | `Task <id>: documentation` |
| 4 | Complete | The task marked `[x]` and its `merges.md` entry. The final commit, immediately before the merge. | `Task <id>: complete` |

- A fix branch uses `Fix <id>:` in place of `Task <id>:`.
- A feature branch ends with one commit of its own, `Task <id>: complete`,
  for its parent task, with the notes cleaned up over its children.
- A rig branch holds the task's commits 0 to 3 and stops. It has no
  complete commit. That is made on the task's branch, after the rig the
  user picks is merged into it.
- A milestone branch has `Milestone <n>: merge notes` before each merge
  into `development`. It holds the milestone's `merges.md` entry and the
  notes cleaned up over the milestone.
- A release task's implementation and context commit is
  `Task <id>: release notes for vX.Y.Z-rcN`, or
  `Task <id>: release notes for vX.Y.Z` for a release to production.

# Merge
Every merge is `--no-ff`, so a branch has one merge commit for each child,
in which that child's commits can be seen.

```sh
git checkout <parent>
git merge --no-ff <branch> -m "Merge <branch> into <parent>"
```

To review a milestone before it is merged:
```sh
git diff development...milestone-<n>-<thing>     # every change
git log --first-parent milestone-<n>-<thing>     # one merge commit for each task
```

## With A Forge
When `forge` is `on`, a merge that goes through the forge is made by the
`eng-forge` skill as a merge request, in place of the local commands. Do
not make that merge locally. Once the skill reports the request merged,
update the parent from the remote.

Which merges go through the forge:

| Merge | With `forge` `on` |
| :-- | :-- |
| Into `development`, `staging` or `master`: a milestone, a fix and every merge of a release, with the release tags. | Always through the forge. These are the merges the forge's rules are there to guard. |
| Into a milestone, feature or task branch: a task, a feature or a rig. | Local, as above, so that task and batch work does not wait on merge requests. Through the forge only when the user asks for it. |

So with `forge` `on`, a batch of tasks is still committed and merged
locally into its milestone branch, and the forge comes in at the milestone
review and the release.

# Release
When `forge` is `on`, none of the merges and tags in this section are made
locally. Each one goes through the `eng-forge` skill: the release branch
into `development`, `development` into `staging`, `staging` into `master`,
and both tags. The user's approval for each is given on the forge. The
commands below are for `forge` `off`.

After the release branch's final commit, with the user's approval:
```sh
git checkout development
git merge --no-ff release-task-<id>-<name> -m "Merge release-task-<id>-<name> into development"
git checkout staging
git merge --no-ff development -m "Merge development into staging for vX.Y.Z-rcN"
git tag -a vX.Y.Z-rcN -m "vX.Y.Z-rcN <release title>"
```

Production, after the final commit of its own release branch, which holds
the `vX.Y.Z` entry in `releases.md`, and with the user's approval of
that reviewed release:
```sh
git checkout development
git merge --no-ff release-task-<id>-<name> -m "Merge release-task-<id>-<name> into development"
git checkout staging
git merge --no-ff development -m "Merge development into staging for vX.Y.Z"
git checkout master
git merge --no-ff staging -m "Merge staging into master for vX.Y.Z"
git show HEAD:.engomagic/releases.md | grep -n '^# vX.Y.Z '    # the entry is in the commit to be tagged
git tag -a vX.Y.Z -m "vX.Y.Z <release title>"
```

- The `releases.md` entry for a version must be in the commit that is
  tagged, with `forge` `on` or `off`: the `vX.Y.Z-rcN` entry for a
  release candidate and the `vX.Y.Z` entry for production. If the check
  above finds nothing, do not tag.
- The merge into `staging` for production carries the release notes only
  and has no tag.
- A merge request into `master` on a forge has the `vX.Y.Z` entry as its
  description, and the release made for the tag has it as its notes.

## Versions
Semantic versions: `v[major].[feature].[patch]`.
- `staging` tags: `vX.Y.Z-rcN`, `N` starting at 1.
- `master` tags: `vX.Y.Z`.
- The version in the project's version file is `X.Y.Z`, without the
  `-rcN`.
- A milestone usually bumps the feature number. Pre 1.0 the major is 0.
- A fix to a release candidate that is not yet on `master` makes the next
  release candidate. A fix to a version that is on `master` bumps the
  patch number.

# Prune
Deletes the short lived branches, locally and on `origin`. What needs the
user's word first is in Pruning in
[project-workflow.md](project-workflow.md).

```sh
git fetch origin --prune
git branch --merged development --format='%(refname:short)'
git branch -r --merged origin/development --format='%(refname:short)'
git log --oneline development..<branch> | wc -l    # what an unmerged branch would lose
git branch -d <branch>                             # merged
git branch -D <branch>                             # unmerged, confirmed by name
git push origin --delete <branch>
```

- Kept: `master`, `staging`, `development`, the branch of any milestone
  that is not complete, and any branch the user names.
- A task branch whose commits are all in its parent's branch is merged.
  Check against `staging` and `master` too before calling a branch
  unmerged. A local branch and its remote copy that differ count as
  unmerged.
- A rig branch that was not picked is unmerged on purpose. It is deleted
  with `git branch -D` once the user confirms it by name, after
  `git worktree remove` on its worktree.
- Leave the current branch before deleting it. Uncommitted changes block
  this, so ask the user what to do with them.
- Delete one branch for each command so a failure names the branch. If
  the remote refuses a delete, report it and carry on.
- Tags are never touched. Only `origin` is pruned. With no `origin`,
  prune the local branches only and say so.
