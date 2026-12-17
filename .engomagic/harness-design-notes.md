HARNESS DESIGN NOTES
====================

# Purpose

Notes for the design of a custom agent harness that will use the Engomagic
skills in this repo. The harness is meant to provide in code what the
`engo-workflow` skill and the other `engo-*` skills only ask the
model to do, along with RAG, a knowledge base, modes, and engineering tool
integration.

This file is kept in `.engomagic/` during the initial design only. Once the
harness repo is started, it moves there and is removed from this repo.

Sections:
- Harness Scope: what a harness is, what Pi includes as a minimal example,
  where skills end and the harness begins, a review of the proposed split,
  and whether "workflow as a skill" is a sound approach.
- Installation Design: how skills are installed with the `vercel-labs/skills`
  CLI, and how the harness should find them.


# Harness Scope

## What a harness is

A harness is the program around the model. The model only turns text into
text, including requests to call tools. The harness does everything else.
Every harness needs these parts:

1. **Agent loop.** Send a request, receive the streamed reply, run the tool
   calls, add the results, and repeat until the model stops.
2. **Tools.** The actions the model can take on the world, plus a description
   of each one sent with every request.
3. **Context assembly.** Building each request from the system prompt,
   context files (`AGENTS.md`), the history, and the list of available
   skills.
4. **Sessions and state.** Saving the conversation, resuming it, branching
   it, and compacting it when it gets too long for the model.
5. **Providers and models.** Login, API differences between vendors, and
   switching models.
6. **Interface.** The terminal UI, plus print, JSON and RPC modes, or an SDK.
7. **Trust and safety.** Deciding what to load, and what tools are allowed to
   touch.
8. **Extension points.** Hooks where other code can change any of the above.

Everything else, such as plan mode, sub-agents, todo lists and workflows, is
policy built on top of these parts.

## Pi as a minimal example

Pi describes itself as "a minimal, extensible agent harness". From the docs
bundled with Pi 1.8.0:

| Part | What Pi provides |
| :-- | :-- |
| Loop | One agent loop. You can steer it mid-run, queue follow-up messages, or abort. |
| Tools | `read`, `bash`, `edit`, `write` by default. `grep`, `find`, `ls` and `powershell` are optional. `codemode` (scripts that call other tools) and `tool_search` are off by default. |
| Context | The system prompt, `AGENTS.md`/`CLAUDE.md`, and skill names and descriptions only. A full `SKILL.md` is loaded only when the model chooses to read it. |
| Sessions | JSONL files holding a tree of entries, with branching, forking and compaction. |
| Integrations | MCP servers, custom providers and models. |
| Interfaces | Terminal UI, print and JSON modes, RPC, and a TypeScript SDK. |
| Safety | Project trust, which decides what loads from a folder. There is no sandbox and no approval step before each tool call. Tools run with the user's permissions. |
| Extensibility | Extensions (TypeScript inside the Pi process), skills, prompt templates and themes, bundled into packages. |

Pi deliberately leaves out sub-agents, plan mode, permission prompts and todo
lists. They are meant to be added as extensions or packages.

## Where skills end and the harness begins

The key difference is who decides that something happens:

- **The model decides (skills).** A skill is instructions that the model may
  or may not read and follow. Pi's docs say "A model might fail to load a
  relevant skill." When one skill says "now hand over to the sys-eng skill",
  that is a request to the model, not a function call. Nothing guarantees it
  happens.
- **The code decides (the harness, or extensions).** Events, hooks, tools and
  commands run every time, whatever the model decides.

| Put it in a skill when... | Put it in the harness when... |
| :-- | :-- |
| It needs judgement: how to write requirements, design trade-offs, review criteria | It must happen every time: gates, checks, "before a commit, do X" |
| It's know-how for a field or method | It's state that has to survive sessions or be read reliably (settings, current task, phase) |
| It's fine if it's skipped now and then | Skipping it breaks traceability or corrupts data |
| It's portable text that should work in Claude Code, OpenCode, Pi and others | It depends on one harness's events |
| The model reads it and then acts | It's a tool the model calls and gets a structured result from |
| It references scripts the model can run | It enforces or blocks something, such as not writing to `.env` or not committing on `master` |

