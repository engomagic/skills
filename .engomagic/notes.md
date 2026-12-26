NOTES
=====

The README holds what the collection is, its skills and their state, the
repo structure and how to install. These notes hold where the project is
up to and what the next session needs that the README does not say.

# Current Status
- Milestone 1 [/] Publish Test Harness
- Milestone 2 [ ] Knowledge Base MVP
- Milestone 3 [ ] Hardware Interfacing and FPGA and Embedded
- Milestone 4 [ ] Circuit Design and Schematic Capture
- Milestone 5 [ ] Performance Testing

# Completed Work
## Task 1 - Initial Scope and Plan
The workflow was set up and Milestone 1 planned with the user.
Milestones 2 to 5 are not planned, and 3 and 4 have no description yet.

Smoke test: `git branch` lists `development`, `staging` and
`milestone-1`, `AGENTS.md` ends with the `<engomagic>` block, and
`.engomagic/plan.md` lists Tasks 1 to 12 under Milestone 1.

## Task 3 - Set Up for Other Plugins
The repo holds more than one plugin, see Structure in the README. The
`obo` plugin is in place with no skills, so installing it is untested.
The skills CLI has no switch for a plugin: it finds the skills of every
plugin, and one plugin's skills are selected by the prefix of their
names.

Smoke test: `npx skills add ./ --list` in the repo lists the `engo`
skills under Engomagic, `claude plugin validate .` passes, and
`claude plugin list` shows `engomagic@engomagic-skills` read from
`skills/`.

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

## Task 4 - Systems Engineering and engo clarify and engsys
Three skills were distilled from the reference examples: `engo-curate`
in a new `knowledge` category, `engo-clarify`, and `engo-syseng` in
place of its placeholder. The user decided their design: systems
engineering keeps its own records and is not linked to tasks or
milestones, its items can be renumbered until a setting locks them, a
test report is separate from its test and gives the conditions of its
run, and each requirement has a status. The file growth rules moved out
of `engo-workflow` into `engo-curate`, with a copy kept in the
workflow as `curate-ref.md` for when that skill is not installed.

The skills were then used here. The need was clarified, split into
`need.md` and the files under `need/`, and rewritten from the user's
answers. `syseng` is on at `low` rigor, needs and tests: the needs of
the common need are derived, and the needs of the `engomagic` and
`obo` plugins are not. A test of a skill is one of its eval tasks, with
the harness and model as the conditions of each run, to be tallied at a
release.

Smoke test: `npx skills add ./ --list` lists `engo-curate`,
`engo-clarify` and `engo-syseng`, `claude plugin validate .` passes,
`.engomagic/need/` holds the plugin needs, and
`.engomagic/syseng/traceability.md` links `NEED-1.2.1` to `TEST-1`,
which has a passing report in `test-reports.md`.

# Carried Forward
## Task 5 - User Documentation and engo-doco
- The README need, `NEED-5`, wants the top README to be a light front
  page. The install detail for each harness would then move into the
  user documentation. The task's description does not say so: ask the
  user.

## Task 6 - Publication Preparations
- The README need wants the bulk of the README to be the skills, with
  icons for the harness and model combinations each was tested in, the
  score and links to the results. The task's description does not say
  so: ask the user.

## Task 8 - Test Harness Automation
- No eval of `engo-curate`, `engo-clarify` or `engo-syseng` has
  been run in a harness. The 15 runs in `evals/results/` are not yet
  test reports in `.engomagic/syseng/`, so there is no tally by harness
  and model.

## Task 9 - Rig Testing While Producing engo-forge
- Sonnet 5.5 committed a task before the user's word, in step 6 of
  `blank-project`, once in Claude Code and once in Pi, and waited only
  for the merge. Not fixed. Watch for it in the rigs, and tighten Working
  A Task in the skill if it shows again.

## Task 7 - Test Harness Isolation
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
- The labelled needs of the `engomagic` and `obo` plugins are not
  derived from the files under `need/`. 41 of the 43 needs so far have
  no test.
- The Obo need names four skills so far, `obo-workflow`,
  `obo-obsidian`, `obo-sqlite` and `obo-timewar`. No task makes an
  `obo` skill yet.
- The install script, for everything or for one plugin, is deferred until
  it is needed.
- A pass with `engo-logic` over the need, the design, the test plans
  and the documentation is intended once that skill exists.
  `engo-clarify` is the light version of it.
- The add on skills that build on `engo-syseng`, in the need under
  `/engo-syseng`, are an aspiration and out of scope for now.

# Decisions
- Milestone 1 is the MVP and is completed by a release, Task 12. The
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
- The version is not kept in `.claude-plugin/marketplace.json`, and a
  dependency between skills is not declared there.

# Open Questions
- What is the score shown for a skill in the README? Open against
  `NEED-5.2.2`.
- Is the milestone's merge notes commit and review to be made at the end
  of a batch, or only when the user asks for the merge into
  `development`? Runs did both.
- Which local model, context size and harness is the local run to use,
  after `qwen3.6:27b-32k` in Opencode failed?
