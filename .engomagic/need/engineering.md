ENGINEERING SKILLS
==================

# Description

The engineering skills category provides for the systems engineering
process and traceability, and also for the skills needed to use
engineering tools to produce artifacts. The general guide here is that the
skills are named after tools, and the skills can use the knowledge base
skills to store or retrieve theory, component data sheets, and usage
manuals from vendors.

These tools need to be able to produce design artifacts ready for
validation and release for production.

In general skills in this category should be broad but use references. For
instance an `eng-vivado` skill manages design, test benches, builds,
timing, testing and debug all in one place, by having a skill referencing
files and MCPs for what is needed. In some cases these larger engineering
type skills may go on to become an extension pack for a harness.

# /eng-syseng for Systems Engineering

name: eng-syseng
description: eng-syseng provides traceability between formal
needs, requirements, design, and test specifications, in projects requiring
systems engineering rigor. Use when writing systems engineering documentation
and recording traceability between them. 

This skill needs to provide assets for the needs requirements design and test
templates and how to do systems engineering traceability and it needs to
follow the process when in use.

The context is in .engomagic/syseng/, with one document for each of needs,
requirements, design, tests, test reports and traceability.

Like for the workflow this is curated and can expand to directories. It uses
the know-curate skill in Knowledge for that, as the workflow and eng-doco do:
know-curate says how and when to do the file expansion, and how to index the
files and read them selectively.

It works at the rigor level set for the project in the settings. Items that
are agreed can be locked. It keeps its own records, and is not linked to the
tasks and milestones of the workflow.

Add on skills that build on eng-syseng, and keep their own records separate
from it, are an aspiration and out of scope for now:
+ One grows the requirements traceability into SQL when the files and their
    links get too unmanageable. It still generates files in its local context,
    populated with data from the database, for keeping what is current in
    context, and these are still managed in accordance with know-curate.
+ One takes Python models into the design files, see /eng-python.

# Hardware Interfacing

There needs to be protocol interfacing and vendor device interfacing.

Each interface type gets an MCP of its own, since hardware interfacing
requires deterministic control. To start with these are JTAG, SWD, serial
(UART) and bus adapters (I2C, SPI). The MCPs are in a separate repository.

How the vendor device interfacing is divided, as modules in those MCPs or as
skills, is a design decision that requires research into how vendors are
doing it. The tension is between how to divide device protocol, device
internal control map, vendor tools for use of control, and common tools for
use of control.

A tool skill covers design, build and analysis. Anything that touches
hardware, such as programming, test and debug, goes through the MCP for the
interface type.

# /eng-vivado and Other /eng-<embedded-tools>

Not yet planned.

The following description is provided for Vivado but other related tools 
should follow the same format, for example Qartus, Libero, cube and STM tools,
TI tools, Yocto (that will be a large one), and amd-petalinux and equivalent
for others, and Petalinux its self, maybe something for device trees.

The idea is to cover the full suite from bare metal with open source tools and
commercial tools and up to and including, embedded linux devices, and FPGA-SoC
devices indexed by vendor tools.

The intent is to start with Vivado and specify the others as they are
scheduled to be built.

Hardware interfacing is done through the MCP for the interface type, see
Hardware Interfacing. /eng-devices serves as the entry point for it, and
reference for using the device can be kept in the knowledge.

name: eng-vivado
description: eng-vivado provides Vivado TCL interfacing for full
FPGA and FPGA-SOC project setup, component installation, component development,
synthesizing, layout, timing and pin constraints, timing analysis, and hardware
interfacing for programming testing and debug. Use when doing FPGA or FPGA SoC
development for AMD/Xilinx devices for project set up, design and test bench
validation, synthesizing or layout, timing report analysis and pin and timing
constraints, device hardware interfacing, debug cores and builds and hardware
debugging.

This skill uses TCL scripts and assets to create and manage Vivado projects and
ip repos, develop in them and hardware test and debug with them.

There is a separate /eng-hdl, skill that defines how VHDL and Verilog are
used, Tech Stack settings is where to define and overwrite it.

This skill uses the MCP for the interface type for hardware interfacing,
since hardware interfacing requires deterministic control. The MCP and skill work together to
provide for complete FPGA-SoC System setup and debugging, fabric design and
heterogeneous design.

The skill does not include embedded software development that is handled by
the eng-amd-petalinux skill by default with other tools at the user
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
The MCP servers for the interface types it uses

