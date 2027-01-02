---
name: eng-syseng
description: eng-syseng provides traceability between formal needs, requirements, design, and test specifications, in projects requiring systems engineering rigor, for projects that use the eng-workflow skill. Derives labelled needs from the workflow's need.md, keeps them with the requirements, design, tests and test reports in .engomagic/syseng/ at the rigor level set for the project, with clarifiers for each and locks for what is agreed. Use when writing systems engineering documentation and recording traceability between them, when the <engomagic> settings in the project's AGENTS.md have syseng set to on, when a project has an .engomagic/syseng/ directory, when the eng-workflow skill hands over at start up, planning, ending a task or a release, and when the user asks to turn systems engineering on, to change the rigor level, to lock needs or requirements, or to clarify needs, requirements, design or tests.
---

ENGOMAGIC SYSTEMS ENGINEERING
=============================

Turns the need into something specified, testable and traceable: labelled
needs, requirements, design and tests, and the links between them, at the
rigor the project is set to.

It keeps its own records and does its own thing beside the workflow. It
is not linked to the workflow's tasks or milestones, and writes nothing
in `tasks.md` or `plan.md`. Git is the record of which task changed
what.

The examples in this skill and its references lean toward electronics.
The method is the same in any engineering domain: read an example for its
shape, and write the items in the terms of the project's own domain.

# Reference Files
Read the reference before doing the work it covers.

- [references/clarify-needs.md](references/clarify-needs.md) : Use when deriving or changing the labelled needs.
- [references/clarify-requirements.md](references/clarify-requirements.md) : Use when deriving or changing requirements.
- [references/clarify-design.md](references/clarify-design.md) : Use when recording or changing a design item.
- [references/clarify-tests.md](references/clarify-tests.md) : Use when defining a test, or recording a test report.
- [references/traceability.md](references/traceability.md) : Use when linking items, and when reviewing coverage.

The layout of each file is its file in `assets/`, which is copied into
the project when systems engineering is turned on.

# Requires
The `eng-workflow` skill, in use in the project. This skill extends
that workflow and does not work without it.

# Settings
Read from the `<engomagic>` block in the project's `AGENTS.md`. The
user sets them. Never change one on your own.

- `syseng`, `off` or `on`. This skill is only used when it is
  `on`.
- `syseng-rigor`, `low`, `medium` or `high`. The default is `low`.
- `syseng-lock-needs`, `syseng-lock-requirements`,
  `syseng-lock-design` and `syseng-lock-tests`. Each is `none`, one
  item, or a range. The default is `none`, nothing of that kind is
  locked.

All of them are in the workflow's default block, under `syseng`, so the
user sees every setting. A line that is absent, as in a block made before
they were added, takes its default:

```markdown
Set the systems engineering rigor level to low, medium or high
- `syseng-rigor`: medium

Lock the needs, requirements, design and tests that are agreed, each as none, an item or a range
- `syseng-lock-needs`: NEED-1 to NEED-6
- `syseng-lock-requirements`: REQ-1 to REQ-8
- `syseng-lock-design`: none
- `syseng-lock-tests`: none
```

# Rigor Levels

| Level | Description |
| :-- | :-- |
| `low` | Requirements and design are not in use. Labelled needs are derived from the workflow's `need.md`, and each is traceable to tests. Documentation is expected. Intended for projects requiring little rigor. |
| `medium` | Needs and requirements in use, and there is systems engineering traceability, test coverage meets the requirements, design is optional and likely sparse, documentation is optional but expected. Intended for most engineering projects. |
| `high` | Needs, requirements, design and test in use with full systems engineering traceability. Intended for projects that require a higher level of rigor and traceability for all design decisions. |

# Files
All in `.engomagic/syseng/`, which this skill owns.

| File | Holds | In use at |
| :-- | :-- | :-- |
| `needs.md` | The labelled needs, derived from `need.md`. | Every level. |
| `requirements.md` | The requirements, each from one or more needs. | `medium`, `high`. |
| `design.md` | The design items. | `high`. At `medium` only where one is worth recording. |
| `tests.md` | The tests. A test is a method that verifies one or more requirements, or needs at `low`. | Every level. |
| `test-reports.md` | The test reports, newest first. A report is one run of one test. | Every level. |
| `traceability.md` | The links between the items. | Every level. |

- Do not create a file that is not in use at the project's level.
- `need.md` belongs to the workflow. This skill reads it and never moves
  or edits it.
- This skill owns all test records. The workflow keeps only a smoke test
  in its notes for each task.

# Identifiers
An identifier is a kind and a dot path that follows the headings of its
file: `NEED-1.2.3`, `REQ-1.2.1`, `DES-3.1`, `TEST-2`.

- A heading is the path without its last part, and its members add
  `.1`, `.2` and so on. No part is ever `0`.
- Depth is open. Start with a group, a section and the item, as
  `NEED-1`, `NEED-1.2`, `NEED-1.2.3`.
