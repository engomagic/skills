USER MANUAL BRIEF
=================

What this document is to be. Everything written in it follows this brief.
The brief is changed only as the user states or agrees.

# Kind
user

# Reader
Someone who uses an agent harness, such as Claude Code, Pi or Opencode,
and wants to use the Engomagic skills in their own project. They know git
and their harness. They have not read the skills and do not need to.

# Intent
The reader can install the skills, start the workflow with `/eng`, set
the settings, and knows what each skill is for and how the workflow, the
clarifier, the curator, systems engineering and documentation are used
together.

# Tone
Plain and direct, second person, present tense. Short sentences. No
marketing.

# Structure
- [User Manual](index.md) : What the skills are, who they are for, and where to go next.
- Introduction
  - [Overview](introduction/overview.md) : The skills, what each is for, and how they fit together.
  - [Quick Start](introduction/quick-start.md) : From nothing to a project with the workflow set up and a first plan.
  - [Install](introduction/install.md) : Every way of installing, for each harness, and where the skills are put.
- Skills
  - [eng-workflow](skills/eng-workflow.md) : The project and git workflow, its context files, and what waits for you.
  - [eng-clarify](skills/eng-clarify.md) : The interview that clarifies a need.
  - [eng-syseng](skills/eng-syseng.md) : Systems engineering traceability and its rigor levels.
  - [eng-doco](skills/eng-doco.md) : Documents written from a brief and kept current.
  - [know-curate](skills/know-curate.md) : How context files are kept small enough to read.
- Guides
  - [From Need To Release](guides/need-to-release.md) : One project from its need to a release, using the skills together.
- Reference
  - [Settings](reference/settings.md) : Every setting, its values and its default.

# Sources
- `README.md` : What the collection is, the skills and their state.
- `skills/1-workflow/eng/SKILL.md` : The entry point.
- `skills/1-workflow/eng-workflow/` : The workflow, its references and its default settings.
- `skills/1-workflow/eng-clarify/SKILL.md` : The clarifier.
- `skills/2-engineering/eng-syseng/` : Systems engineering.
- `skills/3-documentation/eng-doco/` : Documentation.
- `skills/4-knowledge/know-curate/SKILL.md` : The curator.
- `.claude-plugin/marketplace.json` : The plugin and marketplace names.

# Guidelines
- A skill is named in backticks, as `eng-workflow`.
- Skills that are planned and not written are left out, or marked as not
  written yet.
- The state of each skill and its test results stay in the README, and
  are not repeated here.
- A task that adds a skill adds its page under Skills.
