Workflow Skills
===============

Workflow skills define how an agent and a human work on a project across
sessions. There is one for each type of workflow, such as engineering and
operations. A workflow skill does three things:

1. **Sets up file based context recording.** It creates and describes the
   files in the project that hold the context an agent needs between
   sessions, such as needs, plans, tasks, notes, merges and releases.
2. **Defines the git or version control workflow.** Branches, commits,
   merges, tags and releases, and which steps need human approval.
3. **Defines the instructions for operating and maintaining the context.**
   When each context file is read and updated, and how it is kept short and
   true as the project moves on.

# Skills

| Skill | Description |
| :-- | :-- |
| [eng](eng/SKILL.md) | Entry point that starts the [eng-workflow](eng-workflow/SKILL.md) skill. |
| [eng-workflow](eng-workflow/SKILL.md) | The Engomagic workflow, using an `.engomagic/` directory in the project root. |
| [eng-clarify](eng-clarify/SKILL.md) | An interview that clarifies a need: finds what contradicts, is left out, conflicts or is implied, asks categorised questions, records the answers and rewrites the need in place. |

# Adding A Workflow Skill

A workflow skill belongs here if it covers all three of the points above
for one way of working. A skill that only covers one part, such as a
commit message convention, belongs with the workflow it is part of, as a
reference file in that skill.
