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

# Engomagic Description

Need a Collection of different skills that can be installed in various
harnesses that provides for robust engineering, or can be used for light weight
project control for anything requiring general repository control, and task and
time management, or a knowledge base.

Skills need to be able to use optionally and can be mapped to related MCPs, 
which are in a separate repository.

The purpose of these skills and related MCPs is to include them in a custom
harness with RAG and a native knowledge base and programmed workflow, tailored
to provide for engineering design and development in a robust traceable manner,
that scales with project size and maturity.

Skills should be able to be used independently, but may be dependent on the
other skills in the collection. There needs to be and entry point `engo` skill 
which serves as the core skill tying skills in this repo together, there by 
emulating the harness in its absence.

Skills should be named `engo-*`, and the description should start with
'engo-* provides... . Use when...', making it easy to identify and use these
skills in different harnesses with flat lists.

The collection leans toward electronics hardware, FPGA and embedded design,
and related domains, but needs to be extendable for any engineering domain.

It needs capabilities for the core workflow and project management, and for
user and engineering documentation, and for a knowledge base, and for 
engineering tools and design, and for self extension.

Additionally it needs to have a utilities category for diverse things such as,
time management, and others, slide generations, and others and is intended
to be a catch all for anything one wishes to add that seems in theme with the
collection or could be useful or interesting.

These skills needs to be tested across different models and harnesses. An
objective of these skills is that they improve performance of smaller or
cheaper models for these types of tasks. This needs to be measurable.

# Engomagic Categories

The skills need to be divided into different categories, this is both to help
maintain and test them as they grow in number and to aid in separating them
for use in a custom harness.

## Workflow

The workflow skills need to provide for the git workflow, and provide for
optional adapters to `forge app` applications such as GitHub and Gitlab. They
need to manage a local context state in an `.engomagic/` directory, that
contains the need, milestones, tasks, merge request notes, and releases,
committed with the project.

The workflow skills need to curate the `.engomagic/` context and to used it as
as the project state reference in just a few flat files, with the ability to
expand to using files and directories should the project size grow, and how to
only read what is needed and when.  

The workflow skills need to manage projects and tasks and their commits in a
way that allows the user to define a need, plan milestones and tasks and do
them, with commits in a manner that allows easy review of the context updates,
design file changes and documentation changes in one easy review. 

The workflow skills need to manage the projects releases and provide the guard
rails for merging. While this should work the user is encouraged to use a
`forge app` or other program based protection if this is critical, for instance
in production.

Essentially these skills will be ported to a custom harness, but serve as the
emulation for that if working in a different harness.

## Documentation

The documentation skills category is separated out to give room for expansion.
Skills in this category produce user manual, engineering manuals, test reports,
and systems engineering documentation intended for publication and
distribution. The idea is that documentation is produced during the workflow in
parallel with the work being done that needs it. When using these skills
documentation should be optional and when on automatic and in parallel with
the current task, so that is current with the project state.

## Engineering

The engineering skills category provides for both the systems engineering 
process and traceability, but also the skills needed use engineering tools
to produce artifacts. The general guide here is that the skills are named 
after tools, and the skills can use the knowledge base skills to store or
retrieve theory, and component data sheets, and usage manuals from vendors.

These tools need to be able to produce design artifacts ready for validation
and release for production.

In general skills in this category should be broad but use references, for
instance an `engo-vivado` skill manages design, test benches, builds, timing,
testing and debug and hardware interfacing all in one place, by having a skill
referencing files and MCPs for what is needed. In some cases these larger
engineering type skills may go on to become an `engo pack` extension for the
custom harness.

## Knowledge

The knowledge skills category provides skills for the acquisition curating and
storage, and for search of technical information to be used when doing design 
and using engineering tools.

An issue in engineering is that local teams and projects have permission from
vendors to access certain information and references for use in design, and
also have lists of data for components and tech stacks and tools that they 
prefer to use in their designs.

These skills allow the user to load that into a maintained
`.engomagic/know/` directory as markdown index files that reference a RAG
database running locally, with docker to spin it up. This can be used as a
reference for the engineering skills, and is intended to be included in the
custom harness.

The categories for knowledge are:

+ Component and materials datasheets
+ Vendors and tool manuals
+ Theory
+ Standards Compliance
+ Security Practices

With Theory being the catch all for application notes, an anything custom
a user may which to store.

Some of these skills will also be ported to a custom harness, but serve as the
emulation for that if working in a different harness.

