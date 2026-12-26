Clarify Needs
=============

How the labelled needs in `needs.md` are derived from the workflow's
`need.md` and kept in step with it. The steps are in Clarifying in
`SKILL.md`. The layout is [../assets/needs.md](../assets/needs.md).

# A Good Need
- **Descriptive, not testable.** "The logger needs to be portable." The
  testable form is the requirement.
- **One small idea**, about what the system has to be or do, not how.
- **Needs to, should, may.** Needs to is mandatory, should is wanted,
  may is allowed. Never shall, which is the language of requirements.
- **Faithful.** It says what `need.md` or the user said. Where their
  words are specific, keep them.
- **Sourced.** It names the heading of `need.md` it came from, or the
  clarification.
- Together the needs are the whole of what the system has to satisfy,
  stated before any solution is chosen.

# Grouping
Group the needs by kind, then by feature or part. Suggest the groups from
`need.md` and agree them first. Kinds that often fit:

Functional, Performance, Interface, Physical, Environmental, Security,
Compliance, Operation and Maintenance.

A system of several parts is often clearer grouped by part first, with
the needs of the whole system in a group of their own.

# What To Look For
Take each group in turn, with the parts of `need.md` it comes from.

| Look for | Ask |
| :-- | :-- |
| A statement in `need.md` with no need. | Is it a need, or background? |
| A need a system of this kind has, that `need.md` does not state. | Is it needed, and how much? |
| Two needs that pull against each other. | Which wins, and where? |
| A need that only works if something else exists. | Is that other thing in scope? |
| A need that is really a solution. | What is the need behind it? Keep a stated choice of technology as a constraint. |
| A need that is really a requirement, with a value in it. | Keep the value for the requirement, and state the need it serves. |
| A word with no test of its meaning. | What would count? |

If the need itself is unclear, clarify `need.md` first, with the
`engo-clarify` skill where it is available. Do not repair in
`needs.md` what is wrong in `need.md`.

# Keeping In Step
`need.md` changes as the project goes on.

- When it has changed, find the headings that changed and the needs
  sourced from them. Propose the needs to add, change or remove.
- A need that is locked is changed only with the user's word for it, see
  Renumbering And Locks in `SKILL.md`.
- Then follow the links in `traceability.md`: say which requirements,
  design items and tests hang from each changed need, and bring them up
  to date with the user.
