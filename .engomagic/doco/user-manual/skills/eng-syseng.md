eng-syseng
==========

Systems engineering traceability: labelled needs, requirements, design
and tests, and the links between them, at the rigor your project is set
to.

# What It Is For
`eng-syseng` turns your need into something specified, testable and
traceable. It answers, for any one item, what it came from, what meets it
and what shows that it does.

It needs `eng-workflow`, and is used only when `syseng` is `on`. It
keeps its own records beside the workflow's and is not linked to tasks or
milestones: it writes nothing in the plan or the tasks.

# Turning It On
Set `syseng` to `on` in the `<engomagic>` block of your project's
`AGENTS.md`, and the level you want in `syseng-rigor` under it, see
[Settings](../reference/settings.md). At the next start up the agent
tells you the level that is set and asks whether it is the one you want,
creates
`.engomagic/syseng/`, and derives the labelled needs from your
`need.md` with you. `need.md` itself is not moved or changed.

In a project that is already running, it starts with what is being worked
on now and what is next.

# Rigor Levels
| Level | In use | For |
| :-- | :-- | :-- |
| `low` | Needs and tests. Each need is traceable to tests. | Projects requiring little rigor. The default. |
| `medium` | Needs, requirements and tests, with design where one is worth recording. | Most engineering projects. |
| `high` | Needs, requirements, design and tests, with full traceability. | Projects where every design decision is to be traceable. |

Raising the level adds the files now in use and derives their items from
what is there. Lowering it keeps the files no longer in use, and stops
updating them.

# The Records
All in `.engomagic/syseng/`.

| File | Holds | In use at |
| :-- | :-- | :-- |
| `needs.md` | The labelled needs, derived from `need.md`. | Every level. |
| `requirements.md` | The requirements, each from one or more needs. | `medium`, `high`. |
| `design.md` | The design items. | `high`, and at `medium` where one is worth recording. |
| `tests.md` | The tests. A test verifies one or more requirements, or needs at `low`. | Every level. |
| `test-reports.md` | The test reports, newest first. A report is one run of one test. | Every level. |
| `traceability.md` | The links between the items. | Every level. |

# Identifiers And Locks
An item has an identifier that follows the headings of its file, such as
`NEED-1.2.3`, `REQ-1.2.1`, `DES-3.1` and `TEST-2`.

While a document is being drafted its items can be reordered and
renumbered. When you agree items, you lock them with a setting, such as
`syseng-lock-needs`: `NEED-1 to NEED-6`. A locked item is not
renumbered, reworded, moved or removed without your word for that item.
The agent suggests the lock line when you say items are agreed, and you
set it.

# How Items Are Written
Every kind of item is derived with you. The agent reads what the items
come from, agrees the groups with you, finds what is missing or unclear
one group at a time, asks a few questions with its recommended answer,
writes the items and links them, and you review. It never writes an item
from a guess: what has no answer is recorded as open.

# What It Does As You Work
| When | What it does |
| :-- | :-- |
| Start up | Reports the rigor level, the locks, how many items of each kind there are, and a summary of the coverage. |
| Planning | Checks whether the need has changed since the needs were derived, and offers to bring them up to date. |
| A task ends | Brings the records up to date with what the task changed, as a commit of its own. |
| A release | Reports the coverage, the newest report of each test, and a tally of the tests by the conditions they were run under. It reports for a release candidate, and again for the release to production. |

A requirement that is not met, or a test with no passing report, is
reported and does not stop a task. Whether it stops a release is your
decision. The agent does not run a test that needs hardware or you: it
asks, and records the report from what you give it.
