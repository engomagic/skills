AGENTS
======

Read @README.md

This is a collection of skills for robust engineering, operations management
and other utilities.

The test methodology has yet to be implemented but it is intended to be tested
across multiple harnesses and models.

The evals in `evals/` are the tests of the skills. They are summarised in
the tests and the test reports of the systems engineering records,
`.engomagic/syseng/tests.md` and `.engomagic/syseng/test-reports.md`: a
test names the eval tasks that show each need, and a report summarises
their runs. When an eval task is added, changed or run, bring both up to
date. The prompts, the expected statements and the log of runs stay in
`evals/` and are not copied.

The repo is public on GitHub as `engomagic/skills`. To try a change to a
skill before it is released, install from a local copy of this repo, see
Local Install in `.engomagic/doco/user-manual/introduction/install.md`.

There is an uncommitted .examples/ directory where reference designs and
information is placed and can be referred to by the user.

<engomagic>

Set to on to use systems engineering traceability
- `syseng`: on

Set the systems engineering rigor level to low, medium or high
- `syseng-rigor`: low

Lock the needs, requirements, design and tests that are agreed, each as none, an item or a range
- `syseng-lock-needs`: none
- `syseng-lock-requirements`: none
- `syseng-lock-design`: none
- `syseng-lock-tests`: none

Set to on to auto produce user and engineering documentation
- `doco`: on

Set to on to synchronise context and branch rules with GitHub or Gitlab, or others.
- `forge`: off

Set to custom and write custom instructions to vary how the context is curated
- `curate-context`: default

Set to custom and write custom instructions to vary the git workflow
- `git-workflow`: default

Set to custom and write custom instructions to vary the project workflow
- `project-workflow`: default

Set to custom and write custom instructions to vary the release version numbers system
- `versions`: default

</engomagic>
