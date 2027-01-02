TASKS
=====

# Milestone 1

Rules for every task in this milestone:
- The skills of this milestone are `eng-workflow` with its `eng` entry
  point, `eng-clarify`, `know-curate`, `eng-syseng` and `eng-doco`.
  What each is to provide is under Skills in `need.md`.
- The reference examples are in `.examples/`, which is not committed. A
  skill takes from them only what still holds, rewritten for this
  collection. Nothing committed copies them or says where they came from.
- A new skill is added to `.claude-plugin/marketplace.json`, to the table
  in its category's README and to the Skills table in the README, and has
  at least one eval task under `evals/<skill>/`.
- A run is named `<skill>-<task>__<harness>_<model>`, and its results go
  in `evals/results/`, see `evals/README.md`.
- A fault a test or a rig finds in a skill is fixed in the task that found
  it, and the run that found it is made again.
- Tests cost tokens. The runs and rigs in this milestone are limited to
  Claude Code, Pi and Opencode with Opus 5.5, and Pi with a local Qwen
  model on localhost, on a 3090 with 24GB. Which Qwen model is TBA.

## Task 1 - Initial Scope and Plan
Set up the workflow in this project: the branches, the settings block in
`AGENTS.md`, and the context files in `.engomagic/`. Record the need in
`need.md` as the user states it. Write the user's milestones into
`plan.md` and plan the first milestone.

Done when the context files are in place, the milestones are in `plan.md`,
and the user has agreed to the plan for the first milestone.

## Task 2 - Initial Manual Tests on Blank Projects
Run the `eng-workflow` evals by hand on blank projects, beside this
repo, in each harness and model of the milestone's rules: the
`blank-project` task, and `context-files-missing` where it applies.
Check each step against its `expected.md`, keep the diff of each run in
`evals/results/diffs/` and fill in the matrix in
`evals/results/results.md`. Fix the skill and the eval prompts where a
run shows a fault.

Done when every harness and model of the milestone's rules has a recorded
run of `blank-project` in `evals/results/results.md`, and each fault
found is fixed or listed under Carried Forward in `notes.md`.

## Task 3 - Rename and Flatten
The repo structure and the naming of the skills are changed. It is a
large change affecting many files, and is to be done once and captured.

- The repo goes back to a single plugin, `engomagic`. The second plugin
  and the `plugins/` directory go, and what it was to hold becomes the
  operations skills of the one collection.
- The skill prefix used until now is removed everywhere, with the entry
  point skill of that name and every reference to the custom harness of
  that name. The name of the second plugin is removed with it. The
  Engomagic name, the `.engomagic/` directory and the `<engomagic>`
  settings stay.
- The skills are renamed by what they serve. `eng` is the entry point,
  with `eng-workflow`, `eng-clarify`, `eng-syseng` and `eng-doco`,
  and `eng-forge` and `eng-extend` when they are written. The
  knowledge skills are `know-*`, so `know-curate`, and the utilities
  are `util-*`. The operations workflow is `ops-workflow`, in the
  `workflow` category beside `eng-workflow`: the workflow skills are for
  different types of workflow.
- The description of the repo becomes: a collection of skills for robust
  engineering, operations management and other utilities. It is a single
  collection of skills, offered either as a plugin for Claude or with an
  npx install for everything else, divided into categories, with a test
  harness and tested across models and harnesses. The README stays a
  light front page in the need, with this as its description.
- The need is restructured: `need.md` at the top, with an index that
  goes straight to one file for each category. The labelled needs of
  systems engineering and the README are changed to match.
- The custom harness project is Embar. It is named only to say that this
  repository is used by it, with a link to `engomagic/embar`.

Done when no committed file holds the old prefix or the name of the
second plugin, `.claude-plugin/marketplace.json` holds the one plugin,
every skill is renamed with its directory, its `name` and every
reference to it, the plugin validates and the skills CLI lists the
skills from a local copy, `need.md` indexes one file for each category,
the labelled needs and their test are up to date with a passing report,
and the README gives the new description, the structure and the install.

