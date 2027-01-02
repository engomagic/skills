---
name: eng-doco
description: eng-doco provides documentation generation for user manuals, engineering manuals, test reports, systems engineering documentation and any documentation a project will publish, in a user defined structured markdown format, for projects that use the eng-workflow skill. Keeps the documentation in .engomagic/doco/ and brings it up to date as tasks are planned, completed and released, with or without systems engineering in use. Use when writing documentation for a project to produce the markdown files, when the <engomagic> settings in the project's AGENTS.md have doco set to on, when a project has an .engomagic/doco/ directory, when the eng-workflow skill hands over at start up, planning, ending a task or a release, and when the user asks to turn documentation on.
---

ENGOMAGIC DOCUMENTATION
=======================

Produces the documents a project publishes, such as user manuals,
engineering manuals, systems engineering documents and reports, as
structured markdown, and keeps them current with the project as the work
is done.

It writes markdown only. Converting a document to HTML, PDF or another
format is not part of this skill.

# Reference Files
Read the reference for a document's kind before starting or changing it.

- [references/doco-user.md](references/doco-user.md) : Use when the document is a user manual or online user documentation.
- [references/doco-tech.md](references/doco-tech.md) : Use when the document is an engineering manual or other technical documentation.
- [references/doco-syseng.md](references/doco-syseng.md) : Use when the document presents the systems engineering records and their traceability.
- [references/doco-report.md](references/doco-report.md) : Use when the document is a report: a test report, a trade off study or an experiment.

The layout of each file is its file in `assets/`.

# Requires
The `eng-workflow` skill, in use in the project. This skill extends
that workflow and does not work without it.

The `eng-syseng` skill is not required. When `syseng` is `on` this skill
reads `.engomagic/syseng/` and never writes to it.

The records in `.engomagic/syseng/` are the primary reference and are
not rewritten as a document. Turning `syseng` on does not create a
systems engineering document. One is written only for publication, when
the user asks for it. It can be offered, once, and is not started until
the user accepts.

# Settings
Read from the `<engomagic>` block in the project's `AGENTS.md`. The
user sets them. Never change one on your own.

- `doco`, `off` or `on`. This skill is only used when it is `on`.

There is no setting for which documents are produced. The documents are
the directories in `.engomagic/doco/`, and what each is to be is in its
own brief.

# Files
All in `.engomagic/doco/`, which this skill owns.

```text
.engomagic/doco/
├── index.md              The documents, one line for each.
└── <document>/           One directory for each document.
    ├── AGENTS.md         The brief: what the document is to be.
    ├── index.md          The front page of the document.
    └── <section>/        One directory for each section that has pages.
        └── <page>.md
```

- `<document>`, `<section>` and `<page>` are short names in lowercase
  with hyphens, e.g. `user-manual/introduction/quick-start.md`.
- The directories and files follow the Structure in the document's brief,
  in both directions: a page in the brief has a file, and a file is in
  the brief.
- A document with only a few pages has no section directories.
- This skill writes nothing in `need.md`, `plan.md`, `tasks.md` or
  `.engomagic/syseng/`, and adds no lines to a task.

# The Brief
Each document has a brief, `AGENTS.md` in its directory. It is the
user's statement of what the document is to be, and everything written in
the document follows it.

| Section | Holds |
| :-- | :-- |
| Kind | `user`, `tech`, `syseng` or `report`. It selects the reference file. |
| Reader | Who reads the document and what they already know. |
| Intent | What the reader is to be able to do or decide after reading it. |
| Tone | How it is to read, e.g. plain and direct, second person. |
| Structure | Every section and page, in reading order, with one line on what each covers. |
| Sources | The files of the project the document is written from. |
| Guidelines | Anything else the user wants followed: terms, formats, what to leave out. |

- The user states what goes in the brief. Suggest the defaults of the
  kind's reference, and write what they agree.
- Change the brief only as the user states or agrees. Never change it to
  match what was written.
- Read the brief in full before writing or changing any page of its
  document.

# Writing
- **From the sources.** Every statement comes from the project's files:
  what is built, the README, the need, the context and, when `syseng` is
  `on`, the systems engineering records. Never write from a guess.
- **What cannot be written yet.** A page with no source yet holds only
  its title and the line `To be written.`. Say so in the report.
