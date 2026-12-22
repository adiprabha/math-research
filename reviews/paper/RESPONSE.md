# Three fresh reviews of the paper draft — what was done (director, 22 Dec 2026, ~17:10 UTC)

Draft reviewed: assembled 16:56 UTC from manuscript/paper/*.tex + front/Part A/Part B (v3). Reviewers: three fresh
agents (Opus), separate contexts, none shown earlier reviews. Reports copied unchanged: `overclaims.md`, `citations.md`,
`overview-vs-proofs.md`; scripts in `code/`.

**Outcome.** No error was reported in any theorem statement, proof, worked number or quotation. All three reports
list sentences of the new sections (overview, related work, Lean section, how-produced) that said more than the
proofs or the records support. These were corrected as follows. The corrected sentences have NOT been reviewed again.

## overview-vs-proofs.md
- R1 (local-sum lemma stated without its hypothesis; explicit counterexample), R4 ("possible last moves" false;
  explicit counterexample), R2, R3, R5, R6, R7, table entry A5: replaced as proposed (manuscript/paper/overview.tex).
  Director checked R1, R5, R7 and R3 against the statements of Lemma A:lem:localsum, Definition A:def:start,
  Proposition A:prop:heaps and Lemma B:lem:reduction before editing.
- "Theorem B of the front matter", Remark on the formal statement, version history in the Lean section: reworded
  (part-B.tex, front.tex — also in fhm-proof v3, CHANGES-v3 items 19, 20; paper/lean.tex).
- Source comments: stripped from fhm-paper.tex by assemble-paper.sh (all lines beginning with %).
- Reference TV26 never cited: removed. PDF title metadata set. Parts listed in the table of contents; "Part C" heading
  renamed (clash with table rows C1, C2). Overfull lines fixed. Terms defined at first use in Section 2.4;
  "possibly empty" cliques and the induction over all blow-ups said in the introduction.
- NOT changed: E and K used for polynomials and numbers in Section 3.2; s_i overloaded in Part A; two sections titled
  "Where the hypotheses are used"; "trace" in two senses (Vailaya's and ours) — notation left as is.
- Empty author line and acknowledgements: by the owner's instruction. "available from the author": sentence removed.

## overclaims.md
- O1, O6, I1, I2 (abstract/introduction: "by AI systems", no human check, conditional wording), title now carries the
  condition; O2 + U2 + U3 (calibration: table remark; the unmodified copies contained the two faulty sentences and
  their reviewers did not report them — director confirmed both sentences are in the v1 sources, commit 6408e18);
  O3, U7 (scope of the exhaustive computations; census caveats); O4, E1 (review of v3: nine passages, 19 minutes,
  additions not re-reviewed); O5, O7, O8, U5, U6 (Lean section); U8, U9; S1; E2/I3 (lists of works not seen): applied.
- U1 (starting archive under-described): applied. Director read kit/Structural-Route.md headings and
  kit/Claude-FHM-Prompt.md: the plan of Part B (averaging, twins, PCA, Vailaya's Theorem 21), the suggestion of
  unique-sink orientations/heaps, and the literature pointers are there. NOT adopted: the proposed sentence "the agents
  that wrote the first proofs were not shown it" — LOG l.7 says "all blind", which the director cannot confirm to mean
  blind to the kit. The paper says instead that the plan of Part B was given at the start.
- U4 (priority search: owner-supplied, unknown authorship, missed the closest structure theory): applied in Section 2.
- E3/I4 (stale source comments): comments are stripped from the assembled file.

## citations.md
- 1 (Conjecture 23 "would be implied by Conjecture 22"): paragraph replaced as proposed. 2 (Macdonald item number),
  3 (Stanley Thm 2.5 "as quoted in"), 4 (n > k), 5 (non-empty cliques), 6 (King–Reed's source is the 2005 survey),
  7 (TV26 removed), 8 (lists of works not seen), 9 (Enumerative Combinatorics 2 added to the bibliography, data from
  reference lists only) and the "smaller" items: applied (paper/related.tex, front.tex, part-B.tex, paper/refs.tex;
  CHANGES-v3 items 16–18).
- Left as reported, not checked at publishers: journal versions of Hikita and Hwang (the paper cites the arXiv versions);
  page numbers of the Lean 4 and Mathlib entries (from Vailaya's reference list).
