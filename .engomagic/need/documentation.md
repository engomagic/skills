DOCUMENTATION SKILLS
====================

# Description

The documentation skills category is separated out to give room for
expansion. Skills in this category produce user manuals, engineering
manuals, test reports, and systems engineering documentation intended for
publication and distribution. The idea is that documentation is produced
during the workflow, in parallel with the work being done that needs it.
When using these skills documentation should be optional, and when on,
automatic and in parallel with the current task, so that it is current
with the project state.

# /eng-doco

name: eng-doco
description: eng-doco provides documentation generation for user
manuals, engineering manuals, test reports, systems engineering documentation
and any documentation a project will publish, in a user defined structured
markdown format. Use when writing documentation for a project to produce the
markdown files.

This skill uses the .engomagic/doco/ directory in it it has one directory per
document, and an AGENTS file defining the structure intent and tone for the
document. For instance, for online documentation, there maybe an Overview page
and a Quickstart page in a Introduction section, and other pages in a
Features section, and the directory and file structure should reflect that. Or
it might be for a document report, but the user states what is needed for each
document here. Note transformation to HTML or PDF or anything else is out of
scope for this skill and uses separate skills for that.

What is in scope is the document types, and it keeps them as reference files.
The idea is for every new structure there is a reference file for instance:

references:
+ doco-user - User manuals, for online documentation, or other.
+ doco-tech - Engineering manuals, or technical documentation
+ doco-syseng - Generating systems engineering and traceability documentation
+ doco-report - Test reports for systems engineering documentation, or
    trade off studies, or experiments, what differentiates a report is that it has
    an objective, something is done and measured and there is a conclusion

# /eng-llmstxt

Not yet planned.

name: eng-llmstxt
description: eng-llmstxt provides documentation for llms to
consume using the llmstxt.org format..  Use this skill to convert documentation
in .engomagic/doco/<document> into the standard format to be consumed by llms
using your documentation.

This needs to use the standard to convert documents to <document>/llms.txt file
or files. Both the separate files and -full file needs to be supported.

# /eng-doco-pdf /eng-doco-astro /eng-doco-*

Not yet planned.

Essentially one skill is needed for each conversion type. With the output in the
project context or elsewhere at the users discretion.

These will likely end up in a later milestone.
