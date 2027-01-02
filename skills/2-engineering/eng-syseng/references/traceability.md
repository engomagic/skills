Traceability
============

How the links between the items, and the status of each requirement, are
recorded in `traceability.md`, and how coverage is reviewed. The layout
is [../assets/traceability.md](../assets/traceability.md).

`traceability.md` is the one place the links are kept. It is meant to
grow large, so read the group in hand and not the whole file.

# What Is Linked
The links are between needs, requirements, design and tests, and nothing
else. There is no link to a task, a milestone or a release.

| Level | Keyed on | Each entry lists |
| :-- | :-- | :-- |
| `low` | The need. | Its tests. |
| `medium` | The requirement. | Its status, its needs, its tests, and its design items where there are any. |
| `high` | The requirement. | Its status, its needs, its design items and its tests. |

- The headings of `traceability.md` follow the headings of the file it
  is keyed on, so an entry is found the same way as its item.
- A link is to a test, not to a test report. The reports name their test.

# Status
Every requirement has a status, on the first line of its entry.

| Status | Means | Set when |
| :-- | :-- | :-- |
| `Not met` | Not yet shown to be met. | The entry is written. It is the default. |
| `Met` | Shown to be met. | The newest report of every test linked to it is a PASS, or the user says it is met. |
| `Waived` | It will not be met as written, and that is accepted. | The user says so. Never set on your own. |

- **Met by test.** Set it when the reports show it. If a later report of
  one of its tests is not a PASS, it goes back to `Not met`.
- **Met by the user.** The user can call a requirement met, such as on a
  PARTIAL result they accept. Write `Met, by the user`, so it is not
  changed back by a report without asking them.
- **Waived.** Meant for a requirement that is locked because it was
  agreed, with a client or anyone else, and is then given a waiver. The
  requirement stays as written, it is not reworded or removed. A waiver
  can name one or more other requirements that say what is accepted in
  its place: `Waived, see REQ-2.1.4, REQ-2.1.5`.
- There is no status where requirements are not in use, at `low`.

# Updating
- When an item of the keyed kind is written, add its entry with each list
  empty, and `Not met` for a requirement.
- When an item is linked, add its identifier to the list, separated by
  commas.
- When an identifier changes or an item is removed, change every list
  and every waiver that names it in the same change.
- When a test report is recorded, bring the status of each requirement
  the test verifies up to date.
- Update it whenever any item is written. It is never left for later.

# What Is Expected

| Level | Every |
| :-- | :-- |
| `low` | Need has a test. |
| `medium` | Requirement has a need and a test. |
| `high` | Requirement has a need, a design item and a test. A design item can serve many requirements. |

A waived requirement is not expected to have a test.

# Review
When coverage is to be reviewed, and at start up and a release:

1. List every identifier in the files in use.
2. Check each against `traceability.md`. An item that no entry names
   is an orphan. An identifier in an entry that is in no file is broken.
3. List the keyed items that are missing a link the level expects.
4. For each test, find its newest report, and check each status against
   the reports.

Report the summary, leaving out rows for kinds not in use:

```markdown
| Status | Number |
| :-- | :-- |
| Requirements met | 12 |
| Requirements not met | 5 |
| Requirements waived | 1 |
| Needs with no requirement | 2 |
| Requirements with no need | 0 |
| Requirements with no design | 1 |
| Requirements with no test | 3 |
| Orphaned design items | 0 |
| Orphaned tests | 1 |
| Broken links | 0 |
| Tests with no report | 4 |
| Tests whose newest report is not a pass | 1 |
```

Offer the list behind any row, with each item's identifier and text. Fix
only what the user directs. A gap is a finding to report, not a fault to
repair by writing an item to fill it.

## Tally By Conditions
Where the reports give conditions, a project can test as it goes, under
whatever conditions each run is made for, and take stock at a release.
At a release, and when the user asks, tally the reports: one row for each
test, one column for each set of conditions that has a report, and in
each cell the status of the newest report for that test under those
conditions. An empty cell is a test not run under those conditions.

```markdown
| Test | Verifies | Board A, build 1.2 | Board B, build 1.2 |
| :-- | :-- | :-- | :-- |
| TEST-1 Power up | NEED-1.1.1 | PASS | PASS |
| TEST-2 Run time | NEED-1.2.1 | PARTIAL | |
```

An empty cell is not a failure. Which conditions have to be covered is
the user's decision.
