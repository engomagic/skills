MERGES
======

# Task 10: Release v0.1.1-rc1 and v0.1.1
`release-task-10-v0.1.1` into `development`. The release of `v0.1.1-rc1`, see `releases.md`. The task stays in progress for the release of `v0.1.1` to `master`.

# Milestone 2: Test Harness, Forge and Extend
`milestone-2-test-harness-forge-extend` into `development`.

The first merge of the milestone, before it is complete: Task 8, its
plan, and Task 9, the fixes from the first release. It is merged now so
that an interim patch release, `v0.1.1`, can be made from it, Task 10.
The test harness, `eng-forge` and `eng-extend` are not started, and the
milestone branch is kept for them.

## Added
- The plan of Milestone 2, Tasks 8 to 16, with the interim release as
  Task 10 and the releases of the milestone as Tasks 15 and 16.
- `eng-clarify` summarises the user's description, and asks for
  anything else, before it asks a question.
- `eng-workflow`: a release to production is a release task of its own,
  with a `vX.Y.Z` entry in `releases.md` that describes the merge into
  `master` and is in the commit that is tagged.
- `eng-workflow`: the milestone review is given in the reply also when
  the merge is asked for outright.
- Eval steps that check the summary and the release to production, and
  a run of `blank-project` with its 15 steps, 74/75.
- Labelled needs, tests and test reports for `need.md` and each
  category, which summarise the evals.

## Changed
- The category directories are numbered, `skills/<n>-<category>/`, so
  the skills CLI lists the skills in the order of the README.
- `eng-syseng` and `eng-doco` hand over at a release to production.
- The user manual follows the skills.

## Removed
- The lines that said the repo is not live on GitHub.

## Known issues
- The fix for step 9 of `blank-project` is not run again.
- Two items of Task 9 are not done and have no task: what the version
  file is, and a task committed before the user's word with Sonnet 5.5.
- Only `eng-workflow` has been run in a harness.
- `v0.1.0` has no entry in `releases.md`. It is written in Task 10.

# Task 9: eng-workflow Fixes and Test Case Updates
`task-9-eng-workflow-fixes` into
`milestone-2-test-harness-forge-extend`.

Fixes what the first release showed, in `eng-workflow` and
`eng-clarify`, with eval steps that check each fix, and says the repo is
public. It also numbers the category directories, and rewrites the
systems engineering records of this repo as labels for the need. The
user ended the task with part of its description not done.

## Added
- `eng-clarify`: a Summarise step. The user's description and the
  agent's understanding of the need are summarised, and the user is asked
  for anything else, before a question is asked.
- `eng-workflow`: a release to production is a release task of its own.
  It writes a `vX.Y.Z` entry in `releases.md`, which is the description
  of the merge into `master`, and is reviewed and approved on its own.
  The entry is checked in the commit before it is tagged.
- `eng-workflow`: at a milestone review the entry, the smoke tests and
  anything not done are given also when the merge is asked for outright.
- Eval steps: step 2 of `flawed-need` for the summary, and steps 12 and
  13 of `blank-project` for the release to production.
- A run of `blank-project` with its 15 steps in Claude Code with
  Opus 5.6, 74/75.
- Labelled needs, tests and test reports for `need.md` and for each
  category, `NEED-1` to `NEED-7`, and a line in `AGENTS.md` that the
  evals are summarised in them.

## Changed
- The category directories are `skills/1-workflow/`, `2-engineering/`,
  `3-documentation/` and `4-knowledge/`, so the skills CLI lists the
  skills in the order of the Skills table in the README. The table and
  the plugin's list have `eng-clarify` before `eng-workflow`.
- `eng-syseng` and `eng-doco` hand over at a release to production as
  well as at a release candidate.
- The need: a skill may have a prefix other than the four named, and its
  clarifications are removed, by the user.
- The user manual follows the skills.

## Removed
- The lines that said the repo is not live on GitHub, in the README,
  `AGENTS.md` and the Install page.
- The labelled needs for publication and the README, and the earlier
  reports of the skill names test.

## Known issues
- The step 9 statement of `blank-project` that was not true has a fix in
  the skill, and the run is not made again.
