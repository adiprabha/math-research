# Part B: extension of the exhaustive check from n = 12 to n = 15

Result: **no failure**. Extends `partB-bruteforce.md`. F = connected, claw-free, net-free graphs with independence number >= 4 (isomorphism classes).

## Coverage

| n | graphs in F | some non-dominating C4 | all C4 dominating | induced C4s | maximum stable sets | coverage |
|---|---|---|---|---|---|---|
| 13 | 227,839 | 99,681 | 128,158 | 281,660 | 2,212,602 | all of F, all numberings |
| 14 | 1,141,044 | 574,259 | 566,785 | 2,098,209 | 14,084,891 | all of F, all numberings |
| 15 | 5,693,496 | 3,244,298 | 2,449,198 | 16,126,701 | 87,986,921 | all of F, base numbering and its reflection only |
| 16 | 252,807 | 143,354 | 109,453 | 888,738 | 4,183,779 | NOT exhaustive: all F-extensions of 5000 random graphs of F_15 |

"All numberings" = every rotation, both reflections, two tie orders in the lists. For n = 15, 16 one starting point is used (two reflections, two tie orders), as in the earlier n = 12 run.
In every row every maximum stable set was used. The n = 16 sample is not uniform (it favours graphs with many parents), so it supports no claim about all of F_16.

## Checks run (each exhaustive at n = 13, 14, 15; per-check counts in `experiments/check2B-ext/table*.tsv`)

| Check | Objects per graph |
|---|---|
| C4 lemma, Steps 1-9, "exactly one of I, II", both "iff dominating" | every induced C4 |
| Forced closure: (J1), (J2), (*), 4a-4c, terminal pair is a crossing homogeneous pair | every start (C4, x, z, labelling), every choice of u, all reachable states |
| T1, T2, classes (a)-(c), linking Step 2, L connected, degree <= 2, path or cycle, disjoint union, distance bound, Nout/Nin | every maximum stable set |
| compare Steps 1-3 and conclusion, edges lemma, interval lemma, R1-R3, g increasing, literal PCA conditions (i) and (ii) in integers | every maximum stable set, numberings as above |
| crossing homogeneous pair exists OR construction is a valid model for every S; never both | brute force over all pairs of disjoint cliques |
| (b) <=> (c) | same brute force |
| Reduction (a)-(d), for G' and G'' | every homogeneous pair of cliques, every crossing |

(a) <=> (c), hence all of the structure theorem, was also tested against an independent list of all PCA graphs (601,874 on 13 vertices, 2,366,858 on 14): 0 violations on all of F_13 and F_14.
At n = 15 there is no such list. (c)=>(a) is still tested there, because the constructed model is checked literally. (a)=>(c) is not tested at n = 15.

"Outside-hypotheses" rows in the tables are arc-section statements evaluated on graphs with a non-dominating C4, where the manuscript does not claim them. They fail there, as they did for n <= 12.

## Completeness of the enumeration
`gen3` adds one vertex with every non-empty neighbourhood to every graph of F_(n-1), filters, and removes isomorphic copies with nauty.

Lemma. If G is in F and |G| >= 11, some vertex v has G-v in F.
Proof. Otherwise every non-cut vertex v has alpha(G-v) = 3. So alpha(G) = 4 and all non-cut vertices lie in one stable set of size 4.
By claw-freeness each cut vertex c is in exactly two blocks, and its neighbourhood in each of them is a clique.
A block with three cut vertices, with an outer neighbour attached to each, gives a claw or a net. So a block has at most two cut vertices.
A block with >= 4 vertices has two non-cut vertices x, y. They are non-adjacent and all their neighbours are cut vertices of the block; by 2-connectedness both are adjacent to both cut vertices, which contradicts the clique property.
So blocks are edges or triangles, a triangle has two cut vertices, and the block tree is a path.
With r blocks the r-1 cut vertices and the two ends induce a path on r+1 vertices, so ceil((r+1)/2) <= 4 and r <= 7. Hence |G| <= 6 + 4 = 10. QED.

Evidence that does not use this lemma:
- n = 7..10: identical lists from an independent brute-force filter (`indep.cpp`) of all connected graphs from nauty-geng.
- n = 11 and n = 13: identical lists when the parents are ALL connected claw/net-free graphs on n-1 vertices (1,570,272 parents for n = 13). This needs only that a connected graph has a non-cut vertex.
- n = 12: identical to the earlier list. Counts for n = 7..12 are 3, 34, 242, 1510, 8437, 44704, as known.
- Direct search for exceptions to the lemma: 3 graphs at n = 7, none for n = 8..13.

The n = 14 and n = 15 lists rest on the lemma; they were not re-derived by the second route.

## Validity of the checker
- `check3` is the earlier `check2` plus (b)<=>(c) at every n, the literal "either/or" test and counters. On F_11 its output for the old checks is identical to that of `check2`.
- Two deliberately broken constructions (epsilon_i dropped; lists not sorted by the preorder) are both detected on 500 graphs of F_13.
- `pysample.py` (plain Python, no shared code): membership in F by definition, and "crossing homogeneous pair iff some non-dominating C4", on 1500 random graphs each for n = 12, 13, 14, 15: all consistent.

The main checker is therefore still essentially the earlier code; an error of interpretation in it would carry over.

## Commands (folder `experiments/check2B-ext/`; `gen` from `experiments/check2B/`, which produces fam_12 and, after `filt a4`, F_10)
    g++ -O3 -march=native -o X X.cpp -lnauty        # X in gen3 check3 indep pcacmp exc
    for n in 11 12 13 14 15; do ./gen3 4 F$n.g6 < F$((n-1)).g6; done ; ./gen3 4 L13.g6 < fam_12.g6 ; cmp L13.g6 F13.g6
    ./gen pca 14 ; ./pcacmp pca_13.g6 < F13.g6 ; ./pcacmp pca_14.g6 < F14.g6
    ./run.sh 13 F13.g6 1 -red ; ./run.sh 14 F14.g6 1 -red ; ./run.sh 15 F15.g6 1 -one -red
    shuf --random-source=<(yes 20261222) -n 5000 F15.g6 | sort > par15.g6 ; ./gen3 4 S16.g6 < par15.g6 ; ./run.sh 16 S16.g6 1 -one -red
    python3 agg.py N > tableN.tsv                   # reports any failing statement
`common.h` is included here because the committed `experiments/check2B/` lacks it (and `xg.h`), so that folder does not compile as it stands.
SHA-256 of the graph lists: `g6.sha256` (lists themselves not stored).

## Timings (one process each, shared 4-core machine)
| n | generation | check | other |
|---|---|---|---|
| 13 | 13 s (second route 2 min 38 s) | 6.5 min | PCA lists up to n = 14: 63 min |
| 14 | 1 min 27 s | 42 min | |
| 15 | 11 min | 90 min CPU (two processes, 47 min wall) | |
| 16 (sample) | 3 s | 6.5 min | |

## Not covered
- n >= 16 exhaustively. F_16 would have roughly 29 million graphs (extrapolated), an estimated 8 CPU hours for the check; not run.
- n = 15: rotations of the numbering, and (a)=>(c).
- Not extended beyond the earlier ranges: reduction (e) and the blow-up identity, the averaging identity, the Theorem B recursion, e-positivity, blow-up/PCA lemmas, and the necessity (dropped-hypothesis) runs.
- Linking lemma: Steps 3-6 are tested through their conclusion (degree <= 2), not step by step. In C4 Step 7a-7d, Z is empty whenever two consecutive E_i are non-empty (as the lemma asserts), so these steps have only vacuous instances in F.
