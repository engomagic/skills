NOTES
=====

The README holds what the collection is, its skills and their state, the
repo structure and how to install. These notes hold where the project is
up to and what the next session needs that the README does not say.

# Current Status
- Milestone 1 [/] Publish minimum for the engineering workflow
- Milestone 2 [ ] Test Harness, Forge and Extend
- Milestone 3 [ ] Knowledge Base
- Milestone 4 [ ] Hardware Interfacing and FPGA and Embedded
- Milestone 5 [ ] Circuit Design and Schematic Capture

# Completed Work
## Task 1 - Initial Scope and Plan
The workflow was set up and Milestone 1 planned with the user.
Milestones 3 to 5 are not planned and have no description yet.

Smoke test: `git branch` lists `development`, `staging` and
`milestone-1`, `AGENTS.md` ends with the `<engomagic>` block, and
`.engomagic/plan.md` lists Tasks 1 to 7 under Milestone 1.

## Task 2 - Initial Manual Tests on Blank Projects
`blank-project` was run in Claude Code, Pi and Opencode by driving each
from its command line, see Running A Task By Hand in `evals/README.md`.
The matrix and the log of the 15 runs are in
`evals/results/results.md`, with a diff for each. Each run's directory is
kept beside the repo, named for the run, with `_run-<n>` on a repeat.
The runs changed the skill: the need rules, what the approval of a
reviewed release covers, and the stop for the release review. The user
added a set with Sonnet 5.5. No run was isolated, the user's own harness
set up was loaded in each.

Smoke test: the matrix in `evals/results/results.md` has a result for
Opus and Sonnet in each harness, `ls evals/results/diffs/*.diff | wc -l`
gives 15, and Release in the skill's `project-workflow.md` says what
the approval covers.

## Task 4 - Systems Engineering and eng clarify and engsys
Three skills were distilled from the reference examples: `know-curate`
in a new `knowledge` category, `eng-clarify`, and `eng-syseng` in
place of its placeholder. The user decided their design: systems
engineering keeps its own records and is not linked to tasks or
milestones, its items can be renumbered until a setting locks them, a
test report is separate from its test and gives the conditions of its
run, and each requirement has a status. The file growth rules moved out
of `eng-workflow` into `know-curate`, with a copy kept in the
workflow as `curate-ref.md` for when that skill is not installed.

The skills were then used here. The need was clarified, split into
`need.md` and the files under `need/`, and rewritten from the user's
answers. `syseng` is on at `low` rigor, needs and tests: the needs of
the common need are derived, and the needs in the category files are
not. A test of a skill is one of its eval tasks, with
the harness and model as the conditions of each run, to be tallied at a
release.

Smoke test: `npx skills add ./ --list` lists `know-curate`,
`eng-clarify` and `eng-syseng`, `claude plugin validate .` passes,
`.engomagic/need/` holds the category needs, and
`.engomagic/syseng/traceability.md` links `NEED-1.2.1` to `TEST-1`,
which has a passing report in `test-reports.md`.

## Task 3 - Rename and Flatten
The repo went back to one plugin, `engomagic`, and the skills were
renamed by what they serve: `eng`, `ops`, `know` and `util`, see
Skills in the README. The need now goes from `need.md` straight to one
file for each category under `need/`. The old names were replaced in
every committed file, the records of earlier runs and merges included,
so those records give the names of today and not of their day. The git
history before this task still holds the old names. An install made
before this task holds the old skills and is made again, see Local
Install in the user manual.

Smoke test: `ls plugins` fails, and a search of the committed files for
the old prefix or the name of the old second plugin finds nothing. `npx
skills add ./ --list` lists `eng`, `eng-workflow`, `eng-clarify`, `eng-syseng`,
`eng-doco` and `know-curate`, and `claude plugin validate .` passes.

## Task 5 - User Documentation and eng-doco
`eng-doco` is written in place of its placeholder. A document is a
directory in `.engomagic/doco/` with a brief, `AGENTS.md`, that is the
user's as the need is, and its pages are written only from the project's
files. The user decided that a systems engineering document is never
made automatically: the records are the primary reference, and a document
of them is written only when asked for, for publication, from a selection.
The skill has no settings of its own and adds no lines to tasks.

`doco` is on here, and the user manual was written with the skill. The
install detail moved out of the README into it, and the README has a
quick install and links to the manual. A task that adds a skill adds its
page to the manual in its documentation commit.

The user decided there are to be no hidden settings: every setting of
every skill is in the default settings block of `eng-workflow`, and a
task that adds a setting adds it there and to the settings reference of
the manual.

Smoke test: `.engomagic/doco/index.md` lists the User Manual, every page
in the Structure of `.engomagic/doco/user-manual/AGENTS.md` has a file,
the README has no Installation section and links to the manual, and
`npx skills add ./ --list` shows `eng-doco` with no placeholder text in
`skills/documentation/eng-doco/SKILL.md`.

