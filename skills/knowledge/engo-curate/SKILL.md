---
name: engo-curate
description: engo-curate provides the rules for keeping file based context small enough to read, for the Engomagic skills and for any set of markdown files. How a flat file grows into a directory with an index and when, how to index and read selectively so only what the work needs is loaded, how to hand context to another agent, and how a lean file is kept current. Use when a context, notes or documentation file has grown too long and is to be split, when reading part of a large or indexed set of files, when cleaning up a file marked as lean, when handing work to a subagent, and when engo-workflow, engo-syseng, engo-doco or another skill says to curate its files.
---

ENGOMAGIC CURATE
================

How file based context is kept small enough to read: reading only what the
work needs, splitting a file that has grown into a directory with an
index, and keeping a lean file current.

# Who Says What
This skill is generic. It knows nothing of any one set of files. The
owner of a file, a skill or the user, says what this skill needs to know
about it:

| The owner says | When it does not |
| :-- | :-- |
| Which files are curated. | Curate no file. Ask the user first. |
| The kind of each file: expanding, log, index or lean. | It is expanding. |
| The limit, in lines. | 500 lines. |
| Where a file splits, such as one file for each milestone. | On its top level headings. |
| Where a note removed from a lean file goes. | See Lean Files. |
| When the sizes are checked. | At the end of a piece of work, never in the middle of one. |

Where the owner's rules and this skill differ, the owner's rules win.

# Kinds Of File

| Kind | Is | When it grows |
| :-- | :-- | :-- |
| Expanding | A record that is added to and kept, such as task descriptions. | It is split, see Expanding A File. |
| Log | An expanding file of entries, newest at the top, such as release notes. | It is split by period or group, oldest first. |
| Index | What an expanding file becomes once it is split. | Its files are split, not the index. |
| Lean | A rolling file that holds only what is current, such as session notes. Its history is in git. | It is never split. It is cleaned up, see Lean Files. |

# Reading Selectively
A file does not have to be read in full to use part of it.

- **Outline first.** List the headings with their line numbers,
  `grep -n '^#' <file>`, then read only the sections needed, by line
  range.
- **The opening always.** Read a file's title and its opening description
  or summary whenever any part of it is read. It says what the rest is.
- **An index.** When a file is an index, read it, then follow only the
  links needed.
- **A log.** When a file is a list of entries with the newest at the top,
  read from the top as far back as is needed and stop.
- **A lean file.** Read it in full. It is kept short so that it can be.
- **Wide or narrow.** Read wide when deciding what to do: planning,
  design, review. Read narrow when doing one defined piece of work.
- **Narrow must be sufficient.** The test is whether the work can be done
  without guessing. Where a section points to another, follow it. When
  what was read is not enough, read wider, do not guess.
- **Once.** Do not read again what is already in context, unless it has
  changed.

# Handing Off
When a piece of work is handed to another agent, it starts with none of
the context. Give it the narrow reading and what is written nowhere.

- Name the files and the sections to read, by path and heading. Do not
  paste their content.
- Add brief notes on what the files do not say: decisions made in the
  session, what was tried and failed, and what to watch for.
- State what makes the work complete, and what to report back.

# Expanding A File
A file that grows above its limit is split, so no single file has to be
read in full to find one part of it. Count the lines with `wc -l`.

- The file stays where it is and becomes an index. `tasks.md` is still
  `tasks.md`, so everything that names the file still finds it.
- Its content moves into files in a directory of the same name beside it,
  e.g. `tasks/`. Split on logical boundaries, such as one file for each
  milestone or release, and name each file for what it holds, in lowercase
  with hyphens.
- Each new file starts with a title and keeps the headings of what moved
  into it. Heading levels may be raised so the file starts at the top
  level, and links are fixed so they still resolve.
- Apart from that, moving text is not editing it. Do not reword, reorder
  or drop anything while splitting.
- This is recursive. A file in the directory that grows above its limit
  is split the same way.
- Do not split a file to be under the limit by a few lines. Split it so
  each part has room to grow.

## The Index
The index is the file's title and its opening description, unchanged,
then one line for each file: a link, a colon, and what is in it.

```markdown
TASKS
=====

<The opening description of the file, as it was.>

# Index
- [Milestone 1](tasks/milestone-1.md) : Tasks 1 to 12, the first release.
- [Milestone 2](tasks/milestone-2.md) : Tasks 13 to 20, the knowledge base.
```

- The line says enough to choose the file without opening it: what it
  covers and its range, such as the task numbers, versions or dates.
- The files are listed in the order the content had. A log keeps the
  newest at the top.
- Keep the index up to date whenever a file under it is added, renamed or
  changes what it covers.
- New content goes into the file it belongs to, not into the index.

# Lean Files
A lean file is rolling. It holds what is current and relevant to the work
ahead, and nothing else. What it held before is in git if it is ever
needed.

Clean it up when its owner says to, and whenever it is above its limit.
Read it in full, then take each entry in turn and check it against the
project first: an entry is only as good as the last time it was true.

| The entry is | Then |
| :-- | :-- |
| No longer true. | Delete it. |
| Recorded elsewhere: in another file, the README or the git history. | Delete it. Leave a reference only where a reader would not find it. |
| Settled, and recorded nowhere else. | Move it to where the owner says such things go, then delete it here. |
| An account of how something was done. | Delete it. Keep only what the work ahead needs from it. |
| Still current. | Keep it, and condense it: fewer words, the same facts. |

- Never delete the only record of something that is still true. When
  there is nowhere to move it, keep it.
- When unsure, keep the entry and say so.
- Merge entries that say the same thing, and group what is left under the
  file's own headings.
- Report what was moved and what was deleted that the user might want
  back.

# Checks
- Every file that was split is still at its old path, as an index.
- Every line that was in a split file is in exactly one of its new files.
- Every link in an index resolves, and every file in the directory is in
  the index.
- No curated file is above its limit, and no lean file was split.
- Nothing was reworded in a file that was split, and nothing still true
  was lost from a lean file.
