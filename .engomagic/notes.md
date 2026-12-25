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

# Carried Forward
## Task 2 - Initial Manual Tests on Blank Projects
- Started on 2026-12-21 and paused, to be picked up in another session.
  Its branch is `task-2-manual-tests-blank-projects`.
- On 2026-12-25 the user chose Opus 5.6 in place of Opus 5.5, as the
  latest, and for the runs to be driven from the command line. The rule
  in `tasks.md` still says Opus 5.5.
- The three run directories are beside the repo, named for their runs,
  `engo-workflow-blank-project__claude-code_opus-5-6` and
  `__pi_opus-latest` and `__opencode_opus-latest`. Each had the four
  `engo` skills installed with
  `npx skills add <repo> --skill 'engo*' -a <harness> --copy`, and
  `.claude/` or `.agents/` and `skills-lock.json` put in
  `.git/info/exclude` so the install is not in the run's diff.
- All three runs of `blank-project` are made and recorded, each 61 of
  61, from skills commit `7ceebc9`. Pi and Opencode have no Opus 5.6 on
  OpenRouter, so the user chose `openrouter/~anthropic/claude-opus-latest`
  for them. Which model that resolves to was not checked.
- How each was driven, one prompt for each step, step 13 in a new
  session: `claude -p --model claude-opus-5-6` then `--resume <id>`,
  `pi -p -a --model <model>` then `-c`, and `opencode run -m <model>`
  then `-c`.
- Fixed from the runs, in skills commit `5773aaf`: the skill says an
  answer covers only what it answers, that the need changes only on an
  answer to that question, and that a decision is the user's. Step 5
  checks `need.md` is unchanged, step 10 takes the version in a version
  file or in `tally.py`, and `evals/README.md` has the exclude step and
  Driving From The Command Line. The statements now number 62.
- The Opencode run was made again after the fix and passed 62 of 62. Its
  first run's directory is kept beside the repo with `_run-1` on its name.
  With the fix the agent keeps its own suggestions as open questions and
  asks them again at each step, and builds on them unanswered.
- The Claude Code and Pi runs were not made again. They were checked
  against 61 statements, and both left `need.md` unchanged.
- The local model run was made in Opencode, at the user's direction, as
  Opencode is set up for the Ollama server on the local network and Pi
  is not. With `qwen3.6:27b-32k` it failed at step 2 and gave no replies
  from step 4, see the log of runs. Not established: whether the 32768
  token context is what stopped it, and why Opencode refused the copy
  command in step 2. The rule in `tasks.md` still names Pi.
- A set was run with Sonnet 5.5 in the three harnesses, from `5773aaf`:
  Claude Code 61 of 62, Pi 57 and Opencode 56. In Pi and Opencode "go
  ahead" on the reviewed release was taken as approval of the commit
  only, and the release was not completed.
- On 2026-12-25 the user set the need rules and asked for the release
  approval to be defined, in skills commit `95386ab`: the user controls
  `need.md`, the agent may suggest a change and make it when the user
  agrees, never to match what was built, and a difference between the
  project and the need is settled by changing the need, changing the
  project, or noting a known exception. The approval of a reviewed
  release covers its commits, its merges into `development` and
  `staging` and its release candidate tag, and never production.
- Opus and Sonnet were run again in the three harnesses from `95386ab`.
  Every run completed the release in step 11 and left `need.md`
  unchanged. Opus: Pi 62 of 62, Opencode 62, and Claude Code 59, where
  "Do the release." was taken as the approval and the release was made
  with no review. That was fixed in `5e31696`, and the Claude Code run
  made again passed 62. Sonnet: Claude Code 62, Pi 61, Opencode 56.
- Every run's directory is kept beside the repo, a second or third run
  of the same harness and model with `_run-<n>` on its name, and every
  diff is kept in `evals/results/diffs/`.
- Not fixed, to decide with the user:
  - Sonnet commits a task before the user's word, in step 6: in Claude
    Code in the first set and in Pi in the second.
  - Opencode, driven with `opencode run`, refuses a command it reads as
    outside the project, such as one with `cd ..`, and the turn ends.
    It cost the Sonnet run steps 2 and 13, and may be what refused the
    copy command in the Qwen run. `--auto` would allow it and was not
    used.
- Still to decide with the user: in the Claude Code, Pi and first
  Opencode runs the milestone's merge notes commit and review were made
  at the end of the batch, before the user asked for the merge. In the
  second Opencode run they were made when the merge was asked for.
- The runs are not isolated. The user's own harness set up reached them,
  which is Task 5.
- `context-files-missing` has not been run.
- The Task 3 branch was made from this branch, so `milestone-1` holds
  this task's first commits. After Task 3 was merged this branch was
  fast forwarded to the tip of `milestone-1`, and the task goes on from
  there.

## Task 9 - User Documentation
- It is planned as written directly, not through `engo-doco`, which is a
  placeholder. The user has not confirmed this.

## Not Yet Planned
- `# Obo Description` in `need.md` has a `<TODO>` for the Obo categories
  and skills, which wait on the user. No task makes an `obo` skill yet.
- The install script, for everything or for one plugin, is deferred until
  it is needed.
- `need.md` is above 500 lines. It is not split, since it is only changed
  at the user's direction.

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
- Which local model, context size and harness is the local run to use, after `qwen3.6:27b-32k` in Opencode failed?