## Task 6 - Publication Preparations
In progress. The repo has its MIT `LICENSE` and a `CONTRIBUTING.md`, and
the README has what each skill was tested in, the results of
`eng-workflow`, the install from GitHub and a Contributing section. The
plugin has a version. The run rows of `evals/results/results.md` had
moved under its Matrix heading and were put back under Runs. The
release is planned as Task 7. Not done: the user has not confirmed the
private repo holds the pushed branches.

Smoke test: `ls LICENSE CONTRIBUTING.md` lists both, `claude plugin
validate .` passes, `.claude-plugin/marketplace.json` has a `version`
for the plugin, and the README has a Tested column and a Test Results
section.

# Carried Forward
## Task 6 - Publication Preparations
- The user is to confirm the private repo holds the pushed branches.

## Task 7 - Release v0.1.0-rc1
- The lines that say the repo is not live on GitHub, in the README,
  `AGENTS.md` and the Install page of the user manual, are removed when
  the repo is made public.

## Task 9 - Test Harness Automation
- No eval of `know-curate`, `eng-clarify`, `eng-syseng` or
  `eng-doco` has been run in a harness. The 15 runs in `evals/results/` are not yet
  test reports in `.engomagic/syseng/`, so there is no tally by harness
  and model.

## Task 10 - Rig Testing While Producing eng-forge
- Sonnet 5.5 committed a task before the user's word, in step 6 of
  `blank-project`, once in Claude Code and once in Pi, and waited only
  for the merge. Not fixed. Watch for it in the rigs, and tighten Working
  A Task in the skill if it shows again.

## Task 8 - Test Harness Isolation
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
- Contributions by several people, to think through with `eng-forge`:
  a task number that matches the issue on the forge, and a contributor's
  milestone, perhaps titled `<git-user-name> - <N>`, with its own
  directory in `.engomagic/` holding its tasks file, with the context
  curated in directory mode for it.
- The labelled needs of the categories are not derived from the files
  under `need/`. 41 of the 43 needs so far have no test.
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
- The remote `origin` is a private GitHub repo,
  `git@github.com:engomagic/skills.git`. It is used as a plain git
  remote while the workflow is worked. `forge` stays `off`, so nothing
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

- The repo is one plugin, `engomagic`, decided on 2026-12-27. A skill's
  prefix says what it serves, `eng`, `ops`, `know` or `util`, and is
  not the name of a plugin. The Engomagic name, the `.engomagic/`
  directory and the `<engomagic>` settings are kept.
- Task 3 was reopened on 2026-12-27 as Rename and Flatten. Its earlier
  entry in `merges.md`, Set Up for Other Plugins, is superseded by it.

- Decided on 2027-01-01 for publication. The licence is MIT with
  Engomagic as the copyright holder. The repo has `CONTRIBUTING.md`,
  written in the style of ASD-STE100 Simplified Technical English. A
  contributors file, a code of conduct and a security policy are to be
  introduced later, and are not part of Task 6, whose description still
  names the CONTRIBUTORS file. The README shows what each skill was tested in as text,
  the pass count of its latest runs, with no icons and no other score
  until the test automation of Task 9.
- A contribution is worked with `eng-workflow`, as a milestone
  of their own with its tasks, and sent as an ordinary GitHub pull
  request from their fork into `development`, merged by a maintainer.
  The guide says no more than that for now. Conflicts in the context
  files and in the task numbers are sorted by the maintainer, until
  `eng-forge` is in place and a task number matches its issue on the
  forge.

- The plan was changed by the user on 2027-01-01. Milestone 1 ends with
  Task 7, Release v0.1.0-rc1, straight after Task 6. The test harness,
  `eng-forge`, `eng-extend` and Organic Growth and Help moved to a new
  Milestone 2, Test Harness, Forge and Extend, renumbered as Tasks 8 to
  12, with its release, `v0.2.0-rc1`, as Task 13. The knowledge base is
  Milestone 3, with no description, the two milestones after it moved
  down, and the Performance Testing milestone was deleted. A task number
  from 7 to 12 in a commit before that date is the number of its day.

# Open Questions
- The knowledge base skill is `know` in the need, the bare prefix, and
  the two knowledge sources of the operations workflow are
  `know-obsidian` and `know-sqlite`, with its time tools in
  `util-timewar`. These names are the agent's reading of the renaming
  and are not confirmed.
- What is the score shown for a skill in the README, once it is more
  than the pass count? Open against `NEED-5.2.2`.
- Is the milestone's merge notes commit and review to be made at the end
  of a batch, or only when the user asks for the merge into
  `development`? Runs did both.
- Which local model, context size and harness is the local run to use,
  after `qwen3.6:27b-32k` in Opencode failed?