## Task 4 - Systems Engineering and eng clarify and engsys
Distil the reference examples in `.examples/` into working skills. The
examples hold earlier skills for clarifying needs and the other systems
engineering documents, the systems engineering process, and how its files
and directories worked. Much of it is superseded by this collection, so
only what still holds is taken. The user places the examples before the
task starts.

Three skills come out of it, and a change to `eng-workflow`:

- `eng-clarify`, in the `workflow` category: the interview that
  clarifies `need.md`, for the workflow. What it is to provide is under
  Workflow Skills in `need.md`.
- `eng-syseng`, in place of its placeholder: the templates for the
  needs, requirements, design and test specifications and for the
  traceability between them, kept in `.engomagic/syseng/`, and the
  process to follow: deriving labelled needs from `need.md`, working at
  the rigor level set for the project, and what it does at each hand
  over point. It is not linked to the tasks or milestones of
  `eng-workflow`: it keeps its own records beside them. Items can be
  renumbered while drafting, and a setting locks the ones that are agreed.
  It holds its own clarifiers as reference files, for the needs, the
  requirements, the design and the tests. What it is to provide is under Engineering Skills in `need.md`.
- `know-curate`, in a new `knowledge` category: how a file grows into
  a directory with an index and when, how to index and read selectively,
  and how a lean file is kept current. What it is to provide is under
  Knowledge Skills in `need.md`.
- `eng-workflow` is changed to use `know-curate`. Reading And
  Expanding in its `curate-context.md` moves out to `know-curate`,
  so `eng-syseng` and `eng-doco` can use the same mechanism. The
  workflow keeps what is its own: its files, what each holds and when it
  is updated.
- `eng-workflow` does not depend on `know-curate` being installed.
  It holds a copy of what `know-curate` says as a reference file,
  `references/curate-ref.md`. The file is not in the Reference Files
  list of its `SKILL.md` or named anywhere else: only
  `curate-context.md` names it, and uses it when `know-curate` is not
  installed. The dependency is not declared in
  `.claude-plugin/marketplace.json`.

Then use them on this project. The user turns `syseng` on in this repo.
`eng-clarify` is run on this project's `need.md` with the user, and
`know-curate` is used to tidy the need and the other context files.
`need.md` is changed only as the user agrees.

Growing the systems engineering context into a database is not part of
this task. The eval tasks of these skills are run by hand, since the test
harness comes later.

Done when `eng-clarify`, `know-curate` and `eng-syseng` are
installable, each with its eval task, `eng-workflow` uses
`know-curate`, and falls back to its `curate-ref.md` copy when that
skill is not installed,
`syseng` is on and in use for this project, with a need traced to a
test at the `low` rigor level the user chose, `eng-clarify` has been run on this
project's `need.md` with the user, the need and the context files are
tidied with `know-curate`, and the README gives the state of each skill.

## Task 5 - User Documentation and eng-doco
Write the `eng-doco` skill in place of its placeholder, distilled from
the documentation skills in the reference examples in `.examples/`, as
in Task 4. What is there works and needs changes to fit this collection.
It defines how a project's documents are kept in `.engomagic/doco/`,
one directory for each document with its structure, intent and tone, with
a reference for each kind of document, and how they are brought up to
date at the hand over points of `eng-workflow`. It uses `know-curate`
to manage its files. What it is to provide is under Documentation Skills
in `need.md`. Converting the markdown to HTML, PDF or another format is
not part of this task.

Then use it. With `doco` turned on in this repo by the user, write the
user documentation for the skills of this milestone to date with the
skill: what each skill is for, how to start with `/eng`, the settings,
and how the workflow, the clarifier, the curator and systems engineering
are used together. The README links to it in place of
"Documentation - TBA". The tasks after this one keep it up to date in
their documentation commit, and add their own skills to it.

