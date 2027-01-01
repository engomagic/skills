RELEASES
========

# v0.1.0-rc1 Engineering Workflow Minimum
Tagged on `staging` after human review. Not deployed: the repo is not
public yet.

The first release of the collection. It holds the minimum for the
engineering workflow: six skills in one plugin, `engomagic`, that take a
project from a stated need through milestones and tasks to reviewed
merges and releases, with the context kept in the project. Systems
engineering traceability and generated documentation are optional and
switched on by a setting. The skills install as a Claude Code plugin or
with the skills CLI in any other harness, and come with a user manual.

## Added
- `eng`, the entry point, and `eng-workflow`: a project workflow and a
  git workflow, with a local context in an `.engomagic/` directory that
  records the need, plan, tasks, notes, merge notes and release notes.
- `eng-clarify`: an interview that clarifies a need and rewrites it in
  place.
- `eng-syseng`: labelled needs, requirements, design, tests and test
  reports with the links between them, at a low, medium or high rigor.
- `eng-doco`: the documents a project publishes, as structured markdown
  written from a brief and kept current as tasks end.
- `know-curate`: the rules for keeping file based context small enough
  to read.
- The settings of every skill in one block in a project's `AGENTS.md`,
  with none hidden.
- The user manual: an overview, the install for each harness, a quick
  start, a page for each skill, a guide from need to release and the
  settings reference.
- An eval task or more for each skill, and the results of `eng-workflow`
  in Claude Code, Pi and Opencode.
- The MIT licence and a contributing guide.

## Not functional yet
- `eng-forge`, which is to sync the context with GitHub or GitLab. The
  `forge` setting is in the settings block and has no skill to use.
- `eng-extend`, `ops-workflow` and the utility skills.
- The test harness. Runs are made by hand, and are not isolated from the
  user's own harness set up.

## Known issues
- Only `eng-workflow` has been run in a harness. The eval tasks of the
  other five skills have not been run.
- With Sonnet 5.5 the workflow committed a task before the user's word
  in two runs.
- Opencode refuses some commands when it is driven from the command
  line, which stops a step of the workflow.
- A run with a local model, Qwen 3.6 27b with a 32k context, failed.
- The README and the Install page say the repo is not live on GitHub,
  and the install from GitHub does not work until it is.
