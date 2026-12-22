# Referee report, doc2/manuscript.tex

## Verdict
No class-(A) gap found.

## Findings
Class (A): none.

Class (B):
1. Section 8.1 (label A:sec:hyp), table row for Lemma A:lem:localsum (line 1217): ALPHA is listed for "Steps 3, 4, 7" only.
   Step 2 of that proof (line 1037) also depends on it, through Lemma A:lem:choose(i). Bookkeeping only; no proof is affected.

## Scrutiny per statement
Re-derived every step (every K4 / sun / claw / net / C4 / C5 checked for each adjacency and non-adjacency; case splits, cross-references, distinctness):
- Front matter: F:lem:bridge.
- Part A: A:lem:translate, roots, coeff, threeparts, twoparts, ext, inverse, log, prop:heaps, Dheaps, arrows, i2, split, types,
  table (all 22 rows of kind II, kind I, splittings), i3, tournaments, i4 (both cases), prop:Mheaps, choose, good, peel, localsum,
  EK, paths, out, in, thm:EK, proof of Theorem A.
- Part B: B:lem:pca-sub, pca-blow, thm:avg, lem:C4, closure, tools, classes, linking, (B:eq:N)-(B:eq:order), compare, edges, interval,
  prop:arc, thm:structure, lem:reduction, thm:B, lem:mult, thm:main.
- Counterexamples: claw, net, K_{1,4}, extended net, H, 2H.
Read only: the two hypothesis-use tables (spot-checked), remarks, bibliographic text.

## Computation (chk.py; supporting evidence only)
- All 1287 claw-free net-free graphs with alpha<=3 on n<=8 vertices: i_2=s_1s_3, i_3<=s_3^2, no four pairwise commuting pairs, Lemma choose (i),(ii). No failure.
- All 279 connected claw-free net-free graphs with alpha>=4 on n<=9 vertices: the C4 lemma dichotomy (types I/II, no Z-D_* edge, no stable 5-set in type II). No failure.

## Not checked
- [EXT V], [EXT Sym], and the description of the Lean statement (Remark F:rem:formal): taken as given.
- PDF against the LaTeX source (the source was reviewed).
- No computation was done for the weighted insertion (localsum/out/in), the averaging identity, the arc construction or the closure lemma; these were checked by hand only.
- One pass by one reader. "No gap found" is not a certificate.