While at first this has a project scope, a method is needed to import knowledge
from another project, but eventually when in a custom harness there will need
to the ability to have a shared knowledge across teams and projects.

## Utilities

The utilities category contains skills for diverse things such as, time
management, slide generations, a chess coach, and others and is intended to be
a catch all for anything one wishes to add that seems in theme with the
collection or could be useful or interesting.

As a minimum it should contain a skill for using the time warrior and task
warrior CLI time management tools, and be recording tasks as they are set up
for action and times as they are actioned in a parallel with the workflow.

## Extension

The extensions category is for skills that provide for extending any
Engomagic skills, MCPs, or harnesses by extensions, or anything used
in the ecosystem.

The idea is that if someone has a new tool or device, or even a utility
that they want to add, it can be made for them locally, and they can
be encouraged to publish and share it.
# Engomagic Skills

The needed skills are summarized below, in some cases the name and description
is given, and a summary which is not literal, but should be better designed
during planning.

In other cases a simple summary is provides, and this summary may pertain
to a class of skills.

## Workflow Skills

### /engo 

name: engo
description: engo provides the entry point for the
engo-workflow skill, which emulates an engineering project workflow as if
was running in a custom harness. Use at the start of a new session or when
commanded to review the current project context and continue work on the
project. 

This skill needs to be told to that work is to continue in this project using
the engo-workflow skill and to call that. 

This skill serves as a bootstrap, and anything needed to emulate the harness is
not in the skill its self can be put here.

### /engo-workflow

name: engo-workflow
description: engo-workflow provides a task based workflow
maintaining an .engomagic/ project local context containing the need, plan,
notes, task, merge, and release files. Use this at the start of a session or
when commanded and throughout the project flow to curate those files and manage
the git workflow, commits, merges and releases.

These skills need to provide the core as described by the Workflow category.

When using the engo-workflow it needs to be able to work with or without
a remote forge application and should preserve the release, merge request, 
milestone and issues that such an application such as GitHub or Gitlab would
provide, maintaining that context locally and providing for synchronization.

Additionally this skill needs to manage the settings for options when using this
workflow.

The use of a `forge app` needs to be optional, a user can use a local
repository with or with out it, and this workflow provides for it in its
absence by default through the `.engomagic/` context. 

A distinction is made here that the project may have a local repository and a
remote origin, but that remote may or may not be a `forge app`. It may for
instance be a self hosted Gitolite or simpler which is the reason the local
context is maintained.  However the remote origin may be a `forge app`, but
even then those capabilities are not in use unless it is optionally turned on.

The workflow skills need to include a link to a `engo-syseng` systems
engineering skill in the engineering category that can be optionally used.
When used a separate `.engomagic/syseng/` context is maintained by that skill
and not the workflow. This is intended to provide optional systems engineering
traceability to the project.

The workflow skills need to include a link to a `engo-doco` documentation skill
in the documentation category that can be optionally used.  When used a
separate `.engomagic/doco/` context is maintained by that skill and not the
workflow. This is intended to provide optional user and engineering manuals
generation to the project.

When using the engo-workflow it needs to work with or without systems
engineering traceability, or documentation generation, or a forge, and it is 
best to start without any for new projects and to increase engineering 
rigor as required or as the project grows. 

The idea is projects can organically grow from an experiment with light
control, to being documented and to using full rigor as the project needs it.

For an existing project, it needs to to be able to set up the workflow and
local context from existing sources or a `forge app`.

By default it needs to be in the simplest of setups and basically acts should
act as a general assistant, and task manager and is intended to be used in that
set up for many related non engineering related applications.

This skill carries a lot and needs to be made light and split into reference 
files.

### /engo-forge

name: engo-forge
description: engo-forge provides for GitHub and Gitlab and similar
synchronization with the local .engomagic/ context. Use when populating the
local directory from a remote, or when updating a remote to reflect the local
context.

The main part of the skill needs to define how the local context is populated
from a remote and how it updates a remote, and when. It is an adaptor between
the local context and the forge API, but the local is modeled on Gitlab and
suits GitHub and should suit others. 

It needs read / write guard rails, but user must supply API keys and URLs as
below and should be encouraged to have appropriate key and branch permissions
in place.

The default environment variables are:
ENGO_FORGE_GITHUB_API_KEY
ENGO_FORGE_GITHUB_API_URL
ENGO_FORGE_GITLAB_API_KEY
ENGO_FORGE_GITLAB_API_URL

