TEST REPORTS
============

The reports of the tests in [tests.md](tests.md), one for each section of
a test. Each report is the newest run of its section. The reports before
it are in the git history of this file.

| Status | Means |
| :-- | :-- |
| PASS | The need was met. |
| PARTIAL | Nearly met. The user decides. |
| FAIL | Not met. |
| SKIPPED | Not run. |

# TEST-1 Framework

| Section | Method | Date | PASS | PARTIAL | FAIL |
| :-- | :-- | :-- | :-- | :-- | :-- |
| TEST-1.1 Repo | Inspection | 2027-01-02 | 5 | 0 | 0 |
| TEST-1.2 Install | Demonstration | 2027-01-02 | 4 | 0 | 0 |
| TEST-1.3 Testing | Demonstration | 2027-01-02 | 0 | 3 | 2 |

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
