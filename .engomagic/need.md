NEED
====

# Description

Need a Collection of different skills that can be installed in various
harnesses that provides for robust engineering, or can be used for light weight
project control for anything requiring general repository control, and task and
time management, or a knowledge base.

Skills need to be able to use optionally and can be mapped to related MCPs, 
which are in a separate repository.

The purpose of these skills and related MCPs is to include them in a custom
harness with RAG and a native knowledge base and programmed workflow, tailored
to provide for engineering design and development in a robust traceable manner.

Skills should be able to be used independently, but may be dependent on the
other skills in the collection. There needs to be and entry point `engo` skill 
which serves as the core skill tying skills in this repo together, there by 
emulating the harness in its absence.

Skills should be named `engo-<thing>`, and the description should start with
'[Engomagic] thing provides... , use when...', making it easy to identify and 
use these skills in different harnesses with flat lists.

The collection leans toward electronics hardware, FPGA and embedded design,
and related domains, but needs to be extendable for any engineering domain.

It needs capabilities for the core workflow and project management, for
user and engineering documentation, for knowledge base building and standards
compliance, and of course for engineering tools and design.

Additionally it needs to have a utilities category for diverse things such as,
time management, slide generations, a chess coach, and others and is intended
to be a catch all for anything one wishes to add that seems in theme with the
collection or could be useful or interesting.

These skills needs to be tested across different models and harnesses. An
objective of these skills is that they improve performance of smaller or
cheaper models for these types of tasks. This needs to be measurable.

# Structure and Install

The skills need to be divided by category for:
- workflow
- engineering
- knowledge
- documentation
- utilities
- extend

The skills need to be installable as a single claude plugin, or usinf Vercel nxp
skills for other harnesses, where approprite include what is needed to aid
instasll for pi, opencoide, hermes, cursor and others.

The repository needs to implement Harbor or equivilent skills testing across
models with different hanesses with predefined evalusation promps, and test
cases.


# Categories

## Workflow

The workflow skills need to provide for the git workflow and its adapter to
`forge app` applications such as github and gitlab, and also manage a context
state in an `.engomagic/` directory that contains the need, milestones, tasks
and issues, merge request notes, and releases, committed with the project that
is in working. The use of `forge app` needs to be optional, a user can use a
local repository contect with or with out it.

The workflow skills include references to a systems engineering skill in the
engineering category that can be optioanly included to use a system,s
engineering traceability for a project.

The workflow skill needs to reference a documentation skill for generating 
skills, and a worflow reference that provides for a design and development
worflow with easy to review commit and branching structure, and controllable
releasew and deploy method and 

## Engineering

This category is for the 

- Workflow skills need to define how an agent and a human work on a project across
    sessions, preserve the local context and knowledge, control the git
    workflow and provide forge adaptors.

- Engineering skills for the systems engineering traceability, as well as 
    the ability to use engineering tools such as KiCad, Vivado, Yocto, FreeCad
    and others, to produce engineering artifacts for release or manufacturing.
    It needs to work in conjunction with the knowledge based skills and provide
    a mechanism to create store and reference, theory and datasheets and 
    vendor manuals.

- Extension Skills for adding other engineering domains skills to this 
  collection and linking any skills with a related MCP and the knowledge base.

- Documentation skills for producing user and engineering manuals.

- Knowledge base skills, divided into RAG and file context control for taking
    user input text and pdf's for vendor datasheets, applications notes,
    tool manuals and other theory or engineering standards, and to store this
    in a RAG vector table with index based text files indicating where relevant
    information is.

- Utility skills, for other assorted but useful skills such as time tracing,
    document or standards analysis and verification, and anything a helpful for
    content generation and would be needed by a general assistant.

# Needs

Knoledge:
+ Component and materieals datasheets
+ Vendors and tool manuals
+ Theory
+ Standards Compliance
+ Security Practices


## Workflow Skills

### engomagic-workflow 

When using the engomagic-workflow it needs to work with or without systems
engineering traceability, or documentation generation and its best to start 
without it for new projects and increase engineering rigor as required.

When using the engomagic-workflow it needs to be able to work with or without
a remote forge application and should preserve the release, merge request, 
milestone and issues that such an application such as GitHub or Gitlab would
provide, maintaining that context locally and providing for synchronization.

By default it needs to be in the simplest of setups and basically acts should
act as a general assistant, and task manager and is intended to be used in that
set up for many related non engineering related applications.

It needs to have settings control in the agents file for all of the
engomagic-<thing> skills, this together with those skills will emulate what a
custom harness could provide.

### engomagic-forge-adapters
name: engomagic-forge-adaptors
description: Use when settings 
References:
github - use the github cli or if needed custome MCP to read write github
gitlab - use the gitlab cli or if needed custome MCP to read write github

## Engineering Skills

### Vivado

name: vivado
description: Use when doing FPGA or FPGA SoC development for AMD/Xilinx devices for system set up, design and test bench validation, systhesising or layout, timing report analysis and pin and timing constraints, device hardware interfacing, debug cores and builds and hardware debugging.

References:
+ project-top
+ ip-repos
+ component-design-and-test
+ synthesis-and-build
+ timing-and-pin-constraints
+ hardware-interfacing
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

Skill:
This skill uses scripts and assests to create and manage Vivado projects and
ip repos. It can create and test bench in VHDL and Verilog, the preference
is VHDL for systhesised components and simple testbenchs and Verilog for
more board test benchs.

This skil uses a related MCP for hardware interfacing, the MCP scipts and 
skill work together to provide comlete FPGA-SoC System setup and debugginmg,
fabric design and heterongenious integrations.

The skill does not contain the SoC development, when that is needed
use the amd-petalinux skill.

### Other FPGA-SoC - [Expand for one skill for each]

Need similar skills to Vivado for quartus, Libero Lattice. Connecting out to their
relevent embedded SoC tools.

###

# Wish List
Things in this list can be removed as they are included above. This is a rough
idea list to choose from when planning development, made before this needs
Description.

The plan is to structure this differently such that a vivado skill will contain
references for all the things (new project, create component, simulate, build,
hardware test, debug) one may want to do with vivado.

- Circuit Design (Kicad, Ngspice, ...)
- Embedded Design (FPGA, Linux, RTOS, Bare Metal, AI, ...)
- Mechanic Design (Enclosures, Parts, ...)
- Security Design (Embedded Security, System Security, ...)
- Hardware Interface (JTAG, SWD, Device Interfaces, ...)
- Human Interface (Embedded Interface, IoT Interface, ...)
- Systems Engineering (Needs, Requirements, Tests, Traceability, Design, ...)
- Knowledge (Vendor Device Manuals, Vendor Tool Manuals, Theory, RAG, ...)
- Documentation (Systems Engineering, User, Manuals, Markdown Viewer...)
- Self Extension (Create Skills and MCPs)


## Circuit Design
 
- kicad-schematic
- kicad-sim
- ngspice-sim

## FPGA Development

- vivado-new
- vivado-top
- vivado-component
- vivado-sim
- vivado-build
- vivado-report
- vivado-hardware
- vivado-debug
- vivado-security

## CAD 3D Design
- freecad-enclosure
- freecad-part

## Documentation
- doc-needs
- doc-requirements
- doc-design
- doc-tests
- doc-eng-manual
- doc-user-manual
- doc-llmtxt
- drawio-block-diagram

## Systems Engineering
- eng-system
- eng-needs
- eng-requirements
- eng-design
- eng-test

## Self Extension
- extend-skills
- extend-mcps
- extend-rag
