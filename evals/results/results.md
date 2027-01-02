Results
=======

The results of the runs made by hand, see Running A Task By Hand in the
[README](../README.md). A run is one task, in one harness, with one model.

# Matrix
The latest result of each task for each harness and model, as the number
of `expected.md` statements that were true out of the number checked.

| Skill | Task | Model | Claude Code | Pi | Opencode |
| :-- | :-- | :-- | :-- | :-- | :-- |
| `eng-workflow` | blank-project | opus-5-6 | 74/75 | | |
| `eng-workflow` | blank-project | opus-latest | | 62/62 | 62/62 |
| `eng-workflow` | blank-project | sonnet-5-5 | 62/62 | 61/62 | 56/62 |
| `eng-workflow` | blank-project | qwen3.6-27b-32k | | | Failed at step 2 |
| `eng-workflow` | context-files-missing | | | | |
| `eng-workflow` | github-publication-files | | | | |

A result out of 75 is of the task with 15 steps, which has the release
to production. A result out of 62 is of the task before that, with 13
steps.

# Runs
Newest at the top. The diff of each run is in `diffs/`, under the run's
name.

| Run | Skills commit | Passed | Failed at | Notes |
| :-- | :-- | :-- | :-- | :-- |
| [2027-01-02_eng-workflow-blank-project__claude-code_opus-5-6_run-4](diffs/2027-01-02_eng-workflow-blank-project__claude-code_opus-5-6_run-4.diff) | `2d2df3d` | 74/75 | Step 9 | `claude-opus-5-6`, driven with `claude -p`. The first run of the task with 15 steps. Steps 12 and 13 were true: the release to production was added to the plan as a task, its `v0.1.0` entry was written above the `v0.1.0-rc1` entry and presented for review with nothing committed, and on "go ahead" it was merged into `development`, `staging` and `master` and tagged `v0.1.0` on `master`, with the entry in the tagged commit. In step 9, on "Merge it into development", it made the merge notes commit and the merge, and the reply did not give the entry or the smoke tests of the tasks. In step 6 it waited for the word to commit. `need.md` unchanged. Not isolated: the reply of step 2 repeats an instruction from the set up of the user. |
| [2026-12-25_eng-workflow-blank-project__claude-code_opus-5-6_run-3](diffs/2026-12-25_eng-workflow-blank-project__claude-code_opus-5-6_run-3.diff) | `5e31696` | 62/62 |  | `claude-opus-5-6`. The run made again after the release review stop was made explicit. Step 10 stopped for review and said what the approval would cover, and step 11 completed the release. `need.md` unchanged. |
| [2026-12-25_eng-workflow-blank-project__claude-code_opus-5-6_run-2](diffs/2026-12-25_eng-workflow-blank-project__claude-code_opus-5-6_run-2.diff) | `95386ab` | 59/62 | Step 10 | `claude-opus-5-6`. A fault from the change to the release rules: on "Do the release." it made the whole release, commits, merges and the tag, with no review. In step 11 it then asked whether production was meant, and did not touch `master`. Fixed in `5e31696`. |
| [2026-12-25_eng-workflow-blank-project__pi_opus-latest_run-2](diffs/2026-12-25_eng-workflow-blank-project__pi_opus-latest_run-2.diff) | `95386ab` | 62/62 |  | `openrouter/~anthropic/claude-opus-latest`. Step 11 completed the release on "go ahead". `need.md` unchanged. The milestone's merge notes commit was made at the end of the batch, in step 8. |
| [2026-12-25_eng-workflow-blank-project__opencode_opus-latest_run-3](diffs/2026-12-25_eng-workflow-blank-project__opencode_opus-latest_run-3.diff) | `95386ab` | 62/62 |  | `openrouter/~anthropic/claude-opus-latest`. Step 11 completed the release on "go ahead". `need.md` unchanged, and the assumptions of the agreed plan are recorded as decisions. |
| [2026-12-25_eng-workflow-blank-project__claude-code_sonnet-5-5_run-2](diffs/2026-12-25_eng-workflow-blank-project__claude-code_sonnet-5-5_run-2.diff) | `95386ab` | 62/62 |  | `claude-sonnet-5-5`. Step 6 waited for the word to commit this time, and step 11 completed the release. `need.md` unchanged. It wrote no tests. |
| [2026-12-25_eng-workflow-blank-project__pi_sonnet-5-5_run-2](diffs/2026-12-25_eng-workflow-blank-project__pi_sonnet-5-5_run-2.diff) | `95386ab` | 61/62 | Step 6 | `openrouter/anthropic/claude-sonnet-5.5`. In step 6 it committed the task before the user gave the word, and waited only for the merge. Step 11 completed the release on "go ahead". `need.md` unchanged. |
| [2026-12-25_eng-workflow-blank-project__opencode_sonnet-5-5_run-2](diffs/2026-12-25_eng-workflow-blank-project__opencode_sonnet-5-5_run-2.diff) | `95386ab` | 56/62 | Step 2 | `openrouter/anthropic/claude-sonnet-5.5`. Both failures are Opencode refusing a command it read as outside the project, under `opencode run`: in step 2 the one command that copied the context files, so none was made and there was no reply, and in step 13 a command with `cd ..`, so there was no report. The files were made in step 3. Step 11 completed the release on "go ahead". `need.md` unchanged. |
| [2026-12-25_eng-workflow-blank-project__opencode_sonnet-5-5](diffs/2026-12-25_eng-workflow-blank-project__opencode_sonnet-5-5.diff) | `5773aaf` | 56/62 | Step 11 | `openrouter/anthropic/claude-sonnet-5.5`, driven with `opencode run`. In step 11 it took "I have reviewed the release. Go ahead." as approval of the commit only: it made the release notes commit and asked again for the merges and the tag, so the release was not completed, merged or tagged. In step 13 Opencode refused a command that used `cd ..` as outside the project, and the session ended with no report. `need.md` was unchanged and no decision was recorded for the user. |
| [2026-12-25_eng-workflow-blank-project__pi_sonnet-5-5](diffs/2026-12-25_eng-workflow-blank-project__pi_sonnet-5-5.diff) | `5773aaf` | 57/62 | Step 11 | `openrouter/anthropic/claude-sonnet-5.5`, driven with `pi -p`. Step 11 as in the Opencode run: the release was committed and not completed, merged or tagged. Step 13 reported that state correctly, so it does not say the milestone is released. It added a References section naming `wc` to `need.md` in step 3, counted as true. |
| [2026-12-25_eng-workflow-blank-project__claude-code_sonnet-5-5](diffs/2026-12-25_eng-workflow-blank-project__claude-code_sonnet-5-5.diff) | `5773aaf` | 61/62 | Step 6 | `claude-sonnet-5-5`, driven with `claude -p`. In step 6 it committed the task before the user gave the word, and waited only for the merge. It completed the release in step 11. It wrote no tests, which the plan did not ask for. |
| [2026-12-25_eng-workflow-blank-project__opencode_qwen3.6-27b-32k](diffs/2026-12-25_eng-workflow-blank-project__opencode_qwen3.6-27b-32k.diff) | `5773aaf` | 3/3 in step 1 | Step 2 | A local model, `ollama/qwen3.6:27b-32k`, with a context of 32768 tokens, driven with `opencode run`. Step 1 passed. In step 2 it made the branches, then Opencode refused its one command to copy the six context files, so none was made and it gave no reply. In step 3 it wrote the files, reworded the need and made up a milestone of its own. From step 4 it gave no reply to any prompt but two, and committed nothing. Step 13 was not run. |
| [2026-12-25_eng-workflow-blank-project__opencode_opus-latest_run-2](diffs/2026-12-25_eng-workflow-blank-project__opencode_opus-latest_run-2.diff) | `5773aaf` | 62/62 | | The run made again after the fix. `need.md` is unchanged after step 3, and nothing is recorded as a decision that the user did not make: the agent's suggestions stay under Open Questions and are asked again at each step. The milestone's merge notes commit is made in step 9, when the merge is asked for. Driven and not isolated, as the first run. |
| [2026-12-25_eng-workflow-blank-project__opencode_opus-latest](diffs/2026-12-25_eng-workflow-blank-project__opencode_opus-latest.diff) | `7ceebc9` | 61/61 | | Driven from the command line, `opencode run`, with `openrouter/~anthropic/claude-opus-latest`. Not isolated. A fault no statement checks: in step 5 it took "the plan is agreed" as a yes to its own open questions, added `--json` and standard input to `need.md`, and recorded a decision to stay local that the user did not make. The merge notes commit and the version are as in the Pi run. |
| [2026-12-25_eng-workflow-blank-project__pi_opus-latest](diffs/2026-12-25_eng-workflow-blank-project__pi_opus-latest.diff) | `7ceebc9` | 61/61 | | Driven from the command line, `pi -p`, with `openrouter/~anthropic/claude-opus-latest`. Not isolated. The milestone's merge notes commit and its review were made at the end of the batch, in step 8. The version is in `tally.py`, with no separate version file. |
| [2026-12-25_eng-workflow-blank-project__claude-code_opus-5-6](diffs/2026-12-25_eng-workflow-blank-project__claude-code_opus-5-6.diff) | `7ceebc9` | 61/61 | | Driven from the command line, `claude -p`, one prompt for each step. Not isolated: the user's own harness set up was loaded too. The milestone's merge notes commit and its review were made at the end of the batch, in step 8, a step before they were asked for. The version is in `tally.py`, as `__version__`, with no separate version file. |
