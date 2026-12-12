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
- Other text the user has added inside the block is an instruction for the
  skill whose heading it is under.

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
     under `## Workflow` is `OFF`.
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
- **External Forge to `OFF`.** Stop syncing. Nothing in the repo or on the
  forge is changed.
- **Systems Engineering or Documentation to `OFF`.** Stop and ask the user
  what is to happen to that skill's directory before doing anything. Nothing is deleted or moved
  back without the user's word.

If the skill being handed to is not available, tell the user and leave the
project as it is.
