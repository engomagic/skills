Engomagic Skills
================

A Collection of different skills that can be installed in various harnesses.

# Structure

Skills are grouped by category, one directory per skill:

```text
skills/
└── <category>/
    ├── README.md         What the category covers and its skills.
    └── <name>/           One skill, in the Agent Skills structure.
        ├── SKILL.md      Required. Frontmatter (name, description) and instructions.
        ├── scripts/      Optional. Executable code the skill runs.
        ├── references/   Optional. Documents loaded only when needed.
        └── assets/       Optional. Templates and files used in output.
```

- `<category>` groups related skills, e.g. `workflow`. It is for browsing
  the repo only, it is not part of the skill's name and is lost on install.
- `<name>` is the skill's name. It is lowercase with hyphens, matches the
  `name` in the `SKILL.md` frontmatter, and is unique across the whole repo,
  not just within its category.
- Everything inside `<name>/` follows the
  [Agent Skills](https://agentskills.io) structure. A skill directory is
  self contained and can be copied out on its own.

## Categories

| Category | Purpose |
| :-- | :-- |
| [workflow](skills/workflow/README.md) | File based context recording, version control workflows, and context maintenance. |
| [engineering](skills/engineering/README.md) | Engineering and engineering tool skills, including systems engineering. |
| [documentation](skills/documentation/README.md) | Producing a project's documentation and keeping it up to date. |

Each category is also a plugin of the same name in
`.claude-plugin/marketplace.json`, which lists the path to every skill in
it. A new skill must be added to its category's `skills` list there.

# Installation

There are two ways to install:

- **Claude Code plugin.** Installs a whole category. Skills are namespaced
  by the category, e.g. `/workflow:engomagic-workflow`.
- **The [skills](https://github.com/vercel-labs/skills) CLI.** Installs
  individual skills into any supported harness. Needs Node.js 22.20 or
  later. Skills are installed by name only, so a skill of the same name
  from another source is overwritten.

## Claude Code

As a plugin, inside Claude Code:

```text
/plugin marketplace add engomagic/skills
/plugin install workflow@engomagic-skills
```

The other categories install the same way. Both are placeholders for now
and extend the `workflow` plugin:

```text
/plugin install engineering@engomagic-skills
/plugin install documentation@engomagic-skills
```

Plugins from this marketplace do not update on their own. To update, from
the shell:

```sh
claude plugin marketplace update engomagic-skills
claude plugin update workflow@engomagic-skills
```

Or with the skills CLI, into `.claude/skills/` of the current project:

```sh
npx skills add engomagic/skills --skill engomagic-workflow -a claude-code
```

## Cursor

```sh
npx skills add engomagic/skills --skill engomagic-workflow -a cursor
```

## Pi

```sh
npx skills add engomagic/skills --skill engomagic-workflow -a pi
```

## Opencode

```sh
npx skills add engomagic/skills --skill engomagic-workflow -a opencode
```

## Hermes

```sh
npx skills add engomagic/skills --skill engomagic-workflow -a hermes-agent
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
npx skills add engomagic/skills --skill '*' -a codex    # Every skill, one harness
npx skills add engomagic/skills -a cursor -a opencode   # Several harnesses
npx skills add engomagic/skills --skill engomagic-workflow -g -a pi   # User wide, not the project
npx skills update                                     # Update installed skills
npx skills remove engomagic-workflow                  # Remove a skill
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
npx skills add ./skills --skill engomagic-workflow -a claude-code
```

As a Claude Code plugin, add the clone as a marketplace by its path, then
install the plugin. The path must start with `./` or `../`. Adding the
marketplace does not install anything on its own.

```text
/plugin marketplace add ./skills
/plugin install workflow@engomagic-skills
/reload-plugins
```

The same works from the shell as `claude plugin marketplace add ./skills`.

After changing a skill in the clone, run the install or update command
again.
