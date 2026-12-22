# fhm-paper: changes from the 64-page version (commit 4e2b121) to paper version 2

Occasion: an outside review of the paper (`reviews/outside/FHM-paper-review.md`, written against the earlier
73-page PDF) and the owner's instructions of 22 December 2026. Every claim of the review was treated as unverified
and checked first; the checks are in `reviews/paper-v2/`. Item numbers are those of the owner's instructions.
No theorem was changed. The referee version `fhm-proof` (version 3) is untouched: the changes inside Parts A and B
are applied to the paper's copy only, through the explicit list `paper/paper_edits.py`.

Section and lemma numbers are those of the new PDF.

## Part 1 — corrections

| item | where | change | checked against |
|---|---|---|---|
| 1 | §3.2, display before "Heaps" | `E`, `K` displayed on their own line as the polynomials of Lemma 6.7 | Lemma 6.7 |
| 1 | §3.2 "The weighted insertion" | rewritten with `E_G=[z^V]φ(E)`, `K_G=[z^V]φ(K)`; targets counted with `w(sink(M))`, starts with `ω(σ)` and the factor `c`; "we ignore it here" removed; a path ends at a target with `w(sink(M))=ω(σ)`; final chain `K_G = cΣω(σ) ≤ Σ_σ ω(σ) Σ_π wt(σ,π) ≤ Σ w(sink(M)) = E_G` | Definition 9.10, Lemma 9.11, Lemmas 9.13–9.15, Theorem 9.16 (the sum Φ of its proof) |
| 1 | Example 3.1 | `K=1`, `E=8` now `K_G=1`, `E_G=8`, with the reason why all sink weights are 1 | recomputed by the outside review; values unchanged |
| 2 | §2.4, Brandstädt–Dragan | "the two vertices found in Lemma 14.1" replaced: a stable set `{e_1,…,e_4}` as in Lemma 14.1(II); the cycle with `e_1`, `e_2` (two consecutive sides, same stable set) induces `S_3^-` of [BD03, Fig. 2] | BD03 Fig. 2 and Lemma 2.2 read; adjacency checked edge by edge (`reviews/paper-v2/item15-references.md` §6) |
| 3 | §3.2 "Commuting pairs" | arrows may hold in both directions; for each two pairs one available arrow is chosen | Lemma 8.2(a), proofs of Lemmas 8.4 and 8.9 ("choose one arrow that holds between them") |
| 4 | §3.3, arc model | right end is the vertex's own position if it has no forward neighbour | definition of `R(i)` in the proof of Proposition 15.1 |
| 5 | §3.2 "Heaps"; after Definition 7.4 | "connected" = exactly one sink, a condition on the orientation, stronger than connectedness of the graph | Definition 7.4 |
| 6 | Lemma 9.13 | statement split into (a) for sequences of `i ≤ m` successive valid choices (all states good; for `j ≥ 1` both heaps non-empty and a peelable pair) and (b) for paths (target, sink weight); proof Steps 1, 2 adjusted in wording; Lemma 9.14 Step 2 cites (a), Theorem 9.16 Step 3 cites (b) | the proof of Lemma 9.13 Step 1 already proved (a); Lemma 9.14 already used it for initial segments |
| 7 | §11.2(1) | "contains two of the y_i" → "contains at least two of the y_i" | the first complement is `y_1y_2y_3` |
| 8 | Lemma 15.7, Step 3 | the vertex `v_t` is called `w`; `t` is only an index (42 occurrences, nothing else) | program check: new text = old text with the letter renamed |
| 9 | Appendix A.1, negative controls | "the statement so weakened" → "the modified statement"; the two hypotheses are incomparable; the net refutes the modified statement | `experiments/lean-full/audit/FinalStatement.lean` l.110–120 (`weak_net_false`) |
| 10 | Appendix B, version 2 to 3 | consecutive vertices may have the same image; runs of equal images are collapsed | proof of Lemma 16.2 Step 5 |
| 11 | §20, reader's list (3) | two thresholds: a move first *produces* three peelable pairs at 13 vertices, (b,d)=(4,5); a move is first made *from* such a state at 16, (b,d)=(5,6) | `reviews/paper-v2/item11-thresholds.md`: both lower bounds proved, both witnesses computed, no good state with three peelable pairs on any class graph with ≤ 12 vertices (exhaustive) |

