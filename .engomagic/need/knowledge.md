KNOWLEDGE SKILLS
================

# Description

The knowledge skills category provides skills for the acquisition,
curating and storage, and for search, of technical information to be used
when doing design and using engineering tools.

An issue in engineering is that local teams and projects have permission
from vendors to access certain information and references for use in
design, and also have lists of data for components and tech stacks and
tools that they prefer to use in their designs.

These skills allow the user to load that into a maintained
`.engomagic/know/` directory, as markdown index files that reference a
RAG database running locally, with docker to spin it up. This can be used
as a reference for the engineering skills, and is intended to be included
in harnesses made from the harness core.

The categories for knowledge are:

+ Component and materials datasheets
+ Vendors and tool manuals
+ Theory
+ Standards Compliance
+ Security Practices

With Theory being the catch all for application notes, and anything custom
a user may wish to store.

In a harness made from the harness core, what some of these skills do may
be done by the harness itself. In any other harness they stand in for it.

While at first this has a project scope, a method is needed to import
knowledge from another project. Eventually, in a harness made from the
core, there will need to be the ability to have shared knowledge across
teams and projects.

# /know

This the the core knowledge management skill, and it keeps knowledge in
.engomagic/know/

Essentially this skill needs to be able to take knowledge from text or pdfs
or web or other sources. It needs to categorise it and it needs to store it.

In keeping with the organic growth theme it needs to use the know-curate, but
as it grows use /know-rag, and have the documents as the look up.

Users are encouraged to store raw input data in a git ignored .knowledge/ 
directory, or elsewhere as specified the AGENTS file or with a custom local
skill that starts the project and calls eng.

There needs to be a read reference so other skills know how to read.

# /know-rag

This skill needs assets and scripts, and can build a local docker pgvector
database. Working in conjunction with know and know-curate it needs
to store data as vectors and keep the index files so they can be read.

There needs to be a read reference so other skills know how to read.

# /know-logic

Uses the concepts from philosophy and argument and critical thinking to do
boolean reduction, and a validity check on text, and condense to:

+ General overview
+ What assertions have been made are they assumptions, statements or referenced
+ What is the line of logic created and does it resolve to be valid or invalid
+ What are the omissions, and other logical implications that are not stated

This can be used on any document, but can be useful for standards reduction
to aid with compliance, a check for documentation to be published, or that
which is used.

# /know-curate

This skill needs to provide for groth from flat files to a directory structure.

With a standard indexing format it provides:
+ How to start with a flat file system and expand to directories and index
    files and when
+ How to index and read selectively so as not to burden the context but keep 
    what is relevant for this session
+ If a specific file is marked as `lean` as .engomagic/notes.md, by another
    skill, then the guidance for removing references to things captured elsewhere
    and condensing what exists, in preparation for it to continue, the idea
    is that lean files are rolling, their history is in git if ever needed,
    they instead should be current and relevant and not exceed ~500ish lines,
    or a better flexible or configurable value.

# /know-obsidian

Not yet planned.

Need an Obsidian vault as a knowledge source, for the operations workflow.

# /know-sqlite

Not yet planned.

Need SQL as a backup of the vault, and one that is speedier for tokens.
