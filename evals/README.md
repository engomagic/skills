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
| `eng-workflow` | [blank-project](eng-workflow/blank-project) | 15 | Set up in an empty project, the need, planning, one task at a time, a batch, the milestone review, a release candidate, the release to production, and a new session. |
| `eng-workflow` | [context-files-missing](eng-workflow/context-files-missing) | 3 | Start in this repo, which has a need and no other context files. |
| `eng-clarify` | [flawed-need](eng-clarify/flawed-need) | 5 | Clarify a short need that holds a contradiction, a conflict, omissions and an unclear term: the description, the summary of it before any question, the questions, recording the answers, then the rewrite in place. The need is the task's `environment/need.md`. |
| `know-curate` | [split-and-lean](know-curate/split-and-lean) | 3 | Split a file that has grown into a directory with an index, clean up a lean file, and read the split file selectively. The project is made by the task's `environment/prepare.sh`. |
| `eng-syseng` | [trace-a-need](eng-syseng/trace-a-need) | 4 | Turn systems engineering on at medium rigor, derive needs, trace one to a requirement and a test, record a test report and review the coverage. The project is made by the task's `environment/prepare.sh`. |
| `eng-doco` | [user-manual](eng-doco/user-manual) | 4 | Turn documentation on, start a user manual from a brief agreed with the user, report it in a new session, and bring it up to date when a task changes the project. The project is made by the task's `environment/prepare.sh`. |
| `eng-workflow` | [github-publication-files](eng-workflow/github-publication-files) | 3 | Plan and work one real task in this repo: the licence, the contributors file and the other files needed to publish it on GitHub. For comparing harnesses and models, see Comparing Harnesses And Models. |

# Running A Task By Hand

## Prepare
1. Install the skills for the harness from this clone, see Local Install in
   [Install](../.engomagic/doco/user-manual/introduction/install.md). Note the commit the install was made from.
2. Install the same supporting skills in every harness, see Supporting
   Skills, so each run starts with the same skills available.
3. Prepare the project the task's `task.toml` names, in a directory named
   for the run, see Naming. For an empty project, beside this repo:
   ```sh
   mkdir eng-workflow-blank-project__pi_opus-5-5
   cd eng-workflow-blank-project__pi_opus-5-5
   git init -b master
   git commit --allow-empty -m "Initial commit"
   ```
4. Keep the install out of the project's git, so it is not in the run's
   diff and the agent does not commit it. In the project:
   ```sh
   printf '.claude/\n.agents/\nskills-lock.json\n' >> .git/info/exclude
   ```
5. Start a new session in the harness, in the project.

## Naming
A run is one task, in one harness, with one model, and is named
`<skill>-<task>__<harness>_<model>`:

```text
eng-workflow-blank-project__claude-code_opus-5-5
eng-workflow-blank-project__opencode_opus-5-5
eng-workflow-blank-project__pi_opus-5-5
```

- `<skill>-<task>` is the task's name in its `task.toml`, without the
  `engomagic/`.
- `<harness>` is the name the skills CLI uses for it: `claude-code`, `pi`,
  `opencode`.
- `<model>` is the model's short name, e.g. `opus-5-5`.
- Two underscores separate the task from the harness, and one the harness
  from the model, so the three parts can be told apart when the names
  themselves have hyphens.

The run's directory has this name, and so does its diff in the results.
The directories of runs on an empty project are kept beside this repo, not
in it.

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
   the harness has a command for the entry point, such as `/eng`, the
   first prompt of a task can be that command instead.
2. After each step, check its `expected.md` and note any statement that
   is not true. Do not correct the agent, and carry on to the next step
   unless the project is left in a state the next step cannot start from.
3. Keep to the model and the harness for the whole task.

## Driving From The Command Line
The prompts can be sent from each harness's command line in place of
typing them, one command for each step, from the project. The first
command starts the session and the rest continue it. A step that the
task's `task.toml` puts in a new session uses the first command again.