- **For the reader.** Write what the reader in the brief needs, in the
  order they need it. Leave out how the project was built, task numbers,
  milestones and dates, unless the kind's reference says otherwise.
- **The present.** A document describes the project as it is now. What
  is planned and not built is left out, or marked plainly as planned.
- **One place.** A fact is stated on one page, and other pages link to
  it. Links between pages are relative, so the document can be moved.
- **Each page** starts with its title and a short opening that says what
  the page covers.
- **Published.** The documents are for publication. Nothing private to
  the project, such as secrets, internal names or paths outside the
  repository, goes in one.

# Starting A Document
1. **Ask** what the document is, who reads it and what it is for. Settle
   its kind and a name for its directory.
2. **Read** the reference for the kind.
3. **Suggest** the brief, with the default structure of the kind fitted to
   the project, and agree it with the user before writing a page.
4. **Create** the directory with its brief, from
   [assets/AGENTS.md](assets/AGENTS.md), and add the document to
   `.engomagic/doco/index.md`.
5. **Write** the pages from the sources, the front page last.
6. **Review.** The user reviews the document. Change what they ask.

# Hand Over Points
The `eng-workflow` skill hands over to this skill at these points,
after the `eng-syseng` skill when both are on.

| Point | This skill does |
| :-- | :-- |
| Start up | Reads `.engomagic/doco/index.md` and the opening of each brief. Reports the documents, their kinds, and the pages that are still `To be written.`. |
| Planning | Says which documents the planned tasks are likely to change, and whether a planned task calls for a document that does not exist. Adds nothing to the plan. |
| Ending a task | Brings the documents up to date with what the task changed, see Bringing Up To Date. What it changes is one commit, made by the workflow. |
| Release | Checks every document against the project as released, brings up to date what is not, and reports the documents and what is still to be written, for the user's review of the release. Changes nothing in `releases.md`. |

- A release to production is a release. The hand over is made for the
  release candidate and again for production.
- A page that is `To be written.` is reported. It does not stop a task.
  Whether it stops a release is the user's decision.
- When there is nothing to change, say so. Do not make a change to have
  one.
- A document of kind `syseng` or `report` is not changed at the end of a
  task. Its reference says when it is brought up to date.

## Bringing Up To Date
1. List what the task changed, `git diff --stat <parent>...HEAD`, and
   read its summary in `notes.md`.
2. For each document, read its brief. Where a changed file is one of its
   Sources, or the change is something its reader needs, find the pages
   it affects.
3. Change those pages. Write a page that was `To be written.` when its
   source now exists.
4. Where the change calls for a new page or section, suggest it. Add it
   to the Structure of the brief, and write it, with the user's word. In
   a batch, write it and report it.
5. Check the front page and the links still hold.

# Turning On
The user sets `doco` to `on`. When it is on and there is no
`.engomagic/doco/`:

1. Create `.engomagic/doco/index.md` from
   [assets/index.md](assets/index.md).
2. Ask the user which documents the project is to have, and start each
   one, see Starting A Document. Do not start a document nobody asked for.
   When `syseng` is `on`, a systems engineering document for publication
   can be offered here. It is not started unless the user asks for it.
3. In a project that is already running, write from what is built now.
   The rest follows as tasks end.

When `doco` is set to `off`, stop updating the documents. Nothing is
deleted without the user's word.

# Managing The Files
The files grow. They are read and split by the rules of the
`know-curate` skill. If it is not available, read
`references/curate-ref.md` in the `eng-workflow` skill, which holds
the same rules.

| File | Kind | Splits |
| :-- | :-- | :-- |
| `.engomagic/doco/index.md` | Index | Never. |
| A brief | Lean | Never. |
| A page | Expanding | Into pages of its own section, each added to the Structure of the brief. |

- The limit is 500 lines for each.
- Read the index, then the brief of the document in hand, then only the
  pages the work needs.
- A page is split for its reader, on the topics it covers, not only for
  its length.

# Checks
- Every document in `.engomagic/doco/` is in the index, and has a brief.
- Every page in a brief's Structure has a file, and every file is in the
  Structure.
- Every link between pages resolves.
- No brief was changed without the user's word.
- Nothing was written in `need.md`, `plan.md`, `tasks.md` or
  `.engomagic/syseng/`.
- Nothing in a document contradicts the project's files.
