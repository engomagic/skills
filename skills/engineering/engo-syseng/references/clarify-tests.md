Clarify Tests
=============

How tests are defined and how their reports are recorded. In use at every
level. The layouts are [../assets/tests.md](../assets/tests.md) and
[../assets/test-reports.md](../assets/test-reports.md).

# A Good Test
A test is a method that verifies one or more requirements. At `low`,
where there are no requirements, it verifies needs.

- **Verifies the requirement, not the implementation.** It would still be
  the right test if the design changed.
- **Repeatable.** Someone else, or an agent, can run it from what is
  written and get the same answer.
- **Says what a pass is**, for each requirement it verifies.
- **Has a method of verification:**

| Method | Is |
| :-- | :-- |
| Inspection | It was seen to exist. |
| Demonstration | It was seen to do the thing. |
| Measurement | A value was measured. |
| Analysis | A calculation shows it. |

- **For hardware or software.** A hardware test has more of the user in
  its procedure. A software test is mostly run by the agent.
- **May start as a placeholder:** a title and what it verifies, with the
  procedure written when the work reaches it.

# Grouping
Tests are ordered as they would be run, which is usually the order the
work is built in and not the order of the requirements. One test can
verify several requirements where one set up serves them.

# What To Look For

| Look for | Ask |
| :-- | :-- |
| A requirement with no test. | How will it be verified, and by which method? |
| A test with no pass condition. | What value or observation is a pass? |
| A test that checks how it was built. | What would the requirement need to see? |
| A procedure only its author could run. | What equipment, set up and steps? |
| A test that needs hardware or a person. | Who runs it, and how is the result given? |
| A requirement verified only by inspection. | Is seeing it enough, or does it have to be shown working? |

# Test Reports
A report is one run of one test. It is separate from the test, and names
it.

- Add a report each time a test is run, newest first. Never change an
  old report: a new run is a new report.
- It gives the date, the commit that was tested, one row for each
  requirement the test verifies with the result and the status, and
  notes for anything that is not a pass.
- It gives the conditions of the run, where the result depends on them:
  what it was run on or with, such as the board, the build, the tool
  version, or the harness and model. The conditions do not have to be
  fixed in the test. They can be left open there and set at each run.
- The same test run under other conditions is another report. One test
  can have many reports, one for each set of conditions it was tried
  under, and the newest for each set is the one that counts.

| Status | Means |
| :-- | :-- |
| PASS | The requirement was met. |
| PARTIAL | Nearly met. The user decides whether the requirement is met, stays not met, or is waived. |
| FAIL | Not met. |
| ERROR | The test did not complete, from a fault in the test. |
| SKIPPED | Not run. |

- Record what was seen, not what was expected. A result nobody observed
  is not a pass.
- Do not run a test that needs hardware or the user. Ask, and record
  what they report, saying who ran it.
- A test whose newest report is not a pass is reported at the end of a
  task and at a release.
