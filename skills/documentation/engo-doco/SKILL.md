---
name: engo-doco
description: "[Engomagic] engo-doco provides documentation generation for user manuals, engineering manuals, test reports, systems engineering documentation and any documentation a project will publish, in a user defined structured markdown format, for projects that use the engo-workflow skill. Keeps the documentation in .engomagic/doco/ and brings it up to date as tasks are planned, completed and released, with or without systems engineering in use. Use when writing documentation for a project to produce the markdown files, when the <engomagic> settings in the project's AGENTS.md have Documentation ON, when a project has an .engomagic/doco/ directory, when the engo-workflow skill hands over at start up, planning, ending a task or a release, and when the user asks to turn documentation on."
---

ENGOMAGIC DOCUMENTATION
=======================

<!-- PLACEHOLDER: the name, description, settings and what this skill owns
     are fixed by the engo-workflow skill. The procedures are not
     written yet. -->

# Status
This skill is a placeholder. Its procedures are not written yet.

If this skill is loaded, tell the user that Documentation is switched on
but this skill is not implemented. Do not write documentation in its place,
and do not create or move any files.

# Requires
The `engo-workflow` skill, in use in the project. This skill extends
that workflow and does not work without it.

The `engo-syseng` skill is not required. When Systems Engineering is
`ON` this skill reads `.engomagic/syseng/` and never writes to it.

# Settings
Read from the `<engomagic>` block in the project's `AGENTS.md`, which the
`engo-workflow` skill creates:

- `Documentation is ON`, under `## Workflow`. This skill is only used when
  it is `ON`. The default is `OFF`.
- `User Documentation is OFF` and `Engineering Manuals is OFF`, under
  `## Documentation`. Each turns one kind of document on. The default for
  both is `OFF`.

# Owns
- `.engomagic/doco/`.
- The lines it adds to a task in the workflow's `tasks.md` and `plan.md`
  that link the task to documentation. The workflow keeps those lines and
  does not change them.

# Hand Over Points
The `engo-workflow` skill hands over to this skill at these points,
after the `engo-syseng` skill when both are on.

| Point | This skill does |
| :-- | :-- |
| Start up | TODO |
| Planning | TODO |
| Ending a task | TODO |
| Release | TODO |

# To Be Written
- The files in `.engomagic/doco/` and their formats.
- Which documents are produced for User Documentation and for Engineering
  Manuals, and for whom.
- How its own files are split as they grow. The workflow's File Expansion
  rule does not apply in `.engomagic/doco/`.
- What is taken from `.engomagic/syseng/` when Systems Engineering is `ON`.
- Turning Documentation on in a project that is already running.
