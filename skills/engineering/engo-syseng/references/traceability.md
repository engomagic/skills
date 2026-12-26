Traceability
============

How the links between the items are recorded in `traceability.md`, and
how coverage is reviewed. The layout is
[../assets/traceability.md](../assets/traceability.md).

`traceability.md` is the one place the links are kept. It is meant to
grow large, so read the group in hand and not the whole file.

# What Is Linked
The links are between needs, requirements, design and tests, and nothing
else. There is no link to a task, a milestone or a release.

| Level | Keyed on | Each entry lists |
| :-- | :-- | :-- |
| `low` | The need. | Its tests. |
| `medium` | The requirement. | Its needs, its tests, and its design items where there are any. |
| `high` | The requirement. | Its needs, its design items and its tests. |

- The headings of `traceability.md` follow the headings of the file it
  is keyed on, so an entry is found the same way as its item.
- A link is to a test, not to a test report. The reports name their test.

# Updating
- When an item of the keyed kind is written, add its entry with each list
  empty.
- When an item is linked, add its identifier to the list, separated by
  commas.
- When an identifier changes or an item is removed, change every list
  that names it in the same change.
- Update it whenever any item is written. It is never left for later.

# What Is Expected

| Level | Every |
| :-- | :-- |
| `low` | Need has a test. |
| `medium` | Requirement has a need and a test. |
| `high` | Requirement has a need, a design item and a test. A design item can serve many requirements. |

# Review
When coverage is to be reviewed, and at start up and a release:

1. List every identifier in the files in use.
2. Check each against `traceability.md`. An item that no entry names
   is an orphan. An identifier in an entry that is in no file is broken.
3. List the keyed items that are missing a link the level expects.
4. For each test, find its newest report.

Report the summary, leaving out rows for kinds not in use:

```markdown
| Status | Number |
| :-- | :-- |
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