Done when `eng-doco` is no longer a placeholder and is installable
with its eval task, `doco` is on in this repo, the user documentation
is in `.engomagic/doco/` and was written with the skill, it covers each
skill of the milestone to date, the README links to it and gives the
skill's state, and the user has reviewed it.

## Task 6 - Publication Preparations
Get the repo ready to publish: the licence, the CONTRIBUTORS file and the
other files a published repo needs, and the README brought up to date for
a published repo with its skills, their state and the test results there
are. The remote is a private GitHub repo. It is pushed to only at the
user's direction.

Decide with the user how the collection is versioned:

- Where the project's version is kept, since it is not kept in
  `.claude-plugin/marketplace.json`, and whether a release sets it as
  the workflow's version file, or the `versions` setting in
  `AGENTS.md` is made `custom` to say how. The setting is the user's
  to change.
- What the `skills-lock.json` of the skills CLI records, and whether
  this repo is to hold one or say anything about it in the install.

The release of what is merged to that point, the engineering workflow
minimum, is planned with the user. It is Task 7, Release v0.1.0-rc1.

Done when the licence and CONTRIBUTORS files are in place, the README
reads correctly for the published repo, the versioning decisions are made
and in place, the user confirms the private repo holds the pushed
branches, and the release is planned with the user as a task in the
plan.

## Task 7 - Release v0.1.0-rc1
The release of Milestone 1, the engineering workflow minimum: the release
notes in `releases.md`, the version set, `development` merged into
`staging` and tagged, each step at the user's direction.

Done when `v0.1.0-rc1` is tagged on `staging` with its entry in
`releases.md`, and the user has said whether it goes on to `master`.

# Milestone 2

Rules for every task in this milestone:
- The skills of this milestone are `eng-forge` and `eng-extend`. What
  each is to provide is under Skills in `need.md`.
- The reference examples are in `.examples/`, which is not committed. A
  skill takes from them only what still holds, rewritten for this
  collection. Nothing committed copies them or says where they came from.
- A new skill is added to `.claude-plugin/marketplace.json`, to the table
  in its category's README and to the Skills table in the README, and has
  at least one eval task under `evals/<skill>/`, a page in the user
  manual, and its settings in the default settings block.
- A run is named `<skill>-<task>__<harness>_<model>`, and its results go
  in `evals/results/`, see `evals/README.md`.
- A fault a test finds in a skill is fixed in the task that found it, and
  the run that found it is made again.
- Tests cost tokens. The runs in this milestone are limited to Claude
  Code, Pi and Opencode with Opus 5.5, and Pi with a local Qwen model on
  localhost, on a 3090 with 24GB. Which Qwen model is TBA.

## Task 8 - Milestone 2 Plan and Scope
Plan Milestone 2 with the user: its tasks, their order and what each is
to do, and what is dropped from the earlier plan. Rig testing is dropped
from the tasks that write `eng-forge` and `eng-extend`, Organic Growth
and Help is dropped from the milestone, the test automation comes before
the isolation, and the milestone ends with a release to `staging` and a
release to `master`, each a task.

Done when `plan.md` lists the tasks of Milestone 2, `tasks.md` describes
each with its `Done when` line, the notes carried forward are under the
tasks that will do them, and the user has agreed the plan.

## Task 9 - eng-workflow Fixes and Test Case Updates
Fix what the first release showed in `eng-workflow`, and update its eval
tasks so each fix is checked.

- A release to production has its own release notes. The `vX.Y.Z` entry
  in `releases.md` is written on a release task branch before the merge
  into `master`, so it is in the commit that is tagged, and the notes
  record the production tag under its milestone. The Release steps say
  how, and `blank-project` gets a step that releases to production, with
  statements that check it.
- The workflow expects a version file and does not say what it is or
  what to do in a project without one.