Signs that something in the current skills belongs in the harness:

1. **Skills that call each other.** The model has to remember the second
   step, which gets less reliable as the conversation grows and after
   compaction. Better: the harness fires each hand-over and loads each
   skill's instructions at the right moment. The skills keep the know-how,
   and code handles the order.
2. **Parsing settings in prose.** The `<engomagic>` block in `AGENTS.md` is
   configuration logic. The harness can read the settings once and only offer
   the skills that are switched on.
3. **Rules like "always do X before committing".** In a skill this is advice
   the model can miss. As a hook on tool calls that spots `git commit`, it is
   enforced.
4. **Bookkeeping files (need, plans, tasks, notes).** Writing them is fine
   for a skill to describe. Checking that they are in a valid state is best
   done by a tool or script, which gives the same answer every time.
5. **Tool integrations (forges, CI).** Prefer MCP servers or harness tools,
   with a small skill explaining when and how to use them.

A good layering:

- **Skills:** portable know-how and procedures, one per subject, loosely
  linked. Each should still work if it is the only one loaded.
- **Scripts bundled with a skill:** steps that must give the same result
  every time but still need to work on any harness.
- **Harness code or extensions:** order of steps, triggers, gates, state,
  settings and UI. These are tied to one harness, so keep them thin.

## Proposed split

- **Harness:**
  - Modes for planning, designing, implementing, release and extending the
    harness itself. Not formal, just hints that the user and harness are
    doing this type of work now. An intelligent switcher tells the user when
    it switches, and a TUI indicator shows the current mode.
  - Web search and the tools Pi provides.
  - RAG for PDFs and text, plus knowledge markdown files used as reference
    and checked as part of the loop.
  - The TUI, interfaces and prompt assembly.
  - Local context management (the `.engomagic/` workflow), documentation,
    systems engineering, and forge integrations.
- **Skills and MCPs, installed by default:** the engineering tools, such as
  Vivado and KiCad.
- **Bundles:** a formal skill/MCP/prompt bundle, possibly using extensions,
  so other engineers can extend the harness for their own purposes.
- **Workflow as a skill:** the workflow stays as a skill for other harnesses,
  and is left out when this harness is used.

## Review of the proposed split

### What's good

1. **The repo is the record and it's forge-agnostic.** Plain markdown context
   files in `.engomagic/`, committed with the project, mean the harness and
   the skill work on the same data. A project started with Claude Code and
   the skills can later be opened in the harness with nothing to migrate.
   Keep this as a rule the harness must follow too.
2. **Engineering tools stay as skills plus MCPs.** Vivado and KiCad know-how
   is judgement and procedure, which suits a skill. Hardware access, TCL
   control and report parsing suit an MCP or scripts. Both can be reused
   outside the harness.
3. **RAG in the harness.** Embeddings, the vector store, chunking PDFs and
   building indexes are code. A skill can't do them reliably.
4. **Starting simple and adding rigour later** (everything OFF by default).
   Rigour levels are a good fit for a harness, since they decide which gates
   and hand-overs are active.
5. **Hand-over points are already defined.** The Hand Over Points table in
   `engo-workflow` is effectively a list of events the harness can fire.
   It is the harness's event model already.

### What to do differently

#### 1. Base modes on project state, not only on guessing

A switcher that guesses from the conversation will flip back and forth. Most
modes can be worked out from the state already kept:

| Mode | Reliable signal |
| :-- | :-- |
| Implementing | On a `task-*` or `fix-*` branch, task marked `[/]` in `plan.md` |
| Release | On a release task branch, or merging toward `staging`/`master` |
| Planning | Milestone being drafted, no task in progress, on `development` |
| Designing | Fuzzy. Use the model's guess here, with a user override |
| Extending | Editing skills, MCPs or harness config |

Use state first, the model's guess second, and let the user override always.
Add hysteresis, meaning a switch needs a clear signal, so the mode doesn't
flicker.

