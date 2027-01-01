Overview
========

What the skills are, what each is for, and how they fit together.

# What They Are
A skill is a set of instructions your agent harness loads when it is
needed. The Engomagic skills give an agent a way of working on a project
that carries from one session to the next: a stated need, a plan of
milestones and tasks, reviewed merges and releases, and a record of all of
it kept in the project's own repository.

You can start light. With every setting at its default the workflow acts
as an assistant that keeps a plan and notes, and suits anything that
benefits from task and milestone management. Systems engineering
traceability and generated documentation are switched on when a project
needs them.

The skills lean toward electronics hardware, FPGA and embedded design, and
are not limited to them.

# The Skills
A skill's name starts with a prefix that says what it serves: `eng` for
the engineering workflow and the skills that build on it, `ops` for
operations, `know` for knowledge and `util` for utilities. No `ops` or
`util` skill is written yet.

| Skill | What it is for | Needs |
| :-- | :-- | :-- |
| `eng` | The entry point. Running `/eng` starts `eng-workflow`. | `eng-workflow` |
| [eng-workflow](../skills/eng-workflow.md) | The project and git workflow. It keeps the need, plan, tasks, notes, merge notes and release notes in an `.engomagic/` directory in your project. | Nothing |
| [eng-clarify](../skills/eng-clarify.md) | An interview that finds what a need contradicts, leaves out or implies, asks you, and rewrites the need in place. | Nothing |
| [eng-syseng](../skills/eng-syseng.md) | Labelled needs, requirements, design, tests and test reports, with the links between them. Used when `syseng` is `on`. | `eng-workflow` |
| [eng-doco](../skills/eng-doco.md) | The documents your project publishes, written from a brief and kept current. Used when `doco` is `on`. | `eng-workflow` |
| [know-curate](../skills/know-curate.md) | The rules for keeping files of context small enough to read. The other skills use it to manage their files. | Nothing |

# How They Fit Together
- `eng-workflow` is the base. It works on its own, and it is what you
  talk to most of the time.
- The workflow hands over to `eng-syseng` and `eng-doco` at set points:
  at start up, when a milestone is planned, when a task ends and at a
  release. Each is used only when its setting is `on`, see
  [Settings](../reference/settings.md).
- Each skill keeps its own records and does not write in another's. The
  workflow owns the files in `.engomagic/`, systems engineering owns
  `.engomagic/syseng/`, and documentation owns `.engomagic/doco/`.
- `eng-clarify` and `know-curate` stand alone. The workflow offers the
  clarifier for your need when it is installed, and works without it. The
  other skills use the curator when it is installed, and the workflow
  holds a copy of its rules for when it is not.

# What Stays With You
The agent does the work, and you decide. The need is yours and is changed
only as you state or agree. A plan is agreed before any task starts.
Merges into `development`, `staging` and `master`, tags and deployment
always wait for your approval, and nothing is pushed unless you ask. See
[eng-workflow](../skills/eng-workflow.md).