With the convention for others being:
ENGO_FORGE_[NAME]_API_KEY
ENGO_FORGE_[NAME]_API_URL

The user is engoraged to have a local skill or prompt which defines their
environment [NAMEs] in use to tell the agent what to use, is they have
multiple origins.

While the main body caries the adaptor instructions, the implementation is in a
reference, one per forge. 

References:
github-forge - use the GitHub cli or if needed custom MCP to read write GitHub
gitlab-forge - use the Gitlab cli or if needed custom MCP to read write Gitlab

### /engo-clarify

This skill needs to provide an interview for polishing the needs document.

Key to the surceased in a project is having a clearly defined need, and the 
better it is, then the better the project will be.

What is important here is the user needs to be enraged first to describe
verbosely their need, and this description in conjunction with the needs.md
kicks of a discussion where further clarifications are made, then a more formal
interview for clarification.

This skill reads the need document asks a bunch or clarification questions,
and places then in a # Clarifications section at the end. The questions need
to be structured into a few categories, with a few questions in each
and a multiple choice answer.

Once clarified the document ca be re written in a concise structured manner to
start the project from. 

## Documentation Skills

### /engo-doco

name: engo-doco
description: engo-doco provides documentation generation for user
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
    trade off studies, or experiments, the differentiate of a report is it has
    an objective, something is done and measured and there is a conclusion

### /engo-llmstxt

name: engo-llmstxt
description: engo-llmstxt provides documentation for llms to
consume using the llmstxt.org format..  Use this skill to convert documentation
in .engomagic/doco/<document> into the standard format to be consumed by llms
using your documentation.

This needs to use the standard to convert documents to <document>/llms.txt file
or files. Both the separate files and -full file needs to be supported.

### /engo-doco-pdf /engo-doco-astro /engo-doco-*

Essential one skill is needed for each conversion type. With the output in the
project context or elsewhere at the users discretion.

These will likely end up in a later milestone.

## Engineering Skills

### /engo-syseng for Systems Engineering

name: engo-syseng
description: engo-syseng provides traceability between formal
needs, requirements, design, and test specifications, in projects requiring
systems engineering rigor. Use when writing systems engineering documentation
and recording traceability between them. 

This skill needs to provide assets for the needs requirements design and test
templates and how to do systems engineering traceability and it needs to
follow the process when in use.

The context is in .engomagic/syseng/ its one document for each of needs,
requirements, design, test, traceability.

Like for the workflow this is curated and can expand to directories. But also
it can expand to an sqllite database file, right there in the context, to
provide traceability, and it expands as needed if the files and their links get
to unmanageable.

<TODO>
    Alter the workflow for better reference structure or git-workflow,
    project-workflow, settings, curate, assets.  Assets have the file templates,
    and curate referenced a engo-curate skill in Knowledge.

    Curate in workflow knows its files. engo-curate in knowledge tells it how and
    when to do the file expansion, and how to index the files and read them
    selectively.

    It is used by syseng and doco as well for their management.

    In the case of syseng going to sql, it still generates template files in its
    local context, that can be populated with data generated from the db, for
    keeping what is current in context, and this is still managed in accordance
    with engo-curate

    This not reflected in the current skills or the needs for those skills above.
</TODO>

### /engo-vivado and Other /engo-<embedded-tools>

The following description is provided for Vivado but other related tools 
should follow the same format, for example Qartus, Libero, cube and STM tools,
TI tools, Yocto (that will be a large one), and amd-petalinux and equivalent
for others, and Petalinux its self, maybe something for device trees.

The idea is to cover the full suite from bare metal with open source tools and
commercial tools and up to and including, embedded linux devices, and FPGA-SoC
devices indexed by vendor tools.

The intent is to start with Vivado and specify the others as they are
scheduled to be built.

Hardware interfacing is included here. See /engo-devices, which serves as the
entry point for hardware interfacing, but it is the convention that each 
tool will manage its own interfacing, and reference for using the device
can be kept in the knowledge.

name: engo-vivado
description: engo-vivado provides Vivado TCL interfacing for full
FPGA and FPGA-SOC project setup, component installation, component development,
synthesizing, layout, timing and pin constraints, timing analysis, and hardware
interfacing for programming testing and debug. Use when doing FPGA or FPGA SoC
development for AMD/Xilinx devices for project set up, design and test bench
validation, synthesizing or layout, timing report analysis and pin and timing
constraints, device hardware interfacing, debug cores and builds and hardware
debugging.

