MERGES
======

# Task 2: Initial Manual Tests on Blank Projects
`task-2-manual-tests-blank-projects` into `milestone-1`.

Runs the `blank-project` eval of `engo-workflow` in Claude Code, Pi and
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
- Tasks 10 and 11 in the plan, for `engo-syseng` and for Organic Growth
  and Help.

## Changed
- The need rules of `engo-workflow`: the user controls `need.md`, a
  change is suggested and made when agreed, never to match what was
  built, and a difference between the project and the need is settled in
  one of three ways.
- The release steps: what the approval of a reviewed release covers, and
  that being told to do the release is not its approval.
- Decisions in `notes.md` hold what the user stated or agreed.
- The step 10 statement of `blank-project` takes the version in a version
  file or in `tally.py`.
- Task 9 now writes `engo-doco` and uses it for the user documentation,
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
is a directory under `plugins/` with the same layout. `obo` is the first,
with no skills yet. The need, the README and the marketplace descriptions
are rewritten for a repository of plugins. The branch was made from the
Task 2 branch, so this merge also brings in the first commits of Task 2,
which is still in progress.

## Added
- `plugins/obo/` with its README, and the `obo` plugin in
  `.claude-plugin/marketplace.json`.
- Engomagic and Obo sections in the README and in `need.md`.
- Task 3 in `plan.md` and `tasks.md`, with the later tasks moved down
  one.

## Changed
- The `engomagic` plugin's source is `./skills`, so an install of it
  holds only its skills.
- A skill's name starts with the prefix of its plugin, `engo` or `obo`,
  and the skills CLI selects one plugin's skills by it.
- The start up report of `engo-workflow` is lists with check boxes and
  releases, from Task 2.

## Not functional yet
- The `obo` plugin has no skills, and installing it is untested.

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
