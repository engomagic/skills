Systems Engineering Documentation
=================================

A document of kind `syseng`: a selection of the systems engineering
records of the project, with their traceability, presented for
publication to a reader outside the project, such as a customer, a
reviewer or an auditor.

# When It Is Written
- The records in `.engomagic/syseng/` are the primary reference. They
  exist already and are what the project works from. This document does
  not replace them and is not needed to use them.
- It is never created automatically. `syseng` being `on` does not
  start one, and neither does `doco` being `on`.
- It is written only when the user asks for it, because something is to
  be published. It can be offered, once, at turning documentation on or
  at a release. Do nothing with it until the user accepts.
- The records belong to the `eng-syseng` skill. This skill reads them
  and never changes them.

# The Reader
Checks that what was asked for was specified, built and tested. They read
it to find a gap, and need to follow one item from the need to its test
result without opening the project.

# What To Select
The user selects what is published. Ask, and record the selection in the
Structure and Guidelines of the brief.

| Selection | Choices |
| :-- | :-- |
| Sections | Which of the sections below are included. Only records in use at the project's rigor level can be. |
| Scope | Everything, or named groups or ranges of items, e.g. `NEED-1` to `NEED-3`. |
| Traceability | Whether it is included, and how far it goes: need to test, or need to requirement to design to test to result. |
| Test reports | Whether they are generated, see Test Reports. |
| State | The commit or release the document describes. |

# Sections
Suggest these, and include only the ones selected.

| Section | Covers |
| :-- | :-- |
| Front page | The system, the rigor level, the state it describes, what was selected, and a summary of the coverage. |
| Needs | The labelled needs, by group. |
| Requirements | The requirements, each with the needs it comes from and its status. |
| Design | The design items, each with what it meets. |
| Tests | The tests, each with what it verifies, its method and what a pass is. |
| Traceability | The matrix between the kinds selected, and the list of gaps. |

# Test Reports
Test reports are generated only when the user asks for them. Each is
made from the reports in `test-reports.md`.

- A summary of results inside this document: the newest report of each
  test selected, and the tally by the conditions of the runs.
- Or a document of its own for one test or one run, of kind `report`,
  see [doco-report.md](doco-report.md).

Ask which is wanted. Generate nothing for a test that has no report.

# What To Look For
- **Identifiers as they are.** Every item keeps its identifier and its
  wording. Do not reword, merge or renumber an item here.
- **Gaps are shown.** Within what was selected, a need with no test, a
  requirement that is not met and a test with no passing report are
  listed plainly, not left out.
- **The selection is stated.** The front page says what was left out, so
  the reader does not take a part for the whole.
- **One state.** The document describes one commit or release, named on
  the front page. Results from another state are not mixed in.
- **Open items.** What is open under Clarifications in the records, for
  the items selected, is listed as open.
- **No new claims.** A status or a result that is not in the records is
  not in the document.

# Keeping It Current
The document is brought up to date at a release, or when the user asks,
for the state they name. It is not changed at the end of each task: the
records are current, and the published document follows them when it is
next issued.

# Sources
`.engomagic/syseng/` only: its files in use at the project's level,
and `traceability.md`. The front page takes the description of the
system from `need.md`.
