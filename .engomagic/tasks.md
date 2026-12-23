TASKS
=====

# Milestone 1

Rules for every task in this milestone:
- The skills of this milestone are `engo-workflow` with its `engo` entry
  point, `engo-extend`, `engo-clarify` and `engo-forge`. What each is to
  provide is under Skills in `need.md`.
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

## Task 4 - Rig Testing While Producing engo-extend
Write the `engo-extend` skill, in a new `extension` category, with
rigs: each harness and model of the milestone's rules makes its own
attempt at the skill on a rig branch, and the user compares them and
picks the one to merge. The skill is what the later skills of this
milestone are produced with, so it holds what a new Engomagic skill needs
to fit the collection. This is the first use of rigs, so it tests the rig
workflow as well.

Done when each rig has made its attempt, the user has picked one and it
is merged, `engo-extend` is installable with its eval task, the
comparison of the rigs is recorded in `evals/results/`, and what the
rigs showed about `engo-workflow` is fixed or carried forward.

## Task 5 - Test Harness Isolation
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

## Task 6 - Test Harness Automation
Run the eval tasks in the isolated set up without a person typing the
prompts. Runs are selected by skill, task, harness and model, never all
by default, and a task that needs hardware can be left out. Each
`expected.md` becomes a check that passes or fails on its own, and the
results are a matrix of model and harness for each skill.

Done when one command runs a chosen eval task for a chosen harness and
model in isolation, with no prompts typed by hand, and writes a pass or
fail for each check into the results matrix, shown working for at least
two harnesses and two models.

## Task 7 - Rig Testing While Producing engo-clarify
Write the `engo-clarify` skill with rigs, using `engo-extend`, as in
Task 4. Its eval task runs in the test harness. The skill is then tried
on this project's own draft `need.md`, at the user's direction.

Done when each rig has made its attempt, the user has picked one and it
is merged, `engo-clarify` is installable, its eval task runs in the test
harness with the results in the matrix, and the comparison of the rigs is
recorded in `evals/results/`.

## Task 8 - Rig Testing While Producing engo-forge
Write the `engo-forge` skill with rigs, using `engo-extend`, as in
Task 4: the adaptor between the `.engomagic/` context and a forge, with
one reference for each of GitHub and GitLab. `engo-workflow` hands over to it when
`forge` is `on`. Eval tasks that write to a real forge can be left out
of a run.

Done when each rig has made its attempt, the user has picked one and it
is merged, `engo-forge` is installable with its references for GitHub and
GitLab, its eval task runs in the test harness with the results
in the matrix, the README no longer says the skill is not written, and
the comparison of the rigs is recorded in `evals/results/`.

## Task 9 - User Documentation
Write the user documentation for the skills of this milestone: what each
skill is for, how to start with `/engo`, the settings, and how the
workflow, the clarifier, the extender and the forge adaptor are used
together, with the test harness and how to run it. The README links to it
in place of "Documentation - TBA".

Done when the documentation covers each skill of the milestone and the
test harness, the README links to it, and the user has reviewed it.

## Task 10 - Publication Preparations
Get the repo ready to publish: the licence, the CONTRIBUTORS file and the
other files a published repo needs, and the README brought up to date for
a published repo with its skills and their test results. The remote is a
private GitHub repo, which the user may set up before this task. It is
set up and pushed to only at their direction.

Done when the licence and CONTRIBUTORS files are in place, the README
reads correctly for the published repo, and the user confirms the private
repo holds the pushed branches.

## Task 11 - Release v0.1.0-rc1
The release of Milestone 1, the MVP: the release notes in `releases.md`,
the version set, `development` merged into `staging` and tagged, each
step at the user's direction.

Done when `v0.1.0-rc1` is tagged on `staging` with its entry in
`releases.md`, and the user has said whether it goes on to `master`.
