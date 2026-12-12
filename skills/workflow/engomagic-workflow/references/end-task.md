End Task
========

Do this when a task's work is done, before its branch is merged into its
parent. Its purpose is to leave `notes.md` fully clean and `plan.md` marked
off, so the parent branch receives current context and not the working
notes of the task.

The context update here goes in the task's work and context commit, and is
followed by the other Task Commits. The commits, the merge, and the working
modes that decide what waits for the user are in
[git-workflow.md](git-workflow.md).

# Hard Rules
- One at a time: present the clean up for review, and commit and merge
  when the user says so. In a batch: commit and merge without asking.
- Never edit `need.md`. Never edit `releases.md` outside a release task.
- Do not delete source files. Unused files are listed for the user, not
  removed.
- Check a note against the code before moving, keeping or deleting it. A
  note that names a file, function, value or behaviour is only as good as the
  last time it was true.

# Before Starting
1. `git status` and `git log --oneline <parent>..HEAD`, so you know what the
   task did.
2. Read `notes.md`, `plan.md`, `tasks.md` and `README.md` in full.
3. Run the project's build, so the notes are judged against a working tree.

# Notes: Compression and Separation
Go through `notes.md` one note at a time and put each in exactly one of
four places.

## 1. Move to the README
Anything that is now fixed, built and included, and that someone working on
the project should reasonably find in the README:

- Directory structure. Update the structure block for files and directories
  added, renamed or removed.
- Commands: build, dev, preview, test, and any tool commands needed to
  regenerate something in the repo.
- Development: where site wide values live, how to add content or a page,
  conventions, the main components, styling rules, and gotchas that would
  catch the next person out.
- Deployment: how it is deployed, or what must be done at deployment, when
  that is settled.

Write these as present tense facts about the project, not as a history of
how it got there. Drop the task numbers and "from the user's prompt". Fit
them into the README's existing sections and add a section only when none
fits. Remove each one from `notes.md` once it is in the README.

Do not move what the code already says plainly. A description of what is on
a page, or what a component renders, belongs in neither file: the file
itself is the record.

## 2. Keep as the Task Summary
What future tasks need that is not a fact about the code:

- Decisions made with the user and the reason, where the reason is not
  obvious. Design direction and content principles agreed with the user.
- Things tried and removed, so they are not tried again.
- Work left in a known unfinished state: placeholders, stubs, stand-ins,
  wording waiting on the user.
- Work carried forward to a later task or milestone, named by that task.

Write one short summary per completed task or milestone under a
`# Completed Work` heading, a few lines each. Fold the detailed working
notes into it. Earlier summaries are compressed further each time, down to
what still matters.

End the summary of the task just completed with a brief smoke test: a few
steps the user can run to see the work is in place. This workflow keeps no
other test records.

## 3. Keep as Current
- `# Current Status`: the milestone checklist, matching `plan.md`. The task
  checklists are in `plan.md` only and are not repeated here.
- `# Carried Forward`: open work grouped by the task or milestone that will
  do it.
- `# Decisions`: standing decisions still in force.
- `# Open Questions`: only questions that are still open. An answered
  question becomes a decision or is deleted.

## 4. Delete
- Anything no longer true.
- Anything the code, the git history or the README now records.
- Step by step accounts of how something was built.
- Review notes on reference material that has been fully used.
- Notes that only mattered while the task was running.

When unsure whether a note is still needed, keep it under Carried Forward
or Open Questions and say so in the report. Do not keep it out of caution
in its old form.

# Plan
- Mark the task `[x]` in `plan.md` only if the user has called it complete
  or its done condition is met. Otherwise leave it `[/]` and say why.
- Mark a milestone `[x]` only when every task in it is complete, including
  its release. This mark goes in the merge notes commit.
- Check every other mark against reality and fix any that are wrong.
- Remove plan text that described work now done differently, and add work
  carried forward to the milestone that will do it.
- Make the Current Status block in `notes.md` agree with `plan.md`, in the
  same commit as the milestone mark.

# Other Files
- `tasks.md`: do not rewrite task descriptions.
- File sizes: split any context file that is now above 500 lines, see File
  Expansion in the skill's `SKILL.md`.
- `README.md`: after the moves, read it top to bottom once. It must still
  read as one document, with nothing stated twice.

# After the Merge
Once the user has approved the merge and it is done (see
[git-workflow.md](git-workflow.md) for the merge itself), move straight on
to the next task. Pushing waits for the user's word.

1. Build on the parent branch to confirm the merge is sound.
2. Push the parent branch to `origin` only if the user asks.
3. Start the next task's branch from the parent: `task-<id>-<name>`.
4. On the new branch, bring the context files up to the merge:
   - `notes.md` Current Status: the milestone marks agree with `plan.md`.
   - `plan.md`: the next task is `[/]`.
5. Read the next task's description and its Carried Forward notes, and tell
   the user what is ready to start and what it is waiting on from them.
6. Leave these changes uncommitted. They go in with the first commit of
   the new task.

The finished task branch can be deleted after the merge, with the user's
approval.

# The Commits
The task ends with the Task Commits, in order, see
[git-workflow.md](git-workflow.md) for their messages:

1. **Work and context.** The task's file changes with everything above.
2. **Systems engineering**, when it is `ON`. Hand over to the
   `engomagic-sys-eng` skill, see Hand Over Points in the skill's
   `SKILL.md`. What it changes is committed on its own.
3. **Documentation**, when it is `ON`. Hand over to the
   `engomagic-documentation` skill in the same way.
4. **Merge notes.** Write the entry for this branch in `merges.md`, newest
   at the top, see [context-files.md](context-files.md), and mark any
   milestone that is now complete.

# Checks
- Every note in the old `notes.md` went to exactly one of the four places.
- `notes.md` holds no task working notes and is a fraction of its old size.
- Nothing in the README or the notes contradicts the code.
- The build still passes.

# Report
Finish with a short report for the user to review. In a batch, keep it for
the report at the end of the batch:
- What moved to the README, by section.
- What was kept as summary and as carried forward work.
- What was deleted, in broad groups, and anything deleted that the user
  might want back.
- What was marked off in the plan, and anything left unmarked and why.
- The merge notes entry written in `merges.md`.
- The smoke test for the user to run.
- What each skill handed over to did, or that a skill that is switched on
  was not available.
- What was committed and merged, or one at a time, what is waiting for the
  user's word.
- After the merge: the new branch, what was updated on it, and what the
  next task needs from the user to start.
