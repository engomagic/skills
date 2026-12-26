TASKS
=====

# Milestone 1

Rules for every task in this milestone:
- The skills of this milestone are `engo-workflow` with its `engo` entry
  point, `engo-clarify`, `engo-curate`, `engo-syseng`, `engo-doco`,
  `engo-forge` and `engo-extend`. What each is to provide is under
  Skills in `need.md`.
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
Run the `engo-workflow` evals by hand on blank projects, beside this
repo, in each harness and model of the milestone's rules: the
`blank-project` task, and `context-files-missing` where it applies.
Check each step against its `expected.md`, keep the diff of each run in
`evals/results/diffs/` and fill in the matrix in
`evals/results/results.md`. Fix the skill and the eval prompts where a
run shows a fault.

Done when every harness and model of the milestone's rules has a recorded
run of `blank-project` in `evals/results/results.md`, and each fault
found is fixed or listed under Carried Forward in `notes.md`.

## Task 3 - Set Up for Other Plugins
Decide with the user how the repo is structured to hold more than one
plugin, and set it up. The options are a single directory for each
plugin that holds its skills, or the skills kept where they are under
`skills/<category>/` with a `plugins/<name>/` directory for each plugin
and the JSON naming where each plugin's skills are, if the plugin format
allows that. Change the install for whatever the skills CLI, `npx
skills`, needs when the repo has plugins.

Done when the user has chosen the structure, the repo is set up for it,
the `engomagic` plugin and the skills CLI both install from a local copy
of it, and the README gives the structure and the install.

## Task 4 - Systems Engineering and engo clarify and engsys
Distil the reference examples in `.examples/` into working skills. The
examples hold earlier skills for clarifying needs and the other systems
engineering documents, the systems engineering process, and how its files
and directories worked. Much of it is superseded by this collection, so
only what still holds is taken. The user places the examples before the
task starts.

Three skills come out of it, and a change to `engo-workflow`:

- `engo-clarify`, in the `workflow` category: the interview that
  clarifies `need.md`, for the workflow. What it is to provide is under
  Workflow Skills in `need.md`.
- `engo-syseng`, in place of its placeholder: the templates for the
  needs, requirements, design and test specifications and for the
  traceability between them, kept in `.engomagic/syseng/`, and the
  process to follow: deriving labelled needs from `need.md`, working at
  the rigor level set for the project, and what it does at each hand
  over point. It is not linked to the tasks or milestones of
  `engo-workflow`: it keeps its own records beside them. Items can be
  renumbered while drafting, and a setting locks the ones that are agreed.
  It holds its own clarifiers as reference files, for the needs, the
  requirements, the design and the tests. What it is to provide is under Engineering Skills in `need.md`.
- `engo-curate`, in a new `knowledge` category: how a file grows into
  a directory with an index and when, how to index and read selectively,
  and how a lean file is kept current. What it is to provide is under
  Knowledge Skills in `need.md`.
- `engo-workflow` is changed to use `engo-curate`. Reading And
  Expanding in its `curate-context.md` moves out to `engo-curate`,
  so `engo-syseng` and `engo-doco` can use the same mechanism. The
  workflow keeps what is its own: its files, what each holds and when it
  is updated.
- `engo-workflow` does not depend on `engo-curate` being installed.
  It holds a copy of what `engo-curate` says as a reference file,
  `references/curate-ref.md`. The file is not in the Reference Files
  list of its `SKILL.md` or named anywhere else: only
  `curate-context.md` names it, and uses it when `engo-curate` is not
  installed. The dependency is not declared in
  `.claude-plugin/marketplace.json`.

Then use them on this project. The user turns `syseng` on in this repo.
`engo-clarify` is run on this project's `need.md` with the user, and
`engo-curate` is used to tidy the need and the other context files.
`need.md` is changed only as the user agrees.

Growing the systems engineering context into a database is not part of
this task. The eval tasks of these skills are run by hand, since the test
harness comes later.

Done when `engo-clarify`, `engo-curate` and `engo-syseng` are
installable, each with its eval task, `engo-workflow` uses
`engo-curate`, and falls back to its `curate-ref.md` copy when that
skill is not installed,
`syseng` is on and in use for this project, with a need traced to a
test at the `low` rigor level the user chose, `engo-clarify` has been run on this
project's `need.md` with the user, the need and the context files are
tidied with `engo-curate`, and the README gives the state of each skill.

## Task 5 - User Documentation and engo-doco
Write the `engo-doco` skill in place of its placeholder, distilled from
the documentation skills in the reference examples in `.examples/`, as
in Task 4. What is there works and needs changes to fit this collection.
It defines how a project's documents are kept in `.engomagic/doco/`,
one directory for each document with its structure, intent and tone, with
a reference for each kind of document, and how they are brought up to
date at the hand over points of `engo-workflow`. It uses `engo-curate`
to manage its files. What it is to provide is under Documentation Skills
in `need.md`. Converting the markdown to HTML, PDF or another format is
not part of this task.

