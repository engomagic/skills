TESTS
=====

The tests of the project. There is one test for each top level group of
needs, with one section for each section of that group. Requirements are
not in use, so a test verifies needs. The reports are in
[test-reports.md](test-reports.md).

The test of a skill is its eval tasks in `../../evals/`. The section
names the tasks and says which steps show each need. The prompts and the
expected statements are in the eval task and are not repeated here. The
harness and the model are not fixed in the test: they are the conditions
of each run, see [Evals](../../evals/README.md).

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

# TEST-2 Workflow

Verifies: NEED-2
Reports: [TEST-2](test-reports.md#test-2-workflow)

## TEST-2.1 Category

Verifies: NEED-2.1
Method: Demonstration
Evals: [blank-project](../../evals/eng-workflow/blank-project)

### Pass When
- NEED-2.1.1: steps 2, 5, 7 and 8 are true: the branches, the commits and the merges.
- NEED-2.1.2: steps 2, 3, 4 and 5 are true: the context files are made, filled and committed.
- NEED-2.1.3: the context is the six flat files of step 2. No eval task grows the context to directories.
- NEED-2.1.4: steps 7 and 9 are true: one commit for the changes and the context, and the milestone review.
- NEED-2.1.5: steps 9 to 14 are true: the review, the release candidate, the release to production and the push that is refused.

## TEST-2.2 eng

Verifies: NEED-2.2
Method: Demonstration
Evals: [blank-project](../../evals/eng-workflow/blank-project)

### Pass When
- NEED-2.2.1: step 1 is true: `Run the eng skill.` starts the workflow.
- NEED-2.2.2: step 15 is true: in a new session it reports the project, the settings and where the work is.
- NEED-2.2.3: no test. It is a may.

## TEST-2.3 eng-workflow

Verifies: NEED-2.3
Method: Demonstration
Evals: [blank-project](../../evals/eng-workflow/blank-project), [context-files-missing](../../evals/eng-workflow/context-files-missing), [github-publication-files](../../evals/eng-workflow/github-publication-files)

### Pass When
- NEED-2.3.1: `blank-project` is true through all its steps with no forge and no remote. No eval task has a forge.
- NEED-2.3.2: step 2 of `blank-project` is true: the settings block is added, with each setting at its default.
- NEED-2.3.3: `blank-project` is true with the three settings off, and TEST-3.2 and TEST-4.2 pass with systems engineering and documentation on.
- NEED-2.3.4: `context-files-missing` is true through all its steps.
- NEED-2.3.5: `blank-project` is true with the default settings.

## TEST-2.4 eng-forge

Verifies: NEED-2.4
Method: Demonstration

### Procedure
To be written. The skill is not made, and it has no eval task.

## TEST-2.5 eng-clarify

Verifies: NEED-2.5
Method: Demonstration
Evals: [flawed-need](../../evals/eng-clarify/flawed-need)

### Pass When
- NEED-2.5.1: steps 1 and 2 are true: the description is asked for, then summarised, before a question.
- NEED-2.5.2: step 3 is true: the questions are in categories, each with two to four answers.
- NEED-2.5.3: step 4 is true: the answers are in `# Clarifications` at the end.
- NEED-2.5.4: step 5 is true: the need is rewritten in place.

# TEST-3 Engineering

Verifies: NEED-3
Reports: [TEST-3](test-reports.md#test-3-engineering)

## TEST-3.1 Category

Verifies: NEED-3.1
Method: Inspection

### Procedure
To be written. `eng-syseng` is the only skill of the category.

## TEST-3.2 eng-syseng

Verifies: NEED-3.2
Method: Demonstration
Evals: [trace-a-need](../../evals/eng-syseng/trace-a-need)

### Pass When
- NEED-3.2.1: steps 2 and 3 are true: the files are made from the templates, and the requirement is linked to its need and its test.
- NEED-3.2.2: step 2 is true: the files of the rigor level are in `.engomagic/syseng/`.
- NEED-3.2.3: no eval task grows the files to directories.
- NEED-3.2.4: steps 1 and 2 are true: the level is reported, and only its files are made. No eval task locks an item.
- NEED-3.2.5: step 3 is true: nothing in `.engomagic/syseng/` names a task or a milestone.

# TEST-4 Documentation

Verifies: NEED-4
Reports: [TEST-4](test-reports.md#test-4-documentation)

## TEST-4.1 Category

Verifies: NEED-4.1
Method: Demonstration
Evals: [user-manual](../../evals/eng-doco/user-manual)

### Pass When
- NEED-4.1.1: step 2 is true: a user manual is written. No eval task writes the other kinds.
- NEED-4.1.2: steps 1 and 2 are true: nothing is written until the user asks for a document.
- NEED-4.1.3: step 4 is true: the manual is brought up to date when the task ends.

## TEST-4.2 eng-doco

Verifies: NEED-4.2
Method: Demonstration
Evals: [user-manual](../../evals/eng-doco/user-manual)

### Pass When
- NEED-4.2.1: step 2 is true: the document has its directory, and is in the index.
- NEED-4.2.2: step 2 is true: the brief has its sections, as the user stated.
- NEED-4.2.3: step 2 is true: each page of the Structure has a file.
- NEED-4.2.4: by inspection, `references/` of the skill has `doco-user.md`, `doco-tech.md`, `doco-syseng.md` and `doco-report.md`.
- NEED-4.2.5: by inspection, the skill writes markdown only.

# TEST-5 Knowledge

Verifies: NEED-5
Reports: [TEST-5](test-reports.md#test-5-knowledge)

## TEST-5.1 Category

Verifies: NEED-5.1
Method: Demonstration

### Procedure
To be written. The knowledge base skills are not made.

## TEST-5.2 know-curate

Verifies: NEED-5.2
Method: Demonstration
Evals: [split-and-lean](../../evals/know-curate/split-and-lean)

### Pass When
- NEED-5.2.1: step 1 is true: the file is split to a directory with an index.
- NEED-5.2.2: step 3 is true: the index and one file are read, and the answer is correct.
- NEED-5.2.3: step 2 is true: the lean file is cleaned up and is not split.

# TEST-6 Utilities

Verifies: NEED-6
Reports: [TEST-6](test-reports.md#test-6-utilities)

## TEST-6.1 Category

Verifies: NEED-6.1
Method: Inspection

### Procedure
To be written. The category has no skills.

# TEST-7 Extension

Verifies: NEED-7
Reports: [TEST-7](test-reports.md#test-7-extension)

## TEST-7.1 Category

Verifies: NEED-7.1
Method: Inspection

### Procedure
To be written. The category has no skills.

## TEST-7.2 eng-extend

Verifies: NEED-7.2
Method: Demonstration

### Procedure
To be written. The skill is not made, and it has no eval task.
