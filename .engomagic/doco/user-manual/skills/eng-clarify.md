eng-clarify
===========

The interview that makes a need clear enough to plan from.

# What It Is For
A project is only as good as its need. `eng-clarify` reads a need,
finds what it does not say or says twice in two ways, and asks you. It
never answers for you, and it changes the need only as you state or
agree.

It is a light pass. It does not judge whether the need is a good one.

# When To Use It
- When a need is first written.
- When the need has grown or changed, and before a milestone is planned
  from it.
- When you want the need tidied or tightened.

When it is installed, `eng-workflow` offers it at these points and does
nothing with it until you accept. It also works on its own, on any
statement of need: ask the agent to clarify the document.

# What Happens
1. **Describe.** The agent reads the document, then asks you to describe
   the need in your own words before any question is asked.
2. **Summarise.** It gives you a short summary of your description and
   of its understanding of the need, and asks whether there is anything
   else to add or to correct. No question about the need is asked until
   you say there is nothing more.
3. **Find.** It looks for contradictions, needs that pull against each
   other, omissions, things relied on and never stated, unclear terms
   such as fast or secure, and unfinished text such as TODO.
4. **Ask.** It asks about what matters most first, a category at a time,
   such as Scope, Users or Limits. Each question gives two to four
   answers to choose from, with the one it recommends. You can always
   answer in your own words.
5. **Record.** Your answers are written into the document before
   anything is rewritten, so nothing decided is lost.
6. **Rewrite.** With your word, the document is rewritten in place: a
   description first, then a heading for each area of the need, with your
   answers folded in.
7. **Review.** You are shown what changed, what was removed and what is
   still open. Nothing is committed without your word.

You can stop at any point. Three to six categories is usual.

# Where The Answers Go
Clarifications are kept at the end of the document, newest first:

```markdown
# Clarifications

## 2026-03-14
- **Limits.** How long must it run on one charge? A working day, eight
  hours. Affects: Power.
- **Scope.** Is the phone app part of the first release? Open.
```

A question with no answer is recorded as `Open`. An entry stands as
part of the need until a rewrite folds it into the body.

Clarifying is not a one off. When you settle something about the need in
the middle of other work, the entry is added then, and you are told.
