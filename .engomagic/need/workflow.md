WORKFLOW SKILLS
===============

# Description

The workflow skills are for different types of workflow: `eng-workflow`
for engineering and `ops-workflow` for operations. What follows is the
need for the engineering workflow. The operations workflow is under
`/ops-workflow`.

The workflow skills need to provide for the git workflow, and provide for
optional adapters to `forge app` applications such as GitHub and Gitlab.
They need to manage a local context state in an `.engomagic/` directory,
that contains the need, milestones, tasks, merge request notes, and
releases, committed with the project.

The workflow skills need to curate the `.engomagic/` context and to use
it as the project state reference in just a few flat files, with the
ability to expand to using files and directories should the project size
grow, and to only read what is needed and when.

The workflow skills need to manage projects and tasks and their commits in
a way that allows the user to define a need, plan milestones and tasks and
do them, with commits in a manner that allows easy review of the context
updates, design file changes and documentation changes in one easy review.

The workflow skills need to manage the project's releases and provide the
guard rails for merging. While this should work, the user is encouraged to
use a `forge app` or other program based protection if this is critical,
for instance in production.

In a harness made from the harness core, what these skills do may be done
by the harness itself. In any other harness they stand in for it.

# /eng

name: eng
description: eng provides the entry point for the
eng-workflow skill, which emulates an engineering project workflow as if it
was running in a harness built for it. Use at the start of a new session or when
commanded to review the current project context and continue work on the
project. 

This skill needs to say that work is to continue in this project using the
eng-workflow skill, and to call that. 

This skill serves as a bootstrap. Anything needed to stand in for the
harness that is not in the workflow skill itself can be put here.

# /eng-workflow

name: eng-workflow
description: eng-workflow provides a task based workflow
maintaining an .engomagic/ project local context containing the need, plan,
notes, task, merge, and release files. Use this at the start of a session or
when commanded and throughout the project flow to curate those files and manage
the git workflow, commits, merges and releases.

These skills need to provide the core as described by the Workflow category.

When using the eng-workflow it needs to be able to work with or without
a remote forge application and should preserve the release, merge request, 
milestone and issues that such an application such as GitHub or Gitlab would
provide, maintaining that context locally and providing for synchronization.

Additionally this skill needs to manage the settings for options when using this
workflow.

The use of a `forge app` needs to be optional, a user can use a local
repository with or with out it, and this workflow provides for it in its
absence by default through the `.engomagic/` context. 

A distinction is made here that the project may have a local repository and a
remote origin, but that remote may or may not be a `forge app`. It may for
instance be a self hosted Gitolite or simpler which is the reason the local
context is maintained.  However the remote origin may be a `forge app`, but
even then those capabilities are not in use unless it is optionally turned on.

The workflow skills need to include a link to a `eng-syseng` systems
engineering skill in the engineering category that can be optionally used.
When used a separate `.engomagic/syseng/` context is maintained by that skill
and not the workflow. This is intended to provide optional systems engineering
traceability to the project.

The workflow skills need to include a link to a `eng-doco` documentation skill
in the documentation category that can be optionally used.  When used a
separate `.engomagic/doco/` context is maintained by that skill and not the
workflow. This is intended to provide optional user and engineering manuals
generation to the project.

When using the eng-workflow it needs to work with or without systems
engineering traceability, or documentation generation, or a forge, and it is 
best to start without any for new projects and to increase engineering 
rigor as required or as the project grows. 

The idea is projects can organically grow from an experiment with light
control, to being documented and to using full rigor as the project needs it.

For an existing project, it needs to to be able to set up the workflow and
local context from existing sources or a `forge app`.

By default it needs to be in the simplest of setups and basically acts should
act as a general assistant, and task manager and is intended to be used in that
set up for many related non engineering related applications.

This skill carries a lot, and needs to be light, with its detail split into
reference files.

# /eng-forge

name: eng-forge
description: eng-forge provides for GitHub and Gitlab and similar
synchronization with the local .engomagic/ context. Use when populating the
local directory from a remote, or when updating a remote to reflect the local
context.

The main part of the skill needs to define how the local context is populated
from a remote and how it updates a remote, and when. It is an adaptor between
the local context and the forge API, but the local is modeled on Gitlab and
suits GitHub and should suit others. 

It needs read / write guard rails, but user must supply API keys and URLs as
below and should be encouraged to have appropriate key and branch permissions
in place.

The default environment variables are:
ENG_FORGE_GITHUB_API_KEY
ENG_FORGE_GITHUB_API_URL
ENG_FORGE_GITLAB_API_KEY
ENG_FORGE_GITLAB_API_URL

With the convention for others being:
ENG_FORGE_[NAME]_API_KEY
ENG_FORGE_[NAME]_API_URL

The user is encouraged to have a local skill or prompt which defines their
environment [NAMEs] in use to tell the agent what to use, if they have
multiple origins.

While the main body caries the adaptor instructions, the implementation is in a
reference, one per forge. 

References:
github-forge - use the GitHub cli or if needed custom MCP to read write GitHub
gitlab-forge - use the Gitlab cli or if needed custom MCP to read write Gitlab

# /eng-clarify

This skill needs to provide an interview for polishing the needs document.

Key to the success of a project is having a clearly defined need, and the 
better it is, then the better the project will be.

What is important here is the user needs to be engaged first to describe
verbosely their need, and this description in conjunction with the needs.md
kicks off a discussion where further clarifications are made, then a more formal
interview for clarification.

This skill reads the need document asks a bunch of clarification questions,
and places them in a # Clarifications section at the end. The questions need
to be structured into a few categories, with a few questions in each
and a multiple choice answer.

Once clarified the document can be rewritten in a concise structured manner to
start the project from.

# /ops-workflow

Not yet planned.

Need an operational workflow for a business, club, organization or
individual.

The workflow needs to be created dynamically, to suit whoever is using it,
and needs to come with data storage and the capability to view the data.

The workflow itself needs to be separate from the knowledge sources it
uses, and from the time and task tools that are used from it. It might
reference the `eng`, `know` and `util` skills.

These are the skills it uses so far, `know-obsidian` and `know-sqlite`
in the Knowledge Skills and `util-timewar` in the Utility Skills. It will
have much more.