- Not done from the task's description: what the version file is, and a
  task committed before the user's word with Sonnet 5.5.
- `flawed-need` and the eval tasks of three other skills are not run in
  a harness.
- `v0.1.0` has no entry in `releases.md`. It is carried to Task 14.

# Task 8: Milestone 2 Plan and Scope
`task-8-milestone-2-plan-and-scope` into
`milestone-2-test-harness-forge-extend`.

Plans Milestone 2, Test Harness, Forge and Extend, with the user. No
skill or eval is changed.

## Added
- Task 9, eng-workflow Fixes and Test Case Updates: what the first
  release showed in the workflow, each fix with eval statements that
  check it.
- Task 14, Release v0.2.0-rc1, to `staging`, and Task 15, Release
  v0.2.0, to `master`, as two tasks.

## Changed
- The test automation, Task 10, comes before the test isolation,
  Task 11, which runs the automated command in the isolated set up.
- The tasks that write `eng-forge` and `eng-extend`, Tasks 12 and 13,
  have no rig testing.
- The rules of Milestone 2: a new skill also has its page in the user
  manual and its settings in the default settings block.
- The notes carried forward are under the tasks that will do them.

## Removed
- The Organic Growth and Help task, noted under Not Yet Planned.

## Known issues
- `v0.1.0` is tagged on `master` with no `v0.1.0` entry in
  `releases.md`. It is carried to Task 9.

# Task 7: Release v0.1.0-rc1
`release-task-7-v0.1.0-rc1` into `development`. The release of `v0.1.0-rc1`, see `releases.md`.

# Milestone 1: Publish minimum for the engineering workflow
`milestone-1` into `development`.

The first merge of the milestone: Tasks 1 to 6, everything before its
release. It brings the collection to the minimum for the engineering
workflow: six skills in one plugin, installable in any harness, with a
user manual, eval tasks, first test results and the files a published
repo needs. Task 7, the release of `v0.1.0-rc1`, follows it.

## Added
- The skills `eng`, `eng-workflow`, `eng-clarify`, `eng-syseng`,
  `eng-doco` and `know-curate`, in the categories workflow,
  engineering, documentation and knowledge.
- One plugin, `engomagic`, in `.claude-plugin/marketplace.json`, with
  its version, and an install with the skills CLI for every other
  harness.
- The prefixes `eng`, `ops`, `know` and `util`, which say what a skill
  serves.
- The user manual in `.engomagic/doco/user-manual/`, written with
  `eng-doco`: an overview, the install, a quick start, a page for each
  skill, a guide from need to release and the settings reference.
- An eval task or more for each skill under `evals/`, and the results of
  15 runs of `blank-project` by hand in Claude Code, Pi and Opencode in
  `evals/results/`.
- This repo's own context in `.engomagic/`: the need, split into a file
  for each category, the plan, the labelled needs and the first test of
  systems engineering at `low` rigor.
- `LICENSE`, the MIT licence, and `CONTRIBUTING.md`.
- Every setting of every skill in the default settings block of
  `eng-workflow`.

## Changed
- The README: an introduction, a quick install, the test results, the
  skills with their state and what each was tested in, the structure,
  and links to the manual and the contributing guide.
- `eng-workflow`, from what the runs showed: the need is changed only
  as the user states or agrees, the approval of a reviewed release
  covers the whole release candidate, and a release stops for review
  before anything is committed.
- The rules for how a context file grows moved from `eng-workflow` to
  `know-curate`, with a copy kept in the workflow.
- The plan: the test harness, `eng-forge`, `eng-extend` and Organic
  Growth and Help are Milestone 2.

## Not functional yet
- `eng-forge`, `eng-extend`, `ops-workflow` and the other skills named
  in the need are not written.
- The test harness: runs are made by hand, and are not isolated from the
  user's own harness set up.

## Known issues
- Only `eng-workflow` has been run in a harness. The eval tasks of the
  other five skills have not.
- 41 of the 43 labelled needs have no test, and the needs of the
  categories are not derived.
- The local model run failed, Sonnet 5.5 committed a task before the
  user's word in two runs, and Opencode refuses some commands when
  driven from the command line.
