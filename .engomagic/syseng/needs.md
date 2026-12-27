NEEDS
=====

The labelled needs of the project, derived from `../need.md`. A need
says what the system has to be or do, and is not testable. Each names the
heading of `need.md` it came from.

So far these cover the common need in `need.md`. The needs of the
categories, in the files under `../need/`, are not derived yet.

# NEED-1 Repository

## NEED-1.1 Collection

- **NEED-1.1.1** The repository needs to collect and categorise skills. Source: Description.
- **NEED-1.1.2** The skills need to be a single collection, offered as a plugin for Claude and with an npx install for everything else. Source: Description.
- **NEED-1.1.3** The skills need to be divided into categories. Source: Description.
- **NEED-1.1.4** The collection needs to provide skills for robust engineering, operations management and other utilities. Source: Description.
- **NEED-1.1.5** The workflow skills need to be for different types of workflow, `eng-workflow` for engineering and `ops-workflow` for operations. Source: Description.

## NEED-1.2 Naming

- **NEED-1.2.1** A skill's name needs to start with the prefix for what it serves: `eng`, `ops`, `know` or `util`. Source: Description.
- **NEED-1.2.2** A skill's name needs to be unique across the repository. Source: Description.

## NEED-1.3 Dependencies

- **NEED-1.3.1** The dependencies between skills need to be stated simply. Source: Description.
- **NEED-1.3.2** The dependencies need to form a chain from `eng-workflow` as the base, with `eng-syseng` and `eng-doco` depending on it, and skills defined later depending on those. Source: Description.
- **NEED-1.3.3** A skill needs to keep its own records, separate from those of the skill it depends on. Source: Description.

# NEED-2 Install

## NEED-2.1 Methods

- **NEED-2.1.1** The skills need to be installable as one Claude plugin. Source: Install.
- **NEED-2.1.2** The skills need to be installable with the vercel-labs/skills npx installer, for every skill or for the skills chosen. Source: Install.
- **NEED-2.1.3** A hosted install script should install all the skills and MCPs. Source: Install.

## NEED-2.2 MCPs

- **NEED-2.2.1** MCPs need to be kept in a separate repository and installed separately. Source: Install.
- **NEED-2.2.2** Where a skill needs an MCP, the documentation or the installation method needs to include it. Source: Install.

# NEED-3 Testing

## NEED-3.1 Framework

- **NEED-3.1.1** The repository needs to implement a testing framework that can test skills across different models with different harnesses. Source: Testing.
- **NEED-3.1.2** The framework needs to use predefined evaluation prompts and test cases. Source: Testing.
- **NEED-3.1.3** The framework should follow Harbor, the preferred example, and may be a better equivalent. Source: Testing.
- **NEED-3.1.4** The framework needs to operate in an equivalent way to how Claude tests skills with different evaluation cases. Source: Testing.
- **NEED-3.1.5** The framework needs to work with OpenRouter and with isolated harness set ups. Source: Testing.
- **NEED-3.1.6** The framework may be simple at first. Source: Testing.

## NEED-3.2 Test Cases

- **NEED-3.2.1** Each skill should have test inputs, as files, prompts or chains of prompts. Source: Testing.
- **NEED-3.2.2** Each skill should have expected results, with something objective that can be assessed as having been completed. Source: Testing.
- **NEED-3.2.3** A skill may have multiple test cases. Source: Testing, Clarifications.

## NEED-3.3 Control Of Runs

- **NEED-3.3.1** The test automation scripts need to be controllable. Source: Testing.
- **NEED-3.3.2** Tests need to be run selectively, for a range of models or harnesses, with a run of all tests being rare. Source: Testing.
- **NEED-3.3.3** A test that requires MCP calls to external hardware needs to be able to be excluded from a run. Source: Testing.
- **NEED-3.3.4** The harnesses and models a skill is tested in need to be chosen at each test run, for where the skill is intended to be used, and not fixed beforehand. Source: Testing, Clarifications.

## NEED-3.4 Results

- **NEED-3.4.1** Test results need to be published using the internal documentation skills. Source: Testing.
- **NEED-3.4.2** Test results should be presented as a matrix for each skill, with model and harness. Source: Testing.
- **NEED-3.4.3** At a release point it needs to be possible to tally which skills have been tested in which harnesses and on which models. Source: Testing, Clarifications.

# NEED-4 Publication

## NEED-4.1 Versions

- **NEED-4.1.1** The collection needs to use standard versioning with git tags. Source: Versions.
- **NEED-4.1.2** A version may be kept in a file later, if it is needed. Source: Versions.

## NEED-4.2 Licence And Contributing

- **NEED-4.2.1** The repository needs to be published under the MIT licence. Source: Licence and Contributing.
- **NEED-4.2.2** The repository needs a contributing guide. Source: Licence and Contributing.

# NEED-5 README

## NEED-5.1 Introduction

- **NEED-5.1.1** The top README needs to be a light introduction. Source: README.
- **NEED-5.1.2** The README needs to give a quick install. Source: README.
- **NEED-5.1.3** The README needs to link to all further documentation. Source: README.
- **NEED-5.1.4** The README needs to explain the documentation produced by this repo using its own documentation skill, and link to it. Source: README.

## NEED-5.2 Skills List

- **NEED-5.2.1** The bulk of the README needs to be the skills, each with its name, a truncated description and a link. Source: README.
- **NEED-5.2.2** Each skill in the README needs to show icons for the harness and model combinations it has been tested in, and the score. Source: README.
- **NEED-5.2.3** The skills list in the README needs to link to the test results. Source: README.
- **NEED-5.2.4** The README, as the front page, needs to be kept up to date. Source: README.

# Clarifications

## 2026-12-26
- Should the needs name a minimum set of harnesses and models to test? No. It is left undefined for now and is defined in a test run, see Clarifications in `../need.md`. Affects: NEED-3.1.1, NEED-3.3.4, NEED-3.4.3.
- Which rigor level? Low: needs and tests, with no requirements or design. The testing is iterative and an ongoing experiment, and needs light rigor with traceability. Affects: every need.
- How strong is the need for a hosted install script, which the need calls desirable? Should. Affects: NEED-2.1.3.
- Where do the needs of the categories become labelled needs? Later, from their own files under `need/`. Affects: NEED-1.1.
- What is the score shown for a skill in the README? Open. Affects: NEED-5.2.2.

## 2026-12-27
- Is the repository one plugin or several? One. The needs for plugins are rewritten for a single collection divided into categories, and the prefix of a skill is for what it serves. See Clarifications in `../need.md`. Affects: NEED-1.1.2 to NEED-1.1.5, NEED-1.2.1, NEED-2.1.1 to NEED-2.1.3, NEED-4.1.2.
