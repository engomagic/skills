Reports
=======

A document of kind `report`: a test report, a trade off study, an
experiment or an evaluation. What makes a document a report is that it
has an objective, something is done and measured, and there is a
conclusion.

A report describes one piece of work at one time. Once it is issued it is
not brought up to date: new work is a new report, or a new revision that
says what changed.

# The Reader
Decides something from the report, and may not read past the summary.
They need the conclusion first, and enough of the method to trust it.

# Default Structure
A report is usually one page. Use a directory of pages only when the
data or the appendices are long.

| Section | Covers |
| :-- | :-- |
| Summary | The objective, the result and the conclusion, in a few lines. |
| Objective | The question the work was to answer, and what a good answer is. |
| Method | What was done, with what, under which conditions, so it can be repeated. |
| Results | What was measured or observed, as tables and figures, without comment. |
| Analysis | What the results mean, with the uncertainty and what could be wrong. |
| Conclusion | The answer to the objective, and what is recommended. |
| Appendices | Raw data, set up detail, and references. |

# What To Look For
- **The objective is a question** that the conclusion answers. If the
  work did not answer it, the conclusion says so.
- **Conditions.** Every result has the conditions it was got under: the
  version or commit, the equipment, the settings, and who or what ran it.
- **Results apart from opinion.** What was measured is in Results. What
  is made of it is in Analysis.
- **Numbers** have units, and a comparison has both values.
- **Failures are results.** A run that failed or was thrown out is
  reported, with why.
- **Dated.** A report gives its date and its revision. This is the one
  kind of document where dates and task numbers can belong.

# Sources
The records of the work: logs, measurements, run outputs and, when
`syseng` is `on`, the tests and test reports in `.engomagic/syseng/`.
Never fill in a result that was not recorded. Ask the user for what a run
needed that is not written down.
