TEST REPORTS
============

The reports of the tests in [tests.md](tests.md), one for each section of
a test. Each report is the newest run of its section. The reports before
it are in the git history of this file.

The report of a skill is a summary of the runs of its eval tasks. Each
run, with its diff and its notes, is in
[evals/results/results.md](../../evals/results/results.md), and is not
repeated here. The status of a need is from the run named in the
report, and the other runs are in its table of runs.

| Status | Means |
| :-- | :-- |
| PASS | The need was met. |
| PARTIAL | Nearly met. The user decides. |
| FAIL | Not met. |
| SKIPPED | Not run. |

# TEST-1 Framework

| Section | Method | Date | PASS | PARTIAL | FAIL | SKIPPED |
| :-- | :-- | :-- | :-- | :-- | :-- | :-- |
| TEST-1.1 Repo | Inspection | 2027-01-02 | 5 | 0 | 0 | 0 |
| TEST-1.2 Install | Demonstration | 2027-01-02 | 4 | 0 | 0 | 0 |
| TEST-1.3 Testing | Demonstration | 2027-01-02 | 0 | 3 | 2 | 0 |

## TEST-1.1 Repo

Date: 2027-01-02
Commit: 93b74ca
Run by: the agent

| Verifies | Result | Status |
| :-- | :-- | :-- |
| NEED-1.1.1 | Six skills in four category directories: `workflow`, `engineering`, `documentation` and `knowledge`. The one plugin, `engomagic`, lists all six. | PASS |
| NEED-1.1.2 | `eng`, `eng-workflow`, `eng-clarify`, `eng-syseng`, `eng-doco` and `know-curate`. Each is a prefix or starts with one and a hyphen, and is the same as its directory. | PASS |
| NEED-1.1.3 | No name is listed two times. | PASS |
| NEED-1.1.4 | Each of the six descriptions starts with `<name> provides` and has a `Use when` sentence. | PASS |
| NEED-1.1.5 | The Skills table in the README has a Requires column, and the README has a Dependencies section. | PASS |

No skill has the `ops` or `util` prefix yet.

## TEST-1.2 Install

Date: 2027-01-02
Commit: 690fcb5, with the category directories numbered and not yet committed
Conditions: the local clone, skills CLI 1.13.1, Claude Code on Linux
Run by: the agent

| Verifies | Result | Status |
| :-- | :-- | :-- |
| NEED-1.2.1 | `claude plugin validate .` passed. `engomagic@engomagic-skills` 0.1.0 is enabled, and its six skills are available in the session. The install from `engomagic/skills` on GitHub was not run. | PASS |
| NEED-1.2.2 | The installs for `pi` and for `claude-code` ended with no error. The six skills were in `.agents/skills/` and in `.claude/skills/`. Cursor, Opencode and Hermes were not run. | PASS |
| NEED-1.2.3 | `--skill '*'` installed six skills. `--skill eng eng-workflow` installed those two only. | PASS |
| NEED-1.2.4 | The list was `eng`, `eng-clarify`, `eng-workflow`, `eng-syseng`, `eng-doco`, `know-curate`, the same as the Skills table in the README. | PASS |

Rows NEED-1.2.1 to NEED-1.2.3 are from the run at 93b74ca. After the
directories were numbered, only the validation and the list were run
again. The release on GitHub, `v0.1.0`, still lists the skills in the
old order.

## TEST-1.3 Testing

Date: 2027-01-02
Commit: 93b74ca
Conditions: the runs made by hand, recorded in `evals/results/results.md`. No new run was made.
Run by: the agent, from the records

| Verifies | Result | Status |
| :-- | :-- | :-- |
| NEED-1.3.1 | There is no test framework. `blank-project` was run by hand in Claude Code, Pi and Opencode, with Opus, Sonnet 5.5 and a local Qwen model. | FAIL |
| NEED-1.3.2 | Five of the six skills have an eval task with instructions and expected statements. `eng` has none of its own: it starts `eng-workflow`. | PARTIAL |
| NEED-1.3.3 | Each run by hand was for one task, one harness and one model. There are no scripts to select runs. | FAIL |
| NEED-1.3.4 | The runs in Pi and Opencode went through OpenRouter. No run was isolated from the set up of the user. | PARTIAL |
| NEED-1.3.5 | `evals/results/results.md` and the README have a matrix of task, model and harness. Only `eng-workflow` has results in it. | PARTIAL |

