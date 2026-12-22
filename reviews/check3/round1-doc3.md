# Referee report

## Verdict
First class-(A) step that does not follow: **Part A, Lemma `A:lem:i4` (no four pairwise disjoint, pairwise commuting pairs), proof, Step 8, manuscript.tex line 872.** It is the only class-(A) finding. The gap is local and repairable; the lemma is true.

## Findings

### 1. (A) Lemma A:lem:i4, Step 8, line 872
Quoted: "First, $e_2f_2$ is not a $B$-edge: otherwise $e_1e_2f_2h_1$ would be a $K_4$, with edges $e_1e_2,e_1f_2,e_1h_1,e_2h_1$ from Step 5 and $e_2f_2$ [ALPHA]."

Why it fails: a K4 on {e1,e2,f2,h1} needs six edges; five are listed. The missing one is f2h1. It is not among the edges of Step 5, and Step 7 gives only "f2g2 or f2h1".

Counter-scenario (checked by enumerating all ways to fill the 5 pairs left open by Steps 5 and 6): take the 16 edges of Step 5, the 7 non-edges of Step 6, add f2g2 and e2f2, and leave f2h1, e1g2, e2f1 as non-edges. This has no K4 and satisfies the conclusion of Step 7, yet e2f2 is a B-edge. So the claim does not follow from Steps 5-7 and "no K4". (That configuration does contain a sun and an uncovered triple, so it does not contradict the lemma.)

Consequences: the proof that f2g2 is a B-edge (rest of Step 8) rests on this; Step 9 uses f2g2; Step 10 uses Step 9. So Case (B), and hence Lemma i4, is unproved as written. Dependents: Prop. A:prop:Mheaps (i_k=0 for k>=4), Lemma A:lem:localsum Step 7, Theorem A:thm:EK, Theorem A, and the main theorem (components with alpha<=3). Theorem B is not affected.

Statement true? Yes. Repair: argue by contradiction. Suppose f2g2 is not a B-edge. By Step 7, f2h1 is a B-edge. Then e2f2 is not, since otherwise e1e2f2h1 is a K4 with edges e1e2, e1f2, e1h1, e2h1 (Step 5), f2h1, e2f2. So f2 is B-adjacent to none of e2, g1 (Step 6), g2, contradicting Lemma A:lem:translate(b) for the triple e2g1g2. Hence f2g2 is a B-edge. Steps 9 and 10 then go through unchanged.

### Class (B)
None worth listing.

## Scrutiny
"Re-derived" = each inference and each listed adjacency/non-adjacency checked by hand against earlier steps.

| Statement | Level |
|---|---|
| F:lem:bridge | re-derived |
| A: translate, roots, coeff, threeparts, twoparts | re-derived |
| A: ext, inverse, log, prop:heaps, Dheaps | re-derived |
| A: arrows, i2, split, types, table (every row), i3 | re-derived |
| A: tournaments, i4 (both cases, every K4 and sun) | re-derived; Case (B) Step 8 fails; open pairs of Case (B) also enumerated by script |
| A: choose, (H1)-(H3), good, peel, localsum | re-derived |
| A: EK, paths, out, in, thm:EK, Theorem A | re-derived |
| A: table of uses | read |
| A: claw and net computations | re-derived |
| B: pca-sub, pca-blow, thm:avg | re-derived |
| B: C4, closure, tools, classes, linking, compare | re-derived |
| B: edges, interval, prop:arc | re-derived |
| B: thm:structure, reduction, Theorem B | re-derived |
| B: table of uses | read |
| B: examples (K_{1,4}, extended net, H, 2H) | re-derived by hand |
| B: mult, main theorem | re-derived |

## Not checked
- [EXT V], [EXT Sym] (taken as given), bibliographic data, and the description of the Lean statement in Remark F:rem:formal.
- The two tables of hypothesis uses were not cross-checked entry by entry.
- No brute-force test of the statements on small graphs; the PDF was not compared with the source.
