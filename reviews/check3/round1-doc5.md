# Referee report on manuscript.tex

## Verdict
First class-(A) step that does not follow: **Lemma A:lem:localsum, proof, Step 7 (case p=3), lines 1049-1050.**
It is the only class-(A) finding.

## Findings

### 1. (A) Lemma `A:lem:localsum`(b), Step 7, lines 1049-1050
Quoted: "By Step 4, for each i in {1,2,3} the choice u_i is valid and covers P_i. So at most two of the three
peelable pairs survive u_i, and k(u_i)<=3. The sum is at least 1/3+1/3+1/3=1."

Why it does not follow. The sum runs over the valid *elements* u of T, so the bound 3*(1/3) needs three distinct valid
elements. Step 4 obtains each u_i separately from Lemma `A:lem:choose`(ii), a pure existence statement; nothing says
that u_1,u_2,u_3 are distinct. (Step 6, the case p=2, does treat u_1=u_2 separately.) If u_1=u_2 != u_3, what has been
established is only k(u_1)<=2, k(u_3)<=3, so sum >= 1/2+1/3 = 5/6 < 1. Nothing established says the third element
of T is valid.

The coincidence really occurs. Circular-arc-type example on 0..11 (alpha=3, claw-free by direct check; net-free as a PCA graph), B-neighbourhoods:
0:{4,5,6,7,8} 1:{5..11} 2:{5..11} 3:{6..11} 4:{0,7..11} 5:{0,1,2,8..11} 6:{0,1,2,3,9,10,11} 7:{0,1,2,3,4,9,10,11}
8:{0..5} 9:{1..7} 10:{1..7} 11:{1..7}; T={0,4,8}, e_1={6,10}, e_2={2,11}, e_3={3,7}, v=(1,5,9).
The elements that Lemma choose(ii) can return are {0,4} for i=1, {4} for i=2, {0} for i=3. So u_1,u_2,u_3 are never
distinct. (This tests the local step only: M and D are taken to be the antichains {e_i}, {v_i}, not connected heaps.)
In t.py this happened in 44/111, 71/566, 550/4602 sampled configurations with 12, 13, 14 vertices.

Statement still true: yes, with a different argument which uses claw- and net-freeness.
Repair: let p=3 and let u in T be arbitrary. By (P3) e_1,e_2,e_3 are pairwise disjoint and commuting; T\{u} is disjoint
from them. By Lemma `A:lem:i4` the four pairs do not all commute, so T\{u} fails to commute with some e_i. Hence the M-condition
of validity holds and u covers P_i, so k(u)<=3. {v_1,v_2,v_3} is a triple not containing u; by Lemma `A:lem:translate`(a)
some v_j is not B-adjacent to u, i.e. is G-adjacent to u, so the D-condition holds. All three u in T are valid with
k(u)<=3, and the sum is >=1.

Dependants of the gap as written: Lemma `A:lem:out`, Theorem `A:thm:EK`, Theorem A (partitions with two distinct parts), Main Theorem.

### 2. (B) Hypothesis table, line 1216
Table row for Lemma localsum: "Step 7, via A:lem:i4" for CLAW and NET. The printed Step 7 does not use Lemma i4 or
either hypothesis. The table fits the repaired proof above, not the printed one.

No other finding.

## Scrutiny by statement
| Statement | Level |
|---|---|
| F:lem:bridge | re-derived |
| A: translate, roots, coeff, threeparts, twoparts | re-derived |
| A: ext, inverse, log, prop:heaps, Dheaps | re-derived |
| A: arrows, i2, split, types, table (every row), i3, tournaments, i4 (every K4 and sun, both cases) | re-derived |
| A: prop:Mheaps, choose, good, peel | re-derived |
| A: localsum | re-derived; Step 7 fails; also small computation (t.py) |
| A: EK, paths, out, in, thm:EK, Theorem A | re-derived (given localsum) |
| A: claw and net computations | re-derived by hand |
| A: table of uses | read; checked against the proofs, one mismatch (finding 2) |
| B: pca-sub, pca-blow, averaging identity | re-derived |
| B: C4 lemma (each claw/net, all of 7a-7e), closure | re-derived |
| B: tools, classes, linking, dist/outin/reflection, compare, edges, interval, prop:arc | re-derived |
| B: structure theorem, reduction, Theorem B | re-derived |
| B: table of uses | read, not audited row by row |
| B: Examples claw, net, H, 2H | re-derived by hand |
| B: mult, main theorem | re-derived |

## Not checked
- [EXT V] and [EXT Sym] (taken as given); Remark F:rem:formal (claims about the Lean formalisation); bibliographic data.
- No computer check of the final theorems or of any lemma except the sampling for localsum, p=3. All else was by hand.
- manuscript.pdf was not compared with the source.
