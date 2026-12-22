# fhm-paper: final edits, paper version 3 (commit b0d8082) to version 4 (61 pp.)

Occasion: the owner's instruction of 22 December 2026 (five items). No theorem, proof or citation changed; Section 5 and
Parts A and B are identical to version 3 (checked by program); bibliography, citations and all "not seen" caveats are
identical (checked by program). `lean/` was not touched and no `release/` directory was created.

| item | where | old | new |
|---|---|---|---|
| 1 | "Use of AI systems" | "… in Section 19. **[AUTHORS: STATE WHAT YOU HAVE READ AND CHECKED]** The written proofs have not been refereed. …" | placeholder sentence deleted; the section ends "… checked by the Lean kernel as described in Section 19. The written proofs have not been refereed. The authors take responsibility for the contents of the paper." |
| 2 | end of the paper (after the references) | no addresses | "(Adithya Prabha) University of California, Berkeley / Email address: adithya_prabha@berkeley.edu" and "(Yash Pattekar) University of California, Berkeley / Email address: yashp@berkeley.edu" (amsart `\address`, `\email`) |
| 3 | §1 "Formalization" | "For the sources at commit `a49f690` of the project repository, the Lean command …" | "For the sources in the accompanying archive **[ZENODO DOI]** (Lean 4.34.0, Mathlib at commit `5ed2965` and the library `ProperCircularArc` at commit `9c0f9ab`; the full identifiers are in Section 19.3), the Lean command …" |
| 3 | §19.3 | "… refer to the Lean sources at commit `a49f6902…` of the project repository (**[CODE AVAILABILITY LINK]**). For this commit the command …" | "… refer to the Lean sources in the accompanying archive **[ZENODO DOI]**, which are built with the following versions:" + a three-line table (Lean toolchain 4.34.0; Mathlib commit `5ed2965256430c3649e86755f9576b54eca72435`; ProperCircularArc commit `9c0f9ab3b479150f811577d9d851c03d122e938f`) + "For these sources the command …" |
| 3 | §19.3 | "the builds on the first machine, made before that commit from the same `.lean` files" | "… made earlier from the same `.lean` files" (the commit is no longer named) |
| 4 | Appendix A.1 "Limits" | "except the audit of the statement, whose circumstances are not documented," | "except the audit of the statement, which was carried out separately," |
| 5 | "not seen" caveats | — | unchanged |

Placeholders left in the PDF: **[ZENODO DOI]** twice (pp. 2 and 56). No other placeholder remains.

Notes.
- The paper now says that its checks refer to the Lean sources in the accompanying archive. The checks were in fact made
  on the sources of commit `a49f69021dd3cbd0b444d3400643da72cf5abe94` of this repository (the directory `lean/` is
  identical at that commit and at the current head). The sentence is true only if the archive contains these sources
  unchanged; whoever builds the archive must make sure of this.
- Left unchanged, not covered by item 3: Appendix A.1 still says "A workflow in the repository
  (`.github/workflows/lean.yml`)", and §19.1 says "every definition of the project".
- Not separately reviewed by a fresh context; checked by the director by a full line diff against version 3 (seven
  changed places, all listed above), by the program comparisons named above, and by a keyword search of the PDF text
  (same hits as version 3 outside the final section, minus the two "the project repository").
