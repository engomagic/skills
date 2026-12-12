Settings
========

The settings for the Engomagic skills are kept in the project's `AGENTS.md`
between `<engomagic>` and `</engomagic>` tags. One block holds the settings
for all the Engomagic skills, each under its own heading.

# The Default Block

```markdown
<engomagic>
# Engomagic Skills Settings

## Workflow
Systems Engineering is OFF
Documentation is OFF
External Forge is OFF

## Systems Engineering
Systems Engineering Rigor level is LOW

## Documentation
User Documentation is OFF
Engineering Manuals is OFF

## Forge
Forge Location is GITHUB

## Git Workflow
Feature Branches is OFF
DEFAULT

## Versions
DEFAULT
</engomagic>
```

# Reading The Settings
- Each setting is one line: the setting's name, then its value as the last
  word, in capitals.
- A setting that is missing from the block, or has a value that is not one
  of its values, takes its default. Tell the user and do not correct it
  without being asked.
- An `<engomagic-workflow>` block is from an older version and is not read.
  If one is found, tell the user and leave it alone.
- `## Git Workflow` and `## Versions` hold `DEFAULT` or the user's own
  text, see Overrides. `## Git Workflow` also holds the Feature Branches
  setting, on a line of its own.
- Other text the user has added inside the block is an instruction for the
  skill whose heading it is under.

# Overrides
`## Git Workflow` and `## Versions` let a project replace parts of this
skill's version control with its own.

| Heading | `DEFAULT` means | An override can change |
| :-- | :-- | :-- |
| `## Git Workflow` | The branches, merge order, task and release flow, and commit and merge messages in [git-workflow.md](git-workflow.md) apply. | Branch names, which branches exist, the merge order, how tasks and releases flow, and the message formats. |
| `## Versions` | The version numbers and tags in the Versions section of [git-workflow.md](git-workflow.md) apply. | The version number scheme, the tag names, and when a tag is made. |

- When the heading holds anything other than `DEFAULT`, that text is the
  user's rule and takes precedence over this skill and its references.
- An override changes only what it states. Everything it does not mention
  stays as the default.
- The Hard Rules in `SKILL.md` still apply, unless the override changes one
  in plain words.
- If an override is unclear, or cannot work with the rest of the workflow,
  ask the user before any branch, merge or tag is made.
- Read the overrides before creating a branch, committing, merging, tagging
  or releasing, and say which are in force in the start up report.

# When The Block Is Missing
During the Start Up Check:

1. If the project has no `AGENTS.md`, create it holding only the block.
   Otherwise add the block at the end of the file. Change nothing else in
   the file.
2. Use the defaults exactly as above.
3. Tell the user, in the start up report:
   - That the settings block was added to `AGENTS.md`.
   - What the defaults mean: the workflow runs on its own with a need,
     milestones and tasks, there are no requirements and no traceability,
     no documentation skill is used, and no forge is used so the repo is
     the only record. The settings under `## Systems Engineering`,
     `## Documentation` and `## Forge` have no effect while their switch
     under `## Workflow` is `OFF`. Feature Branches `OFF` means every task
     branches from `development` and merges back to it. `DEFAULT` under `## Git Workflow` and
     `## Versions` means this skill's own branches, merges, version numbers
     and tags are used.
   - That they change a setting by editing its value in `AGENTS.md`, and
     that `ON` needs the matching skill to be installed:
     `engomagic-sys-eng`, `engomagic-documentation`, or for External
     Forge the adapter for the Forge Location, `engomagic-github-adapter`
     or `engomagic-gitlab-adapter`.
4. Do not commit the change on its own. It goes in with the next commit the
   user directs.

# Changing A Setting
The user changes a setting, by editing `AGENTS.md` or by asking. Never
change one on your own.

- **Systems Engineering to `ON`.** Hand over to the `engomagic-sys-eng`
  skill. It creates `.engomagic/syseng/` and derives its labelled needs
  from `need.md`. `need.md` is not moved or changed.
- **Documentation to `ON`.** Hand over to the `engomagic-documentation`
  skill. It creates `.engomagic/doc/`.
- **Rigor level.** Hand over to the `engomagic-sys-eng` skill.
- **User Documentation or Engineering Manuals.** Hand over to the
  `engomagic-documentation` skill.
- **External Forge to `ON`, or the Forge Location.** Hand over to the
  adapter skill for the Forge Location.
- **Feature Branches to `ON`.** New work can be planned as features with
  nested tasks. The depth and branch naming, if not the default, go in the
  text under `## Git Workflow`. Tasks and branches that already exist are
  not regrouped under features without the user's word. See Feature
  Branches in [git-workflow.md](git-workflow.md).
- **Feature Branches to `OFF`.** Features already in progress are finished
  on their feature branches. New tasks branch from `development`.
- **Git Workflow or Versions.** The user writes the override under the
  heading, or puts `DEFAULT` back. Branches, tags and history that already
  exist are not changed to match without the user's word.
- **External Forge to `OFF`.** Stop syncing. Nothing in the repo or on the
  forge is changed.
- **Systems Engineering or Documentation to `OFF`.** Stop and ask the user
  what is to happen to that skill's directory before doing anything. Nothing is deleted or moved
  back without the user's word.

If the skill being handed to is not available, tell the user and leave the
project as it is.
