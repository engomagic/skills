Start
=====

The start up steps for a project that has the workflow are in the skill's
`SKILL.md`. This file is for a project that does not have it yet, or has
only part of it.

# No .engomagic/ Directory
The project does not use the workflow yet. Offer to set it up, and do
nothing else from this skill until the user accepts. This is the same
when the project is not a git repository yet: say so in the offer, and
the set up creates the repository first.

- Do not offer if the project's `AGENTS.md` says not to ask.
- If the user declines, do not offer again in the session. Tell them that
  a line in `AGENTS.md` saying not to ask stops the offer in later
  sessions.
- If the user accepts, follow Setting Up A New Project.

# Context Files Missing
The project has an `.engomagic/` directory, but not all of `need.md`,
`plan.md`, `tasks.md`, `notes.md`, `merges.md` and `releases.md`. Tell the
user which are there and which are missing, and offer to set up the rest,
as above.

- If the user accepts, follow Setting Up A New Project, and in it create
  only the files that are missing. A file that is there is kept as it is:
  a `need.md` that is already written is the need, do not ask for it
  again or replace it.
- The same goes for the branches and the settings block. Create only what
  is missing.

# Setting Up A New Project

1. Set up the repository and the branches first, see New Repo in
   [git-workflow.md](git-workflow.md). If the project is not a git
   repository, this is where `git init` is run.
2. Add the settings block to the project's `AGENTS.md`, see
   [settings.md](settings.md).
3. On a `task-1-<name>` branch from `milestone-1`, create
   `.engomagic/` and copy into it the context files from this skill's
   `assets/` directory: `need.md`, `plan.md`, `tasks.md`, `notes.md`,
   `merges.md` and `releases.md`. Task 1 is normally the initial scope and
   plan.
4. `need.md` records what the user states. Ask the user to describe the
   need, do not write it for them. If the need is already written, read
   it in full. Once there is a need, offer to clarify it, see Clarifying
   The Need in [project-workflow.md](project-workflow.md).
5. Ask the user for the milestones and write them into `plan.md` with
   their descriptions. Plan the first milestone, see Planning A Milestone
   in [project-workflow.md](project-workflow.md).
6. Carry on from step 2 of Start Up in the skill's `SKILL.md`.