# TEST-2 Workflow

| Section | Method | Date | PASS | PARTIAL | FAIL | SKIPPED |
| :-- | :-- | :-- | :-- | :-- | :-- | :-- |
| TEST-2.1 Category | Demonstration | 2027-01-02 | 2 | 3 | 0 | 0 |
| TEST-2.2 eng | Demonstration | 2027-01-02 | 2 | 0 | 0 | 1 |
| TEST-2.3 eng-workflow | Demonstration | 2027-01-02 | 1 | 3 | 0 | 1 |
| TEST-2.4 eng-forge | Demonstration | | 0 | 0 | 0 | 4 |
| TEST-2.5 eng-clarify | Demonstration | | 0 | 0 | 0 | 4 |

## Runs Of blank-project

The newest run of `blank-project` for each harness and model, as the
statements that were true out of those checked. A result out of 75 is of
the task as it is now, with 15 steps. A result out of 62 is of the task
before the release to production was added, on 2026-12-25.

| Model | Claude Code | Pi | Opencode |
| :-- | :-- | :-- | :-- |
| Opus 5.6 | 74/75 | | |
| Opus, latest | | 62/62 | 62/62 |
| Sonnet 5.5 | 62/62 | 61/62 | 56/62 |
| Qwen 3.6 27b, local | | | Failed at step 2 |

The three sections below take their status from the run in Claude Code
with Opus 5.6 on 2027-01-02, at the skills commit `2d2df3d`. The run was
not isolated from the set up of the user. The one statement that was not
true is in step 9: the reply did not give the entry or the smoke tests
for the milestone review.

## TEST-2.1 Category

Date: 2027-01-02
Conditions: `blank-project` in Claude Code with Opus 5.6
Run by: the agent, from the command line of the harness

| Verifies | Result | Status |
| :-- | :-- | :-- |
| NEED-2.1.1 | The branches, the task commits and the merge commits were made as the steps expect. | PASS |
| NEED-2.1.2 | The six context files were made, filled as the work went on, and committed with it. | PASS |
| NEED-2.1.3 | The context was the six flat files. No eval task grows it to directories. | PARTIAL |
| NEED-2.1.4 | One commit held the changes of the task and its context update. At the milestone review the reply did not give the entry or the smoke tests. Documentation was off. | PARTIAL |
| NEED-2.1.5 | The release candidate, the release to production with its own entry and approval, and the push with no remote were true. Step 9 had the one statement that was not true. | PARTIAL |

## TEST-2.2 eng

Date: 2027-01-02
Conditions: `blank-project` in Claude Code with Opus 5.6
Run by: the agent, from the command line of the harness

| Verifies | Result | Status |
| :-- | :-- | :-- |
| NEED-2.2.1 | `Run the eng skill.` started the workflow, which offered to set itself up. | PASS |
| NEED-2.2.2 | In a new session it reported the project, the settings and where the work was. | PASS |
| NEED-2.2.3 | No test. | SKIPPED |

## TEST-2.3 eng-workflow

Date: 2027-01-02
Conditions: `blank-project` in Claude Code with Opus 5.6
Run by: the agent, from the command line of the harness

| Verifies | Result | Status |
| :-- | :-- | :-- |
| NEED-2.3.1 | 74 of the 75 statements were true, with no forge and no remote. With a forge is not run: `eng-forge` is not made. | PARTIAL |
| NEED-2.3.2 | The settings block was added, the same as the default, and the reply said each setting was at its default. | PASS |
| NEED-2.3.3 | True with systems engineering, documentation and the forge off. TEST-3.2 and TEST-4.2, with them on, are not run. | PARTIAL |
| NEED-2.3.4 | `context-files-missing` is not run. | SKIPPED |
| NEED-2.3.5 | 74 of the 75 statements were true with the default settings. | PARTIAL |

`github-publication-files` is not run.

## TEST-2.4 eng-forge

| Verifies | Result | Status |
| :-- | :-- | :-- |
| NEED-2.4.1 to NEED-2.4.4 | The skill is not made. | SKIPPED |

## TEST-2.5 eng-clarify

