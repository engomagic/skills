Install
=======

Every way of installing the skills, for each harness, and where the
skills are put.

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

# One Install For Several Harnesses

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

# Claude Code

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

# Cursor

```sh
npx skills add engomagic/skills --skill '*' -a cursor
```

# Pi

```sh
npx skills add engomagic/skills --skill '*' -a pi
```

Pi reads `.agents/skills/` from the working directory up to the root of
the repository, and `~/.agents/skills/`. It registers each skill as a
command, so the entry point is `/skill:eng`.

# Opencode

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

# Hermes

```sh
npx skills add engomagic/skills --skill '*' -a hermes-agent
```

Hermes keeps its skills in `~/.hermes/skills/`. In a project it reads
`.hermes/skills/` and `.agents/skills/`, from the nearest directory that
holds `.git`, but does not load a project's skills until they are trusted:

```sh
hermes skills trust
```

# Other Harnesses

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

# Install Locations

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

# Local Install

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
