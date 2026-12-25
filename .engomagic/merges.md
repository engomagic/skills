MERGES
======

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
