Settings
========

Every setting, its values and its default.

# Where They Are
The settings are in your project's `AGENTS.md`, between `<engomagic>`
and `</engomagic>` tags. The workflow adds the block, with every
setting at its default, when it is set up or finds the block missing.

Each setting is one list line: its name in backticks, a colon, then its
value. The line above it says what it does.

```markdown
<engomagic>

Set to on to use systems engineering traceability
- `syseng`: off

Set to on to auto produce user and engineering documentation
- `doco`: off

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
```

You change a setting by editing its value, or by asking the agent to. The
agent never changes one on its own. A setting that is missing, or has a
value that is not one of its values, takes its default, and you are told.

# The Settings
| Setting | Values | Default | Meaning |
| :-- | :-- | :-- | :-- |
| `syseng` | `off`, `on` | `off` | `on`: the `eng-syseng` skill is used. |
| `doco` | `off`, `on` | `off` | `on`: the `eng-doco` skill is used, with `syseng` `on` or `off`. |
| `forge` | `off`, `on` | `off` | `on`: the `eng-forge` skill syncs the context with a forge such as GitHub or GitLab. That skill is not written yet. |
| `curate-context` | `default`, `custom` | `default` | `custom`: your instructions add to or override how the context files are kept. |
| `git-workflow` | `default`, `custom` | `default` | `custom`: your instructions override the branches, merges and commit messages. |
| `project-workflow` | `default`, `custom` | `default` | `custom`: your instructions override the planning and task steps. |
| `versions` | `default`, `custom` | `default` | `custom`: your instructions override the version numbers and tags. |

Setting one to `on` needs its skill to be installed. If it is not, the
workflow stops at the point it would hand over and tells you.

When `syseng` or `doco` is set back to `off`, the agent asks what is
to happen to that skill's directory. Nothing is deleted without your
word.

# Systems Engineering Settings
`eng-syseng` keeps its own settings in the same block, under `syseng`.
Add a line when you set one. When a line is absent it takes its default.

| Setting | Values | Default |
| :-- | :-- | :-- |
| `syseng-rigor` | `low`, `medium`, `high` | `low` |
| `syseng-lock-needs` | `none`, one item, or a range | Nothing locked |
| `syseng-lock-requirements` | `none`, one item, or a range | Nothing locked |
| `syseng-lock-design` | `none`, one item, or a range | Nothing locked |
| `syseng-lock-tests` | `none`, one item, or a range | Nothing locked |

```markdown
Set the systems engineering rigor level to low, medium or high
- `syseng-rigor`: medium

Lock the needs and requirements that are agreed, as none, an item or a range
- `syseng-lock-needs`: NEED-1 to NEED-6
- `syseng-lock-requirements`: REQ-1 to REQ-8
```

A lock covers the item named and everything under it, and a range covers
both ends and all between. See [eng-syseng](../skills/eng-syseng.md).

`eng-doco` has no settings of its own.

# Custom Instructions
Set `curate-context`, `git-workflow`, `project-workflow` or
`versions` to `custom` and write your instructions on the lines under
it, inside the block:

```markdown
Set to custom and write custom instructions to vary the git workflow
- `git-workflow`: custom
  The production branch is `main`. Fix branches are not used.
```

- Your instructions take precedence over the skill.
- They change only what they state. Everything they do not mention stays
  as the default.
- `custom` with no instructions under it is the default, and you are
  told.
- Branches, tags and files that already exist are not changed to match
  without your word.
