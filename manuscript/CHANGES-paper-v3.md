# fhm-paper: changes from paper version 2 (commit 1f4c26d, 66 pp.) to paper version 3 (61 pp.)

Occasion: the owner's instruction of 22 December 2026 that the use of AI systems be discussed in exactly one place, a
final section before the references. No theorem, proof, hypothesis or citation of prior work was changed. The referee
version `fhm-proof` (version 3) and the shared sources `front.tex`, `part-A.tex`, `part-B.tex` are untouched; the two
changes inside the proof text (item 8) are applied to the paper's copy through `paper/paper_edits.py`.
Item numbers are those of the instruction. Removed text is preserved in `/PROVENANCE.md`.

## Removed (items 1, 2)

| where (version 2) | what | now |
|---|---|---|
| p. 1, unnumbered footnote | the footnote on AI systems | removed |
| §1 "What has been checked, and how" | title | "Formalization"; first paragraph kept in full |
| §1, same passage | last paragraph ("The written proofs in this paper, the Lean development and the project's own reviews …") | removed |
| §1 "Organization of the paper" | "Section 20 describes how this work was produced. Two appendices give …" | "… and Appendix A gives the details of the formal verification." |
| §2.3 | paragraph quoting the AI statement in Vailaya's acknowledgements | removed |
| §2.7 | sentence "The plan of Part B, including the use of Vailaya's theorem, was moreover contained in notes of unknown authorship …" | removed |
| §2.7 | phrase "supplied by the owner of the project and of unknown authorship"; "The project's own searches" | "A separate priority search dated 22 December 2026 found …"; "Our own searches" |
| §19.3 | "All of these checks were made by automated agents." | removed |
| §20 "How this work was produced" | whole section (98 source lines) | moved to PROVENANCE.md, Part 1 |
| Appendix B "Record of the process" | whole appendix (82 source lines) | moved to PROVENANCE.md, Part 2 |
| part heading before §19 | "Formalization and provenance" | "Formalization" |
| Appendix A.2 | cross-reference to Appendix B ("which an outside report pointed out (Appendix B)") | "which has been corrected" |
| contents list | entries for §20 and Appendix B | gone; new entry "Use of AI systems" |

All other cross-references to §20 or Appendix B were inside the removed passages. No label is undefined, no
bibliography entry is uncited, the bibliography is unchanged.

## Reworded, limits kept (item 3) — Appendix A.1

| old | new |
|---|---|
| "built … twice, once by the agent directing the work and once by a separate auditing agent … The auditor also built" | "built … twice, the second time in a separate audit of the development, called the build audit below … The build audit also built" |
| "according to the audit report" | "according to the report of the build audit" |
| "An outside audit of the statement. A separate document supplied by the project owner examines" | "An audit of the statement. A separate document examines" |
| "All checks listed here, except the outside audit, whose origin is not on record, were made on one day (22 December 2026) by automated agents, on one machine" | "All checks listed here, except the audit of the statement, whose circumstances are not documented, were made on one day (22 December 2026), on one machine" |
| "was made once, by the auditing agent" | "was made once, in the build audit" |
| "According to the project's log, the same call exhausts the memory of our own machine" | "The same call also exhausted the memory of our own machine" |
| "This run did not use nanoda, and it was started and read by the same automated agents." | "This run did not use nanoda. It was not started or evaluated by a second party, so it is a build on a second machine and not an independent check." |

Unchanged in §19 and Appendix A: every count, the single run of nanoda, one machine plus one hosted build, Mathlib
used in compiled form with ten modules recompiled, binaries and third-party library not audited, the void negative
control, the first failed CI run, the unlogged output, and the table of differences between the formal proof and the text
with its two notes on an earlier draft.

## Added

| item | where | text |
|---|---|---|
| 6 | unnumbered section "Use of AI systems", directly before the references | the text of the instruction, with the bold placeholder **[AUTHORS: STATE WHAT YOU HAVE READ AND CHECKED]**; "Section 19" is a cross-reference to the Lean section |
| 7 | §19.3, after "… of the project repository" | "(**[CODE AVAILABILITY LINK]**)". The sentence it replaces ("The repository is private at the time of writing …") stood in Appendix B, which is gone, so the placeholder was put where the paper first names the repository commit in §19 |
| 4 | §2.7, list of works not seen | two limits of the literature search that had stood only in §20: the journal versions of [Hikita25], [Hwang24] were not seen; [Stanley95] is cited only for Theorem 2.5, Conjecture 5.1 and the net example. NOT ordered explicitly; added so that item 4 ("keep the stated limits of the literature search") holds after §20 went |

## Other changes

| item | where | change |
|---|---|---|
| 5 | §1 (paragraph on Vailaya's theorem), §19.4 | "refereed" → "verified" in two sentences saying that we do not claim this of Vailaya's written proof. The word now occurs only in the final section |
| 8 | Lemma 14.2, proof, Step 1 | "type I , so" → "type I, so" |
| 8 | §5, remark on the formal statement | "formalisation" → "formalization" (the only such spelling) |
| — | Figure 1; contents list | 3pt less space above the figure and two more lines allowed on the contents page, to avoid an overfull page and a contents list split over two pages after the footnote was removed |

## Checks (item 9)

- Keyword search of the PDF text: `reviews/paper-v3/keyword-search.txt`. Outside the final section: "AI" once (contents
  entry "Use of AI systems"); "automated" once (the book title "Automated Deduction – CADE 28" in reference [27]);
  "the project" three times (twice "the project repository", once "every definition of the project", all about the Lean
  code); no hit for agent, language model, Claude, ChatGPT, Astra, Codex, owner, "project's records".
- `python3 manuscript/paper/check_proof_part_v3.py OLD NEW` (OLD = `git show 1f4c26d:manuscript/fhm-paper.tex`): Section 5
  and Parts A, B are identical apart from the two changes of item 8.
- One fresh-context checker compared old and new against the instruction. Its findings, all applied: my first rewording
  of the second-machine sentence ("We started it and read its log ourselves") was a new claim that a person had read
  something — replaced; a lost limit ("origin not on record") restored in neutral form; the two audits given distinct
  names; the two literature limits above. It confirmed the final section character by character and that PROVENANCE.md
  contains all of §20 and Appendix B.
- 61 pages, no overfull line, no undefined reference; the arXiv archive builds from an empty directory to the same text.

## Left as they are, for the authors to decide

- "The formal proof of Theorem A follows an earlier internal write-up on which Part A is based" and "In two places an
  earlier draft of the text contained a faulty sentence, which has been corrected …" (Appendix A.2): kept as differences
  between the formal proof and the text.
- "the project repository" (§1, §19.3): the first is in the paragraph that was to be kept in full.
- Spellings "characterisation" (§4), "specialisations", "realised" (Part A): not "formalization"; Part A may not change.
- The final section (the authors' text) says the initial plan for Part B was proposed by these systems; PROVENANCE.md,
  written from the repository's records, says the records do not name who produced the starting archive.
