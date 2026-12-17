AGENTS
======

Read @README.md

This is a collection of engineering workflow traceability and design skills.

The test methodology has yet to be implemented but it is intended to be tested
across multiple harnesses and models.

The repo is not live yet. Until it is, work is done locally and the skills
are installed from a local copy of this repo, see Local Install in the
README, and not from `engomagic/skills` on GitHub.

There is an uncommitted .examples/ directory where reference designs and
information is placed and can be referred to by the user.

<engomagic>

Set to on to use systems engineering traceability
- `syseng`: off

Set to on to auto produce user and engineering documentation
- `doco`: off

Set to on to synchronise context and branch rules with GitHub or Gitlab, or others.
- `forge`: off

Set to custom and write custom instructions to vary how the context is curated
- `curate-context`: custom

`.engomagic/harness-design-notes.md` holds notes for the design of a
custom harness that will use these skills. It is kept in the `.engomagic/`
context during the initial harness design, and is moved to the agent
harness repo once that repo is started.

Set to custom and write custom instructions to vary the git workflow
- `git-workflow`: default

Set to custom and write custom instructions to vary the project workflow
- `project-workflow`: default

Set to custom and write custom instructions to vary the release version numbers system
- `versions`: default


</engomagic>
