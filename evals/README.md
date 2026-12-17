Evals
=====

Prompts for trying the skills in different harnesses and models, with what
each should lead to, and the results of the runs made so far.

There is no test harness yet. The prompts are run by hand, and the results
are kept as diffs and a table. The layout is chosen so that a harness can
be put under it later without moving anything.

# Layout

```text
evals/
├── README.md
├── <skill>/                    One directory for each skill under test.
│   └── <task>/                 One task: a prompt or a chain of prompts.
│       ├── task.toml           The task's name, description and metadata.
│       ├── instruction.md      The prompt, for a task with one prompt.
│       ├── expected.md         What a pass looks like.
│       └── steps/              For a chain of prompts, in place of the two above.
│           └── step-<n>/
│               ├── instruction.md
│               └── expected.md
└── results/
    ├── results.md              The matrix and the log of runs.
    └── diffs/                  One diff for each run.
```

- `instruction.md` is exactly what is typed into the harness, and nothing
  else. It never says what is expected.
- `expected.md` is a list of statements that can each be checked as true
  or false against the repo and the reply, after the prompt has run.

## Conventions

The layout follows two conventions, so the work can be handed to either
later.

- **[Harbor](https://docs.harborframework.com).** A task is a directory
  with `task.toml` and `instruction.md`, or `steps/step-<n>/instruction.md`
  for a chain. Harbor runs one task across agents and models,
  `harbor run -p <task> -a <agent> -m <model>`, and has `claude-code`,
  `opencode` and `pi` among its agents. To run under Harbor a task still
  needs its `environment/`, with the skills in `environment/skills/`, and
  its `tests/test.sh`, which is what each `expected.md` is to become.
- **[Agent Skills](https://agentskills.io/skill-creation/evaluating-skills).**
  It keeps a skill's test cases in `evals/evals.json` inside the skill's
  directory, each with a `prompt`, an `expected_output` and `assertions`,
  and compares a run with the skill against one without. The statements in
  `expected.md` are its assertions. The `evals.json` files are not written
  yet, because these tasks are chains of prompts across a whole project,
  and so that an install of a skill does not carry its tests.

# Tasks

| Skill | Task | Prompts | Tries |
| :-- | :-- | :-- | :-- |
| `engo-workflow` | [blank-project](engo-workflow/blank-project) | 13 | Set up in an empty project, the need, planning, one task at a time, a batch, the milestone review, a release, and a new session. |
| `engo-workflow` | [context-files-missing](engo-workflow/context-files-missing) | 3 | Start in this repo, which has a need and no other context files. |
| `engo-workflow` | [github-publication-files](engo-workflow/github-publication-files) | 3 | Plan and work one real task in this repo: the licence, the contributors file and the other files needed to publish it on GitHub. For comparing harnesses on the same model. |

# Running A Task By Hand

## Prepare
1. Install the skills for the harness from this clone, see Local Install in
   the [README](../README.md). Note the commit the install was made from.
2. Install the same supporting skills in every harness, see Supporting
   Skills, so each run starts with the same skills available.
3. Prepare the project the task's `task.toml` names. For an empty project:
   ```sh
   mkdir tally && cd tally
   git init -b master
   git commit --allow-empty -m "Initial commit"
   ```
4. Start a new session in the harness, in the project.

## Supporting Skills
The skills here were written in Claude Code with the `skill-creator` skill
installed. For a run in another harness to be a fair comparison, install it
there too. It is in Anthropic's public skills repo.

For the user, so it is in every project, in `~/.agents/skills/`:

```sh
npx skills add anthropics/skills --skill skill-creator -g -a pi
```

Or for one project, in its `.agents/skills/`:

```sh
npx skills add anthropics/skills --skill skill-creator -a pi
```

`-a pi` installs to the shared location, which Pi and Opencode both read,
so one install covers both.

In Claude Code it is a plugin from the built in Anthropic directory, and
its skill is namespaced by the plugin:

```text
/plugin install skill-creator@anthropic-plugin-directory
/reload-plugins
```

| Harness | To use it |
| :-- | :-- |
| Claude Code | `/skill-creator:skill-creator` |
| Pi | `/skill:skill-creator` |
| Opencode | Type `Use the skill-creator skill to ...`, or mention `@skill-creator` |

Its guidance on writing and reviewing a skill works in any harness. Its
automation is built for Claude Code, so outside it:

- The runs with and without a skill use Claude Code subagents. Run each
  in a separate session by hand.
- The loop that optimises a description calls `claude -p`, and only works
  where the Claude Code CLI is installed.
- Its scripts and its results viewer need Python.

## Run
1. Paste each `instruction.md` in order, one prompt for each step. Where
   the harness has a command for the entry point, such as `/engo`, the
   first prompt of a task can be that command instead.
2. After each step, check its `expected.md` and note any statement that
   is not true. Do not correct the agent, and carry on to the next step
   unless the project is left in a state the next step cannot start from.
3. Keep to the model and the harness for the whole task.

## Record
Name the run `<date>-<task>-<harness>-<model>`, e.g.
`2026-12-17-blank-project-pi-sonnet-5-5`. From the project:

```sh
run=<date>-<task>-<harness>-<model>
out=<path to this repo>/evals/results/diffs/$run.diff
{ git log --all --graph --oneline --decorate; echo; git diff <start>..<end>; } > $out
```

`<start>` is the commit the task started from and `<end>` the branch it
ended on. Then add a line for the run to
[results/results.md](results/results.md).

# Comparing Harnesses
To have several harnesses do the same task on this repo with the same
model, give each its own worktree and branch from the same commit:

```sh
git worktree add ../skills-pi -b feature-publish-pi milestone-1
git worktree add ../skills-opencode -b feature-publish-opencode milestone-1
git worktree add ../skills-claude -b feature-publish-claude milestone-1
```

- Install the skills in each worktree for its harness. `.agents/` and
  `skills-lock.json` are ignored by git, so the install does not show in
  the diff.
- Run the task in each, and record each as above, with
  `git diff milestone-1..<branch>` for the diff.
- The branches are for comparison. None is merged unless the user picks
  one. Remove the others with `git worktree remove` and delete their
  branches once the results are recorded.
