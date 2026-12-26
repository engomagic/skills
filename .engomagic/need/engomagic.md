ENGOMAGIC NEED
==============

# Description

Need a collection of different skills that can be installed in various
harnesses, that provides for robust engineering, or can be used for light
weight project control for anything requiring general repository control,
and task and time management, or a knowledge base.

Skills need to be able to be used optionally, and can be mapped to related
MCPs, which are in a separate repository.

An agent harness core is being built, from which several harnesses are
made. The skills and plugins here need to be used across that range, and
in other harnesses too. Such a harness has RAG, a native knowledge base
and a programmed workflow, tailored to provide for engineering design and
development in a robust traceable manner that scales with project size and
maturity.

The skills are the portable form and work in any harness. In a harness
made from the core, what a skill does by instruction may be done by the
harness itself.

Skills should be able to be used independently, but may be dependent on
the other skills in the collection. There needs to be an entry point
`engo` skill, which serves as the core skill tying the skills in this
repo together, and stands in for such a harness where there is none.

The harness core is a separate project. The skills here give guidance
only, on how a harness, an extension or a plugin is made from it so that
it fits the collection.

Skills should be named `engo-*`, and the description should start with
'engo-* provides... . Use when...', making it easy to identify and use
these skills in different harnesses with flat lists.

The collection leans toward electronics hardware, FPGA and embedded
design, and related domains, but needs to be extendable for any
engineering domain.

It needs capabilities for the core workflow and project management, for
user and engineering documentation, for a knowledge base, for engineering
tools and design, and for self extension.

Additionally it needs to have a utilities category for diverse things such
as time management, slide generation and others. It is intended to be a
catch all for anything one wishes to add that seems in theme with the
collection or could be useful or interesting.

These skills need to be tested across different models and harnesses. An
objective of these skills is that they improve the performance of smaller
or cheaper models for these types of tasks. This needs to be measurable.

Software applications and mobile applications are left out, and may be a
future aspiration if there is interest. Software has all its own tools.
This is for all the other engineers that traditionally get left out, and
it leans initially to electronics hardware and embedded design because it
is a close cousin domain within engineering. Web is the exception, see
`/engo-web` in the Engineering Skills.

# Categories

The skills need to be divided into different categories. This is both to
help maintain and test them as they grow in number, and to aid in
separating them for use in a harness.

## Workflow

The workflow skills need to provide for the git workflow, and provide for
optional adapters to `forge app` applications such as GitHub and Gitlab.
They need to manage a local context state in an `.engomagic/` directory,
that contains the need, milestones, tasks, merge request notes, and
releases, committed with the project.

The workflow skills need to curate the `.engomagic/` context and to use
it as the project state reference in just a few flat files, with the
ability to expand to using files and directories should the project size
grow, and to only read what is needed and when.

The workflow skills need to manage projects and tasks and their commits in
a way that allows the user to define a need, plan milestones and tasks and
do them, with commits in a manner that allows easy review of the context
updates, design file changes and documentation changes in one easy review.

The workflow skills need to manage the project's releases and provide the
guard rails for merging. While this should work, the user is encouraged to
use a `forge app` or other program based protection if this is critical,
for instance in production.

In a harness made from the harness core, what these skills do may be done
by the harness itself. In any other harness they stand in for it.

## Documentation

The documentation skills category is separated out to give room for
expansion. Skills in this category produce user manuals, engineering
manuals, test reports, and systems engineering documentation intended for
publication and distribution. The idea is that documentation is produced
during the workflow, in parallel with the work being done that needs it.
When using these skills documentation should be optional, and when on,
automatic and in parallel with the current task, so that it is current
with the project state.

## Engineering

The engineering skills category provides for the systems engineering
process and traceability, and also for the skills needed to use
engineering tools to produce artifacts. The general guide here is that the
skills are named after tools, and the skills can use the knowledge base
skills to store or retrieve theory, component data sheets, and usage
manuals from vendors.

These tools need to be able to produce design artifacts ready for
validation and release for production.

In general skills in this category should be broad but use references. For
instance an `engo-vivado` skill manages design, test benches, builds,
timing, testing and debug all in one place, by having a skill referencing
files and MCPs for what is needed. In some cases these larger engineering
type skills may go on to become an `engo pack` extension for a harness.

## Knowledge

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

## Utilities

The utilities category contains skills for diverse things such as time
management, slide generation, a chess coach, and others. It is intended to
be a catch all for anything one wishes to add that seems in theme with the
collection or could be useful or interesting.

As a minimum it should contain a skill for using the time warrior and task
warrior CLI time management tools, recording tasks as they are set up for
action and times as they are actioned, in parallel with the workflow.

## Extension

The extensions category is for skills that provide for extending any
Engomagic skills, MCPs or harnesses by extensions, or anything used in the
ecosystem.

The idea is that if someone has a new tool or device, or even a utility
that they want to add, it can be made for them locally, and they can be
encouraged to publish and share it.

# Skills

The needed skills are summarized in the files below. In some cases the
name and description are given, with a summary which is not literal and
should be better designed during planning.

In other cases a simple summary is provided, and this summary may pertain
to a class of skills.

A skill marked `Not yet planned` is a sketch for a later milestone.

# Index
- [Workflow Skills](engomagic/workflow.md) : `engo`, `engo-workflow`, `engo-forge` and `engo-clarify`.
- [Documentation Skills](engomagic/documentation.md) : `engo-doco`, `engo-llmstxt` and the `engo-doco-*` converters.
- [Engineering Skills](engomagic/engineering.md) : `engo-syseng`, hardware interfacing, the tool skills such as `engo-vivado`, `engo-hdl`, `engo-devices`, `engo-freecad`, `engo-circuit` and `engo-kicad`, `engo-embedded-security`, `engo-ai`, `engo-ai-talk`, `engo-python`, `engo-dsp` and `engo-web`.
- [Knowledge Skills](engomagic/knowledge.md) : `engo-know`, `engo-rag`, `engo-logic` and `engo-curate`.
- [Utility Skills](engomagic/utilities.md) : `engo-timewar`, `engo-gimp` and `engo-drawio`.
- [Extension Skills](engomagic/extension.md) : `engo-extend`.
