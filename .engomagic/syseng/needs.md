NEEDS
=====

The labelled needs of the project. Each need labels a statement in
`../need.md` and names the heading it comes from. A need says what the
system has to be or do. The full text is in `../need.md`.

The groups follow the files of the need. `NEED-1` is for `../need.md`,
and each group after it is for one category, with its file in
`../need/`. In a category group, the first section is for the category
and each section after it is for one skill, with a link to where the
need for it is written.

A skill gets a section when it is made, or is planned in the current
milestone. The skills that are not labelled yet are named at the end of
their group.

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

# NEED-2 Workflow

From [Workflow Skills](../need/workflow.md).

## NEED-2.1 Category

From [Description](../need/workflow.md#description).

- **NEED-2.1.1** The workflow skills need to provide the git workflow: branches, commits, merges and releases.
- **NEED-2.1.2** The workflow skills need to keep a local context in `.engomagic/`, committed with the project: the need, milestones, tasks, merge notes and releases.
- **NEED-2.1.3** The context needs to start as a few flat files, expand to directories when the project grows, and be read only as needed.
- **NEED-2.1.4** The commits of a task need to show the context updates, the file changes and the documentation changes in one easy review.
- **NEED-2.1.5** The workflow skills need to manage the releases and provide the guard rails for merges.

## NEED-2.2 eng

From [/eng](../need/workflow.md#eng).

- **NEED-2.2.1** The `eng` skill needs to be the entry point: it says the work continues with `eng-workflow`, and calls that skill.
- **NEED-2.2.2** The `eng` skill needs to start a session with a review of the project context.
- **NEED-2.2.3** The `eng` skill may hold what stands in for a harness and is not in the workflow skill.

## NEED-2.3 eng-workflow

From [/eng-workflow](../need/workflow.md#eng-workflow).

- **NEED-2.3.1** The workflow needs to work with or without a forge, and keep the release, merge request, milestone and issue records locally.
- **NEED-2.3.2** The skill needs to manage the settings for the options of the workflow.
- **NEED-2.3.3** The workflow needs to work with or without systems engineering, documentation and a forge, each kept by its own skill in its own context.
- **NEED-2.3.4** The workflow needs to set itself up in an existing project, from the existing sources or from a forge.
- **NEED-2.3.5** By default the workflow needs to be in the simplest set up, as a general assistant and task manager.

## NEED-2.4 eng-forge

From [/eng-forge](../need/workflow.md#eng-forge).

- **NEED-2.4.1** The skill needs to populate the local context from a forge, and update a forge from the local context.
- **NEED-2.4.2** The skill needs read and write guard rails.
- **NEED-2.4.3** The user needs to supply the API keys and URLs, in environment variables named `ENG_FORGE_[NAME]_API_KEY` and `ENG_FORGE_[NAME]_API_URL`.
- **NEED-2.4.4** The skill needs one reference for each forge, with GitHub and GitLab first.

## NEED-2.5 eng-clarify

From [/eng-clarify](../need/workflow.md#eng-clarify).

- **NEED-2.5.1** The user needs to describe the need first, before the interview.
- **NEED-2.5.2** The skill needs to ask clarification questions in a few categories, with a few questions in each and multiple choice answers.
- **NEED-2.5.3** The skill needs to put the clarifications in a `# Clarifications` section at the end of the need document.
- **NEED-2.5.4** The skill needs to rewrite the clarified document in a concise, structured manner.

Not labelled yet: `ops-workflow`.

# NEED-3 Engineering

From [Engineering Skills](../need/engineering.md).

## NEED-3.1 Category

From [Description](../need/engineering.md#description).

- **NEED-3.1.1** The engineering skills need to provide the systems engineering process and traceability.
- **NEED-3.1.2** The engineering skills need to provide the use of engineering tools to produce design artifacts, ready for validation and release.
- **NEED-3.1.3** An engineering skill should be broad, and use references for its detail.
- **NEED-3.1.4** An engineering skill may use the knowledge skills to store and retrieve theory, data sheets and vendor manuals.

## NEED-3.2 eng-syseng

From [/eng-syseng for Systems Engineering](../need/engineering.md#eng-syseng-for-systems-engineering).

- **NEED-3.2.1** The skill needs to provide templates for needs, requirements, design and tests, and the traceability between them.
- **NEED-3.2.2** The skill needs to keep its context in `.engomagic/syseng/`, with one document for each of needs, requirements, design, tests, test reports and traceability.
- **NEED-3.2.3** The context needs to be curated with `know-curate`, and expand to directories.
- **NEED-3.2.4** The skill needs to work at the rigor level in the settings, and lock the items that are agreed.
- **NEED-3.2.5** The skill needs to keep its own records, with no link to the tasks and milestones of the workflow.

Not labelled yet: hardware interfacing, `eng-vivado` and the other
embedded tool skills, `eng-hdl`, `eng-amd-petalinux`, `eng-devices`,
`eng-freecad`, `eng-circuit`, `eng-kicad`, `eng-ai`, `eng-ai-talk`,
`eng-python`, `eng-dsp`, `eng-web` and `eng-embedded-security`.

# NEED-4 Documentation

From [Documentation Skills](../need/documentation.md).

## NEED-4.1 Category

From [Description](../need/documentation.md#description).

- **NEED-4.1.1** The documentation skills need to produce user manuals, engineering manuals, test reports and systems engineering documentation, for publication.
- **NEED-4.1.2** Documentation should be optional.
- **NEED-4.1.3** When documentation is on, it should be automatic and in parallel with the current task, so that it is current with the project.

## NEED-4.2 eng-doco

From [/eng-doco](../need/documentation.md#eng-doco).

- **NEED-4.2.1** The skill needs to keep the documents in `.engomagic/doco/`, with one directory for each document.
- **NEED-4.2.2** Each document needs an `AGENTS` file that defines its structure, intent and tone, as the user states them.
- **NEED-4.2.3** The skill needs to write structured markdown, with directories and files that follow the structure of the document.
- **NEED-4.2.4** The skill needs one reference for each document type: user, technical, systems engineering and report.
- **NEED-4.2.5** Conversion to HTML, PDF or other formats needs to be out of scope for this skill.

Not labelled yet: `eng-llmstxt` and the `eng-doco-*` converters.

# NEED-5 Knowledge

From [Knowledge Skills](../need/knowledge.md).

## NEED-5.1 Category

From [Description](../need/knowledge.md#description).

- **NEED-5.1.1** The knowledge skills need to provide the acquisition, curation, storage and search of technical information for design.
- **NEED-5.1.2** The knowledge needs to be kept in `.engomagic/know/`, as markdown index files that reference a local RAG database.
- **NEED-5.1.3** The knowledge needs to be in categories: datasheets, vendor and tool manuals, theory, standards compliance and security practices.
- **NEED-5.1.4** There needs to be a method to import knowledge from another project.

## NEED-5.2 know-curate

From [/know-curate](../need/knowledge.md#know-curate).

- **NEED-5.2.1** The skill needs to say how, and when, flat files expand to directories with index files.
- **NEED-5.2.2** The skill needs to say how to index and read selectively, so that the context holds only what is relevant.
- **NEED-5.2.3** The skill needs to say how a file marked `lean` is kept current and short, with its history in git.

Not labelled yet: `know`, `know-rag`, `know-logic`, `know-obsidian` and
`know-sqlite`.

# NEED-6 Utilities

From [Utility Skills](../need/utilities.md).

## NEED-6.1 Category

From [Description](../need/utilities.md#description).

- **NEED-6.1.1** The utilities category needs to hold skills for diverse things that are in theme with the collection.
- **NEED-6.1.2** The category should have a skill for the Timewarrior and Taskwarrior tools, to record tasks and times in parallel with the workflow.

Not labelled yet: `util-timewar`, `util-gimp` and `util-drawio`.

# NEED-7 Extension

From [Extension Skills](../need/extension.md).

## NEED-7.1 Category

From [Description](../need/extension.md#description).

- **NEED-7.1.1** The extension skills need to provide for the extension of the skills, MCPs and harnesses of the ecosystem.
- **NEED-7.1.2** A new tool, device or utility needs to be able to be made locally for the user, who is encouraged to publish it.

## NEED-7.2 eng-extend

From [/eng-extend](../need/extension.md#eng-extend).

- **NEED-7.2.1** The skill needs to provide for the creation of opinionated skills, MCPs, harnesses and extensions.
- **NEED-7.2.2** The skill needs to hold what a new feature needs to integrate well with the ecosystem.
- **NEED-7.2.3** The skill needs to use the engineering design skills for the implementation.
- **NEED-7.2.4** The skill needs to give guidance for a harness made from the harness core.
