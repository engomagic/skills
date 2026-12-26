Clarify Requirements
====================

How requirements are derived from the needs. In use at `medium` and
`high`. The steps are in Clarifying in `SKILL.md`. The layout is
[../assets/requirements.md](../assets/requirements.md).

# A Good Requirement
A requirement is one testable statement, written from one or more needs.
Everything else is traced through it, and for a client it is what was
agreed, so each is worth care.

- **Testable.** If no test can be defined for it, it is a need.
- **One thing each.** "Shall weigh less than 1 kg and be under 2 m high"
  is two requirements.
- **A subject, a verb of obligation, one value.** The system, or a part
  of it, shall be, have or do one thing that can be verified.
  Comparisons and ranges are fine.
- **About what, not how**, unless the how was chosen by the user. "The
  ADC shall be an ADS1115" is a requirement when they have decided it.
- **From a need.** Every requirement has at least one. One with none is
  either not needed, or shows a need that is missing.

| Verb | Means |
| :-- | :-- |
| shall | Required. The default. |
| must | Required with no exception. Rare: safety and law. |
| should | Wanted. Done if it can be. |
| may | Allowed, and not preferred. |

- The analog front end **shall** have an SNR above 150 dBc in the pass
  band.
- The pass band 3 dB point **shall** be above 100 kHz.

These two are from electronics. A requirement has the same shape in any
domain:

- The enclosure **shall** survive a drop of 1 m onto concrete.
- The search page **shall** show its first results in under 2 s.

# Grouping
Group the requirements to suit how they will be read and tested, which is
often not the grouping of the needs. Agree the groups first.

# What To Look For
Take each group in turn, with the needs it comes from.

| Look for | Ask |
| :-- | :-- |
| A need with no requirement. | What would show it is met? What value? |
| A requirement with no number or no way to check it. | What is the limit, and how is it measured? |
| A value with no condition. | Over what range, load, temperature or time? |
| Two requirements that cannot both be met. | Which gives way? |
| A requirement that states two things. | Split it. |
| A requirement no need asks for. | Is a need missing, or is this not required? |
| A limit a system of this kind has, that no need covers. | Is it required here? Then the need comes first. |
| Should, where the user means shall. | Is it required or wanted? |

For each requirement, ask how it will be verified: by inspection,
demonstration, measurement or analysis. One that has no answer is not
finished.