This skill uses TCL scripts and assets to create and manage Vivado projects and
ip repos, develop in them and hardware test and debug with them.

There is a separate /engo-hdl, skill that defines how VHDL and Verilog are
used, Tech Stack settings is where to define and overwrite it.

<TODO>Settings gets a tech stack section where all language preference and tool
preferences for this project are defined.</TODO>

This skill uses a related MCP for hardware interfacing, since hardware
interfacing requires deterministic control. The MCP and skill work together to
provide for complete FPGA-SoC System setup and debugging, fabric design and
heterogeneous design.

The skill does not include embedded software development that is handled by
the engo-amd-petalinux skill by default with other tools at the user
discretion The skill does not contain the SoC development, when that is needed
use the amd-petalinux skill.

References:
+ project-top
+ ip-repos
+ soc-setup
+ component-design-and-test
+ synthesis-and-build
+ timing-and-pin-constraints
+ hardware-interfacing
+ hardware-testing
+ hardware-debugging

Scripts:
TCL and bash scripts for controlling Vivado

Assets:
Vivado project template
IP repo template

Knowledge:
Can connect to the knowledge base context files and rag

Related MCP:
MCP server for hardware interfacing

### /engo-devices for board and device interfacing

name: engo-devices
description: engo-devices provides hardware interfacing to
electronics devices by looking up which tools can be used and referencing a
skill required. Use when considering using an embedded device that requires
hardware interfacing to load the appropriate skills.

Start by doing a web search, when something is learned about a class of devices
put them in the knowledge base file linking vendor, device and tool ecosystems
and link to the engo-<tool> skill needed.

The idea is we can pre populate the assets with some known ones, check there 
first then check the knowledge base, if needed do a web search and add it to 
the knowledge base.

If no skill exists, ask the user if they want to make one using the extend
capability. It could start small and script based for experimental testing in
real hardware strait away, but the user is encouraged to make an MCP because
these tools should be deterministic.

### /engo-freecad for Mechanical Enclosures and Component

Need skills that can use freecad to design enclosures as well as components
for PCB footprint 3d models for KiCad.

There can be a main skill, and references for components or enclosure or
others. 

Mechanical design is large and involves materials and physics and chemistry,
so while not in the initial scope there will need to be skills for types
of applications and tools those engineers use and the can extend and share.

<TODO>
    Include at the top description:

    Essentially we are building a philosophy of engineers who get this harness
    will build up their own knowledge context and tools, and can share it so
    this can become a central hub for the discipline. 

    Use this throughout when designing.
</TODO>

### /engo-circuit and /engo-kicad for Hardware Design

engo-circuit is intended to design in spice and simulate in ngspice. It can do
circuit design, based on a data sheet and knowledge so a SMPS for example,
or create a circuit in spice based on a data sheet and pin table.

It is called circuit as it it will have circuit theory refernces to the
knowledge base and use ngspice as a default simulator, but later we can add
LTSpice or others.

The circuits porduced here need to be able to be consumed by /engo-kicad
for schematic design and simulation.

engo-kicad can create projects make components and schematics by using the file
manipulation (which is really bad but untill we fork kicad and give it an api).

It would be nice if it could do the circuit validation etc.

It needs to be able to run the ngspice simulations, and assemble schematics
from the output of the engo-circuit.

As for PCB, it will start it, help with board dimensions and stack up, (in
conjunction with freecad outputs) and do the design rules set up, but stop at
giving the user the rats nest.

We need to state in the documentation that foot prints based on file manipulation
will be first, then layout-snippits, and a long term goal is PCBs.

The approach here could be to use points in 3d space for polygons, make a bunch
of snippet examples based on app notes and datasheets, and have whole of bunch
of polygon maps in 3d with labels for what they are. We also need examples for
route tuning and differential pars, a few frames of routing in different
directions so it knows how to interconnect. Eventually we may try training a
model on that, instead of brute forcing a bunch of PCB examples, we train
bottom up light weight each bit works, then train layer for connection. But
that is all future work, in documentation only as aspiration.

It might be best if we made a custom format for this 3d poligon data and for
the schematic definition, data and translate for the schematic and pcb design
for different vendor tools, and or Gerber's.

### /engo-ai for AI Skills MCPs and Harnesses and Models

