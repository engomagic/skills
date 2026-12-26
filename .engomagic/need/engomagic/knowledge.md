KNOWLEDGE SKILLS
================

# /engo-know 

This the the core knowledge management skill, and it keeps knowledge in
.engomagic/know/

Essentially this skill needs to beable to take knowledge from text or pdfs
or web or other sources. It needs to catagorise it and it needs to store it.

In keeping with the organic growth theme it needs to use the engo-curate, but
as it growes use /engo-rag, and have the documents as the look up.

User are engoraged to store raw input data in a git ignored .knowledge/ 
directory, or elsewhere as specified the AGENTS file or with a custom local
skill that starts the project and calls engo.

<TODO>Theme emerging for user documentaiton about a start up skill with settings
they done want published in the AGENTS file</TODO>

There needs to be a read reference so other skills know how to read.

# /engo-rag

This skill needs assets and scripts, and can build a local docker pgvector
database. Working in conjunction with engo-know and engo-curate it needs
to store data as vectors and keep the index files so they can be read.

There needs to be a read reference so other skills know how to read.

<TODO>Theme emerging, that references in skills can be divided so other
skills only load what they need. For instance the skills that read knowlege
need only load the knowledge read andrag read is in use, and those skills
only load there curation and growth skills if needed.</TODO>

# /engo-logic

Uses the concepts from philosophy and argument and critical thinking to do
boolean reduction, and a validity check on text, and condense to:

+ General overview
+ What assertions have been made are they assumptions, statements or referenced
+ What is the line of logic created and does it resolve to be valid or invalid
+ What are the omissions, and other logical implications that are not stated

This can be used on any document, but can be useful for standards reduction
to aid with compliance, a check for documentation to be published, or that
which is used.

# /engo-curate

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
