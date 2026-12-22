# Referee report

## Verdict
The first class-(A) steps are both in the proof of Lemma B:lem:pca-blow (PCA graphs are closed under clique
blow-up), Step 2 "The arc of the twin". The main one is the bullet "Condition (ii) for u != v and v'", lines 1380-1382:
an arc cannot in general be shifted slightly without losing contact with a neighbour. The bullet two items earlier
(line 1374) is also wrong in the degenerate case l(v)=0.
The lemma is true and has a short repair. It is used at Theorem B, Case 1 (line 2046), so as written Theorem B and
the main theorem are not proved.
No other class-(A) gap was found.

## Class (A)

A1. Line 1374 (degenerate case).
> "The point t+eps lies in I', and it lies in I_v as soon as eps <= L. So the two arcs meet, as required since v~v'."

The definition of PCA allows l(v)=L=0. Then no eps>0 satisfies eps<=L, and I_v={t}, I'={t+eps} are disjoint although
v~v'. Example: H=K_1 with l=0; the construction gives two disjoint points for K_2.

A2. Lines 1380-1382 (main error).
> "Neither of the two arcs contains the other, so I_u cap I_v contains an end point of I_v and an end point of I_u, and
> the arc I_v can be moved by any sufficiently small amount without losing contact with I_u. So I' meets I_u if eps is
> small enough, as required since u~v'."

The conclusion does not follow: the two end points may be the same point, i.e. the arcs may touch in a single point.
Example: H=K_2, I_u=[0,0.2], I_v=[0.2,0.4]. This is a valid PCA representation (closed arcs, neither contains the
other). For every small eps>0, I'=[0.2+eps,0.4+eps] is disjoint from I_u, but u~v'. The constructed arcs represent a
path u-v-v', not the triangle H^{+v}. Shifting the other way fails when the contact is at the right end of I_v, and
both contacts can occur for the same v, so changing the direction is no repair.

Statement: true. Repair of A1 and A2: before shifting, replace every arc [s,s+l] by [s-delta, s+l+delta], delta>0 small.
- lengths stay < 1 if 2*delta < 1 - max l;
- disjoint arcs stay disjoint if 2*delta < their distance;
- non-containment survives: x in I_u \ I_v has positive distance from I_v, so it avoids the enlarged I_v for small delta;
- adjacent arcs with common point y now share [y-delta,y+delta], and all lengths are >= 2*delta > 0.
Then any shift 0<eps<=delta keeps contact with all neighbours and with I_v itself. The rest of Step 2 works unchanged.

## Class (B)
None worth recording.

## Scrutiny per statement
"Re-derived" = every step checked by hand, including each edge/non-edge of each K4, sun, claw, net, C4, C5.

| Statement | Level |
|---|---|
| F:lem:bridge | re-derived |
| A:lem:translate, roots, coeff, threeparts, twoparts | re-derived |
| A:lem:ext, inverse, log; A:prop:heaps; A:lem:Dheaps | re-derived |
| A:lem:arrows, i2, split, types | re-derived |
| A:lem:table (all 5 types, all 22 kind-II rows) | re-derived |
| A:lem:i3, tournaments, i4 (cases A and B) | re-derived |
| A:prop:Mheaps | re-derived |
| A:lem:choose, (H1)-(H3), good, peel, localsum | re-derived |
| A:lem:EK, paths, out, in; A:thm:EK; A:thm:main | re-derived |
| Claw and net computations in A:sec:hyp | re-derived |
| Tables of hypothesis uses (both parts) | read, spot-checked |
| B:lem:pca-sub | re-derived |
| B:lem:pca-blow | re-derived; FAILS (A1, A2) |
| B:thm:avg | re-derived |
| B:lem:C4, closure, tools, classes, linking | re-derived |
| eq. dist, outin, reflection; B:lem:compare | re-derived |
| B:lem:edges, interval; B:prop:arc | re-derived |
| B:thm:structure, B:lem:reduction, B:thm:B | re-derived (Theorem B depends on the failing lemma) |
| Examples B:ex:claw, net, alpha | re-derived |
| B:lem:mult, B:thm:main | re-derived |

## Not checked
- [EXT V], [EXT Sym], and the description of the Lean statement in Remark F:rem:formal (taken as given).
- The bibliographic claims.
- No computation was run; everything was checked by hand from the LaTeX source. The PDF was not compared with it.
