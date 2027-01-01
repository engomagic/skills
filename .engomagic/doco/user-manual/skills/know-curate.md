know-curate
===========

How files of context are kept small enough to read.

# What It Is For
An agent reads files to know where a project is up to, and a file that
only grows costs more each session. `know-curate` holds the rules for
reading only what the work needs, splitting a file that has grown, and
keeping a rolling file current.

The other Engomagic skills use it to manage their files. It also works on
any set of markdown files: ask the agent to curate them and say which
files and what kind each is.

It needs no other skill. When it is not installed, `eng-workflow` uses
a copy of the same rules that it holds itself, and carries on.

# Kinds Of File
| Kind | Is | When it grows |
| :-- | :-- | :-- |
| Expanding | A record that is added to and kept, such as task descriptions. | It is split. |
| Log | Entries with the newest at the top, such as release notes. | It is split by period or group, oldest first. |
| Index | What an expanding file becomes once it is split. | Its files are split, not the index. |
| Lean | A rolling file that holds only what is current, such as session notes. | It is never split. It is cleaned up. |

The limit is 500 lines unless the owner of the file says otherwise.

# Splitting A File
A file above its limit stays where it is and becomes an index, so
everything that names the file still finds it. Its content moves into
files in a directory of the same name beside it, split on logical
boundaries such as one file for each milestone:

```markdown
TASKS
=====

# Index
- [Milestone 1](tasks/milestone-1.md) : Tasks 1 to 12, the first release.
- [Milestone 2](tasks/milestone-2.md) : Tasks 13 to 20, the knowledge base.
```

Moving text is not editing it: nothing is reworded, reordered or dropped
in a split.

# Lean Files
A lean file holds what is current and relevant to the work ahead. Its
history is in git. When it is cleaned up, each entry is checked against
the project: what is no longer true or is recorded elsewhere is deleted,
what is settled is moved to where it belongs, and what is still current
is kept and condensed. The agent reports what was moved or deleted that
you might want back, and never deletes the only record of something that
is still true.

In `eng-workflow`, `notes.md` is the lean file, and it is cleaned up
at the end of each task.

# When It Happens
Sizes are checked at the end of a piece of work, never in the middle of
one. In `eng-workflow` that is when a task ends.
