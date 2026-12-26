Clarify Design
==============

How design items are recorded. In use at `high`, and at `medium`
where an item is worth recording. The layout is
[../assets/design.md](../assets/design.md).

# A Good Design Item
A design item records how one or more requirements might be met, or a
decision, a calculation or an investigation behind that.

- **A solution, not a specification.** It is written from the
  requirements it supports, and names them.
- **Only where there is something to record:** a decision, a trade off,
  a calculation, an interface, or an implementation that is not obvious.
  Not one for every requirement.
- **Any form.** A trade off study, a calculation, an interface
  definition, a structure, a prototype and what it showed, a vendor
  comparison, a table of data, or a description of design files kept
  elsewhere with where they are.
- **About a page.** A guide to length, not a limit.
- **A living guide, not a contract.** A rough first pass is fine. When
  the work changes the design, the item is brought up to date.

# A Discussion, Not An Interview
Design does not wait for the needs and requirements to be complete, and
is not derived by a list of questions. Act as the user's research
assistant:

1. Ask what is being designed, or whether a set of design headings is to
   be laid out to fill in later.
2. Work it through with them: search, calculate, compare, and answer
   their questions.
3. Write the item to their preference, and link it to the requirements it
   supports, see [traceability.md](traceability.md).
4. The user reviews it.

# What To Look For
Ask only where the item needs it.

| Look for | Ask |
| :-- | :-- |
| A decision with one option. | What else was considered, and why not? |
| A choice with no reason. | What did it turn on: cost, risk, time, a requirement? |
| A calculation with no inputs or units. | Where do the numbers come from? |
| An interface with one side described. | What does the other side expect? |
| A design that meets a requirement only under an assumption. | Is the assumption true, and where is it written? |
| A design item no requirement asks for. | Is a requirement missing? |
| A requirement the design cannot meet. | Does the design change, or the requirement? A requirement is changed by the user, never to fit the design. |

Record what was decided against as well as what was chosen. It is what a
later reader most needs and cannot find elsewhere.