Then use it. With `doco` turned on in this repo by the user, write the
user documentation for the skills of this milestone to date with the
skill: what each skill is for, how to start with `/engo`, the settings,
and how the workflow, the clarifier, the curator and systems engineering
are used together. The README links to it in place of
"Documentation - TBA". The tasks after this one keep it up to date in
their documentation commit, and add their own skills to it.

Done when `engo-doco` is no longer a placeholder and is installable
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

When the rest is done, plan a release before the milestone is complete
with the user: `0.0.1`, the engineering workflow minimum, of what is
merged to that point. It is a release task added to the plan with the
user's word, after a merge of the milestone into `development`.

Done when the licence and CONTRIBUTORS files are in place, the README
reads correctly for the published repo, the versioning decisions are made
and in place, the user confirms the private repo holds the pushed
branches, and the `0.0.1` release is planned with the user as a task
in the plan.

## Task 7 - Test Harness Isolation
Make a run of an eval task isolated: it starts from a clean project and a
clean harness set up, holding only the skills under test and the
supporting skills, and nothing of the user's own harness configuration,
memory or other skills, and one run cannot see another. Covers each
harness of the milestone's rules, with models reached through OpenRouter
or localhost. Harbor is the preferred example, see Testing in `need.md`,
and a better equivalent may be used.

Done when a documented set up starts each harness of the milestone's
rules in isolation on a prepared project, with only the chosen skills
installed, and a run by hand in it is shown to leave the user's own set
up untouched.

## Task 8 - Test Harness Automation
Run the eval tasks in the isolated set up without a person typing the
prompts. Runs are selected by skill, task, harness and model, never all
by default, and a task that needs hardware can be left out. Each
`expected.md` becomes a check that passes or fails on its own, and the
results are a matrix of model and harness for each skill.

Done when one command runs a chosen eval task for a chosen harness and
model in isolation, with no prompts typed by hand, and writes a pass or
fail for each check into the results matrix, shown working for at least
two harnesses and two models, and the eval tasks of the skills written in
Tasks 4 and 5 have results in the matrix.

## Task 9 - Rig Testing While Producing engo-forge
Write the `engo-forge` skill with rigs: each harness and model of the
milestone's rules makes its own attempt at the skill on a rig branch, and
the user compares them and picks the one to merge. The skill is the
adaptor between the `.engomagic/` context and a forge, with one
reference for each of GitHub and GitLab. `engo-workflow` hands over to
it when `forge` is `on`. Eval tasks that write to a real forge can be
left out of a run. This is the first use of rigs, so it tests the rig
workflow as well.

Done when each rig has made its attempt, the user has picked one and it
is merged, `engo-forge` is installable with its references for GitHub and
GitLab, its eval task runs in the test harness with the results
in the matrix, the README no longer says the skill is not written, the
comparison of the rigs is recorded in `evals/results/`, and what the
rigs showed about `engo-workflow` is fixed or carried forward.

## Task 10 - Rig Testing While Producing engo-extend
Write the `engo-extend` skill, in a new `extension` category, with
rigs, as in Task 9. It holds what a new Engomagic skill needs to fit the
collection, drawn from how the skills of this milestone were produced, so
the skills of later milestones are produced with it.

Done when each rig has made its attempt, the user has picked one and it
is merged, `engo-extend` is installable, its eval task runs in the test
harness with the results in the matrix, and the comparison of the rigs is
recorded in `evals/results/`.

## Task 11 - Organic Growth and Help
Add two things to the workflow, so a project can start light and grow.

Suggestions. At set triggers the workflow suggests the next step up, and
does nothing until the user accepts. The triggers include: a design or
redesign discussion has reached results that are not yet recorded, the
need or another context file has grown too long, and the project has
reached the point where systems engineering or documentation would help.
A suggestion is made at a natural point, such as start up, the end of a
task or the planning of a milestone, and not in the middle of the work.
It never changes a setting or the need on its own, and one the user has
declined is not made again.

Help. Asking the workflow for help, as `/engo help` or in words, answers
questions about the Engomagic skills by reading their user
documentation, written in Task 5, and says so when the documentation
does not cover the question. How an installed skill reaches the
documentation is decided in this task.

Done when the triggers and what each suggests are in the skill, an eval
task shows a suggestion made at a trigger, not acted on without the
user's word and not repeated once declined, another shows help answering
a question from the documentation, both run in the test harness with the
results in the matrix, and the user documentation covers both.

## Task 12 - Release v0.1.0-rc1
The release of Milestone 1, the MVP: the release notes in `releases.md`,
the version set, `development` merged into `staging` and tagged, each
step at the user's direction.

Done when `v0.1.0-rc1` is tagged on `staging` with its entry in
`releases.md`, and the user has said whether it goes on to `master`.
