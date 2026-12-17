Start
=====

The start up steps for a project that has the workflow are in the skill's
`SKILL.md`. This file is for a project that does not have it yet, or has
it from an older version.

# No .engomagic/ Directory
The project does not use the workflow yet. Offer to set it up, and do
nothing else from this skill until the user accepts.

- Do not offer if the project's `AGENTS.md` says not to ask.
- If the user declines, do not offer again in the session. Tell them that
  a line in `AGENTS.md` saying not to ask stops the offer in later
  sessions.
- If the user accepts, follow Setting Up A New Project.

# Setting Up A New Project

1. Set up the branches first, see New Repo Setup in
   [git-workflow.md](git-workflow.md).
2. Add the settings block to the project's `AGENTS.md`, see
   [settings.md](settings.md).
3. On a `task-1-<name>` branch from `feature-milestone-1`, create
   `.engomagic/` and copy into it the context files from this skill's
   `assets/` directory: `need.md`, `plan.md`, `tasks.md`, `notes.md`,
   `merges.md` and `releases.md`. Task 1 is normally the initial scope and
   plan.
4. `need.md` records what the user states. Ask the user to describe the
   need, do not write it for them.
5. Ask the user for the milestones and write them into `plan.md` with
   their descriptions. Plan the first milestone, see Planning A Milestone
   in [curate-context.md](curate-context.md).
6. Carry on from step 2 of Start Up in the skill's `SKILL.md`.

# Older Projects
A project set up with an earlier version of this workflow can have
`needs.md` in place of `need.md`, a `tests.md`, or task checklists in
`notes.md`. Tell the user what differs from the layout in
[curate-context.md](curate-context.md) and ask before renaming, moving or
removing anything.