A mode should change something concrete, or it's only a label. For each
mode, decide:
- which skills and knowledge sources are offered
- which prompt sections are added
- which gates are active (e.g. release mode turns on the human-approval
  gates)
- possibly which model is used

That last point serves the need to make smaller models perform well. A cheap
model can handle implementing, and a stronger one can handle design and
release review.

#### 2. Treat "Extending" as a separate trust level, not just a mode

When the harness edits its own skills, MCPs or extensions, mistakes are
bigger and harder to undo. That mode should get its own permission profile:
approve every write, work on a branch of the skill or extension repo, and
reload explicitly. It's closer to "admin" than to "planning".

#### 3. Don't absorb systems engineering and documentation into harness code

Put the orchestration in the harness:
- reading the settings
- the start-up check
- firing hand-overs in order
- the Hard Rules as tool-call gates (no commit to `master`, approval before
  merging to `staging`, never edit `need.md`)
- checking context files are valid

Keep the authoring as skills: deriving requirements, design, traceability and
writing manuals. That's judgement, and it should stay portable. The harness
loads the right skill's instructions at the right moment, so the model
doesn't have to remember. The current rule "If a setting is ON and its skill
is not available, stop" then becomes something the harness checks, not
something it asks the model to do.

#### 4. RAG: keep the markdown index as the portable layer, and cite sources

The need already describes "RAG vector table with index based text files".
Keep both:
- **Index markdown files** (what is where: datasheet, page, section). Skills
  can use these without the harness.
- **The vector store**, as a harness speed-up.

Also:
- **Don't add retrieved text on every loop.** Retrieve when the mode and
  topic call for it, and offer a `knowledge_search` tool. Adding retrieved
  text every turn wastes context and pulls in plausible but irrelevant
  material, which hurts small models most.
- **Always return a citation** (document, page or section). This links into
  systems engineering traceability: a requirement or design decision can
  point to the datasheet clause behind it.

#### 5. Formalise the bundle, but build on existing formats

Define an "engo pack", based on what exists rather than a new format:
- The Agent Skills spec's `metadata` field in `SKILL.md`, for portable hints
  like related MCP, knowledge sources and modes. The Vercel CLI and other
  harnesses still install the skill part and ignore the rest.
- Pi packages already bundle extensions, skills, prompts and themes for npm
  or git. Copy that model, adding MCP config and knowledge sources.

A pack might contain:

```text
engo-vivado/
  SKILL.md            (metadata: modes, mcp, knowledge)
  references/ scripts/ assets/
  mcp.json            (server config, optional)
  knowledge/          (index md + source list, optional)
  prompts/            (templates, optional)
  extension/          (harness code, optional, trusted only)
```

Make the declarative parts the normal route for other engineers. Code
extensions run with full permissions, so they should be optional and
reviewed.

#### 6. Harness features to add for this field

- **Long-running jobs.** Vivado synthesis and implementation, Yocto builds
  and simulations take minutes to hours. The harness needs background jobs
  with status, logs and notification, not a blocking `bash` call.
- **Handling large tool output.** Timing reports and build logs are huge.
  Summarise or filter them before the model sees them, using scripts,
  MCP-side parsing or a codemode-style approach.
- **Gates on hardware actions.** Programming a device, flashing or JTAG
  writes need approval, the same as releases.
- **Recording for evaluation.** The need says the improvement for small
  models must be measurable. Log mode, skills loaded, gates fired and task
  outcomes in a structured form, for comparing models.

#### 7. Small inconsistencies in the need draft

- It says skills should be named `engo-<thing>` with descriptions starting
  `engo-<thing> provides ...`. Resolved: the skills are now `engo`,
  `engo-workflow`, `engo-syseng` and `engo-doco`, with descriptions in
  that form.
- Forge adapter names differed. Resolved: the need and the workflow skill
  both name one `engo-forge` skill, with a reference for each forge.
- The Engineering section is partly blank ("This category is for the").

## Workflow as a skill, left out when using the harness

