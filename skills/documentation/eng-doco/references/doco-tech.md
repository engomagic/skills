Technical Documentation
=======================

A document of kind `tech`: an engineering manual, or other technical
documentation. It is for someone who builds, changes or maintains what
the project makes.

# The Reader
An engineer in the project's domain who is new to this project. They can
read the design files. The document tells them what the files do not:
how it fits together, why it is so, and how to work on it.

# Default Structure
Suggest this, fitted to the project, and leave out what does not apply.

| Section | Pages | Covers |
| :-- | :-- | :-- |
| Front page | | What the project is, the state it is in, and where to go next. |
| Overview | Architecture | The parts, what each is for, and how they connect. |
| | Decisions | The design decisions that shape it, each with its reason. |
| Developing | Set up | What is needed to build and work on it. |
| | Build and test | How it is built, run and tested. |
| | Conventions | The rules a change follows. |
| Interfaces | One page for each | What crosses each boundary: signals, registers, protocols, formats, APIs. |
| Maintenance | As needed | Releases, calibration, upgrades and recurring jobs. |
| Known issues | | What does not work or is limited, and the way around it. |

# What To Look For
- **Why, with what.** A decision is given with its reason and what it
  rules out. The files say what was done.
- **Interfaces in full.** Each has its units, ranges, timing and what
  happens out of range. A number has its source.
- **Not a copy of the files.** Do not restate what a file contains. Name
  the file and say what the reader needs before they open it.
- **Known issues are current.** One that is fixed is removed.
- **Steps that work.** Build and test steps are run before they are
  written, where it is safe to.

# Sources
The design files, the README, the decisions in `notes.md`, the entries
in `merges.md`, and when `syseng` is `on` the requirements and design
items in `.engomagic/syseng/`.
