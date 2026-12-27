Engomagic Skills
================

A collection of skills for robust engineering, operations management and
other utilities.

It is a single collection of skills, offered either as a plugin for Claude
Code or with an `npx` install for every other harness. The skills are
divided into categories, and are tested and evaluated across multiple
models and harnesses with the evals in this repo.

+ [Skills](#skills) - The skills, what state they are in and how they depend on each other.
+ [Structure](#structure) - How the categories and skills are laid out.
+ [Installation](#installation) - Afterwards run `/eng` in your harness, the entry point for the `eng-workflow` skill.
+ Documentation - TBA, read the skills.
+ Contributing - TBA. The intent is to verify these skills on various models and harnesses.

This repository is used by [Embar](https://github.com/engomagic/embar), an
agent harness. See that project to learn more about the harness.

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

| Skill | Category | State | Requires | Provides |
| :-- | :-- | :-- | :-- | :-- |
| [eng](skills/workflow/eng/SKILL.md) | workflow | In use | `eng-workflow` | The entry point, it starts `eng-workflow`. |
| [eng-workflow](skills/workflow/eng-workflow/SKILL.md) | workflow | In use, under test | None | A project workflow and a git workflow, with a local context in an `.engomagic/` directory that records the need, plan, tasks, notes, merge notes and release notes. |
| [eng-clarify](skills/workflow/eng-clarify/SKILL.md) | workflow | In use, not tested in a harness | None | An interview that clarifies a need: finds what contradicts, is left out, conflicts or is implied, asks categorised questions, records the answers and rewrites the need in place. |
| [eng-syseng](skills/engineering/eng-syseng/SKILL.md) | engineering | In use, not tested in a harness | `eng-workflow` | Systems engineering traceability: labelled needs, requirements, design, tests and test reports at a set rigor level. Used when `syseng` is `on`. |
| [eng-doco](skills/documentation/eng-doco/SKILL.md) | documentation | In use, not tested in a harness | `eng-workflow` | The documents a project publishes, as structured markdown in `.engomagic/doco/`, each written from a brief and kept current as tasks end. Used when `doco` is `on`. |
| [know-curate](skills/knowledge/know-curate/SKILL.md) | knowledge | In use, not tested in a harness | None | How a flat file grows into a directory with an index, how to read selectively, and how a lean file is kept current. The other skills use it to manage their files. |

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
| [workflow](skills/workflow/README.md) | File based context recording, version control workflows, and context maintenance. One workflow skill for each type of workflow. |
| [engineering](skills/engineering/README.md) | Engineering and engineering tool skills, including systems engineering. |
| [documentation](skills/documentation/README.md) | Producing a project's documentation and keeping it up to date. |
| [knowledge](skills/knowledge/README.md) | Acquiring, curating, storing and searching the information a project works from. |

# Structure

The repo is one marketplace, `engomagic-skills`, of one plugin,
`engomagic`, which holds every skill. The skills are grouped by category,
one directory per skill:

```text
.claude-plugin/
└── marketplace.json      The plugin and the path to each of its skills.
skills/
└── <category>/
    ├── README.md         What the category covers and its skills.
    └── <name>/           One skill, in the Agent Skills structure.
        ├── SKILL.md      Required. Frontmatter (name, description) and instructions.
        ├── scripts/      Optional. Executable code the skill runs.
        ├── references/   Optional. Documents loaded only when needed.
        └── assets/       Optional. Templates and files used in output.
evals/                    Prompts and results for trying the skills.
```

- `<category>` groups related skills, e.g. `workflow`. It is for browsing
  the repo only, it is not part of the skill's name and is lost on install.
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

# Installation

This repo is not live on GitHub yet. Until it is, the commands that name
`engomagic/skills` do not work: install from a local copy, see
[Local Install](#local-install).

There are two ways to install:

- **Claude Code plugin.** Installs every skill. Skills are namespaced by
  the plugin, e.g. `/engomagic:eng-workflow`.
- **The [skills](https://github.com/vercel-labs/skills) CLI.** Installs
  individual skills into any supported harness. Needs Node.js 22.20 or
  later. The commands below install every skill, with `--skill '*'`.
  To install the skills of one kind, select them by their prefix, e.g.
  `--skill 'eng*'`. To install only some, name them instead, e.g. `--skill eng eng-workflow` for the entry point
  and the workflow it starts. Skills are installed by name only, so a
  skill of the same name from another source is overwritten.

After installing, start a new session in the harness and run `/eng`. In a
project with no `.engomagic/` directory the workflow offers to set itself
up, and does nothing else until that is accepted.

## One Install For Several Harnesses

`.agents/skills/` is a location shared between harnesses. A skill installed
there once is read by every harness that looks there, so there is no need
to install for each harness in turn.

| Harness | Project `.agents/skills/` | User `~/.agents/skills/` |
| :-- | :-- | :-- |
| Pi | Yes | Yes |
| Opencode | Yes | Yes |
| Cursor | Yes | No, it uses `~/.cursor/skills/` |
| Hermes | Yes, once the project's skills are trusted | Only when added to its config |
| Claude Code | No, it uses `.claude/skills/` | No, it uses `~/.claude/skills/` |

The skills CLI has no harness name for the shared location itself. `pi` is
used because Pi's own location is the shared one, at both levels, so
installing for `pi` puts the skills there for every harness in the table:

```sh
npx skills add engomagic/skills --skill '*' -a pi        # .agents/skills/ of the project
npx skills add engomagic/skills --skill '*' -g -a pi     # ~/.agents/skills/ for the user
```

For Hermes to read the user wide location, add it to
`~/.hermes/config.yaml`:

```yaml
skills:
  external_dirs:
    - ~/.agents/skills
```

## Claude Code

As a plugin, inside Claude Code:

```text
/plugin marketplace add engomagic/skills
/plugin install engomagic@engomagic-skills
```

Plugins from this marketplace do not update on their own. To update, from
the shell, then `/reload-plugins` inside Claude Code:

```sh
claude plugin marketplace update engomagic-skills
claude plugin update engomagic@engomagic-skills
```

`/engomagic:eng` is the entry point.

Or with the skills CLI, into `.claude/skills/` of the current project,
where the entry point is `/eng`:

```sh
npx skills add engomagic/skills --skill '*' -a claude-code
```

## Cursor

```sh
npx skills add engomagic/skills --skill '*' -a cursor
```

## Pi

```sh
npx skills add engomagic/skills --skill '*' -a pi
```

Pi reads `.agents/skills/` from the working directory up to the root of
the repository, and `~/.agents/skills/`. It registers each skill as a
command, so the entry point is `/skill:eng`.

## Opencode

```sh
npx skills add engomagic/skills --skill '*' -a opencode
```

Opencode reads `.agents/skills/` and `.claude/skills/` in the project, and
`~/.agents/skills/` and `~/.claude/skills/` for the user, as well as its
own `.opencode/skills/` and `~/.config/opencode/skills/`. Its own
locations take precedence when a skill is in both.

Opencode does not make a skill into a command, so `/eng` is not
recognised on its own. Start the workflow in either of these ways:

- Type the request in the prompt: `Run the eng skill`, or mention the
  skill as `@eng`.
- Add a command that does it. Put this in `.opencode/commands/eng.md` for
  the project, or `~/.config/opencode/commands/eng.md` for the user, and
  `/eng` then works:

  ```markdown
  ---
  description: Start the Engomagic workflow
  ---

  Run the eng skill. $ARGUMENTS
  ```

## Hermes

```sh
npx skills add engomagic/skills --skill '*' -a hermes-agent
```

Hermes keeps its skills in `~/.hermes/skills/`. In a project it reads
`.hermes/skills/` and `.agents/skills/`, from the nearest directory that
holds `.git`, but does not load a project's skills until they are trusted:

```sh
hermes skills trust
```

## Other Harnesses

The skills CLI supports many more harnesses, such as `codex`,
`gemini-cli`, `github-copilot`, `windsurf`, `cline` and `goose`. Pass the
harness name to `-a`, or leave `-a` out to be asked which to install to.
See the CLI's
[supported agents](https://github.com/vercel-labs/skills/blob/main/docs/agents.md)
for the full list.

```sh
npx skills add engomagic/skills --list                  # List the skills, install nothing
npx skills add engomagic/skills --skill eng eng-workflow -a codex   # Only the skills named
npx skills add engomagic/skills --skill 'eng*' -a codex # Only the skills with one prefix
npx skills add engomagic/skills -a cursor opencode      # Several harnesses, asks which skills
npx skills add engomagic/skills --skill '*' -g -a pi   # User wide, not the project
npx skills list                                         # What is installed in the project
npx skills list -g                                      # What is installed for the user
npx skills update                                       # Update installed skills
npx skills remove eng-workflow                         # Remove a skill
```

## Install Locations

Where the skills CLI puts a skill, as `<location>/<name>/`:

| Harness | `-a` | Project | User (`-g`) |
| :-- | :-- | :-- | :-- |
| Claude Code | `claude-code` | `.claude/skills/` | `~/.claude/skills/` |
| Cursor | `cursor` | `.agents/skills/` | `~/.cursor/skills/` |
| Pi | `pi` | `.agents/skills/` | `~/.agents/skills/` |
| Opencode | `opencode` | `.agents/skills/` | `~/.config/opencode/skills/` |
| Hermes | `hermes-agent` | `.hermes/skills/` | `~/.hermes/skills/` |

- By default the CLI keeps one copy of a skill and links each harness's
  location to it. Pass `--copy` for a separate copy in each location, for
  a system where links do not work.
- A project install writes `skills-lock.json` in the project, which records
  what was installed and from where. Commit it to share the install with
  the project, or ignore it for a personal one.

## Local Install

Both ways of installing work from a clone of this repo on the local
system, with no GitHub remote needed.

```sh
git clone https://github.com/engomagic/skills.git
```

The clone is the directory `skills`. The commands below are run from the
directory that contains it, so the path to the clone is `./skills`. From
anywhere else use the path to the clone from there, e.g. `./` from inside
the clone itself.

With the skills CLI, pass the path to the clone instead of
`engomagic/skills`:

```sh
npx skills add ./skills --list
npx skills add ./skills --skill '*' -a claude-code
npx skills add ./skills --skill '*' -g -a pi      # User wide, in the shared ~/.agents/skills/
```

As a Claude Code plugin, add the clone as a marketplace by its path, then
install the plugin. The path must start with `./` or `../`. Adding the
marketplace does not install anything on its own.

```text
/plugin marketplace add ./skills
/plugin install engomagic@engomagic-skills
/reload-plugins
```

The same works from the shell as `claude plugin marketplace add ./skills`.

An install is a copy of the skills as they were when it was made. After
changing a skill in the clone:

- With the skills CLI, run the same `npx skills add` command again.
- As a Claude Code plugin, commit the change, run the two
  `claude plugin ... update` commands under [Claude Code](#claude-code), then
  `/reload-plugins`.