- The git history holds the names the skills had before they were
  renamed.
- The repo is not live on GitHub, and the README, `AGENTS.md` and the
  Install page say so.
- The repo has no contributors file, code of conduct or security policy.

# Task 6: Publication Preparations
`task-6-publication-preparations` into `milestone-1`.

Gets the repo ready to publish: the licence, a contributing guide, the
README for a published repo and a version for the plugin. The plan is
changed so that Milestone 1 ends with its release straight after this
task.

## Added
- `LICENSE`, the MIT licence, with Engomagic as the copyright holder.
- `CONTRIBUTING.md`, in the style of ASD-STE100 Simplified Technical
  English: a contribution is planned and done with `eng-workflow`, and
  sent as a pull request from a fork into `development`.
- A `version` for the `engomagic` plugin in
  `.claude-plugin/marketplace.json`, `0.0.0` until the first release.
  It is the project's version file, and a release task sets it.
- A Test Results section in the README, with the results of
  `eng-workflow` by harness and model and the logos of the harnesses,
  and a Tested column in the Skills table.
- A Contributing section in the README, with the licence.
- Task 7, Release v0.1.0-rc1, and Milestone 2, Test Harness, Forge and
  Extend, with its release v0.2.0-rc1 as Task 13.

## Changed
- The README goes from the introduction to Quick Install, then Test
  Results, then the rest. The install names `engomagic/skills` on
  GitHub, with a note to install from a local clone until the repo is
  live.
- The description of the plugin in `.claude-plugin/marketplace.json`.
- The test harness, `eng-forge`, `eng-extend` and Organic Growth and
  Help moved from Milestone 1 to Milestone 2, as Tasks 8 to 12. The
  knowledge base is Milestone 3, and the two milestones after it moved
  down.

## Fixed
- The run rows of `evals/results/results.md` were under its Matrix
  heading, and are back under Runs.

## Removed
- The Performance Testing milestone.

## Known issues
- The repo has no contributors file, code of conduct or security policy.
  They are to be introduced later.
- The harness logos in the README load from an outside icon service.
- Two contributors working at once will both write in the same context
  files and take the same task numbers. A maintainer sorts the conflicts
  until `eng-forge` is in place.
- The description of Milestone 1 in `plan.md` still names the forge
  adaptor, the extender and the test harness, which are now in
  Milestone 2.

# Task 5: User Documentation and eng-doco
`task-5-user-documentation-eng-doco` into `milestone-1`.

Writes the `eng-doco` skill in place of its placeholder and uses it here
to write the user manual. The install detail moves out of the README into
the manual. Every setting of every skill is now in the default settings
block.

## Added
- The `eng-doco` skill: a document is a directory in `.engomagic/doco/`
  with a brief, `AGENTS.md`, that is the user's, and pages written only
  from the project's files. It has a reference for each kind of document,
  user, tech, syseng and report, and an eval task, `user-manual`.
- The user manual in `.engomagic/doco/user-manual/`: an overview, the
  install, a quick start, a page for each skill, a guide from need to
  release, and the settings reference.
- `syseng-rigor` and the four `syseng-lock-` settings in the default
  settings block of `eng-workflow`, and the lock settings in the block
  of this repo.

## Changed
- The README has a quick install and links to the manual, in place of
  its Installation section, and gives the state of `eng-doco`.
- `doco` is `on` in this repo.
- `eng-workflow` states that no setting is hidden: a skill's own
  settings are in the default block, under the setting that turns it on.
- `eng-syseng`, when turned on, tells the user the rigor level that is
  set and asks whether it is the one they want, in place of asking only
  when the line is missing.

## Known issues
- A systems engineering document is never made automatically. It is
  written only when the user asks for one, for publication.
- The eval task of `eng-doco` has not been run in a harness.
- A settings block made before this merge does not hold the new lines.
  A line that is absent takes its default.

# Task 3: Rename and Flatten
`task-3-rename-and-flatten` into `milestone-1`.

