OBO NEED
========

# Description

The `obo` plugin needs to provide an operational workflow for a business,
club, organization or individual.

The workflow needs to be created dynamically, to suit whoever is using it,
and needs to come with data storage and the capability to view the data.

Its skills are named `obo` and `obo-*`, in categories of its own.

The workflow itself needs to be separate from the knowledge sources it
uses, and from the time and task tools that are used from it.

Some of the `obo` plugin's skills will come from the `engo` skills, and
an `obo` skill might reference them.

These are the skills so far. It will have much more.

# Categories and Skills

## Workflow

- `obo-workflow` : The operational workflow itself.

## Knowledge

Two knowledge sources are used.

- `obo-obsidian` : An Obsidian vault as the knowledge source.
- `obo-sqlite` : SQL as a backup of the vault, and one that is speedier
  for tokens.

## Utilities

- `obo-timewar` : How time warrior and task warrior are used from the
  workflow.
