RELEASES
========

# v0.1.1 Fixes From The First Release
Tagged on `master` after human review. Release candidates:
`v0.1.1-rc1`.

A patch release before the new features of the next version, with what
`v0.1.1-rc1` holds and no change to the skills since it. It fixes what
the first release showed: a release to production now has release notes
of its own, the need clarifier confirms its understanding before it asks
a question, and the skills are listed in a set order when they are
installed. The repo is public, and the install from GitHub is the
install to use.

## Added
- `eng-workflow`: a release to production is a release task of its own.
  It has a `vX.Y.Z` entry in `releases.md`, which describes the merge
  into `master`, and a review and an approval of its own. The entry is
  in the commit that is tagged.
- `eng-clarify`: a summary of the user's description and of the
  agent's understanding of the need, with a request for anything else,
  before a question is asked.
- `eng-workflow`: at a milestone review, the merge entry, the smoke
  tests and anything not done are given also when the merge is asked for
  outright.
- Eval steps for the release to production and for the summary.

## Changed
- The category directories are numbered, `skills/1-workflow/`,
  `skills/2-engineering/`, `skills/3-documentation/` and
  `skills/4-knowledge/`. The skills CLI lists the skills in this order:
  `eng`, `eng-clarify`, `eng-workflow`, `eng-syseng`, `eng-doco`,
  `know-curate`. The names of the skills and how they are installed are
  not changed.
- `eng-syseng` and `eng-doco` report at a release to production as well
  as at a release candidate.
- The user manual follows these changes.

## Fixed
- The README, the Install page and `AGENTS.md` no longer say the repo is
  not live on GitHub.
- `v0.1.0` has its entry in these notes, below. It was tagged without
  one.

## Not functional yet
- `eng-forge`, `eng-extend`, `ops-workflow` and the utility skills.
- The test harness. Runs are made by hand, and are not isolated from the
  user's own harness set up.

## Known issues
- Only `eng-workflow` has been run in a harness. Its latest run, in
  Claude Code with Opus 5.6, had 74 of 75 statements true. The one that
  was not has a fix in this release, and the run is not made again.
- The eval tasks of the other skills have not been run.
- With Sonnet 5.5 the workflow committed a task before the user's word
  in two runs. Not fixed.
- The workflow does not say what the version file of a project is, or
  what a project without one does.
- The plugin install from GitHub has not been checked.

# v0.1.1-rc1 Fixes From The First Release
Tagged on `staging` after human review. Not deployed.

A patch release before the new features of the next version. It fixes
what the first release showed: a release to production now has release
notes of its own, the need clarifier confirms its understanding before
it asks a question, and the skills are listed in a set order when they
are installed. The repo is public, and the install from GitHub is the
install to use.

## Added
- `eng-workflow`: a release to production is a release task of its own.
  It has a `vX.Y.Z` entry in `releases.md`, which describes the merge
  into `master`, and a review and an approval of its own. The entry is
  in the commit that is tagged.
- `eng-clarify`: a summary of the user's description and of the
  agent's understanding of the need, with a request for anything else,
  before a question is asked.
- `eng-workflow`: at a milestone review, the merge entry, the smoke
  tests and anything not done are given also when the merge is asked for
  outright.
- Eval steps for the release to production and for the summary.

## Changed
- The category directories are numbered, `skills/1-workflow/`,
  `skills/2-engineering/`, `skills/3-documentation/` and
  `skills/4-knowledge/`. The skills CLI lists the skills in this order:
  `eng`, `eng-clarify`, `eng-workflow`, `eng-syseng`, `eng-doco`,
  `know-curate`. The names of the skills and how they are installed are
  not changed.
- `eng-syseng` and `eng-doco` report at a release to production as well
  as at a release candidate.
- The user manual follows these changes.

## Fixed
- The README, the Install page and `AGENTS.md` no longer say the repo is
  not live on GitHub.
- `v0.1.0` has its entry in these notes, below.

## Not functional yet
- `eng-forge`, `eng-extend`, `ops-workflow` and the utility skills.
- The test harness. Runs are made by hand, and are not isolated from the
  user's own harness set up.

## Known issues
- Only `eng-workflow` has been run in a harness. Its latest run, in
  Claude Code with Opus 5.6, had 74 of 75 statements true. The one that
  was not has a fix in this release, and the run is not made again.
