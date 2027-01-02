NOTES
=====

The README holds what the collection is, its skills and their state, the
repo structure and how to install. These notes hold where the project is
up to and what the next session needs that the README does not say.

# Current Status
- Milestone 1 [x] Publish minimum for the engineering workflow
  - `v0.1.0-rc1` tagged on `staging`
  - `v0.1.0` tagged on `master`
- Milestone 2 [/] Test Harness, Forge and Extend
  - `v0.1.1-rc1` tagged on `staging`
- Milestone 3 [ ] Knowledge Base
- Milestone 4 [ ] Hardware Interfacing and FPGA and Embedded
- Milestone 5 [ ] Circuit Design and Schematic Capture

# Completed Work
## Milestone 1 - Publish minimum for the engineering workflow
Tasks 1 to 7 are complete, and the milestone is released as `v0.1.0`.

The collection is one plugin of six skills, see Skills in the README.
Three were distilled from the reference examples in `.examples/`:
`know-curate`, `eng-clarify` and `eng-syseng`, and `eng-doco` after
them. The user decided their design. Systems engineering keeps its own
records and is not linked to tasks or milestones, its items can be
renumbered until a setting locks them, a test report is separate from
its test and gives the conditions of its run, and a systems engineering
document is never made automatically. A document's brief is the user's,
as the need is. There are no hidden settings: every setting of every
skill is in the default settings block of `eng-workflow`.

The skills are used here. The need was clarified and split into
`need.md` and the files under `need/`. `syseng` is on at `low` rigor: a
test of a skill is one of its eval tasks, with the harness and model as
the conditions of each run, to be tallied at a release. `doco` is on, and
a task that adds a skill adds its page to the user manual, and its
settings to the default block and the settings reference.

`blank-project` was run 15 times by hand in Claude Code, Pi and Opencode,
see `evals/results/results.md`. Each run's directory is kept beside the
repo. The runs changed `eng-workflow`: the need rules, what the approval
of a reviewed release covers, and the stop for the release review. No
run was isolated.

The skills were renamed once, and the old names were replaced in every
committed file, the records of earlier runs and merges included. The git
history before that still holds the old names, and an install made
before it is made again.

Smoke test: `claude plugin validate .` passes, `npx skills add ./
--list` lists the six skills, `ls LICENSE CONTRIBUTING.md` lists both,
`.engomagic/doco/index.md` lists the User Manual, the README has a Test
Results section, and `.engomagic/plan.md` has Tasks 1 to 6 marked `[x]`.

## Milestone 2 - Test Harness, Forge and Extend
Merged into `development` so far: Task 8, its plan, and Task 9, the
fixes from the first release. The user ended Task 9 with three fixes in
place, and part of its description not done, see Carried Forward. `eng-clarify` summarises the
description before it asks a question. A release to production is a
release task with its own `vX.Y.Z` entry in `releases.md`, which
describes the merge into `master`. The repo is public, and the lines
that said it was not are removed.

The category directories are numbered, `skills/<n>-<category>/`, since
the skills CLI lists the skills in the order of their directories and
has no other way to set one. The user had the systems engineering
records rewritten as labels for the need: one group of needs and one
test for `need.md` and for each category, a report for each section,
and one row of traceability for each group. This layout is the user's,
and is not the one the `eng-syseng` skill writes. The evals are
summarised in the tests and the reports, see `AGENTS.md`.

`blank-project`, now 15 steps, was run in Claude Code with Opus 5.6:
74/75. Not true, in step 9: the reply did not give the milestone's entry
or the smoke tests. Milestone Review was changed for it, and the run was
not made again.

Smoke test: `npx skills add ./ --list` lists `eng`, `eng-clarify`,
`eng-workflow`, `eng-syseng`, `eng-doco`, `know-curate` in that order,
`claude plugin validate .` passes, and `grep -rn "not live" README.md
AGENTS.md` finds nothing.

# Carried Forward
## Task 10 - Release v0.1.1-rc1 and v0.1.1
- `v0.1.1` to `master` is still to do, once `v0.1.1-rc1` is accepted:
  its own entry in `releases.md`, review and approval. Then `master`
  and the tag are pushed, and `npx skills add engomagic/skills --list`
  is checked against GitHub.

## Task 15 - Release v0.2.0-rc1
- A review of the documentation, and the changes that come from it, are
  part of this release task.

## Task 11 - Test Harness Automation
- No eval of `know-curate`, `eng-clarify`, `eng-syseng` or `eng-doco`
  has been run in a harness, so their tests are SKIPPED. `flawed-need`
  checks the Summarise step of `eng-clarify` in its step 2.
- `blank-project` is to be run again for step 9, after the change to
  Milestone Review, and in Pi and Opencode with its 15 steps.
- The plugin install from `engomagic/skills` on GitHub is not checked.

## Task 12 - Test Harness Isolation
- Opencode, driven with `opencode run`, refuses a command it reads as
  outside the project, such as one with `cd ..`, and the turn ends. It
  cost a Sonnet run steps 2 and 13. `--auto` would allow it and was not
  used, since it approves everything.
- The local model run, `qwen3.6:27b-32k` in Opencode, failed at step 2
  and gave no replies from step 4. Not established: whether its 32768
  token context is what stopped it, and whether the refusal above is
  what stopped step 2. Pi is not set up for the local server.
- Which model `openrouter/~anthropic/claude-opus-latest` resolves to was
  not checked, so the Pi and Opencode runs may not be the model of the
  Claude Code runs.

