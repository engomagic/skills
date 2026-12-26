ENGINEERING SKILLS
==================

# /engo-syseng for Systems Engineering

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

# /engo-vivado and Other /engo-<embedded-tools>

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

# /engo-devices for board and device interfacing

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

# /engo-freecad for Mechanical Enclosures and Component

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

# /engo-circuit and /engo-kicad for Hardware Design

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

# /engo-ai for AI Skills MCPs and Harnesses and Models

These needed to be an opinionated set of tools for creating MCPs skills,
harnesses, and harness extensions, and plugin for existing tools, and eventually
for model development.

Opinionated because they are going to produce them in a manner tailored to the
ecosystem, and will be used by the extend skills

# engo-ai-talks

Need a skill that get set up lightweight local TTS and STT like for the knowedge
base and RAG this runs in docker and can be used by any instance harness
using this skill. (Security Issues)

# /engo-python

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

# /engo-dsp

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

# /engo-web and /engo-web-<framework> Full Stack Design

We need to start with engo-web-laravel, initally for php later other languages.

The /engo-web skill capture common elements across all frame works.
