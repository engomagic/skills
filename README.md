Engomagic Skills
================

A collection of skills for robust engineering, operations management and
other utilities.

It is a single collection of skills, offered either as a plugin for Claude
Code or with an `npx` install for every other harness. The skills are
divided into categories, and are tested and evaluated across multiple
models and harnesses with the evals in this repo.

+ [Quick Install](#quick-install) - Afterwards run `/eng` in your harness, the entry point for the `eng-workflow` skill.
+ [Test Results](#test-results) - Which harnesses and models each skill has been run in.
+ [Skills](#skills) - The skills, what state they are in and how they depend on each other.
+ [Structure](#structure) - How the categories and skills are laid out.
+ [Documentation](#documentation) - The user manual, with the full install.
+ [Contributing](#contributing) - How to add a skill, a fix or a test run, and the licence.

This repository is used by [Embar](https://github.com/engomagic/embar), an
agent harness. See that project to learn more about the harness.

# Quick Install

In Claude Code, as a plugin:

```text
/plugin marketplace add engomagic/skills
/plugin install engomagic@engomagic-skills
/reload-plugins
```

In any other harness, with the
[skills](https://github.com/vercel-labs/skills) CLI, which needs Node.js
22.20 or later. `-a pi` installs into `.agents/skills/`, which Pi,
Opencode, Cursor and Hermes all read:

```sh
npx skills add engomagic/skills --skill '*' -a pi
```

Then start a new session in your project and run `/eng`, or
`/engomagic:eng` when installed as a plugin. In a project with no
`.engomagic/` directory the workflow offers to set itself up.

Every harness, installing only some skills, updating and where the skills
are put are in [Install](.engomagic/doco/user-manual/introduction/install.md).

The collection is versioned with git tags, `vX.Y.Z`, and the version of
the plugin is in `.claude-plugin/marketplace.json`. The release notes
are in [.engomagic/releases.md](.engomagic/releases.md).

# Test Results

A skill is tested by running its eval tasks in a harness with a model.
The result of a run is the number of expected statements that were true
out of the number checked. The latest results, with every run and its
diff, are in [evals/results/results.md](evals/results/results.md).

| Skill | Task | Model | <img src="https://cdn.simpleicons.org/claudecode" height="16" alt=""> Claude Code | <img src="https://cdn.simpleicons.org/pi/808080" height="16" alt=""> Pi | <img src="https://cdn.simpleicons.org/opencode/808080" height="16" alt=""> Opencode |
| :-- | :-- | :-- | :-- | :-- | :-- |
| `eng-workflow` | blank-project | Opus 5.6 | 74/75 | | |
| `eng-workflow` | blank-project | Opus, latest | | 62/62 | 62/62 |
| `eng-workflow` | blank-project | Sonnet 5.5 | 62/62 | 61/62 | 56/62 |
| `eng-workflow` | blank-project | Qwen 3.6 27b, local | | | Failed at step 2 |

A result out of 75 is of the task as it is now, with the release to
production. A result out of 62 is of the task before that.

The other skills have eval tasks and have not been run in a harness yet.

# Skills

A skill's name starts with a prefix that says what it serves:

| Prefix | Serves |
| :-- | :-- |
| `eng` | The engineering workflow, and the engineering skills that build on it. |
| `ops` | The operations workflow, for a business, club, organization or individual. It has no skills yet. |
| `know` | Knowledge: acquiring, curating, storing and searching information. |
| `util` | Utilities. It has no skills yet. |

The `eng` skills provide a workflow for robust engineering. It can also be
used for light weight project control for anything requiring general
repository control, and task and time management, or a knowledge base.

They lean toward electronics hardware, FPGA and embedded design, and
related domains, and are extendable for any engineering domain.

The skills can be used independently, but are typically dependent on the
`eng-workflow` skill, which the `eng` skill starts.

The `eng-workflow` skill can be used with or without systems engineering
traceability and generated documentation, and it is best to start without
them. By default it is in the simplest of modes and basically acts as a PA,
and can be used for anything that does not require rigor but benefits from
task and milestone management.

| Skill | Category | State | Tested | Requires | Provides |
| :-- | :-- | :-- | :-- | :-- | :-- |
| [eng](skills/1-workflow/eng/SKILL.md) | workflow | In use | With `eng-workflow` | `eng-workflow` | The entry point, it starts `eng-workflow`. |
| [eng-clarify](skills/1-workflow/eng-clarify/SKILL.md) | workflow | In use | Not yet | None | An interview that clarifies a need: finds what contradicts, is left out, conflicts or is implied, asks categorised questions, records the answers and rewrites the need in place. |
| [eng-workflow](skills/1-workflow/eng-workflow/SKILL.md) | workflow | In use, under test | [Tested](#test-results) in Claude Code, Pi and Opencode | None | A project workflow and a git workflow, with a local context in an `.engomagic/` directory that records the need, plan, tasks, notes, merge notes and release notes. |
| [eng-syseng](skills/2-engineering/eng-syseng/SKILL.md) | engineering | In use | Not yet | `eng-workflow` | Systems engineering traceability: labelled needs, requirements, design, tests and test reports at a set rigor level. Used when `syseng` is `on`. |
| [eng-doco](skills/3-documentation/eng-doco/SKILL.md) | documentation | In use | Not yet | `eng-workflow` | The documents a project publishes, as structured markdown in `.engomagic/doco/`, each written from a brief and kept current as tasks end. Used when `doco` is `on`. |
| [know-curate](skills/4-knowledge/know-curate/SKILL.md) | knowledge | In use | Not yet | None | How a flat file grows into a directory with an index, how to read selectively, and how a lean file is kept current. The other skills use it to manage their files. |

The `eng-forge` skill, which syncs the context with GitHub or GitLab when
`forge` is `on`, and the `ops-workflow` skill, the operations workflow,
are not written yet.

## Dependencies

Some skills build on others, in a chain. A skill is installed together
with what it requires, the Requires column above, and with what that
requires in turn.

- `eng-workflow` is the base. It needs no other skill.
- `eng-syseng` and `eng-doco` each require `eng-workflow`, and
  are used when their setting is `on`.
- `know-curate` and `eng-clarify` stand alone. The other skills use
  `know-curate` to manage their files when it is installed, and
  `eng-workflow` holds a copy of its rules for when it is not.
  `eng-workflow` offers `eng-clarify` for the need when it is
  installed, and works without it.
- A skill that extends `eng-syseng` or `eng-doco` will require
  that skill, and so the workflow as well.

A skill keeps its own records and does not write in those of the skill it
requires. `eng-syseng` is separate from the tasks and milestones of
`eng-workflow` in this way, and a skill that builds on `eng-syseng`
is to be separate from it in the same way.

The `eng-workflow` skill keeps its settings in the project's `AGENTS.md`,
between `<engomagic>` tags. With every setting at its default it needs no
other skill.

## Categories

| Category | Purpose |
| :-- | :-- |
| [workflow](skills/1-workflow/README.md) | File based context recording, version control workflows, and context maintenance. One workflow skill for each type of workflow. |
| [engineering](skills/2-engineering/README.md) | Engineering and engineering tool skills, including systems engineering. |
| [documentation](skills/3-documentation/README.md) | Producing a project's documentation and keeping it up to date. |
| [knowledge](skills/4-knowledge/README.md) | Acquiring, curating, storing and searching the information a project works from. |

# Structure

The repo is one marketplace, `engomagic-skills`, of one plugin,
`engomagic`, which holds every skill. The skills are grouped by category,
one directory per skill:

```text
.claude-plugin/
└── marketplace.json      The plugin and the path to each of its skills.
skills/
└── <n>-<category>/
    ├── README.md         What the category covers and its skills.
    └── <name>/           One skill, in the Agent Skills structure.
        ├── SKILL.md      Required. Frontmatter (name, description) and instructions.
        ├── scripts/      Optional. Executable code the skill runs.
        ├── references/   Optional. Documents loaded only when needed.
        └── assets/       Optional. Templates and files used in output.
evals/                    Prompts and results for trying the skills.
LICENSE                   The MIT licence.
CONTRIBUTING.md           How to contribute.
```

- `<n>-<category>` groups related skills, e.g. `1-workflow`. It is for
  browsing the repo only, it is not part of the skill's name and is lost
  on install.
- `<n>` sets the order the skills CLI lists the categories in, since it
  reads the directories in alphabetical order and has no other way to
  set one. Within a category the skills are listed by name. The Skills
  table and the `skills` list in `.claude-plugin/marketplace.json` are
  kept in the same order.
- `<name>` is the skill's name. It starts with its prefix, see
  [Skills](#skills), as `eng` or `eng-<thing>`. It is lowercase with
  hyphens, matches the `name` in the `SKILL.md` frontmatter, and is
  unique across the whole repo, not just within its category.
- Everything inside `<name>/` follows the
  [Agent Skills](https://agentskills.io) structure. A skill directory is
  self contained and can be copied out on its own.
- A skill's `description` starts with `<name> provides ...` and then
  says when to use it, so the skills are easy to find in a harness that
  lists skills flat.
- A new skill must be added to the `skills` list in
  `.claude-plugin/marketplace.json`, as a path from `skills/`, and to the
  table in its category's README.

## Evals

[evals/](evals/README.md) holds the prompts for trying the skills in
different harnesses and models, what each should lead to, and the results
of the runs. It is outside `skills/`, so it is not installed with a
skill.

# Documentation

The documentation is written and kept up to date with this repo's own
`eng-doco` skill, in [.engomagic/doco/](.engomagic/doco/index.md).

- [User Manual](.engomagic/doco/user-manual/index.md) - What each skill
  is for, how to install and start with `/eng`, the settings, and how
  the skills are used together.

# Contributing

New skills, fixes and test runs in other harnesses and models are
welcome. This repo is worked with its own `eng-workflow` skill, and a
contribution is planned and done the same way, then sent as a pull
request into `development`. See [CONTRIBUTING.md](CONTRIBUTING.md).

Engomagic Skills is published under the [MIT licence](LICENSE).
