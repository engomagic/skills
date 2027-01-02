TESTS
=====

The tests of the project. There is one test for each top level group of
needs, with one section for each section of that group. Requirements are
not in use, so a test verifies needs. The reports are in
[test-reports.md](test-reports.md).

# TEST-1 Framework

Verifies: NEED-1
Reports: [TEST-1.1](test-reports.md#test-11-repo), [TEST-1.2](test-reports.md#test-12-install), [TEST-1.3](test-reports.md#test-13-testing)

## TEST-1.1 Repo

Verifies: NEED-1.1
Method: Inspection

### Procedure
1. List the directories in `skills/`, and the skills in each.
2. List each `SKILL.md` in `skills/`, with the `name` and the
   `description` in its frontmatter and the name of its directory.
3. Read Skills and Dependencies in the README.

### Pass When
- NEED-1.1.1: each skill is in one category directory of `skills/`, and the plugin in `.claude-plugin/marketplace.json` lists each skill.
- NEED-1.1.2: each name is a prefix, or starts with a prefix and a hyphen, and is the same as its directory. Each prefix is in the prefix table of the README.
- NEED-1.1.3: no name is in the list two times.
- NEED-1.1.4: each description starts with `<name> provides` and says when to use the skill.
- NEED-1.1.5: the README has a Requires column for each skill, and a Dependencies section.

## TEST-1.2 Install

Verifies: NEED-1.2
Method: Demonstration

### Set Up
Node.js 22.20 or later, and Claude Code. An empty directory for each
install, outside the repository.

### Procedure
1. Run `claude plugin validate .` in the repository, then
   `claude plugin list`.
2. In an empty directory, run
   `npx skills add <repo> --skill '*' -a pi -y`, then the same with
   `-a claude-code`.
3. In an empty directory, run
   `npx skills add <repo> --skill eng eng-workflow -a pi -y`.
4. Run `npx skills add <repo> --list`.

`<repo>` is the path to the clone for the commit under test, or
`engomagic/skills` for the release on GitHub.

### Pass When
- NEED-1.2.1: the validation passes, and the `engomagic` plugin is listed as enabled with its skills available.
- NEED-1.2.2: each install ends with no error, and each skill is in `.agents/skills/` or `.claude/skills/`.
- NEED-1.2.3: step 2 installs every skill, and step 3 installs `eng` and `eng-workflow` only.
- NEED-1.2.4: the list is in the order of the Skills table in the README.

## TEST-1.3 Testing

Verifies: NEED-1.3
Method: Demonstration

### Procedure
1. Run one eval task with the test framework, in two harnesses and with
   two models.
2. List the eval tasks in `evals/` for each skill.
3. Run one task for one harness and one model only.
4. Run one task through OpenRouter, in an isolated harness set up.
5. Read the results matrix.

Until the test framework is made, the demonstration is the runs made by
hand, in `evals/results/results.md`.

### Pass When
- NEED-1.3.1: the framework runs the task in each harness and with each model, and gives a result for each.
- NEED-1.3.2: each skill has one eval task or more, with an `instruction.md` and an `expected.md` of statements that are true or false.
- NEED-1.3.3: only the task, harness and model that were selected are run.
- NEED-1.3.4: the run through OpenRouter completes, and the harness loads nothing from the set up of the user.
- NEED-1.3.5: the matrix has a row for each skill and task, and a column for each harness, with the model.