**Sound: yes.** It's progressive enhancement. The skills give a working
workflow in any harness by asking the model to follow it, and the harness
makes the same workflow enforced. The need puts it well: the `engo` skill is
"emulating the harness in its absence".

**Normal: increasingly.** Claude Code plugins ship skills alongside hooks,
and many teams start a workflow as prompt and skill text, then move the parts
that must not fail into hooks or code. Saying explicitly that the skill
version is the portable fallback is less common, but it's a good discipline.

Risks and how to handle them:

1. **Two implementations drifting apart.** Make the skill's reference files
   the single specification. Have the harness read them as its prompt
   content where possible, with code adding enforcement. Run the same
   evaluations against both "harness" and "skill-only" setups. That's the
   parity test, and also the small-model measurement the need asks for.
2. **Doing the work twice.** If the harness runs the start-up check in code
   while the model also loads `engo-workflow` and does it again, the
   result is duplicate or conflicting actions. When the harness is active:
   - hide the workflow skill from automatic selection
     (`disable-model-invocation`, or filter it out when resources are
     discovered)
   - have the harness supply the reference sections the model needs, when
     it needs them
3. **Prefer replacing over omitting.** Don't simply drop the skill. Swap it
   for a thin harness-aware version, or inject its reference sections, so
   the model still knows the rules. The harness then enforces them, rather
   than the model needing to remember them.

**In short:** the harness owns state, sequencing, gates, retrieval, modes and
jobs. Skills own know-how. MCPs own tool access. The `.engomagic/` files and
the skill references are the shared spec that keeps both versions honest.


# Installation Design

Notes on how the `vercel-labs/skills` CLI (`npx skills`) installs skills, and
how a custom agent harness can pick those skills up.

Source: https://github.com/vercel-labs/skills, read at commit `5a66678`.
Read from the source code, not by running the CLI.

## 1. Where `npx skills add` stores the cloned repo

It doesn't keep the repo.

- `npx` caches only the `skills` CLI package itself, in `~/.npm/_npx/<hash>/`.
- The skill repo is shallow-cloned into a temporary folder made with
  `mkdtemp(join(os.tmpdir(), 'skills-'))`, so `/tmp/skills-XXXXXX` or
  `$TMPDIR` (`src/sources/git.ts`).
- When the install finishes, `cleanupTempDir()` deletes that folder. It
  refuses to delete anything outside `tmpdir`.

What stays on disk:

| Item                 | Project install (default)        | Global install (`-g`)                                              |
| -------------------- | -------------------------------- | ------------------------------------------------------------------ |
| Main skill copy      | `./.agents/skills/<skill>`       | `~/.agents/skills/<skill>`                                         |
| Agent-specific copy  | e.g. `./.claude/skills/<skill>`  | e.g. `~/.claude/skills/<skill>`                                    |
| Lock file            | `./skills-lock.json`             | `~/.agents/.skill-lock.json` (or `$XDG_STATE_HOME/skills/.skill-lock.json`) |

Agent-specific copies are symlinks to the main copy, or real copies when
`--copy` is used. The lock file records the source and commit, so
`skills update` and `skills check` can clone the repo again when needed.

## 2. What `--all` does

`--all` is the same as `--skill '*' --agent '*' -y`.

`--agent '*'` picks **every supported agent (79 are defined)**, not only the
ones it finds installed. Detection only runs when `--agent` isn't given. It
then checks for things like `~/.claude` (or `$CLAUDE_CONFIG_DIR`),
`~/.pi/agent` and `~/.config/opencode`.

- **`-g --all`**: writes into every agent's global skills folder and creates
  any that are missing, e.g. `~/.<agent>/skills/` for agents that aren't
  installed. Only agents with no global skills folder are skipped.
- **`--all` without `-g`**: always writes `.agents/skills/` and
  `.claude/skills/` (Claude Code has `createProjectSkillsDirByDefault`). For
  other agents it only writes a folder if that agent's root folder already
  exists in the project.

Paths for some example agents:

