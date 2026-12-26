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
The workflow was set up from an existing `need.md`, and Milestone 1 was
planned with the user as Tasks 1 to 10. The user rewrote the milestones
during planning, and the tasks were renumbered in one series before the
plan was agreed. Milestones 2 to 5 are not planned, and 3 and 4 have no
description yet.

Smoke test: `git branch` lists `development`, `staging` and
`milestone-1`, `AGENTS.md` ends with the `<engomagic>` block, and
`.engomagic/plan.md` lists Tasks 1 to 12 under Milestone 1.

## Task 3 - Set Up for Other Plugins
The repo holds more than one plugin, see Structure in the README. The
`obo` plugin is in place with no skills, so installing it is untested.
The skills CLI has no switch for a plugin: it finds the skills of every
plugin, and one plugin's skills are selected by the prefix of their
names. The user rewrote the top of `need.md` for the plugins, and the old
description is kept under Engomagic Description.

Smoke test: `npx skills add ./ --list` in the repo lists the four
`engo` skills under Engomagic, `claude plugin validate .` passes, and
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

# Carried Forward
## Task 4 - Systems Engineering and engo clarify and engsys
- The reference examples are not in `.examples/` yet. The user places
  them before the task starts.
- `curate-ref.md` in `engo-workflow` is a copy of `engo-curate`
  from its first heading, `# Who Says What`, so the two are kept the
  same when either changes.
- `engo-curate` is written and committed, with its `split-and-lean`
  eval task, and `engo-workflow` uses it. `engo-clarify` and
  `engo-syseng` are drafted with the eval tasks `flawed-need` and
  `trace-a-need`, and wait for the user's review. No eval is run yet.
- Left to do: the user's review of the rewritten need, the other
  context files tidied with `engo-curate`, and `syseng` turned on here
  by the user, which they have put off until later.
- `engo-workflow` does not yet say when to offer `engo-clarify`.
- `need.md` has `engo-clarify` as one skill for the need. Whether the
  clarifiers of `engo-syseng` are part of that skill or separate
  references of their own is settled in the task.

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
- The Obo need names four skills so far, `obo-workflow`,
  `obo-obsidian`, `obo-sqlite` and `obo-timewar`. No task makes an
  `obo` skill yet.
- The install script, for everything or for one plugin, is deferred until
  it is needed.
- An aspiration of the user's, out of scope for now: add on skills that
  build on `engo-syseng`, one growing the requirements traceability
  into SQL and one taking Python models into the design files. Each is to
  keep its own records, separate from `engo-syseng` as a whole, as
  `engo-syseng` is separate from the workflow's tasks.

# Decisions
- The workflow was set up in this repo on 2026-12-21 from an existing
  `need.md`, which was kept as it is.
- `need.md` is only changed at the user's direction.
- Milestone 1 is the MVP and is completed by a release, Task 13.
- On 2026-12-22 the user added Task 3, Set Up for Other Plugins, and the
  tasks after it moved down one, so the old Tasks 3 to 10 are now Tasks 4
  to 11.
- The remote `origin` is a private GitHub repo,
  `git@github.com:engomagic/skills.git`, set up by the user on
  2026-12-22 with `master` pushed. It is used as a plain git remote while
  the workflow is worked. `forge` stays `off`, so nothing is synced with
  GitHub beyond the branches pushed.
- On 2026-12-24 the user chose the structure for more than one plugin:
  `engomagic` stays the default with its skills in `skills/` at the root,
  and every other plugin is a directory under `plugins/` with its own
  `skills/<category>/`. `obo` is the first. Each plugin's source in
  `marketplace.json` is its own directory, `./skills` for `engomagic`,
  so an install of it holds only its files.
- On 2026-12-25 the user chose a prefix for each plugin's skill names,
  `engo` for `engomagic` and `obo` for `obo`, and deferred the install
  script until it is needed. One plugin's skills are selected in the
  skills CLI by the prefix.
- Test runs in Milestone 1 are limited to Claude Code, Pi and Opencode
  and one local model, on a 3090 with 24GB, to limit the cost. On
  2026-12-25 the user accepted, for Task 2, Opus 5.6 in Claude Code and
  `opus-latest` in Pi and Opencode in place of Opus 5.5, and the local
  model run in Opencode in place of Pi, and left `context-files-missing`
  out. The rule in `tasks.md` still names Opus 5.5 and Pi.
