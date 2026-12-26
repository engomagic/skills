TESTS
=====

The tests of the project, in the order they would be run. A test is a
method that verifies one or more needs, since requirements are not in
use. Its runs are in `test-reports.md`.

A test of a skill is one of its eval tasks under `evals/`. The harness
and model are not fixed in the test: they are the conditions of each
run, given in its report.

# TEST-1 Skill Names

Verifies: NEED-1.2.1, NEED-1.2.2
Method: Inspection

## Description
Shows that every skill in the repository is named with the prefix of its
plugin, and that no two skills have the same name.

## Procedure
1. List every `SKILL.md` under `skills/` and `plugins/`, with the
   `name` in its frontmatter and the name of its directory.
2. For each, check the name is the plugin's prefix or starts with the
   prefix and a hyphen: `engo` under `skills/`, and the plugin's own
   under `plugins/<plugin>/`.
3. Check each name is the same as its directory.
4. Check no name is in the list twice.

## Pass When
- NEED-1.2.1: every name starts with the prefix of its plugin.
- NEED-1.2.2: no name is listed twice.
