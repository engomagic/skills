End Task
========

Do this when a task is complete, before its branch is merged into its
parent. Its purpose is to leave `notes.md` clean and `plan.md` marked off,
so the parent branch receives current context and not the working notes of
the task.

The context update here goes in the task's implementation and context
commit, with the task's file changes. The
Task Commits, the merge, and the working modes that decide what waits for
the user are in [git-workflow.md](git-workflow.md).

# Hard Rules
- One at a time, present the clean up for review before it is committed.
- Never edit `need.md`. Never edit `releases.md` outside a release task.
- Do not delete source files. List unused files for the user.
- Check a note against the project before moving, keeping or deleting it.
  A note is only as good as the last time it was true.

# Before Starting
1. `git status` and `git log --oneline <parent>..HEAD`, so you know what the
   task did.
2. Read `notes.md`, `plan.md`, `tasks.md` and `README.md` in full.
3. Run the project's build or checks, if it has them.

# Notes
Go through `notes.md` one note at a time and put each in exactly one of
four places.

| Place | What goes there |
| :-- | :-- |
| The README | What is now built and settled, and that someone working on the project should find there: the directory structure, commands, conventions and gotchas, and how it is deployed. |
| The task summary | What future tasks need that the project's files do not say: decisions made with the user and why, things tried and removed, work left unfinished, and work carried forward. |
| Current notes | The milestone checklist under Current Status, open work under Carried Forward, standing Decisions, and Open Questions that are still open. |
| Deleted | Anything no longer true, anything the files, the git history or the README now record, accounts of how something was built, and notes that only mattered while the task ran. |

- **The README.** Write present tense facts, not history, and drop the
  task numbers. Fit them into the existing sections. Remove each note from
  `notes.md` once it is in the README. Do not describe what a file
  contains or does, the file itself is the record.
- **The task summary.** One short summary under `# Completed Work`, a few
  lines, ending with a brief smoke test: a few steps the user can run to
  see the work is in place. Compress earlier summaries further each time,
  and those of a completed milestone into one.
- **Current notes.** An answered question becomes a decision or is
  deleted.
- **When unsure,** keep the note under Carried Forward or Open Questions
  and say so in the report. Do not keep it in its old form.

The headings and format of `notes.md` are in
[curate-context.md](curate-context.md).

# Plan And Other Files
- Leave the task `[/]` in `plan.md`. It is marked `[x]` in the complete
  commit, see The Commits. If its `Done when` line is not met and the
  user has not called it complete, say why.
- Check every other mark against reality and fix any that are wrong.
- Remove plan text that described work now done differently, and add work
  carried forward to the milestone that will do it.
- Do not rewrite task descriptions in `tasks.md`.
- Split any context file that is now above 500 lines, see File Expansion
  in [curate-context.md](curate-context.md).
- Read the README top to bottom once. It must still read as one document,
  with nothing stated twice.

# Checks
- Every note in the old `notes.md` went to exactly one of the four places.
- `notes.md` holds no task working notes.
- Nothing in the README or the notes contradicts the project's files.
- The build or checks still pass.

# The Commits
Everything above goes in one commit with the task's file changes, the
implementation and context commit. The task is still `[/]`.

Then follow the Task Commits in [git-workflow.md](git-workflow.md): the
hand over to the skills that are switched on, each with a commit of its
own. Those skills can change the notes in their own commits.

The complete commit is the final commit, made immediately before the
merge once the merge is going ahead. It holds only:
- The task marked `[x]` in `plan.md`.
- The entry for this branch in `merges.md`, newest at the top, which
  records the merge into its parent.
- On a release task, the release marked under Current Status in
  `notes.md`, and the milestone marked `[x]` there when the release
  completes it.

# After the Merge
Once the merge is done, move straight on to the next task. Pushing waits
for the user's word.

1. Run the build or checks on the parent branch to confirm the merge is
   sound.
2. Start the next task's branch from the parent, and mark the task `[/]`
   in `plan.md`. If it is the first task of its milestone, mark the
   milestone `[/]` in `notes.md`. These marks go in with the first commit
   of the new task.
3. Read the next task's description and its Carried Forward notes, and tell
   the user what is ready to start and what it is waiting on from them.

The finished branch can be deleted with the user's approval.

# Report
Finish with a short report for the user. In a batch, keep it for the
report at the end of the batch:
- What moved to the README, what was kept, and what was deleted, in broad
  groups, with anything deleted that the user might want back.
- What was marked off, and anything left unmarked and why.
- The merge notes entry, and the smoke test for the user to run.
- What each skill handed over to did, or that one was not available.
- What was committed and merged, or one at a time, what is waiting for the
  user's word.
- After the merge: the new branch and what the next task needs from the
  user to start.
