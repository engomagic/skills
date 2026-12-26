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
and needs to be extendable for any engineering domain. The full
description is under Engomagic Description.

## Obo

The `obo` plugin's collection of skills needs to provide an operational
workflow for a business, club, organization or individual. It needs to
provide a workflow that is created dynamically, with data storage and the
capability to view that data. The full description is under Obo
Description.

# Index
- [Engomagic](need/engomagic.md) : The need for the `engomagic` plugin: its description, its categories and its skills, with one file for each category of skills.
- [Obo](need/obo.md) : The need for the `obo` plugin.

# Install

The skills need to be installable as Claude plugins, one for each plugin
in the repository, or using the vercel-labs/skills npx installer, for every
skill or for the skills of one plugin. MCPs are installed separately, but
where skills need them the documentation or installation method needs to
include this. A hosted install script that installs all the skills and
MCPs, or only those of one plugin, is desirable.

# Testing

The repository needs to implement a testing framework and the preferred example
is docs.harborframework.com (github harbor-framework/harbor), but a better
equivalent may be used so long as it can test skills across different models
with different harnesses with predefined evaluation prompts, and test cases. 

It does not need to be overly elaborate at first, but needs to operate
in an equivalent ways as to how Claude tests skills with different evaluation
cases but work with open router and isolated harness set ups.

For each skill there should be inputs as files and / or prompts or chains of
prompts and should be expected results with something objective that can be
assessed as having being complete.

The test automation scripts need to be controllable. Tests cost tokens so
running all tests should be rare, tests should be selectively run for a range
of models or harnesses and can be exuded if they require MCP calls to external
hardware, as that hardware may not be available.

Test results will be published using the internal documentation skills, but
the intent is to present them as a matrix for each skill with model and harness.

---

DRAFT NOTES:

This document is a draft. It starts well, but misses some key themes that
have emerged throghout this documents development, and it needs some refinement
for struture, and the inclusion of material where descriptions are to brief.

Be aware:

- There are TODO's, that highlight things that should be better included in the 
    initial description, and offer guidance as to how user documentation may
    highlight feature.

- Security Design (Embedded Security, System Security, ...) has been omittted
    and should be in the engineering skills.

- Hardware Interface (JTAG, SWD, Device Interfaces, ...) skills have not been
    properly defined. There is tension between how to divide device protocol,
    device internal control map, vendor tools for use of control, and common
    tools for use of control. This needs to be resolved.

- Human Interface (Embedded Interface, IoT Interface, ...) using the web and
    other software tools (see below) to write interface for user and 
    engineering diagnostics is not mentioned, there should be a skill for this.

- It is noted software applications and mobile applications seem to omitted
    here, and may be a future aspiration if there is interest, but software
    have all their own tools, this is for all the other engineers that 
    traditionally get left out, and it leans initially to electronics hardware
    and embedded design because its a close cousin domain within engineering.
