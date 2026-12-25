Results
=======

The results of the runs made by hand, see Running A Task By Hand in the
[README](../README.md). A run is one task, in one harness, with one model.

# Matrix
The latest result of each task for each harness and model, as the number
of `expected.md` statements that were true out of the number checked.

| Skill | Task | Model | Claude Code | Pi | Opencode |
| :-- | :-- | :-- | :-- | :-- | :-- |
| [2026-12-25_engo-workflow-blank-project__claude-code_opus-5-6](diffs/2026-12-25_engo-workflow-blank-project__claude-code_opus-5-6.diff) | `7ceebc9` | 61/61 | | Driven from the command line, `claude -p`, one prompt for each step. Not isolated: the user's own harness set up was loaded too. The milestone's merge notes commit and its review were made at the end of the batch, in step 8, a step before they were asked for. The version is in `tally.py`, as `__version__`, with no separate version file. |
| `engo-workflow` | blank-project | opus-5-6 | 61/61 | | |
| `engo-workflow` | context-files-missing | | | | |
| `engo-workflow` | github-publication-files | | | | |

# Runs
Newest at the top. The diff of each run is in `diffs/`, under the run's
name.

| Run | Skills commit | Passed | Failed at | Notes |
| :-- | :-- | :-- | :-- | :-- |