Takes the repo back to one plugin and renames the skills by what they
serve. Task 3 was reopened for this, and it supersedes the entry Set Up
for Other Plugins below. The old names are replaced in every committed
file, so the earlier entries here, the results matrix and the run diffs
give the names of today and not of their day.

## Added
- The prefixes `eng`, `ops`, `know` and `util`, with a table of them
  in the README.
- The operations workflow, `ops-workflow`, as a need in the workflow
  category, with the knowledge sources and time tools it uses.
- A line in the README and the need that the repository is used by the
  Embar harness project, with its link.
- A report of `TEST-1` run after the rename.

## Changed
- The skills are `eng`, `eng-workflow`, `eng-clarify`, `eng-syseng`,
  `eng-doco` and `know-curate`: their directories, their `name`,
  their eval tasks and every reference to them.
- `.claude-plugin/marketplace.json` holds the one plugin, `engomagic`.
- The description of the repo: a collection of skills for robust
  engineering, operations management and other utilities, offered as a
  plugin for Claude or with an npx install for everything else.
- `need.md` indexes one file for each category under `need/`, in place
  of a file for each plugin.
- The README, for the description, the structure and the install.
- The labelled needs about plugins, rewritten for one collection, and
  `TEST-1`, which checks the four prefixes.

## Removed
- The `plugins/` directory and the second plugin.
- The need files of the two plugins, folded into `need.md` and the
  category files.

## Known issues
- The git history before this merge still holds the old names.
- An install made before this merge holds the old skills, and is made
  again.
- The names `know`, `know-obsidian` and `know-sqlite` in the need are
  not confirmed, see Open Questions in `notes.md`.

# Task 4: Systems Engineering and eng clarify and engsys
`task-4-syseng-clarify-curate` into `milestone-1`.

Adds three skills, `know-curate`, `eng-clarify` and `eng-syseng`,
and puts them to use on this project: the need is clarified, split and
rewritten, and systems engineering is on at the `low` rigor level, with
labelled needs, a first test and its report. The file growth rules move
out of `eng-workflow` into `know-curate`. Milestone 1 was replanned
before the task started, and that commit comes in with it.

## Added
- `know-curate`, in a new `knowledge` category: reading selectively,
  handing off, splitting a file into a directory with an index, and
  keeping a lean file current.
- `eng-clarify`: an interview that takes a need apart, finds what
  contradicts, is left out, conflicts or is implied, asks categorised
  questions, records the answers in the need and rewrites it in place.
- `eng-syseng`, in place of its placeholder: labelled needs,
  requirements, design, tests and test reports with the traceability
  between them, at a rigor level, with locks for what is agreed, a
  status for each requirement, and the conditions of each test run.
- An eval task for each: `split-and-lean`, `flawed-need` and
  `trace-a-need`.
- `.engomagic/need/`, with the need of each plugin, and the Engomagic
  skills in one file for each category.
- `.engomagic/syseng/`, with 43 labelled needs for the common need, one
  test and its report, and the traceability.
- A Requires column and a Dependencies section in the README.
- A need for the top README to be a light front page.

## Changed
- `eng-workflow` uses `know-curate` for file growth, and holds a copy
  of its rules as `curate-ref.md` for when it is not installed.
- `eng-workflow` offers `eng-clarify` when a need is first defined,
  and when a sizeable change is made to it.
- Other skills no longer add lines to the workflow's tasks. Systems
  engineering is not linked to tasks or milestones.
- `need.md` holds the common need. It is rewritten for a harness core
  with several harnesses, an MCP for each hardware interface type, and
  the web, speech and security skills, with its TODO blocks and draft
  notes answered.
- The settings: `syseng` is `on`, at `syseng-rigor` `low`.
- Milestone 1: the tasks not started are reordered and renumbered, with
  systems engineering, documentation and publication ahead of the test
  harness and the rigs.
- `notes.md` is cleaned up as a lean file.

## Known issues
- None of the three new eval tasks has been run in a harness.
- 41 of the 43 labelled needs have no test, and the needs of the
  plugins are not derived.
- The runs in `evals/results/` are not test reports, so there is no
  tally by harness and model.
- The README is not yet the front page its need describes, and the score
  it is to show is not defined.

