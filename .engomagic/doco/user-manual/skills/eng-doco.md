eng-doco
========

The documents your project publishes, written from a brief and kept
current as the work is done.

# What It Is For
`eng-doco` writes user manuals, engineering manuals, systems
engineering documents and reports as structured markdown, and brings them
up to date when a task changes the project. It writes markdown only.
Converting a document to HTML, PDF or another format is not part of it.

It needs `eng-workflow`, and is used only when `doco` is `on`.

# Turning It On
Set `doco` to `on` in the `<engomagic>` block of your project's
`AGENTS.md`, see [Settings](../reference/settings.md). The agent
creates `.engomagic/doco/` and asks which documents the project is to
have. It does not start a document you did not ask for.

There is no setting for which documents are produced. The documents are
the directories in `.engomagic/doco/`.

# The Brief
Each document is a directory with a brief, `AGENTS.md`. The brief is
your statement of what the document is to be, and everything written in
the document follows it. The agent suggests one and writes what you
agree, and afterwards changes it only as you state or agree.

| Section | Holds |
| :-- | :-- |
| Kind | `user`, `tech`, `syseng` or `report`. |
| Reader | Who reads the document and what they already know. |
| Intent | What the reader is to be able to do or decide after reading it. |
| Tone | How it is to read. |
| Structure | Every section and page, in reading order. |
| Sources | The files of the project the document is written from. |
| Guidelines | Anything else you want followed. |

The directories and files of a document follow the Structure of its
brief.

# Kinds Of Document
| Kind | Is | Kept current |
| :-- | :-- | :-- |
| `user` | A user manual or online user documentation. | When a task ends. |
| `tech` | An engineering manual or other technical documentation. | When a task ends. |
| `syseng` | A selection of the systems engineering records, for publication. | At a release, or when you ask. |
| `report` | A test report, a trade off study or an experiment. | Not after it is issued. New work is a new report or revision. |

# How Pages Are Written
Every statement comes from your project's files. Nothing is written from
a guess: a page with no source yet holds only its title and the line
`To be written.`, and the agent tells you. A document describes the
project as it is now, for the reader in its brief.

# What It Does As You Work
| When | What it does |
| :-- | :-- |
| Start up | Reports the documents, their kinds, and the pages still to be written. |
| Planning | Says which documents the planned tasks are likely to change. |
| A task ends | Updates the pages the task affects, as a commit of its own. A new page or section is suggested, and added with your word. |
| A release | Checks every document against the project as released, and reports what is still to be written. It checks for a release candidate, and again for the release to production. |

# Systems Engineering Documents
The records in `.engomagic/syseng/` are the primary reference, and
turning `syseng` on does not create a document from them. A `syseng`
document is written only when you ask for one, because something is to be
published. The agent may offer it once.

When you ask for one you select what is published: which sections, all
the items or named groups, whether traceability is included and how far
it goes, and the commit or release it describes. Test reports are
generated only if you ask for them, as a summary in the document or as a
report of their own.