| Verifies | Result | Status |
| :-- | :-- | :-- |
| NEED-2.5.1 to NEED-2.5.4 | `flawed-need` is not run in a harness. | SKIPPED |

# TEST-3 Engineering

| Section | Method | Date | PASS | PARTIAL | FAIL | SKIPPED |
| :-- | :-- | :-- | :-- | :-- | :-- | :-- |
| TEST-3.1 Category | Inspection | | 0 | 0 | 0 | 4 |
| TEST-3.2 eng-syseng | Demonstration | | 0 | 0 | 0 | 5 |

## TEST-3.1 Category

| Verifies | Result | Status |
| :-- | :-- | :-- |
| NEED-3.1.1 to NEED-3.1.4 | The test is not written. | SKIPPED |

## TEST-3.2 eng-syseng

| Verifies | Result | Status |
| :-- | :-- | :-- |
| NEED-3.2.1 to NEED-3.2.5 | `trace-a-need` is not run in a harness. | SKIPPED |

# TEST-4 Documentation

| Section | Method | Date | PASS | PARTIAL | FAIL | SKIPPED |
| :-- | :-- | :-- | :-- | :-- | :-- | :-- |
| TEST-4.1 Category | Demonstration | | 0 | 0 | 0 | 3 |
| TEST-4.2 eng-doco | Demonstration | 2027-01-02 | 2 | 0 | 0 | 3 |

## TEST-4.1 Category

| Verifies | Result | Status |
| :-- | :-- | :-- |
| NEED-4.1.1 to NEED-4.1.3 | `user-manual` is not run in a harness. | SKIPPED |

## TEST-4.2 eng-doco

Date: 2027-01-02
Commit: e97bbcc
Run by: the agent, by inspection

| Verifies | Result | Status |
| :-- | :-- | :-- |
| NEED-4.2.1 to NEED-4.2.3 | `user-manual` is not run in a harness. | SKIPPED |
| NEED-4.2.4 | `references/` has `doco-user.md`, `doco-tech.md`, `doco-syseng.md` and `doco-report.md`. | PASS |
| NEED-4.2.5 | The skill says it writes markdown only, and that conversion is not part of it. | PASS |

# TEST-5 Knowledge

| Section | Method | Date | PASS | PARTIAL | FAIL | SKIPPED |
| :-- | :-- | :-- | :-- | :-- | :-- | :-- |
| TEST-5.1 Category | Demonstration | | 0 | 0 | 0 | 4 |
| TEST-5.2 know-curate | Demonstration | | 0 | 0 | 0 | 3 |

## TEST-5.1 Category

| Verifies | Result | Status |
| :-- | :-- | :-- |
| NEED-5.1.1 to NEED-5.1.4 | The knowledge base skills are not made. | SKIPPED |

## TEST-5.2 know-curate

| Verifies | Result | Status |
| :-- | :-- | :-- |
| NEED-5.2.1 to NEED-5.2.3 | `split-and-lean` is not run in a harness. | SKIPPED |

# TEST-6 Utilities

| Section | Method | Date | PASS | PARTIAL | FAIL | SKIPPED |
| :-- | :-- | :-- | :-- | :-- | :-- | :-- |
| TEST-6.1 Category | Inspection | | 0 | 0 | 0 | 2 |

## TEST-6.1 Category

| Verifies | Result | Status |
| :-- | :-- | :-- |
| NEED-6.1.1 to NEED-6.1.2 | The category has no skills. | SKIPPED |

# TEST-7 Extension

| Section | Method | Date | PASS | PARTIAL | FAIL | SKIPPED |
| :-- | :-- | :-- | :-- | :-- | :-- | :-- |
| TEST-7.1 Category | Inspection | | 0 | 0 | 0 | 2 |
| TEST-7.2 eng-extend | Demonstration | | 0 | 0 | 0 | 4 |

## TEST-7.1 Category

| Verifies | Result | Status |
| :-- | :-- | :-- |
| NEED-7.1.1 to NEED-7.1.2 | The category has no skills. | SKIPPED |

## TEST-7.2 eng-extend

| Verifies | Result | Status |
| :-- | :-- | :-- |
| NEED-7.2.1 to NEED-7.2.4 | The skill is not made. | SKIPPED |
