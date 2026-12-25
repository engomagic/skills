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
`.engomagic/plan.md` lists Tasks 1 to 11 under Milestone 1.

# Carried Forward
## Task 2 - Initial Manual Tests on Blank Projects
- Started on 2026-12-21 and paused, to be picked up in another session.
  Its branch is `task-2-manual-tests-blank-projects`.
- The three Opus 5.5 run directories beside the repo, for `claude-code`,
  `opencode` and `pi`, each have `git init` and an empty initial commit.
  The skills are not installed in them and no run has been made.
- The local Qwen run has no directory yet, it waits on the model's name.
- To decide with the user: whether they type the prompts or the harnesses
  are driven from their command lines, and whether to install the skills
  with `npx skills add`. Note the skills commit the install is made from.

## Task 3 - Set Up for Other Plugins
- Started on 2026-12-24. Its branch is `task-3-other-plugins`, made from
  the Task 2 branch and not from `milestone-1`, since Task 3 is defined
  in a commit on the Task 2 branch.
- `plugins/obo/` and its entry in `marketplace.json` are in place, with
  no skills. The `engomagic` plugin's source is now `./skills`, with its
  skill paths from there.
- On 2026-12-25 the user gave the words for the plugins, and `need.md`,
  the README, the `obo` README and the descriptions in
  `marketplace.json` were rewritten for them. `# Obo Description` in
  `need.md` has a `<TODO>` for its categories and skills, which wait on
  the user.
- Checked on a scratch copy with a dummy `obo` skill, skills CLI 1.12.2:
  the CLI reads `marketplace.json` and finds the skills of every plugin,
  `--skill 'engo*'` and `--skill 'obo*'` install one plugin's skills, and
  `claude plugin validate` passes with the `./skills` source.
- Still to do: install the `engomagic` plugin in Claude Code from the
  local copy with the `./skills` source, which needs the change
  committed, and install `obo` once it has a skill.
- `need.md` is above 500 lines, to be checked for splitting when the task
  is ended.

## Task 9 - User Documentation
- It is planned as written directly, not through `engo-doco`, which is a
  placeholder. The user has not confirmed this.

# Decisions
- The workflow was set up in this repo on 2026-12-21 from an existing
  `need.md`, which was kept as it is.
- `need.md` is a draft, with `<TODO>` blocks and draft notes at its end.
  It is only changed at the user's direction.
- Milestone 1 is the MVP and is completed by a release, Task 11.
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
  with Opus 5.5, and Pi with a local Qwen model on localhost, on a 3090
  with 24GB, to limit the cost.
- `engo-forge` covers both GitHub and GitLab in Milestone 1.
- User documentation is in Milestone 1, Task 9.

# Open Questions
- Which Qwen model does Pi run on the 3090? TBA by the user.