## Not Yet Planned
- Left from the description of Task 9, with no task yet: the workflow
  says what the version file is and what a project without one does,
  and Working A Task is tightened so a task is not committed before the
  user's word, with the Sonnet 5.5 run made again.
- Organic Growth and Help, dropped from Milestone 2: the workflow
  suggesting the next step up at set triggers, and `/eng help` answering
  from the user documentation. Its description is in the git history of
  `tasks.md`.
- Rig testing, dropped from the tasks that write `eng-forge` and
  `eng-extend`. Rigs are in `eng-workflow` and have not been used.
- Contributions by several people, to think through with `eng-forge`:
  a task number that matches the issue on the forge, and a contributor's
  milestone, perhaps titled `<git-user-name> - <N>`, with its own
  directory in `.engomagic/` holding its tasks file, with the context
  curated in directory mode for it.
- The labelled needs of the categories are not derived from the files
  under `need/` for the skills that are not made or planned yet: each
  is named at the end of its group in `syseng/needs.md`. `NEED-1` is
  for `need.md` and `NEED-2` to `NEED-7` for the categories, each with
  one test. Most of the tests of the skills are SKIPPED: their eval
  tasks are not run.
- No task makes `ops-workflow` yet, or the skills the operations
  workflow uses, `know-obsidian`, `know-sqlite` and `util-timewar`.
- The install script is deferred until it is needed.
- A pass with `know-logic` over the need, the design, the test plans
  and the documentation is intended once that skill exists.
  `eng-clarify` is the light version of it.
- The add on skills that build on `eng-syseng`, in the need under
  `/eng-syseng`, are an aspiration and out of scope for now.

# Decisions
- Milestone 1 is the MVP and is completed by a release, Task 7. The
  milestone's description in `plan.md` is the user's, and does not name
  the skills added to it since.
- The tasks of Milestone 1 that were not started were reordered and
  renumbered by the user on 2026-12-26. A task number in `merges.md` or
  in a commit before that date is the number of its day.
- The remote `origin` is the GitHub repo,
  `git@github.com:engomagic/skills.git`, public since 2027-01-01. It is
  used as a plain git remote while the workflow is worked. `forge` stays `off`, so nothing
  is synced with GitHub beyond the branches pushed.
- Test runs in Milestone 1 are limited to Claude Code, Pi and Opencode
  and one local model, on a 3090 with 24GB, to limit the cost. For
  Task 2 the user accepted Opus 5.6 in Claude Code and `opus-latest` in
  Pi and Opencode in place of Opus 5.5, and the local model run in
  Opencode in place of Pi. The rule in `tasks.md` still names Opus 5.5
  and Pi.
- A dependency between skills is not declared in
  `.claude-plugin/marketplace.json`.
- The project's version file is `.claude-plugin/marketplace.json`,
  decided on 2027-01-01 in place of an earlier decision to keep no
  version there. The `version` of the `engomagic` plugin is set by each
  release task, and is `0.0.0` until the first release. The `versions`
  setting stays `default`.

- Decided on 2027-01-01 for publication. The licence is MIT with
  Engomagic as the copyright holder. The repo has `CONTRIBUTING.md`,
  written in the style of ASD-STE100 Simplified Technical English. A
  contributors file, a code of conduct and a security policy are to be
  introduced later, and are not part of Task 6, whose description still
  names the CONTRIBUTORS file. The README shows what each skill was tested in as text,
  the pass count of its latest runs, with no icons and no other score
  until the test automation of Task 11.
- A contribution is worked with `eng-workflow`, as a milestone
  of their own with its tasks, and sent as an ordinary GitHub pull
  request from their fork into `development`, merged by a maintainer.
  The guide says no more than that for now. Conflicts in the context
  files and in the task numbers are sorted by the maintainer, until
  `eng-forge` is in place and a task number matches its issue on the
  forge.

- The plan was changed by the user on 2027-01-01. Milestone 1 ends with
  Task 7, its release, straight after Task 6. The test harness,
  `eng-forge` and `eng-extend` moved to a new Milestone 2. The knowledge
  base is Milestone 3, with no description, the two milestones after it
  moved down, and the Performance Testing milestone was deleted. A task
  number from 7 up in a commit before that date is the number of its
  day.
- Milestone 2 was planned by the user on 2027-01-01, as Task 8. Its
  tasks are renumbered from the plan of earlier that day: Tasks 8 and 9
  are new, the automation comes before the isolation, the tasks for
  `eng-forge` and `eng-extend` have no rigs, and the milestone ends with
  a release to `staging`, Task 14, and a release to `master`, Task 15.
- The user added an interim patch release on 2027-01-02, as Task 10:
  `v0.1.1-rc1` and `v0.1.1` in one task, to try the install from GitHub
  live before the new features. The tasks after it moved down by one, so
  Tasks 10 to 15 of the plan of 2027-01-01 are now Tasks 11 to 16. A
  task number from 10 up in a commit or in `merges.md` before this is
  the number of its day.

# Open Questions
- The knowledge base skill is `know` in the need, the bare prefix, and
  the two knowledge sources of the operations workflow are
  `know-obsidian` and `know-sqlite`, with its time tools in
  `util-timewar`. These names are the agent's reading of the renaming
  and are not confirmed.
- What is the score shown for a skill in the README, once it is more
  than the pass count?
- Is the milestone's merge notes commit and review to be made at the end
  of a batch, or only when the user asks for the merge into
  `development`? Runs did both.
- Which local model, context size and harness is the local run to use,
  after `qwen3.6:27b-32k` in Opencode failed?