- `engo-forge` covers both GitHub and GitLab in Milestone 1.
- On 2026-12-25 the user added three things to Milestone 1: the
  `engo-doco` skill, written in Task 9 and used there for the user
  documentation, Task 10 for the `engo-syseng` skill, and Task 11,
  Organic Growth and Help. Publication and the release moved down to
  Tasks 12 and 13. The milestone's description in `plan.md` is the
  user's and does not name these yet.

- On 2026-12-26 the user reordered Milestone 1 and renumbered its tasks
  that were not started, so task numbers in the decisions above are those
  of their day. Task 4 distils the reference examples into
  `engo-clarify`, `engo-syseng` and `engo-curate`, with the file
  growth mechanism moved out of `engo-workflow`, and puts them to use on
  this project. Task 5 is `engo-doco` and the user documentation, Task 6
  the publication preparations, then the test harness, Tasks 7 and 8, and
  the rigs, Task 9 for `engo-forge` and Task 10 for `engo-extend`. The
  separate rig task for `engo-clarify` is gone. The skills of Tasks 4
  and 5 are written without rigs or `engo-extend`, and their evals are
  run by hand until the harness exists.
- On 2026-12-26 the user asked for a release before the milestone is
  complete, `0.0.1`, the engineering workflow minimum, to be planned
  when Task 6 is done.

- On 2026-12-26 the user decided the version is not kept in
  `.claude-plugin/marketplace.json`, and that a dependency between
  skills is not declared there either. `engo-workflow` holds a copy of
  `engo-curate` as `references/curate-ref.md`, named only in its
  `curate-context.md` and used when `engo-curate` is not installed,
  so the workflow still needs no other skill.
- On 2026-12-26 the user decided the design of the Task 4 skills:
  - Identifiers are project wide dot paths that follow the headings,
    `NEED-1.2`, `REQ-1.2.1`, `DES-3.1`, `TEST-2.4`, with no
    milestone prefix. They can be renumbered while drafting. A setting
    locks what is agreed, as a range or one item for each kind, such as
    the needs up to `NEED-6` and the requirements up to `REQ-8`.
    Design and tests can be locked and rarely are.
  - A test is a test method linked to one or more requirements. A test
    report is separate and linked to a test.
  - Systems engineering is not linked to the workflow's tasks or
    milestones in any way, and adds no lines to `tasks.md` or
    `plan.md`. Git is the reference if a link is ever needed.
  - The rigor levels and what is traced at each are as the placeholder
    `engo-syseng` has them.
  - `engo-syseng` holds its own clarifiers as reference files. To
    manage its files it uses `engo-curate` first, then the
    `curate-ref.md` of `engo-workflow`. How dependencies between
    skills are stated in the need and the README is decided at the end of
    the task.
  - `engo-clarify` is a light version of the logic skill planned as
    `engo-logic`: it takes the need apart into statements, finds what
    contradicts, is left out, conflicts or is implied, asks categorised
    questions, then rewrites in place and the user reviews. Clarifications
    are recorded where and when they happen, as the project evolves. A
    pass with `engo-logic` over the need, the design, the test plans
    and the documentation is intended once that skill exists.
- On 2026-12-26 the user reviewed `engo-curate`, `engo-clarify` and
  `engo-syseng` and accepted them, with three changes. The examples
  lean toward electronics and say the method fits any engineering domain.
  Each requirement has a status in `traceability.md`: not met by
  default, met when its tests pass or the user says so, and waived, meant
  for a locked requirement given a waiver, optionally naming other
  requirements that quantify it. Dependencies are stated simply, as a
  Requires column and a Dependencies section in the README:
  `engo-syseng` and `engo-doco` require `engo-workflow`, and later
  skills will require those, in a chain.
- On 2026-12-26 the need was clarified with `engo-clarify`, split with
  `engo-curate` into `need.md` for the common need and a file for each
  plugin under `need/`, and rewritten in place from the user's answers.
  The answers are in the need itself. The collection uses standard
  versioning with git tags, and a version file for each plugin is added
  later if it is needed.

# Open Questions
- Is the milestone's merge notes commit and review to be made at the end
  of a batch, or only when the user asks for the merge into
  `development`? Runs did both.
- Which local model, context size and harness is the local run to use,
  after `qwen3.6:27b-32k` in Opencode failed?