These needed to be an opinionated set of tools for creating MCPs skills,
harnesses, and harness extensions, and plugin for existing tools, and eventually
for model development.

Opinionated because they are going to produce them in a manner tailored to the
ecosystem, and will be used by the extend skills

### engo-ai-talks

Need a skill that get set up lightweight local TTS and STT like for the knowedge
base and RAG this runs in docker and can be used by any instance harness
using this skill. (Security Issues)

### /engo-python

This needs to be about setting up python venvs and jupyter, and about how to
used a provided example to build up python for calculations and verifications
during design.

It is opinionated in that it is used by syseng during design to do design
calculations of any sort which can be stored in a design directory in syseng
local context.

The idea is it informs the other engineering skills so they can use that as a
reference for implantation and validation.

So essentially the syseng skill might be making design files describing a design
but it can also set up a design-python directory and include all calculations
there. The inputs and outputs can be documented and the implementation can
use this as the reference.

### /engo-dsp

This skill needs to provide for dsp modeling using python referencing /engo-python
it needs build up the knowledge base as new theory are learned and implement.

It might be given an example engomagic/dsp repo if it exists, but is intended
to provide modeling for design implementation and testing.

Reference may include:
+ OFDM
+ Chanalising
+ Digital Up and Down Conversion
+ cordics
+ receivers
+ generators
+ QAM
+ FFT processing an windowing
+ Radar detections
+ demodulation
+ range finding

But theory needs to remain in the knowledge context, here is where the python
implementations can be created.

### /engo-web and /engo-web-<framework> Full Stack Design

We need to start with engo-web-laravel, initally for php later other languages.

The /engo-web skill capture common elements across all frame works.

## Knowledge Skills

### /engo-know 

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

### /engo-rag

This skill needs assets and scripts, and can build a local docker pgvector
database. Working in conjunction with engo-know and engo-curate it needs
to store data as vectors and keep the index files so they can be read.

There needs to be a read reference so other skills know how to read.

<TODO>Theme emerging, that references in skills can be divided so other
skills only load what they need. For instance the skills that read knowlege
need only load the knowledge read andrag read is in use, and those skills
only load there curation and growth skills if needed.</TODO>

### /engo-logic

Uses the concepts from philosophy and argument and critical thinking to do
boolean reduction, and a validity check on text, and condense to:

+ General overview
+ What assertions have been made are they assumptions, statements or referenced
+ What is the line of logic created and does it resolve to be valid or invalid
+ What are the omissions, and other logical implications that are not stated

This can be used on any document, but can be useful for standards reduction
to aid with compliance, a check for documentation to be published, or that
which is used.

### /engo-curate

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

## Utility Skills

### /engo-timewar 

Need to implement task warrior and time warrior CLI usage. This can be used
to track project tasks by categoy and times with notes.

The idea here is if a user is using this in their system tasks can set up
and both the user and the agent can record their times. It would be nice to
see both a human and bot metric, to see the balance of work, also a future
desirable is the recording of tokens, so a user can see to a milesone, their
time, teir agents time and their agents tokens, but that might be a differnt skill.

If the user already has a tracking method that is fine, but if not offer to
install and figure with a ~/.engo-timewar on their system that points to
.engomagic/time/ directory where the data is kept for this application. A
user can do this on a per project basis, and if they find its in use on
multiple systems, they may wish to combine them locally later.

### /engo-gimp

Need a skill for using gimp over the command line for image manipulation. This
is general purpose but useful for documentation.

### /engo-drawio

Need a skill for producing drawio diagrams, general purpose, but useful for
design and documentation.

## Extension Skills

### /engo-extend 

Need a skill for creating opinionated MCPs and skills, and harnesses and 
extension for the Engomagic AI ecosystem.

It uses the engineering design skills to actually implement, but this skill
holds what is needed when adding a new feature to any part of the ecosystem
so it can integrate well.

For instance engineers wanting to use this can add skills their tools. 

Also guidance for making a harness that uses the basic workflow, knowledge and
perhaps documentation, but is intended for a completely different application,
and is father customized.

It is the intent to use this to make the custom harness using these skills.

# Obo Description

The `obo` plugin needs to provide an operational workflow for a business,
club, organization or individual.

The workflow needs to be created dynamically, to suit whoever is using it,
and needs to come with data storage and the capability to view the data.

Its skills are named `obo` and `obo-*`, in categories of its own.

<TODO>The Obo categories and skills are to be described here.</TODO>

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
