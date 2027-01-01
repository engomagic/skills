NEED
====

# Description

Need a collection of skills for robust engineering, operations management
and other utilities, in a repository that collects and categorises them,
and tests and evaluates them across multiple models and harnesses.

It is a single collection of skills, offered either as a plugin for Claude
or with an npx install for everything else. The skills need to be
available across the board, for all harnesses.

The skills need to be divided into categories. The workflow skills are for
different types of workflow: `eng-workflow` for engineering and
`ops-workflow` for operations.

A skill's name needs to start with the prefix for what it serves: `eng`
for the engineering workflow and the engineering skills, `ops` for the
operations skills, `know` for the knowledge skills and `util` for the
utilities. A name needs to be unique across the repository.

Skills depend on each other in a chain, and this needs to be stated
simply. `eng-workflow` is the base. `eng-syseng` and `eng-doco`
depend on it, and skills defined later will depend on those. A skill keeps
its own records, separate from those of the skill it depends on.

The repository needs a test harness, see Testing.

## Engineering

The engineering skills need to provide a workflow for robust engineering.

It needs to take a project from a stated need, through planned milestones
and tasks, to reviewed merges and releases, keeping the project's context
in the repository so the work is traceable and carries from one session to
the next. Systems engineering traceability, generated documentation, a
knowledge base and skills for engineering tools need to be optional, so a
project can start with light weight control and grow to full rigor as it
needs it. It leans toward electronics hardware, FPGA and embedded design,
and needs to be extendable for any engineering domain.

## Operations

The operations skills need to provide an operational workflow for a
business, club, organization or individual. It needs to provide a workflow
that is created dynamically, with data storage and the capability to view
that data.

# Collection

Need a collection of different skills that can be installed in various
harnesses, that provides for robust engineering, or can be used for light
weight project control for anything requiring general repository control,
and task and time management, or a knowledge base.

Skills need to be able to be used optionally, and can be mapped to related
MCPs, which are in a separate repository.

An agent harness core is being built, from which several harnesses are
made. The skills here need to be used across that range, and
in other harnesses too. Such a harness has RAG, a native knowledge base
and a programmed workflow, tailored to provide for engineering design and
development in a robust traceable manner that scales with project size and
maturity.

The skills are the portable form and work in any harness. In a harness
made from the core, what a skill does by instruction may be done by the
harness itself.

Skills should be able to be used independently, but may be dependent on
the other skills in the collection. There needs to be an entry point
`eng` skill, which serves as the core skill tying the skills in this
repo together, and stands in for such a harness where there is none.

The harness core is a separate project, Embar, at
[engomagic/embar](https://github.com/engomagic/embar), and this repository
is used by it. The skills here give guidance
only, on how a harness, an extension or a plugin is made from it so that
it fits the collection.

Skills should be named with their prefix, as `eng-*`, `ops-*`, `know-*`
or `util-*`, and the description should start with
'<name> provides... . Use when...', making it easy to identify and use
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
`/eng-web` in the Engineering Skills.

# Skills

The needed skills are summarized in the files below. In some cases the
name and description are given, with a summary which is not literal and
should be better designed during planning.

In other cases a simple summary is provided, and this summary may pertain
to a class of skills.

A skill marked `Not yet planned` is a sketch for a later milestone.

# Index
- [Workflow Skills](need/workflow.md) : The workflow category, with `eng`, `eng-workflow`, `eng-forge`, `eng-clarify` and `ops-workflow`.
- [Documentation Skills](need/documentation.md) : The documentation category, with `eng-doco`, `eng-llmstxt` and the `eng-doco-*` converters.
- [Engineering Skills](need/engineering.md) : The engineering category, with `eng-syseng`, hardware interfacing, the tool skills such as `eng-vivado`, `eng-hdl`, `eng-devices`, `eng-freecad`, `eng-circuit` and `eng-kicad`, `eng-embedded-security`, `eng-ai`, `eng-ai-talk`, `eng-python`, `eng-dsp` and `eng-web`.
- [Knowledge Skills](need/knowledge.md) : The knowledge category, with `know`, `know-rag`, `know-logic`, `know-curate`, `know-obsidian` and `know-sqlite`.
- [Utility Skills](need/utilities.md) : The utilities category, with `util-timewar`, `util-gimp` and `util-drawio`.
- [Extension Skills](need/extension.md) : The extension category, with `eng-extend`.

# Install

The skills need to be installable as one Claude plugin, or using the
vercel-labs/skills npx installer for every other harness, for every skill
or for the skills chosen.

MCPs are kept in a separate repository and are installed separately. Where
skills need them the documentation or installation method needs to include
this. A hosted install script that installs all the skills and MCPs is
desirable.

# Testing

The repository needs to implement a testing framework. The preferred
example is docs.harborframework.com (github harbor-framework/harbor), but a
better equivalent may be used so long as it can test skills across
different models with different harnesses, with predefined evaluation
prompts and test cases.

It does not need to be overly elaborate at first, but needs to operate in
an equivalent way to how Claude tests skills with different evaluation
cases, and to work with OpenRouter and isolated harness set ups.

For each skill there should be inputs as files, prompts or chains of
prompts, and expected results with something objective that can be
assessed as having been completed.

The test automation scripts need to be controllable. Tests cost tokens, so
running all tests should be rare. Tests should be selectively run for a
range of models or harnesses, and can be excluded if they require MCP
calls to external hardware, as that hardware may not be available.

Test results will be published using the internal documentation skills.
The intent is to present them as a matrix for each skill, with model and
harness.

# README

The top README needs to be a light introduction, with a quick install and
links to all further documentation.

It needs to explain the documentation produced by this repo using its own
documentation skill, and link to it.

The bulk of it needs to be the skills: for each, its name, a truncated
description and a link, with icons for the harness and model combinations
it has been tested in, and the score. This front page needs to be kept up
to date, with links to the test results.

# Versions

The collection uses standard versioning with git tags. A version kept in a
file is added later, if it is needed.

# Licence and Contributing

The repository needs to be published under the MIT licence, and needs a
contributing guide.

# Clarifications

## 2026-12-26
- **Testing.** Which harnesses and models are the skills tested in? It
  is left undefined for now, and is defined in a test run. The work is
  iterative: a skill is needed, and it is tested for where it is intended
  to be used. A skill might have multiple test cases. This needs light
  rigor with traceability, and is an ongoing experiment. At certain
  release points, which skills have been tested in which harnesses and
  on which models can be tallied. Affects: Testing.

## 2026-12-27
- **Structure and names.** Is the repository one plugin or several? One,
  `engomagic`. The skills are a single collection, divided into
  categories, and a skill's prefix says what it serves: `eng`, `ops`,
  `know` or `util`. The need goes straight from this file to one file
  for each category. Affects: Description, Collection, Index, Install,
  Versions.