- Sonnet 5.5 committed a task before the user's word in two runs. Working
  A Task is tightened, and the run is made again.
- Whether a milestone's merge notes commit is made at the end of a batch
  or only when the merge into `development` is asked for is decided with
  the user and stated in the skill.
- Other faults the user names while the task is open.

Done when each fix is in the skill, an eval task has statements that
check it, `blank-project` is run again in Claude Code with the result in
`evals/results/`, and the user manual agrees with the skill.

## Task 10 - Release v0.1.1-rc1 and v0.1.1
An interim patch release of what Task 9 merged, before the new features
of the milestone: to `staging` as `v0.1.1-rc1`, then to `master` as
`v0.1.1`, so that the install from GitHub can be tried live. The user
made it one task for both releases. The release to production still has
its own entry in `releases.md`, its own review and its own approval, as
the Release steps say, and the task stays `[/]` between the two.

Done when `v0.1.1` is tagged on `master` with its entry in `releases.md`
in the commit that is tagged, and `npx skills add engomagic/skills
--list` lists the skills from GitHub in the order of the Skills table in
the README.

## Task 11 - Test Harness Automation
Run the eval tasks without a person typing the prompts. Runs are selected
by skill, task, harness and model, never all by default, and a task that
needs hardware can be left out. Each `expected.md` becomes a check that
passes or fails on its own, and the results are a matrix of model and
harness for each skill. Harbor is the preferred example, see Testing in
`need.md`, and a better equivalent may be used.

Done when one command runs a chosen eval task for a chosen harness and
model, with no prompts typed by hand, and writes a pass or fail for each
check into the results matrix, shown working for at least two harnesses
and two models, and the eval tasks of the skills of Milestone 1 have
results in the matrix.

## Task 12 - Test Harness Isolation
Make a run of an eval task isolated: it starts from a clean project and a
clean harness set up, holding only the skills under test and the
supporting skills, and nothing of the user's own harness configuration,
memory or other skills, and one run cannot see another. Covers each
harness of the milestone's rules, with models reached through OpenRouter
or localhost. The automated runs of Task 11 are made in it.

Done when a documented set up starts each harness of the milestone's
rules in isolation on a prepared project, with only the chosen skills
installed, the command of Task 11 runs an eval task in it, and a run is
shown to leave the user's own set up untouched.

## Task 13 - Implement eng-forge
Write the `eng-forge` skill. It is the adaptor between the `.engomagic/`
context and a forge, with one reference for each of GitHub and GitLab.
`eng-workflow` hands over to it when `forge` is `on`. Eval tasks that
write to a real forge can be left out of a run.

Done when `eng-forge` is installable with its references for GitHub and
GitLab, its eval task runs in the test harness with the results in the
matrix, the README no longer says the skill is not written, and it has
its page in the user manual.

## Task 14 - Implement eng-extend
Write the `eng-extend` skill, in a new `extension` category. It holds
what a new Engomagic skill needs to fit the collection, drawn from how
the skills so far were produced, so the skills of later milestones are
produced with it.

Done when `eng-extend` is installable, its eval task runs in the test
harness with the results in the matrix, and it has its page in the user
manual.

## Task 15 - Release v0.2.0-rc1
The release of Milestone 2 to `staging`: the release notes in
`releases.md`, the version set, `development` merged into `staging` and
tagged, each step at the user's direction.

Done when `v0.2.0-rc1` is tagged on `staging` with its entry in
`releases.md`, and the user has accepted it or asked for another release
candidate.

## Task 16 - Release v0.2.0
The release of Milestone 2 to `master`, once `v0.2.0-rc1` is accepted:
the `v0.2.0` entry in `releases.md`, `staging` merged into `master` and
tagged, each step at the user's direction and as the Release steps say
after Task 9.

Done when `v0.2.0` is tagged on `master`, its entry in `releases.md` is
in the commit that is tagged, and the notes record the release under
Milestone 2.