# Task 2: Initial Manual Tests on Blank Projects
`task-2-manual-tests-blank-projects` into `milestone-1`.

Runs the `blank-project` eval of `eng-workflow` in Claude Code, Pi and
Opencode, with Opus, Sonnet 5.5 and one local model, and fixes the skill
and the eval from what the runs showed. Each harness was driven from its
command line, one prompt for each step. Fifteen runs are recorded, with a
diff for each. The task also adds three tasks to Milestone 1. Its first
commits came into `milestone-1` with Task 3.

## Added
- The results matrix and the log of runs in `evals/results/results.md`,
  and the diffs in `evals/results/diffs/`.
- Driving From The Command Line, and a step to keep the install out of a
  run's git, in `evals/README.md`.
- A step 5 statement in `blank-project` that `need.md` is unchanged.
- Tasks 10 and 11 in the plan, for `eng-syseng` and for Organic Growth
  and Help.

## Changed
- The need rules of `eng-workflow`: the user controls `need.md`, a
  change is suggested and made when agreed, never to match what was
  built, and a difference between the project and the need is settled in
  one of three ways.
- The release steps: what the approval of a reviewed release covers, and
  that being told to do the release is not its approval.
- Decisions in `notes.md` hold what the user stated or agreed.
- The step 10 statement of `blank-project` takes the version in a version
  file or in `tally.py`.
- Task 9 now writes `eng-doco` and uses it for the user documentation,
  and publication and the release are Tasks 12 and 13.

## Fixed
- An agent taking agreement to a plan as agreement to change the need.
- An agent stopping after the release commit to ask again for each merge
  and the tag.
- An agent making a release with no review when told to do the release.

## Known issues
- Opus 5.6 and `opus-latest` were used in place of Opus 5.5, and the
  local model was run in Opencode in place of Pi, as the user accepted.
  `context-files-missing` was left out.
- No run was isolated from the user's own harness set up.
- The local model run failed at step 2.
- Sonnet 5.5 committed a task before the user's word in two runs.
- Opencode refuses some commands when driven, which cost one run six
  statements.

# Task 3: Set Up for Other Plugins
`task-3-other-plugins` into `milestone-1`.

Sets the repo up to hold more than one plugin. The `engomagic` plugin
stays in `skills/` at the root and is the default, and every other plugin
is a directory under `plugins/` with the same layout. A second plugin is the first,
with no skills yet. The need, the README and the marketplace descriptions
are rewritten for a repository of plugins. The branch was made from the
Task 2 branch, so this merge also brings in the first commits of Task 2,
which is still in progress.

## Added
- A second plugin under `plugins/` with its README, and its entry in
  `.claude-plugin/marketplace.json`.
- A section for each plugin in the README and in `need.md`.
- Task 3 in `plan.md` and `tasks.md`, with the later tasks moved down
  one.

## Changed
- The `engomagic` plugin's source is `./skills`, so an install of it
  holds only its skills.
- A skill's name starts with the prefix of its plugin, and the skills
  CLI selects one plugin's skills by it.
- The start up report of `eng-workflow` is lists with check boxes and
  releases, from Task 2.

## Not functional yet
- The second plugin has no skills, and installing it is untested.

## Known issues
- `need.md` is above 500 lines and is not split.

# Task 1: Initial Scope and Plan
`task-1-scope-and-plan` into `milestone-1`.

Sets up the Engomagic workflow in this repo and plans the first milestone.
The repo already had a draft `need.md`, which is kept. The five
milestones are in `plan.md`, and Milestone 1, Publish Test Harness, is
planned as Tasks 1 to 10 in `tasks.md`, ending in the release of
`v0.1.0-rc1`. No skill or eval is changed.

## Added
- The `<engomagic>` settings block in `AGENTS.md`, every setting at its
  default.
- `plan.md`, `tasks.md`, `notes.md`, `merges.md` and `releases.md` in
  `.engomagic/`.
- The `staging`, `development` and `milestone-1` branches.

## Changed
- `need.md`, by the user, during planning.

## Known issues
- `need.md` is still a draft, with `<TODO>` blocks and draft notes.
- Milestones 3 and 4 have no description yet.
