Prune Branches
==============

Removes every branch except the three permanent ones, locally and on
`origin`. Task, feature, fix and release branches are meant to be short
lived, see [git-workflow.md](git-workflow.md).

If the repository has no `origin` remote, prune the local branches only,
leave out every command below that names `origin`, and say so. If the
settings rename a kept branch, the renamed branch is the one kept.

# Kept
`master`, `staging` and `development`. Nothing else is kept, unless the user
names a branch to keep.

Tags are never touched. Release tags live on `staging` and `master`.

# Hard Rules
- Deleting a branch that is not merged loses its commits. Never do that
  without the user confirming that branch by name.
- Asking to prune approves the deletion of merged branches. It does not
  approve the deletion of unmerged ones, and it does not carry over to the
  next prune.
- Never delete `master`, `staging` or `development`, on either side.
- Never force push and never rewrite a kept branch.
- Only the `origin` remote is pruned. Leave other remotes alone and say so.
- Commit nothing and merge nothing. Pruning only deletes branches.

# Steps

## 1. Look
```sh
git status --short
git branch --show-current
git fetch origin --prune
git branch --format='%(refname:short)'
git branch -r --format='%(refname:short)'
```

`git fetch --prune` drops local records of remote branches already deleted
on the remote, so the remote list is true.

## 2. Sort
Every branch that is not kept goes into one of two lists, local and remote
alike.

A branch is merged when all its commits are reachable from `development`,
`staging` or `master`:

```sh
git branch --merged development --format='%(refname:short)'
git branch -r --merged origin/development --format='%(refname:short)'
```

A task branch whose commits are all in its feature branch is merged. A
feature branch not yet merged into its parent is unmerged, and so is a
milestone's feature branch not yet merged into `development`.

A milestone's feature branch can be merged into `development` before the
milestone is complete, with work still to come on it. If the milestone is
not `[x]` in `notes.md`, treat its feature branch as unmerged and ask,
even when all its commits are in `development`.

Check against `staging` and `master` as well before calling a branch
unmerged. For each unmerged branch, count what would be lost:

```sh
git log --oneline development..<branch> | wc -l
```

A local branch whose remote copy is ahead of it, or the reverse, counts as
unmerged unless the commits are in a kept branch.

## 3. Report Before Deleting
Show the user:
- Merged branches to delete, local and remote.
- Unmerged branches, each with its commit count and last commit date.
- The current branch, if it is on either list.
- Any uncommitted changes in the working tree.

Delete the merged ones. For the unmerged ones, stop and ask: merge it
first, delete it anyway, or keep it. The branch of a task still in
progress is normally unmerged, so it is asked about, not deleted.

## 4. Delete
If the current branch is to be deleted, leave it first. Uncommitted changes
block this, ask the user what to do with them.

```sh
git checkout development
```

Local, merged:

```sh
git branch -d <branch>
```

Local, unmerged and confirmed by the user by name:

```sh
git branch -D <branch>
```

Remote:

```sh
git push origin --delete <branch>
```

Delete one branch per command so a failure names the branch. If the remote
refuses a delete, for example a permission rule, report it and carry on
with the rest.

## 5. Confirm
```sh
git fetch origin --prune
git branch -a
```

Only `master`, `staging`, `development` and their `origin/` copies should
remain, plus anything the user chose to keep.

# Report
- Branches deleted, local and remote.
- Branches kept at the user's direction, and unmerged branches left alone.
- Anything that failed and why.
- The branch you are on now.