# /eng-hdl

Not yet planned.

This skill needs to provide how to write for an FPGA in Verilog or VHDL. It
needs to be extendable to the C HDL implementations.

# /eng-amd-petalinux

Not yet planned.

This skill is for the special PetaLinux that AMD uses for its Xilinx and
other products. Normal PetaLinux is a sibling skill, and so is Yocto.

# /eng-devices for board and device interfacing

Not yet planned.

name: eng-devices
description: eng-devices provides hardware interfacing to
electronics devices by looking up which tools can be used and referencing a
skill required. Use when considering using an embedded device that requires
hardware interfacing to load the appropriate skills.

Start by doing a web search, when something is learned about a class of devices
put them in the knowledge base file linking vendor, device and tool ecosystems
and link to the eng-<tool> skill needed, and to the MCP for the interface
type.

The idea is we can pre populate the assets with some known ones, check there 
first then check the knowledge base, if needed do a web search and add it to 
the knowledge base.

If no skill exists, ask the user if they want to make one using the extend
capability. It could start small and script based for experimental testing in
real hardware strait away, but the user is encouraged to make an MCP because
these tools should be deterministic.

# /eng-freecad for Mechanical Enclosures and Component

Not yet planned.

Need skills that can use freecad to design enclosures as well as components
for PCB footprint 3d models for KiCad.

There can be a main skill, and references for components or enclosure or
others. 

Mechanical design is large and involves materials and physics and chemistry,
so while not in the initial scope there will need to be skills for types
of applications and tools those engineers use and the can extend and share.

# /eng-circuit and /eng-kicad for Hardware Design

Not yet planned.

eng-circuit is intended to design in spice and simulate in ngspice. It can do
circuit design, based on a data sheet and knowledge so a SMPS for example,
or create a circuit in spice based on a data sheet and pin table.

It is called circuit as it it will have circuit theory references to the
knowledge base and use ngspice as a default simulator, but later we can add
LTSpice or others.

The circuits produced here need to be able to be consumed by /eng-kicad
for schematic design and simulation.

eng-kicad can create projects make components and schematics by using the file
manipulation (which is really bad but until we fork kicad and give it an api).

It would be nice if it could do the circuit validation etc.

It needs to be able to run the ngspice simulations, and assemble schematics
from the output of the eng-circuit.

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

It might be best if we made a custom format for this 3d polygon data and for
the schematic definition, data and translate for the schematic and pcb design
for different vendor tools, and or Gerber's.

# /eng-ai for AI Skills MCPs and Harnesses and Models

Not yet planned.

These needed to be an opinionated set of tools for creating MCPs skills,
harnesses, and harness extensions, and plugin for existing tools, and eventually
for model development.

Opinionated because they are going to produce them in a manner tailored to the
ecosystem, and will be used by the extend skills.

For harnesses this is guidance only, on making one from the harness core,
which is a separate project.

# /eng-ai-talk

Not yet planned.

Need a skill that sets up lightweight local TTS and STT on a system, if it
can. It checks what the system has, sets them up directly on the system where
it is able to run them, and says so plainly where it is not. It can then be
used by any harness instance using this skill. There are security issues to
consider.

# /eng-python

Not yet planned.

This needs to be about setting up python venvs and jupyter, and about how to
used a provided example to build up python for calculations and verifications
during design.

It is opinionated in that it is used during design to do design calculations
of any sort.

The idea is it informs the other engineering skills so they can use that as a
reference for implementation and validation. The inputs and outputs can be
documented and the implementation can use this as the reference.

Taking these Python models into the systems engineering design files, in a
design-python directory with all the calculations there, is an add on skill
that builds on eng-syseng, see /eng-syseng. An aspiration, out of scope for
now.

# /eng-dsp

Not yet planned.

This skill needs to provide for dsp modeling using python referencing /eng-python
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

# /eng-web and /eng-web-<framework> Full Stack Design

Not yet planned.

It needs Astro for a blog, Laravel and React. We need to start with
eng-web-laravel, initially for php, later other languages.

With React, the harness will be using it to generate pages for its own web UI
on the fly.

User and engineering diagnostic interfaces for embedded and IoT devices are a
use of these skills, with React. There is no separate skill for human
interfaces.

The /eng-web skill captures common elements across all frameworks.

# /eng-embedded-security

Not yet planned.

Need a skill for security design, for embedded security and system security.
