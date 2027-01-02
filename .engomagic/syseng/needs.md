NEEDS
=====

The labelled needs of the project. Each need labels a statement in
`../need.md` and names the heading it comes from. A need says what the
system has to be or do. The full text is in `../need.md`.

The groups follow the files of the need. `NEED-1` is for `../need.md`.
The files in `../need/` have no labelled needs yet.

# NEED-1 Framework

## NEED-1.1 Repo

- **NEED-1.1.1** The repository needs to hold one collection of skills, divided into categories. Source: Description.
- **NEED-1.1.2** A skill name needs to start with the prefix for what the skill serves: `eng`, `ops`, `know`, `util`, or a prefix added later. Source: Description, Collection.
- **NEED-1.1.3** A skill name needs to be unique in the repository. Source: Description.
- **NEED-1.1.4** A skill description should start with `<name> provides`, then say when to use the skill. Source: Collection.
- **NEED-1.1.5** The repository needs to state the dependencies between skills simply. Source: Description.

## NEED-1.2 Install

- **NEED-1.2.1** The skills need to install as one Claude plugin. Source: Install.
- **NEED-1.2.2** The skills need to install with the vercel-labs/skills npx installer in every other harness. Source: Install.
- **NEED-1.2.3** The npx installer needs to install every skill, or only the skills chosen. Source: Install.
- **NEED-1.2.4** The npx installer needs to list the skills in the order of the Skills table in the README. Source: the user, 2027-01-02.

## NEED-1.3 Testing

- **NEED-1.3.1** The repository needs a test framework that tests skills across different models and harnesses. Source: Testing.
- **NEED-1.3.2** Each skill should have test cases: inputs as files or prompts, and expected results that can be assessed objectively. Source: Testing.
- **NEED-1.3.3** Tests need to be run selectively, for a range of models or harnesses. Source: Testing.
- **NEED-1.3.4** The test framework needs to work with OpenRouter and with isolated harness set ups. Source: Testing.
- **NEED-1.3.5** Test results need to be published as a matrix for each skill, with model and harness. Source: Testing.