| Agent       | Project path      | Global path                   |
| ----------- | ----------------- | ----------------------------- |
| Claude Code | `.claude/skills/` | `~/.claude/skills/`           |
| Pi          | `.agents/skills/` | `~/.agents/skills/`           |
| OpenCode    | `.agents/skills/` | `~/.config/opencode/skills/`  |

## 3. Agent settings files

The CLI does **not** change agent settings files. Nothing writes to
`settings.json`, `opencode.json` or Pi's settings. It only writes:

- the skill folders, files and symlinks
- the lock file
- its own config (`skills.config.yaml` or `~/.config/skills/config.yaml`),
  but only through the `skills config` command
- `.gitignore`, but only with `--gitignore` or `gitignore: always` in its
  config

It also sends telemetry and calls the skills.sh security audit. Set
`DO_NOT_TRACK=1` (or `DISABLE_TELEMETRY=1`) to turn both off.

**When distributing skills**, tell users to name the agents they want instead
of using `--all -g`, e.g.:

```bash
npx skills add owner/repo --skill '*' -a claude-code -a pi -a opencode -g -y
```

## 4. Supporting a custom harness

### No pull request needed when using `.agents/skills/`

The project's own `AGENTS.md` ("Adding a New Agent") says:

> Before adding a new agent, consider recommending that the upstream agent
> support the universal `.agents/skills` directory (`~/.agents/skills`
> globally), which works naturally with the `skills` CLI without requiring a
> dedicated agent entry.

Why this works:

- `.agents/skills/` is where the CLI always puts the main copy, both in a
  project and globally (`getCanonicalSkillsDir()` in
  `src/agents/installer.ts`). Every install writes there, whichever agents
  are chosen.
- Agents whose `skillsDir` is `.agents/skills` are treated as "universal".
  The CLI adds them automatically to `-y` and detected-agent installs
  (`ensureUniversalAgents()`).
- Pi, Codex, Cline, Zed, Warp and others already work this way. Pi's entry
  is only:

  ```ts
  pi: {
    displayName: 'Pi',
    skillsDir: '.agents/skills',
    globalSkillsDir: '.agents/skills',
    detect: '.pi/agent',
  },
  ```

Users of a custom harness can install with `-a universal`, or with any other
universal agent, or let the CLI auto-detect. In each case the skills end up
where the harness reads them.

### No catch-all setting for a custom folder

The CLI's config `agents` section only supports `include`, `exclude` and
`default`, which filter the built-in list. You can't add a new agent ID or
skills path through config.

A pull request (a new entry in `AGENT_SPECS` in
`src/agents/definitions.ts`, then running `scripts/validate-agents.ts` and
`scripts/sync-agents.ts`) is only needed for:

- a harness-specific folder such as `.myharness/skills/`
- auto-detecting the harness as installed
- `--agent myharness` as a named target
- a `useCommand` so `skills use --agent` can start the harness

### Global path for `universal`

`docs/agents.md` lists the global path for `universal` as
`~/.config/agents/skills/`. That's just the `globalSkillsDir` value in its
definition. The installer doesn't use it: `getAgentBaseDir()` sends
universal agents (which read the main copy globally) to
`getCanonicalSkillsDir(true)`, which is `~/.agents/skills/`. A
`-g -a universal` install therefore writes to `~/.agents/skills/`. Worth
checking with a real install before relying on it.

## 5. Design recommendations for the harness

1. Read `.agents/skills/` in the working folder and in each parent folder up
   the tree, as Pi does.
2. Read `~/.agents/skills/` for global skills.
3. Optionally also read a harness-specific folder (e.g. `.myharness/skills/`)
   for skills the user writes by hand. The CLI won't install there unless
   the harness gets an entry in `AGENT_SPECS`.
4. Follow symlinks. Installs to agent-specific folders are symlinks back to
   the `.agents/skills/` copy, and users may install with `--copy`.
5. Expect the standard layout: `<skill>/SKILL.md` with `name` and
   `description` frontmatter.
6. Tell users to install with `-a universal` (or let auto-detect run), since
   `--agent <harness-name>` won't work without an entry in `AGENT_SPECS`.
