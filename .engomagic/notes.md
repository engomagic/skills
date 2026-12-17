NOTES
=====

The README has the repo structure and how the skills are installed. These
notes hold what the next session needs that the README does not say.

# Current Status
- Milestone 1 [/] <Title to be given by the user>

# Completed Work

# Carried Forward
## Task 1 - Initial Scope and Plan
- The milestones are still to be given by the user and written into
  `plan.md`, and the first milestone planned.
- `skills/documentation/` and `skills/engineering/` are untracked work
  from before the workflow was set up. The user is to say which task
  commits them.

## engo-workflow restructure
- The user is reviewing `references/curate-context.md` and may have
  further notes on it.
- When that review is done, revisit the `Read @need.md` and
  `Read @notes.md` lines dropped from the `plan.md` asset, and make sure
  what they did is captured in the skill.
- Then identify what in `curate-context.md` belongs to the project
  workflow and not to curating the context.

# Decisions
- Skills are named `engo` and `engo-<thing>` as `need.md` says:
  `engo-workflow`, `engo-syseng`, `engo-doco`. Documentation is kept in
  `.engomagic/doco/`. One `engo-forge` skill, not yet written, replaces
  the per forge adapter skills.
- A skill's `description` starts with the skill's name, `engo-<thing>
  provides ...`, with no `[Engomagic]` prefix and no quotes. It is plain
  YAML, so it must not contain `: ` or ` #`.
- `need.md` is the text of the user's `.TODO.md`, moved without rewording.
  Only its title was changed to `NEED`.

# Open Questions
- The Workflow Notes at the end of `need.md` describe batch mode, the task
  commits and subagents, which the `engo-workflow` skill already has.
  Is anything in them still to be done?
- The repo has no remote set.
- Decision to be made on how the install is specified. `engo` is a skill
  of its own, so the skills CLI needs it named alongside `engo-workflow`.
  The README install commands now name both. Either the commands name
  every skill wanted, or an install script installs a default selection
  of skills.