## Part 2 — precision of claims

| item | where | change | source |
|---|---|---|---|
| 12 | §1 "What has been checked"; §19.3 | "contains no unproved assumption" replaced by the literal axiom report and the commit (`a49f690…`) | `experiments/ci/run-51125069747-job.log` l.1185, 1189; `git diff a49f690 HEAD -- lean` empty |
| 13 | Appendix A.1 "Replay" and "A build on a second machine" | 77 = 76 modules with declarations (18+22+35+1) + the import-only root of the third-party library; CI: 79 listed, three import-only roots excluded, the same 76 replayed; which files are in neither count | `reviews/paper-v2/records-facts.md` §A |
| 14 | §20 | heading "Computational checks"; one entry per claim with class, bounds, numbers of graphs and every reduced-coverage case (12 and 15 vertices: one starting point; 15: (a)⇒(c) untested; second census method every 40th at 13 and every 300th at 14; averaging at 8 vertices partial; samples; runs with no saved output; unreviewed lemma behind the 14/15 lists) | `reviews/paper-v2/records-facts.md` §C |
| 15 | §1; §2.1; §4; Example 17.x (net-freeness); §20; references | Stanley 1995: first unreachable (math.mit.edu refused by the environment's proxy); after the owner allowed the host it was read (scan, as images): Theorem 2.5 (p. 171) and the net example (p. 187, Fig. 5 on p. 188, all six coefficients) are as cited, so both are now cited directly and Stanley 1995 is off the "not seen" lists; record in `literature/src/paper-v2/stanley95/README.md`; confirmed by a fresh checker, who also recomputed the net. Journal data added to [Hikita25], [Hwang24] (DOIs resolve to the journals; journal versions not seen, said in §20). Other reference points of the review checked: no change needed for [FHM19], [Vailaya26], [GP13], [CHRS22], [BCC26] | `reviews/paper-v2/item15-references.md` |
| 16 | §20 | "Three AI systems" → two that contributed; Codex mentioned in one clause as assigned a role, no result on record | `reviews/paper-v2/records-facts.md` §D |

## Part 3 — opening and disclosure

| item | change |
|---|---|
| 17 | abstract shortened from about 180 to about 110 words: the conjecture, Theorem A, the structural dichotomy and reduction to Vailaya's theorem, the Lean proof importing his formalization |
| 18 | author line "Adithya Prabha and Yash Pattekar" (also PDF metadata); first-page footnote: produced by AI systems, no human check on record, pointer to §20 |
| 18 | NOT done: attribution of the starting archive and of the outside documents. The instructions refer to facts "stated above", but the message states only the authors. The text still says what the records say |
| 19 | Figure 1 (claw and net with c_(2,2) = −2 and c_(3,3) = −6) in §1; contents list moved to after the introduction |

## Not applied

- The review's proposed title, the merging and shortening of its section 5, the reformulation of Part B, the
  shorter proofs of Lemma 8.6, Proposition 15.1 and Example 17.3, the two further diagrams and the new worked example
  (its section 6): deferred by instruction (Part 5); recorded in STATE.md as work for a journal version.
- Roles of the two authors, source of the starting archive, human reading, public release (review section 4):
  need facts or actions from the authors.

## Part 6 — fresh-context review of the changed passages, and what it changed

Three AI reviewers in fresh contexts (reports: `reviews/paper-v2/part6-review-mathematics.md`, `-records.md`,
`-layout.md`; scripts of the first in `experiments/paper-v2/part6/`). None reported an error in a proof or statement of
Parts A and B. The mechanical check `python3 manuscript/paper/check_proof_part.py OLD NEW` finds that Section 5 and
Parts A and B differ from the previous version (commit 4e2b121) only at items 5, 6, 7 and 8 (18 changed lines, all
listed; 0 unlisted).

Errors the reviewers found in the revision, all corrected:

| where | error | correction |
|---|---|---|
| §3.2, sentence after the final chain (old text, new context) | "no target receives more than one unit" is false once paths carry the sink weight (a target with a big lowest piece receives 3) | "each start σ sends out at least its share cω(σ), and no target (M,D) receives more than its own weight w(sink(M))" |
| §20 reader's list (3), my first wording of item 11 | "at least four pairs" is false: the fourth piece may be a big piece (the reviewer reports a 17-vertex example, not rechecked); the bounds 13 and 16 themselves are right | justification rewritten: M has at least four pieces, hence 8 vertices; D at least five vertices by claw-freeness; three more for a further triple |
| §20 averaging | "all labelled pairs of cliques" — the program counts homogeneous pairs of cliques with \|A\| ≤ \|B\| | reworded |
| §20 part (e), recursion | crossings are sampled too (all crossings only for multiplicity 1 and at most 9 vertices); depth 3 is observed, not a cap | reworded |
| §20 structural statements, 16 vertices | the two reductions of the 15-vertex run also apply | added |
| §20 weighted insertion | list of partial checks incomplete; "step with three peelable pairs" ambiguous; the 92,199 configurations are local configurations, not states | completed and reworded (new: 10-vertex forward run, search up to 12 vertices, both with saved output) |
| §20 | sentence "Computations on samples belong to this group" now false | deleted |
| §20 | "Three outside documents" — the review of the paper is a fourth | "Four …"; Appendix B timeline extended |
| §20 | "Two AI systems contributed, according to the records" too strong given the unknown origin of archive and outside documents | reworded |
| §20, footnote, §1 | "the reviews of both were produced by AI systems" conflicts with outside reviews of unknown origin | "the project's own reviews" |
| §20 | "Authors and reviewers were instances of the same family of AI systems" misleading with a human author line | "The agents that wrote the proofs and the agents that reviewed them …" |
| §19.1 | "36 modules" versus 35 + root in Appendix A | "35 modules and a root file that imports them, 10,479 lines in all" (recounted) |
| Appendix A.1 | root file TheoremA "only imports the other modules" (it has two import lines); memory exhaustion known from the log only | reworded; says what is inferred and what was not saved |
| Appendix B | "exhaustive computations for Part B"; "An author's initial" ambiguous; the four clarifications not mentioned although §20 pointed there | reworded; new item "Revision of this paper after an outside review" |
| abstract | no longer said that Vailaya's theorem is in a preprint | "a theorem in a recent preprint of Vailaya" |
| §3.2, §2.4 | `[z^V]` and `n` used before definition; standing hypotheses of the S_3^- sentence missing | added |

Saved as primary records because a reviewer found only LOG sentences for them: `literature/src/paper-v2/network-checks.txt`
(redirect targets of the two DOIs; refusal of math.mit.edu and www.ams.org by the proxy).

Not changed although reported: the spelling "formalisation" in Section 5 and "specialisations", "realised" in Part A
(inside the range that may differ only at the listed items); the sentences about "the owner" and about documents "of
unknown authorship" (facts needed from the authors).

### After the fourth checker (corrections to the corrections; not checked again)

| where | correction |
|---|---|
| Appendix A.1 | the CI log does not show the module list: "this is inferred: the workflow builds a sorted list in which that file comes first, and the log reports no module before the shutdown" |
| §19.1, Appendix A.1 | the library's root file imports 33 modules directly and 2 indirectly: "imports them, directly or indirectly"; "which contains only imports" |
| §20 weighted insertion | the saved search covers 9 to 12 vertices; fewer than 9 cannot carry three peelable pairs |
| §20 reader's list (3) | justification of the thresholds written out with (M,D), (e_i,v_i) and the place where claw-freeness is used |
| §20 | "the agents that made the project's own reviews"; first CI attempt "ended without a result, probably for lack of memory" |

Commits: `f5d6e18` (Parts 1–3), `f98769f` (Part 6), and the commit that adds this table.

### Stanley 1995 (item 15), done last

The host was allowed by the owner at the end of the work. Four citations changed ("as quoted in" removed in §4 and in
the example on net-freeness in Part B; the net expansion in §1 and the sentence in §2.1 now cite Stanley's p. 187 and
Fig. 5), and the two lists of works not seen. The Part B citation is the only further difference in Section 5 and Parts
A, B; the mechanical check lists it as item 15 (19 changed lines in all, 0 unlisted). A fresh checker compared every
citation of the article with the scan: all correct. Its three optional suggestions (a locator for the conjecture; two
further places where Stanley could be cited) were not taken, except that §20 now also names Conjecture 5.1, p. 186.
