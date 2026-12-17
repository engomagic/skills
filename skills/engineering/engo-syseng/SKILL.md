---
name: engo-syseng
description: engo-syseng provides traceability between formal needs, requirements, design, and test specifications, in projects requiring systems engineering rigor, for projects that use the engo-workflow skill. Derives labelled needs from the workflow's need.md, keeps them with the requirements, design and tests in .engomagic/syseng/ at the rigor level set for the project, and links them to the workflow's tasks. Use when writing systems engineering documentation and recording traceability between them, when the <engomagic> settings in the project's AGENTS.md have syseng set to on, when a project has an .engomagic/syseng/ directory, when the engo-workflow skill hands over at start up, planning, ending a task or a release, and when the user asks to turn systems engineering on or to change the rigor level.
---

ENGOMAGIC SYSTEMS ENGINEERING
=============================

<!-- PLACEHOLDER: the name, description, settings and what this skill owns
     are fixed by the engo-workflow skill. The procedures are not
     written yet. -->

# Status
This skill is a placeholder. Its procedures are not written yet.

If this skill is loaded, tell the user that Systems Engineering is switched
on but this skill is not implemented. Do not make up requirements, design
or traceability in its place, and do not create or move any files.

# Requires
The `engo-workflow` skill, in use in the project. This skill extends
that workflow and does not work without it.

# Settings
Read from the `<engomagic>` block in the project's `AGENTS.md`, which the
`engo-workflow` skill creates:

- `syseng`, `off` or `on`. This skill is only used when it is `on`. The
  default is `off`.
- `syseng-rigor`, `low`, `medium` or `high`. This skill's own setting. It
  is not in the workflow's default block: add the line under `syseng`,
  with a line above it saying what it does, when the user sets a level.
  When the line is absent the level is `low`.

```markdown
Set the systems engineering rigor level to low, medium or high
- `syseng-rigor`: low
```

# Rigor Levels

| Level | Description |
| :-- | :-- |
| `low` | Requirements and design are not in use. Labelled needs are derived from the workflow's `need.md`, and each is traceable to tests. Documentation is expected. Intended for projects requiring little rigor. |
| `medium` | Needs and requirements in use, and there is systems engineering traceability, test coverage meets the requirements, design is optional and likely sparse, documentation is optional but expected. Intended for most engineering projects. |
| `high` | Needs, requirements, design and test in use with full systems engineering traceability. Intended for projects that require a higher level of rigor and traceability for all design decisions. |

# Owns
- `.engomagic/syseng/`. The labelled needs, requirements, design and tests
  are kept here.
- `.engomagic/syseng/needs.md`, the labelled needs. They are derived from
  the workflow's `.engomagic/need.md`, which describes the need in the
  user's words. `need.md` belongs to the workflow: this skill reads it and
  never moves or edits it.
- All test records. The workflow keeps none, only a smoke test in its
  notes for each completed task.
- The lines it adds to a task in the workflow's `tasks.md` and `plan.md`
  that link the task to needs, requirements, design and tests. The
  workflow keeps those lines and does not change them.

# Hand Over Points
The `engo-workflow` skill hands over to this skill at these points.

| Point | This skill does |
| :-- | :-- |
| Start up | TODO |
| Planning | TODO |
| Ending a task | TODO |
| Release | TODO |

# To Be Written
- The files in `.engomagic/syseng/` and their formats.
- Identifiers for needs, requirements, design items and tests.
- How traceability is recorded, checked and reported at each rigor level.
- How the labelled needs are derived from `need.md`, and kept in step when
  `need.md` changes.
- How its own files are split as they grow. The workflow's Expanding A File
  rule does not apply in `.engomagic/syseng/`.
- Turning Systems Engineering on in a project that is already running.
- Changing the rigor level.
