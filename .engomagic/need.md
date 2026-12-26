NEED
====

# Description

Need a repository for collecting and categorising skills, and for testing
and evaluating them across multiple models and harnesses.

The skills need to be divided by plugins, and by categories within those
plugins. The default plugin is for the Engomagic skills. Each plugin needs
to be installable on its own.

A skill's name needs to start with the prefix of its plugin, `engo` for
the `engomagic` plugin and `obo` for the `obo` plugin, and to be unique
across the repository.

Skills depend on each other in a chain, and this needs to be stated
simply. `engo-workflow` is the base. `engo-syseng` and `engo-doco`
depend on it, and skills defined later will depend on those. A skill keeps
its own records, separate from those of the skill it depends on.

## Engomagic

The `engomagic` plugin's collection of skills needs to provide a workflow
for robust engineering.

It needs to take a project from a stated need, through planned milestones
and tasks, to reviewed merges and releases, keeping the project's context
in the repository so the work is traceable and carries from one session to
the next. Systems engineering traceability, generated documentation, a
knowledge base and skills for engineering tools need to be optional, so a
project can start with light weight control and grow to full rigor as it
needs it. It leans toward electronics hardware, FPGA and embedded design,
and needs to be extendable for any engineering domain. The full need is in
[need/engomagic.md](need/engomagic.md).

## Obo

The `obo` plugin's collection of skills needs to provide an operational
workflow for a business, club, organization or individual. It needs to
provide a workflow that is created dynamically, with data storage and the
capability to view that data. The full need is in
[need/obo.md](need/obo.md).

# Index
- [Engomagic](need/engomagic.md) : The need for the `engomagic` plugin: its description, its categories and its skills, with one file for each category of skills.
- [Obo](need/obo.md) : The need for the `obo` plugin: its description, its categories and its skills.

# Install

The skills need to be installable as Claude plugins, one for each plugin
in the repository, or using the vercel-labs/skills npx installer, for every
skill or for the skills of one plugin.

MCPs are kept in a separate repository and are installed separately. Where
skills need them the documentation or installation method needs to include
this. A hosted install script that installs all the skills and MCPs, or
only those of one plugin, is desirable.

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
file for each plugin is added later, if it is needed.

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
