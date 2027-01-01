Settings
========

The settings for the Engomagic skills are kept in the project's `AGENTS.md`
between `<engomagic>` and `</engomagic>` tags. One block holds the settings
for all the Engomagic skills.

# The Default Block
The default block is [assets/settings-default.md](../assets/settings-default.md).
When creating the block, copy that file exactly, tags included.

# Reading The Settings
- Each setting is one list line: the setting's name in backticks, a colon,
  then its value. The line above it tells the user what the setting does.
- A setting that is missing from the block, or has a value that is not one
  of its values, takes its default. Tell the user and do not correct it
  without being asked.
- Every setting of every Engomagic skill is in the default block, so no
  setting is hidden. A skill's own settings are on the lines under the
  setting that turns it on, and that skill says what they mean. When a
  skill gains a setting, it is added to the default block and to the table
  below.
- Other lines the user has added inside the block are left as they are.

| Setting | Values | Meaning |
| :-- | :-- | :-- |
| `syseng` | `off`, `on` | `off`: this workflow runs on its own, with a need, milestones and tasks, and no requirements, traceability or test records. `on`: the `eng-syseng` skill is used. |
| `syseng-rigor` | `low`, `medium`, `high` | The rigor level of the `eng-syseng` skill, which defines the levels. Read only when `syseng` is `on`. |
| `syseng-lock-needs`, `syseng-lock-requirements`, `syseng-lock-design`, `syseng-lock-tests` | `none`, one item, or a range | What is locked of each kind, as the `eng-syseng` skill defines. Read only when `syseng` is `on`. |
| `doco` | `off`, `on` | `on`: the `eng-doco` skill is used, with `syseng` `on` or `off`. It has no settings of its own. |
| `forge` | `off`, `on` | `off`: the repo is the only record. `on`: the `eng-forge` skill syncs the context and the branch rules with the forge. |
| `curate-context` | `default`, `custom` | `default`: the context files, their formats and when they are updated, in [curate-context.md](curate-context.md), apply. |
| `git-workflow` | `default`, `custom` | `default`: the branches, merges and messages in [git-workflow.md](git-workflow.md) apply. |
| `project-workflow` | `default`, `custom` | `default`: the planning and task steps in [project-workflow.md](project-workflow.md) apply. |
| `versions` | `default`, `custom` | `default`: the version numbers and tags in the Versions section of [git-workflow.md](git-workflow.md) apply. |

# Custom Instructions
`curate-context`, `git-workflow`, `project-workflow` and `versions` let a
project replace parts of this skill with its own. The user sets the value to `custom` and
writes their instructions on the lines under the setting, inside the
block:

```markdown
Set to custom and write custom instructions to vary the git workflow
- `git-workflow`: custom
  The production branch is `main`. Fix branches are not used.
```

- The instructions are the user's rule and take precedence over this skill
  and its references.
- They change only what they state. Everything they do not mention stays
  as the default.
- Where they rename a branch, every file of this skill that names the
  default branch means the renamed one. This includes the batch, release
  and prune procedures.
- The Hard Rules in `SKILL.md` still apply, unless the instructions change
  one in plain words.
- `custom` with no instructions under it is the default. Tell the user.
- If the instructions are unclear, or cannot work with the rest of the
  workflow, ask the user before any branch, merge or tag is made.
- Read them before creating a branch, committing, merging, tagging or
  releasing, and say which settings are `custom` in the start up report.
- `curate-context` instructions are read before the context is read or
  updated. They can add a file to `.engomagic/` and say what it holds,
  when it is updated and when it leaves, or change how a default file is
  kept. A file they add is part of the context: read it at start up with
  the others, and do not treat it as stray.

# When The Block Is Missing
At start up:

1. If the project has no `AGENTS.md`, create it holding only the block.
   Otherwise add the block at the end of the file. Change nothing else in
   the file.
2. Tell the user, in the start up report, that the block was added, that
   every setting is at its default and what that means, and that they
   change a setting by editing its value in `AGENTS.md`. `on` needs the
   matching skill to be installed: `eng-syseng`, `eng-doco` or
   `eng-forge`.
3. Do not commit the change on its own. It goes in with the next commit.

# Changing A Setting
The user changes a setting, by editing `AGENTS.md` or by asking. Never
change one on your own.

- **`syseng` to `on`.** Hand over to the `eng-syseng` skill. It creates
  `.engomagic/syseng/` and derives its labelled needs from `need.md`.
  `need.md` is not moved or changed.
- **`doco` to `on`.** Hand over to the `eng-doco` skill. It creates
  `.engomagic/doco/`.
- **`forge` to `on`.** Hand over to the `eng-forge` skill.
- **`forge` to `off`.** Stop syncing. Nothing in the repo or on the forge
  is changed.
- **`syseng` or `doco` to `off`.** Stop and ask the user what is to happen
  to that skill's directory before doing anything. Nothing is deleted or
  moved back without the user's word.
- **`curate-context`, `git-workflow`, `project-workflow` or `versions`.**
  The user writes
  the instructions under the setting, or puts `default` back. Branches,
  tags, history and context files that already exist are not changed to
  match without the user's word.

If the skill being handed to is not available, tell the user and leave the
project as it is.