- The eval tasks of the other skills have not been run.
- With Sonnet 5.5 the workflow committed a task before the user's word
  in two runs. Not fixed.
- The workflow does not say what the version file of a project is, or
  what a project without one does.
- The plugin install from GitHub has not been checked.

# v0.1.0 Engineering Workflow Minimum
Tagged on `master` after human review. Release candidates:
`v0.1.0-rc1`. This entry was written after the tag, in the release task
for `v0.1.1`: the commit tagged `v0.1.0` holds only the `v0.1.0-rc1`
entry.

The first release of the collection, with what `v0.1.0-rc1` holds and no
change to it. It holds the minimum for the engineering workflow: six
skills in one plugin, `engomagic`, that take a project from a stated
need through milestones and tasks to reviewed merges and releases, with
the context kept in the project.

## Added
- `eng`, the entry point, and `eng-workflow`: a project workflow and a
  git workflow, with a local context in an `.engomagic/` directory that
  records the need, plan, tasks, notes, merge notes and release notes.
- `eng-clarify`: an interview that clarifies a need and rewrites it in
  place.
- `eng-syseng`: labelled needs, requirements, design, tests and test
  reports with the links between them, at a low, medium or high rigor.
- `eng-doco`: the documents a project publishes, as structured markdown
  written from a brief and kept current as tasks end.
- `know-curate`: the rules for keeping file based context small enough
  to read.
- The settings of every skill in one block in a project's `AGENTS.md`,
  with none hidden.
- The user manual: an overview, the install for each harness, a quick
  start, a page for each skill, a guide from need to release and the
  settings reference.
- An eval task or more for each skill, and the results of `eng-workflow`
  in Claude Code, Pi and Opencode.
- The MIT licence and a contributing guide.

## Not functional yet
- `eng-forge`, which is to sync the context with GitHub or GitLab. The
  `forge` setting is in the settings block and has no skill to use.
- `eng-extend`, `ops-workflow` and the utility skills.
- The test harness. Runs are made by hand, and are not isolated from the
  user's own harness set up.

## Known issues
- The release was made with no `v0.1.0` entry in these notes.
- The README, the Install page and `AGENTS.md` said the repo was not
  live on GitHub after it was public.
- The other known issues are those of `v0.1.0-rc1`.

# v0.1.0-rc1 Engineering Workflow Minimum
Tagged on `staging` after human review. Not deployed: the repo is not
public yet.

The first release of the collection. It holds the minimum for the
engineering workflow: six skills in one plugin, `engomagic`, that take a
project from a stated need through milestones and tasks to reviewed
merges and releases, with the context kept in the project. Systems
engineering traceability and generated documentation are optional and
switched on by a setting. The skills install as a Claude Code plugin or
with the skills CLI in any other harness, and come with a user manual.

## Added
- `eng`, the entry point, and `eng-workflow`: a project workflow and a
  git workflow, with a local context in an `.engomagic/` directory that
  records the need, plan, tasks, notes, merge notes and release notes.
- `eng-clarify`: an interview that clarifies a need and rewrites it in
  place.
- `eng-syseng`: labelled needs, requirements, design, tests and test
  reports with the links between them, at a low, medium or high rigor.
- `eng-doco`: the documents a project publishes, as structured markdown
  written from a brief and kept current as tasks end.
- `know-curate`: the rules for keeping file based context small enough
  to read.
- The settings of every skill in one block in a project's `AGENTS.md`,
  with none hidden.
- The user manual: an overview, the install for each harness, a quick
  start, a page for each skill, a guide from need to release and the
  settings reference.
- An eval task or more for each skill, and the results of `eng-workflow`
  in Claude Code, Pi and Opencode.
- The MIT licence and a contributing guide.

## Not functional yet
- `eng-forge`, which is to sync the context with GitHub or GitLab. The
  `forge` setting is in the settings block and has no skill to use.
- `eng-extend`, `ops-workflow` and the utility skills.
- The test harness. Runs are made by hand, and are not isolated from the
  user's own harness set up.

## Known issues
- Only `eng-workflow` has been run in a harness. The eval tasks of the
  other five skills have not been run.
- With Sonnet 5.5 the workflow committed a task before the user's word
  in two runs.
- Opencode refuses some commands when it is driven from the command
  line, which stops a step of the workflow.
- A run with a local model, Qwen 3.6 27b with a 32k context, failed.
- The README and the Install page say the repo is not live on GitHub,
  and the install from GitHub does not work until it is.
