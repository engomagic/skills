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
| `task-<id>-<name>` | One per task, branched from `development`. |
| `fix-<name>` | Small unplanned fix, branched from `development`. |

Merge order: task -> development -> staging -> master

- `<id>` is the task number from `.engomagic/tasks.md`, `<name>` is a short
  kebab case name, e.g. `task-12-m2-plan`.
- All merges are `git merge --no-ff` so each task shows as one merge commit.
- Merge commit messages:
  - `Merge task-<id>-<name> into development`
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

# Task Flow
1. Start from an up to date `development`:
   ```sh
   git checkout development
   git checkout -b task-<id>-<name>
   ```
2. Do the work. Commit as `Task <id>: <summary>`.
3. Before the final commit on the task, update `.engomagic/` so the branch
   is complete on its own. Clean up the context as in
   [end-task.md](end-task.md).
4. Ask for approval, then merge:
   ```sh
   git checkout development
   git merge --no-ff task-<id>-<name> -m "Merge task-<id>-<name> into development"
   ```
5. Iterative tasks (driven by the user's notes in real time): keep the dev
   server running, make changes as directed, commit only when told, and
   record each decision in `notes.md` as you go. The task is complete when
   the user says so.

# Release Flow
A release is its own task with its own branch, e.g. `task-11-release`.

1. Branch the release task from `development` once every task in the
   milestone is merged.
2. On the release branch:
   - Write the release notes in `.engomagic/releases.md`, newest at the top.
     Build them from the entries in `.engomagic/merges.md` for the merges
     made since the last release.
   - Set `version` in `package.json` (or the project's version file) to
     `X.Y.Z`, without the `-rcN`.
   - Hand over to each skill that is switched on in the settings, see Hand
     Over Points in the skill's `SKILL.md`.
   - Commit as `Task <id>: release notes for vX.Y.Z-rcN`.
3. The release branch is NOT merged until all reviews are done. Human
   review is usually a click through in a local preview of the build.
4. After review, mark the task complete in `plan.md` and `notes.md` on the
   release branch and commit.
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