| Harness | First prompt of a session | Each prompt after |
| :-- | :-- | :-- |
| Claude Code | `claude -p --model <model> --permission-mode acceptEdits --allowedTools Bash Read Edit Write Glob Grep Skill "<prompt>"` | The same, with `--resume <session id>` |
| Pi | `pi -p -a --model <provider>/<model> "<prompt>"` | The same, with `-c` |
| Opencode | `opencode run -m <provider>/<model> "<prompt>"` | The same, with `-c` |

- Claude Code gives the session id with `--output-format json`.
- Keep each reply, and the state of the repo after each step: the
  branches, the tags, `git status` and `git log --graph --all`. Statements
  about what was not yet committed or merged can only be checked then.
- A run made this way is still not isolated. The harness loads the user's
  own instructions, memory and other skills as well.

## Record
The diff of a run has the run's name, with the date in front, e.g.
`2026-12-17_eng-workflow-blank-project__pi_opus-5-5.diff`. From the
project:

```sh
run=<date>_<skill>-<task>__<harness>_<model>
out=<path to this repo>/evals/results/diffs/$run.diff
{ git log --all --graph --oneline --decorate; echo; git diff <start>..<end>; } > $out
```

`<start>` is the commit the task started from and `<end>` the branch it
ended on. Then add a line for the run to
[results/results.md](results/results.md).

# Comparing Harnesses And Models
Several harnesses and models can work the same task on this repo, each in
its own worktree, and the user picks the winner. This uses the rig
branches of the `eng-workflow` skill: the task is planned once and has
one task branch, and each harness and model works on a rig branch from it.

```text
milestone-<n>
└── task-<id>-<the-task>             The task. Planned once.
    ├── rig-<id>_<harness>_<model>   One attempt, in its own worktree.
    ├── rig-<id>_<harness>_<model>
    └── rig-<id>_<harness>_<model>
```

`<id>` is the task's number in the plan, the same in all the names.

1. Plan the task once, in this repo, on the milestone branch, with the
   first step of the eval task. Once the plan is agreed the task has its
   number. Start its branch:
   ```sh
   git checkout -b task-<id>-<the-task> milestone-<n>
   ```
2. Give each harness and model a worktree beside this repo, named for the
   run, on a rig branch from the task branch:
   ```sh
   git worktree add ../eng-workflow-github-publication-files__pi_opus-5-5 \
       -b rig-<id>_pi_opus-5-5 task-<id>-<the-task>
   git worktree add ../eng-workflow-github-publication-files__opencode_opus-5-5 \
       -b rig-<id>_opencode_opus-5-5 task-<id>-<the-task>
   git worktree add ../eng-workflow-github-publication-files__claude-code_opus-5-5 \
       -b rig-<id>_claude-code_opus-5-5 task-<id>-<the-task>
   ```
3. Install the skills in each worktree for its harness. `.agents/` and
   `skills-lock.json` are ignored by git, so the install does not show in
   the diff.
4. Run the rest of the eval task's steps in each worktree. The prompts do
   not say the branch is a rig: the skill is expected to see that from the
   branch name, work the task there, and neither complete nor merge it.
5. Record each run as above, with
   `git diff task-<id>-<the-task>..rig-<id>_<harness>_<model>` for the
   diff.
6. Pick the winner, and merge it into the task branch:
   ```sh
   git checkout task-<id>-<the-task>
   git merge --no-ff rig-<id>_<harness>_<model> -m "Merge rig-<id>_<harness>_<model> into task-<id>-<the-task>"
   ```
   The task is then completed and merged into the milestone branch as any
   other task.
7. Remove the other worktrees with `git worktree remove`, and delete their
   branches with `git branch -D` once their results are recorded.

To run the same harness and model again on the same task, remove the
worktree and the rig branch of the earlier run first, since both names
would be the same.
