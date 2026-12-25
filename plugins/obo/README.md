Obo
===

An operational workflow for a business, club, organization or individual.
It provides a workflow that is created dynamically, with data storage and
the capability to view that data.

This is the `obo` plugin of the `engomagic-skills` marketplace. It has no
skills yet.

# Structure

The plugin has the same layout as the `skills/` directory at the root of
the repo, with its own categories:

```text
plugins/obo/
├── README.md             What the plugin is and its skills.
└── skills/
    └── <category>/
        ├── README.md     What the category covers and its skills.
        └── <name>/       One skill, in the Agent Skills structure.
```

- A skill is named `obo` or `obo-<thing>`, and its `description` starts
  with `<name> provides ...`.
- A new skill must be added to the `skills` list of the `obo` plugin in
  `.claude-plugin/marketplace.json` at the root of the repo, as
  `./skills/<category>/<name>`, a path from this directory.

# Installation

See [Installation](../../README.md#installation) in the README at the root
of the repo. As a Claude Code plugin it is `obo@engomagic-skills`. With
the skills CLI its skills are selected with `--skill 'obo*'`.
