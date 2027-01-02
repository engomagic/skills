From Need To Release
====================

One project from its need to a release, using the skills together.

This guide assumes the skills are installed and the workflow is set up,
see [Quick Start](../introduction/quick-start.md).

# 1. Write The Need, Then Clarify It
Describe what the project is for, and the agent records it in
`.engomagic/need.md` in your words. Accept the offer to clarify it:
[eng-clarify](../skills/eng-clarify.md) asks about what the need
contradicts, leaves out or implies, records your answers, and rewrites
the need in place for you to review.

A clear need is what the plan, the labelled needs and the documents are
all made from, so this is the cheapest place to settle a question.

# 2. Plan A Milestone
Give the milestones. The agent reads the need and the notes, drafts the
tasks of the first milestone and presents the plan. Agree it, or change
it. No task starts before you do.

# 3. Decide How Much Rigor
Start without systems engineering or documentation. Switch each on when
the project needs it, by setting it in `AGENTS.md`, see
[Settings](../reference/settings.md):

- `syseng` when you need to show that what was asked for was specified
  and tested. Start at `low`, needs and tests, and raise the level
  later. See [eng-syseng](../skills/eng-syseng.md).
- `doco` when the project is to publish a manual or a report. See
  [eng-doco](../skills/eng-doco.md).

Both can be turned on in a project that is already running.

# 4. Work The Tasks
Ask for the next task. The agent branches, does the work until the
task's `Done when` line is met, updates the context, and presents it.
With your word it commits. Then, in turn and each as a commit of its own:

1. `eng-syseng` brings its records up to date, when `syseng` is `on`.
2. `eng-doco` updates the pages the task affects, when `doco` is `on`.

With your word again, the task is marked complete and merged into its
milestone's branch. To let several tasks run without stopping for each,
name them as a batch.

At the end of each task the notes are cleaned up, and any context file
that has grown past its limit is split, by the rules of
[know-curate](../skills/know-curate.md). You do not need to ask for it.

# 5. Review The Milestone
When the tasks are merged, the agent writes the milestone's merge notes
and tells you it is ready. You get the merge notes, the smoke test of
each task, what systems engineering and documentation report, and
anything not done. The merge into `development` is your review of the
whole milestone, and is made only with your approval.

# 6. Release
The release is a task of its own. The agent writes the release notes and
sets the version, and stops for your review. Systems engineering reports
the coverage and the test results, and documentation checks each document
against what is released. Your approval takes it to `staging` as a
release candidate.

Production is a second release task, once you accept the release
candidate. The agent writes the release notes for the version, systems
engineering and documentation report again, and you review. Your approval
takes it to `master` with its `vX.Y.Z` tag.

# 7. The Next Session
Run the entry point at the start of every session. The context files in
`.engomagic/` are the whole record, so the agent picks up where the
last session ended, in any harness that has the skills installed.