- Identifiers are project wide. They carry no milestone, task or date.

## Renumbering And Locks
While a document is being drafted its items can be reordered and
renumbered, so the numbers follow the document. Agreed items are locked.

- **Not locked.** Renumber freely. In the same change, update every
  reference to the old identifier in the other files of
  `.engomagic/syseng/`.
- **Locked.** A lock covers the item named and everything under it, and a
  range covers both ends and all between. `NEED-1 to NEED-6` locks
  every need from `NEED-1` through the last under `NEED-6`.
- A locked item is not renumbered, reworded, moved or removed. A new item
  under a locked heading takes the next free number. A number that was
  locked is never used again.
- A change to a locked item needs the user's word for that item. Record
  it under Clarifications in its file, with the date and what changed.
- When the user says items are agreed, suggest the lock line for them to
  set. Do not set it.

# Clarifying
Every kind of item is derived the same way, with the user. The reference
for each kind says what a good item is and what to look for.

1. **Read** what the items come from: `need.md` for needs, the needs
   for requirements, the requirements for design and tests.
2. **Group.** Suggest the headings to group the items under, and agree
   them with the user before writing items.
3. **Find**, one group at a time, what is missing, unclear, in conflict
   or implied, as the reference for the kind says.
4. **Ask** a few multiple choice questions for the group, with the answer
   you would recommend. Say back what was decided before the next group.
5. **Write** the items for the group, and link them, see
   [references/traceability.md](references/traceability.md).
6. **Review.** The user reviews the group. Change what they ask.

- Never write an item from a guess. What has no answer is recorded as
  open under Clarifications at the end of the file.
- Record a clarification where and when it happens, also outside a
  session of deriving: the date, the question, the answer and the items
  it affects.
- Design is the exception to asking. It is a discussion, see
  [references/clarify-design.md](references/clarify-design.md).

# Hand Over Points
The `eng-workflow` skill hands over to this skill at these points.

| Point | This skill does |
| :-- | :-- |
| Start up | Reads the opening of each file in use and `traceability.md`. Reports the rigor level, the locks, how many items of each kind there are, and the summary of the coverage review. |
| Planning | Checks whether `need.md` has changed since the needs were derived from it. If so, says which needs are affected and offers to bring them, and what follows from them, up to date. Adds nothing to the plan. |
| Ending a task | Brings the records up to date with what the task changed: needs, requirements and design that changed, tests that were defined, and a report for each test that was run. Updates `traceability.md`, with the status of each requirement. What it changes is one commit, made by the workflow. |
| Release | Reviews the coverage, and reports it with the newest report of each test, and the tally of the tests by the conditions they were run under, for the user's review of the release. Changes nothing in `releases.md`. |

- A release to production is a release. The hand over is made for the
  release candidate and again for production, so the coverage and the
  tally the user reviews are those of what goes to `master`. Say what
  changed since the release candidate, or that nothing did.
- At ending a task and at a release, a requirement that is not met or
  has no test, and a test with no passing report, are reported. They do
  not stop the task. Whether they stop the release is the user's
  decision.
- A requirement is called met or waived by the user, or met by its
  tests, see Status in
  [references/traceability.md](references/traceability.md).
- Do not run a test that needs hardware or the user. Ask, and record the
  report from what they give.

# Turning On
The user sets `syseng` to `on`. When it is on and there is no
`.engomagic/syseng/`:

1. Tell the user the rigor level `syseng-rigor` is set to, and what it
   brings into use, and ask whether it is the level they want.
2. Copy from `assets/` the files in use at that level.
3. Derive the labelled needs from `need.md` with the user, see
   [references/clarify-needs.md](references/clarify-needs.md), then the
   kinds that follow at that level.
4. In a project that is already running, start with what is being worked
   on now and what is next. The rest can follow.

# Changing The Rigor Level
The user changes `syseng-rigor`.

- **Up.** Copy in the files now in use, derive their items from what is
  there, and change `traceability.md` to the format of the new level.
- **Down.** Keep the files no longer in use as they are, and stop
  updating them. Do not delete them.

# Managing The Files
The files grow. They are read and split by the rules of the
`know-curate` skill. If it is not available, read
`references/curate-ref.md` in the `eng-workflow` skill, which holds
the same rules.

| File | Kind | Splits |
| :-- | :-- | :-- |
| `needs.md`, `requirements.md`, `design.md`, `tests.md` | Expanding | One file for each top level group. |
| `traceability.md` | Expanding | One file for each top level group. |
| `test-reports.md` | Log | One file for each test. |

- The limit is 500 lines for each.
- A split does not change an identifier.
- Read the index and `traceability.md`, then only the groups the work
  in hand needs.

# Checks
- Every identifier is used once, and every reference to one resolves.
- No locked item was changed without the user's word.
- Nothing was written in `need.md`, `tasks.md` or `plan.md`.
- `traceability.md` agrees with the items in the files.
