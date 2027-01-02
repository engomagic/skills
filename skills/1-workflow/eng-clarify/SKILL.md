---
name: eng-clarify
description: eng-clarify provides an interview that clarifies a need document, such as the need.md of the eng-workflow skill or any statement of need. Takes the document apart into plain statements, finds what contradicts, what is left out, what conflicts, what is implied and which terms are unclear, summarises the user's description and its understanding of the need for the user to confirm, asks the user categorised multiple choice questions, records the answers in the document as clarifications, then rewrites it in place for the user to review. Use when a need is first written, when the user asks to clarify, tidy, tighten or review the need, when the need has grown or changed, before a milestone is planned from it, and whenever the user settles a question about the need during other work.
---

ENGOMAGIC CLARIFY
=================

A project is only as good as its need. This skill makes a need clear
enough to plan from: it finds what the document does not say, or says
twice in two ways, and asks the user. It never answers for them.

It is a light pass. It does not test the reasoning formally or judge
whether the need is a good one.

# Rules
- The need is the user's. Every change to it is something they stated or
  agreed. Where the `eng-workflow` skill is in use, its rules for
  `need.md` and for commits apply.
- Never fill a gap with a guess. A question with no answer stays open and
  is recorded as open.
- Keep the user's own words where they are specific: a name, a number, an
  analogy. Tidy the rest.
- Work on the document in place. There is no draft copy.
- Clarifying is not a one off. Record a clarification when it happens,
  see Recording.

# The Pass

## 1. Describe
Read the document in full. Then ask the user to describe the need in
their own words, at whatever length they like, before any question is
asked. What they say is input beside the document, and often holds what
the document leaves out.

## 2. Summarise
Before any question is asked, give the user a short summary of their
description and of your understanding of the need: what it is for, what
it has to be or do, and the limits on it. Say it plainly, in a few lines
or a short list. Then ask whether there is anything else to add, and
whether anything in the summary is wrong.

- The summary states only what the document and the description say. It
  holds no finding, no question about the need and no suggested answer:
  those wait for Ask.
- Where the description and the document differ, say what each says and
  leave it there. It is a finding for later.
- What the user adds or corrects is part of their description. Summarise
  again only where a correction changed your understanding.
- Go on when the user says there is nothing more.

## 3. Take Apart
Reduce the document and the description, with what the user added to
the summary, to short plain statements, one idea each. This is working,
kept in the session and not written to a file. For each statement note
its kind and where it came from:

| Kind | Is |
|:-- |:-- |
| Intent | What the project is for. |
| Need | What it has to be or do. |
| Constraint | A limit on how: a tool, a cost, a date, a standard. |
| Term | A word the document uses as if it were defined. |
| Assumption | Something taken as given. |
| Implied | Something the document relies on and never states. |

- Keep the force of each statement exactly: must, should and may are
  different, and so are all, most and some.
- Every statement points to its heading in the document, or to the
  user's description. An implied statement is marked as supplied by you.
- A flourish or a selling line is not dropped. If it carries a need or a
  value, state that plainly as a statement.

## 4. Find
Go through the statements and list what needs the user:

| Finding | Is | Look for |
|:-- |:-- |:-- |
| Contradiction | Two statements that cannot both be true. | A rule stated without limit in one place and an exception in another. The same thing given two values. |
| Conflict | Two needs that pull against each other, with nothing said about which wins. | "while", "at the same time", "without compromising". |
| Omission | Something a project of this kind has to settle that is not there. | Who uses it, what it must not do, limits and sizes, what it connects to, how it is delivered and kept running, what done looks like. |
| Implied | Something relied on and never stated. | A need that only works if another thing exists. "Designed to" or "aims to" treated later as achieved. |
| Unclear term | A word with no test of its meaning. | Fast, easy, secure, small, robust, scalable, soon, and a name used for two things. |
| Unfinished | Text the author left to be done. | TODO, TBA, notes to self, a heading with nothing under it. |

- Supply an implied statement in its weakest form, the least that makes
  the need work, and only as a question. Never write it in as if the
  user had said it.
- A finding is about the document as written. It is not a fault in the
  user or the idea.
- Rank the findings by how much of the project turns on each.

## 5. Ask
Turn the findings into questions, the ones that matter most first.

- Group them in a few categories that fit the document, such as Scope,
  Users, Function, Interfaces, Limits, Delivery. Name the category.
- A few questions in each category, one topic for each question.
- Each question says what was found and where, then gives two to four
  concrete answers to choose from. Mark the one you would recommend and
  say why in a few words. The user can always answer in their own words.
- Ask one category at a time. Where the harness has a tool for asking
  the user questions, use it. Otherwise number the questions and the
  answers so a reply can be as short as `1b 2a 3c`.
- After each category, say back what was decided in a line or two, then
  go on. Later questions change with the answers.
- Stop when the answers no longer change what would be built, or when
  the user says enough. Three to six categories is usual.

## 6. Record
Write the answers into the document, see Recording. Do this before any
rewrite, so nothing decided is lost if the session ends.

## 7. Rewrite
With the user's word, rewrite the document in place.

- Concise and structured: a description first, then one heading for each
  area of the need. Where another skill sets the layout of the file,
  such as `eng-workflow` for `need.md`, follow it.
- Every answer is folded into the body where it belongs. A contradiction
  is resolved as the user chose. A term is defined where it is first
  used.
- Nothing is added that the user did not state or agree, and nothing
  they stated is dropped unless they agreed.
- Remove from Clarifications each entry that is now in the body. What is
  still open stays.

## 8. Review
Show the user what changed, as a diff or a summary by heading, with a
list of anything removed and of what is still open. They review it, and
changes are made until they accept it. Nothing is committed without
their word.

# Recording
Clarifications are kept at the end of the document they clarify, under
one heading, newest first:

```markdown
# Clarifications

## 2026-03-14
- **Limits.** How long must it run on one charge? A working day, eight
  hours. Affects: Power.
- **Scope.** Is the phone app part of the first release? Open.
```

- One line or two for each: the category, the question, the answer, and
  the heading of the need it affects.
- An unanswered question is recorded with `Open` as its answer.
- Record a clarification whenever one happens, not only during a pass.
  When the user settles something about the need in the middle of other
  work, add the entry then, and say that it was added.
- An entry is the user's decision. It stands as part of the need until a
  rewrite folds it into the body.
- Leave the section out of a document that has no entries.

# Checks
- The user saw the summary of their description, and was asked whether
  there was anything else, before the first question.
- Every finding was asked about, or is recorded as open.
- Every answer is in the document, in Clarifications or in the body, and
  in only one of them.
- The rewrite states nothing the user did not say or agree.
- No contradiction found in the pass is left in the body.
