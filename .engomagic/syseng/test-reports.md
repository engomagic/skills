TEST REPORTS
============

The reports of the tests in `tests.md`, newest first. A report is one
run of one test, under one set of conditions. An old report is never
changed: a new run is a new report.

# 2026-12-27 TEST-1 Skill Names

Commit: 8948de3, with the changes of this task not yet committed
Run by: the agent

| Verifies | Result | Status |
| :-- | :-- | :-- |
| NEED-1.2.1 | Six skills, all under `skills/`: `eng`, `eng-workflow`, `eng-clarify`, `eng-syseng`, `eng-doco` and `know-curate`. Each is a prefix or starts with one and a hyphen, and is the same as its directory. | PASS |
| NEED-1.2.2 | No name is listed twice. | PASS |

## Notes
Run after the skills were renamed. No skill has the `ops` or `util`
prefix yet, so those are not exercised.

# 2026-12-26 TEST-1 Skill Names

Commit: af613ba, with the changes of this task not yet committed
Run by: the agent

| Verifies | Result | Status |
| :-- | :-- | :-- |
| NEED-1.2.1 | Six skills, all under `skills/`. Each had the prefix of its plugin, as the need then stood, and was the same as its directory. | PASS |
| NEED-1.2.2 | No name is listed twice. | PASS |

## Notes
The second plugin of the time had no skills, so its prefix was not
exercised. The skills have since been renamed and the names of the run
are not kept here.
