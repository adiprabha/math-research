# Referee report

## Verdict
First class-(A) step that does not follow: **Lemma B:lem:reduction ("reduction of a crossing homogeneous pair"), part (c), Step 4, fourth bullet, manuscript.tex line 2027.** No other class-(A) gap found.

## Class (A)
**A1. Lines 2021-2028.** Quote: "If $P\cap A\ne\emptyset$ and $P\cap B\neq\emptyset$, let $P'=Q\cup\{a_1,b_2\}$; it is stable because $Q$ is anticomplete to $A$ and to $B$ and $a_1\nadj b_2$."
- Announced: "We define a stable set $P'$ of $G'$ with $|P'|=|P|$."
- Why it fails: G' = G[U + {a1,a2,b1}] (line 2002), so b2 is not a vertex of G'. P' is stable in G but is not a subset of V(G'), and gives no lower bound on alpha(G').
- Concrete scenario: G = C4 = a1 a2 b2 b1, U empty, P = {a1,b2}. Then V(G') = {a1,a2,b1} and P' = {a1,b2} is not contained in it. (Part (c) assumes only a crossing homogeneous pair, so this is an instance of the lemma.)
- The set {a1,b2} lies in G'', not G'. The exchange argument of Step 1 does not rescue it: Step 1 says (c) is proved for G' and transferred to G''.
- Consequence: alpha(G') >= alpha(G) is unproved in this case. It is needed in Theorem B, Case 2 (line 2062), to put G' in the class C (alpha >= 4) for the induction.
- Statement true? Yes. Repair: take P' = Q + {a2,b1}; a2, b1 are in V(G'), a2 is non-adjacent to b1 by the definition of a crossing, and Q is anticomplete to A and B. The exchange then gives {b2,a1} in G''.

## Class (B)
- B1. Lines 1919-1933: "t" denotes both an integer and the vertex v_t (announced; harmless).
No other item worth recording.

## Scrutiny per statement
"Re-derived" = every step, adjacency list, case split and cross-reference checked by hand.

| Statement | Level |
|---|---|
| F: definitions; Lemma F:lem:bridge | re-derived |
| A:lem:translate, roots, coeff, threeparts, twoparts | re-derived |
| A:lem:ext, inverse, log; A:prop:heaps; A:lem:Dheaps | re-derived |
| A:lem:arrows, i2, split | re-derived |
| A:lem:types, table (all splittings, all 22 kind-II rows, kind-I matchings) | re-derived |
| A:lem:i3, tournaments, i4 (all 15 K4 exclusions, 3 suns) | re-derived |
| A:prop:Mheaps | re-derived |
| A:lem:choose, good, peel, localsum | re-derived |
| A:lem:EK, paths, out, in; A:thm:EK; Theorem A | re-derived |
| Section A:sec:hyp: claw and net computations | re-derived; table of uses only read |
| B:lem:pca-sub, pca-blow; B:thm:avg | re-derived |
| B:lem:C4, closure | re-derived |
| B:lem:tools, classes, linking, compare, edges, interval; B:prop:arc | re-derived |
| B:thm:structure | re-derived |
| B:lem:reduction | re-derived; (c) fails as written |
| Theorem B, B:lem:mult, main theorem | re-derived |
| Section B:sec:hyp: examples | re-derived; table of uses only read |

## Not checked
- [EXT V] and [EXT Sym] (taken as given); the description of the Lean statement in Remark F:rem:formal; bibliographic data.
- No computation was run; everything above is by hand. The PDF was not compared with the source.
- The two hypothesis-use tables were read, not audited row by row.
