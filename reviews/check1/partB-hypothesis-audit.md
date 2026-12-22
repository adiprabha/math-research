# Hypothesis audit of Part B (Theorem B + assembly)

C = claw-free, N = net-free, A = alpha>=4 (A3 marks places where alpha>=3 is enough), K = connected, V = external theorem.
"dom" = the standing assumption "every induced C4 is dominating"; "maxS" = |S| = alpha(G).
Statement names: C4 = Lemma B:lem:C4, closure = B:lem:closure, T1/T2 = B:lem:tools, classes, linking, compare, edges, interval, prop = B:prop:arc,
struct = B:thm:structure, red = B:lem:reduction, ThmB, Main.

## (i) Summary

* No step of Part B was found that fails to follow. No mathematical defect found.
* All four hypotheses are genuinely used. Each one, when dropped alone, breaks a claimed property on a concrete graph (section iv).
  - Claw and net are also needed for the CONCLUSION of Theorem B (K_{1,4}: c_(2,2,1)=-3, c_(3,2)=-5; net+: c_(4,3)=-2).
  - alpha>=4 and connectedness are needed by the PROOF, not by the conclusion. By the manuscript's own main theorem the conclusion holds
    without them, and it held for all relevant graphs on <=8 vertices. The manuscript says this at the end of its hypotheses section.
* No step cites a hypothesis from which the claimed consequence does not follow.
* Findings on bookkeeping (none affects correctness; details in iii):
  F1. The sentence "marked at each place where they are used" is not accurate for alpha>=4. Several uses of m>=3 or m>=4 are untagged.
  F2. The table claims that steps which only quote an earlier lemma "are listed in the last rows". Many are not (list in iii).
  F3. Quoted lemmas are tagged inconsistently: some quoting steps carry all four tags, others carry none.
  F4. Two direct NET uses are redundant: compare 2 (case W) and interval 3b ("t not~ y" branch). Each net found there is already excluded by
      compare 1, applied in class V_{i+1} to v:=s_{i+1}, u:=w, w+:=w', w-:=u (interval 3b: v:=s_{a+1}, u:=t, w+:=y, w-:=v). It is literally the same net.
      The tags are correct; the hypothesis is just not independently needed there.
  F5. Two tagged uses of alpha>=4 need only alpha>=3: "pairs {i,i+1} pairwise distinct" and "residues -2..2 distinct mod 2m".
      C4.5 also needs only alpha>=3. The genuine uses of the number 4 are C4.7e, C4.8, T1, compare 1 (d+d'=2) and compare 2 (s_{i+3}).

## (ii) Step-by-step hypothesis table (my own derivation)

| Statement | Step | direct | inherited (from) |
|---|---|---|---|
| pca-sub | - | none | - |
| pca-blow | 1,2,3 | none | - (PCA of G only) |
| avg | 1-4 | none | - (homogeneous pair of cliques, p<=q) |
| C4 | 1 | C | - |
| C4 | 2 | C | - |
| C4 | 3 | C | - |
| C4 | 4 | C (bullets 2,3; bullet 1 none) | - |
| C4 | 5 | K, A3 | C (1,3,4) |
| C4 | 6 | C | C (1,2) |
| C4 | 7a | C, N | - |
| C4 | 7b | none | C,N (7a) |
| C4 | 7c | C, N, K | C,N (3,7b) |
| C4 | 7d | C | C,N,K (7c) |
| C4 | 7e | C, A | C,N,K (4,6,7c,7d) |
| C4 | 8 | A, K | C (3,6), and C,K,A (5) |
| C4 | 9 | none | all (7,8) |
| closure | 1 | none | C,N,A,K (C4) |
| closure | 2 | none | - (definitions, check of (A0,B0)) |
| closure | 3 | none | C,N,A,K (C4 for C') |
| closure | 4a | C | all (3) |
| closure | 4b | C | all (3,4a) |
| closure | 4c | none | all (4a: includes u~x, a claw use) |
| closure | 5 | none | all (4) |
| T1 | 1 | A (\|S\|>=4) | C,N,A,K (C4), dom, maxS |
| T2 | 2 | C, N, K | - (alpha and dom NOT used) |
| classes | 1 (a) | C (upper bound); lower bound maxS only | - |
| classes | 2 (b, V_s) | maxS only | - |
| classes | 3 (b, W_st) | none | C,N,A,K, dom (T1) |
| classes | 4 (c) | C | - |
| linking | 1 | K | C (classes a,c) |
| linking | 2 | C, N | - |
| linking | 3 | none | - |
| linking | 4 | none | C,N (2), C (classes c) |
| linking | 5 | C | C,N (4) |
| linking | 6 | C, N; last sentence A3 (m>=3) | C,N (3-5), K (1) |
| arrangement | classes K_c disjoint cliques | A3 | C,N,A,K, dom (classes b), C,N,K (linking) |
| arrangement | (eq dist) | none | C (classes c), (eq N) |
| arrangement | residues distinct, N+/N- disjoint | A3 | (eq dist) |
| arrangement | reflection | none | - |
| compare | preamble u~v | none | all (classes b) |
| compare | 1, w+ not~ w- | C | - |
| compare | 1, d+d'=2 | A (fails for m=3) | (eq dist) |
| compare | 1, case V_i | N; s_{i-1},s_i,s_{i+1} distinct: A3 | - |
| compare | 1, case W | s_{i+2} distinct from s_i,s_{i+1}: A3 | C,N,K (T2) |
| compare | 2, w~w' | A (s_{i+3} distinct) | all (T1) |
| compare | 2, w not~ w', V_i | A3 (s_{i+2}) | C,N,K (T2), all (classes b) |
| compare | 2, w not~ w', W | N (redundant given Step 1); A3 (s_i,s_{i+1},s_{i+2}) | all (classes b) |
| compare | 3 | none | all (2) |
| compare | 4 | none | all (1,2,3) |
| cyclic order | list, gamma, (eq order) | none | all (compare, classes b) |
| cyclic order | i->j implies j<i+n | m>=2 only (written as 2m>=8) | - |
| edges | 1 | none | - |
| edges | 2 | none | all (classes b, eq dist) |
| interval | 1, 2 | none | all (compare via eq order) |
| interval | 3a, C4 cases (two) | none | all (T1) |
| interval | 3a, C5 case | A3 (s_{a+2}) | C,N,K (T2) |
| interval | 3b | C (two claws), N (redundant given compare 1); A3 (s_a,s_{a+1},s_{a+2} distinct) | - |
| prop | 1 | none | all (interval) |
| prop | 2,3 | none | - (1) |
| prop | 4 | none | (2) |
| prop | 5 | none | all (1, edges) |
| struct | 1 | none | all (closure) |
| struct | 2 | none | all (prop) |
| struct | 3 (a=>c) | none | - |
| struct | 4 (c=>b) | none | all (C4) |
| red | 1,2 (a) | none | - |
| red | 3 (b) | none (C,N are only passed on) | - |
| red | 4 (c) | none | - |
| red | 5 (d) | K | - |
| red | 6,7 (e) | none | - (avg) |
| ThmB | 1 | V | pca-blow |
| ThmB | 2 | none | all (struct b=>a); C,N (red b), A (red c), K (red d) for membership of H; induction hypothesis (hence V) |
| mult | 1,2 | none | - |
| Main | 1 | C,N of G pass to components | mult |
| Main | 2 | C,N, alpha<=3 | Theorem A |
| Main | 3 | C,N,A,K(component) | ThmB (hence V) |

Statement headers. C4, closure, prop and struct use every listed hypothesis. T2, classes(a), classes(b) for V_s, classes(c) and linking use less than the standing assumptions
(T2: no alpha, no dom; linking: C, N, K, maxS, and m>=3 for its last sentence). struct (a)=>(c) uses none, as stated. No header omits a needed hypothesis.

## (iii) Discrepancies with the manuscript's tags and table

Untagged uses in the text
1. linking 6, last sentence: "A connected graph with at least three vertices ..." uses m>=3. No [ALPHA] tag, no table entry.
2. compare 1: distinctness of s_{i-1},s_i,s_{i+1} (case V_i) and of s_{i+2} from s_i,s_{i+1} (case W, C5). Untagged, m>=3.
3. compare 2: distinctness of s_{i+2} in the C5 sub-case and of s_i,s_{i+1},s_{i+2} in the net sub-case. Untagged, m>=3.
4. interval 3a: "s_{a+2} is not one of them". interval 3b: "The elements s_a, s_{a+1}, s_{a+2} are distinct". Untagged, m>=3; the table has "--" for alpha in row 3b.
5. "i->j implies j<i+n" uses gamma(i)+2m >= gamma(i)+8. Untagged (only m>=2 is needed).
6. Quoting steps with no tag although the lemma quoted is hypothesis-dependent: classes 3 (T1); compare 1,2 (T1,T2); interval 3a (T1,T2);
   linking 1,4 and eq dist (classes c, claw); closure 4c (4a). Compare closure 1,3, T1, struct 1,2,4 and ThmB 2, which do carry the four tags.

Table omissions (steps that inherit hypotheses but appear in no row)
   C4 7b, C4 9; closure 4c, 5; linking 1 and 4 as users of classes(c) [claw]; eq dist [claw]; compare 3, 4; cyclic order; edges 2;
   interval 1, 2; all of prop 1-5; Main 1-3. The table's introduction says such steps are listed.
   The row "Quoting (T2)" shows "--" for alpha: right for T2 itself, but the quoting steps also need m>=3 (items 2-4).

Tag without a genuine use: none that is wrong. The NET tags in compare 2 and interval 3b are removable (F4), and two [ALPHA] tags need only alpha>=3 (F5).
All other tags and rows agree with my table.

## (iv) Runs outside the hypotheses

Objects were computed with lib.py, runner.py, named.py, more.py. "Crossing pair" was excluded by exhaustive search over pairs of disjoint cliques. Non-PCA was tested by an
independent criterion (local-tournament orientation; proper-interval components if disconnected). In every run, ThmB Case 1 does not apply, so the proof enters Case 2 -> struct (b)=>(a).

(a) CLAW
 a1. K_{1,4}, centre c, leaves l1..l4. No C4 or C5, so C4, closure, T1, T2 are vacuous and (c) holds. S={l1,..,l4}.
     FIRST FAILURE: classes(a), Step 1, second sentence ("If |tr(v)|>=3, then ... induced claw"): tr(c)={l1,l2,l3,l4}, claw(c; l1,l2,l3) exists.
     X: c_(2,2,1)=-3, c_(3,2)=-5. Conclusion FAILS.
 a2. Claw with each leaf extended by one vertex: centre 0, middles 1,2,3, ends 4,5,6 (7 vertices, alpha 4, a tree so net-free). S={0,4,5,6} is the only maximum stable set. classes and linking 1-5 hold.
     FIRST FAILURE: linking 6, bullet "None": s=0 is linked to 4,5,6, with p=(1,2,3), q=(4,5,6); claw(0;1,2,3) exists, degree 3 in L. c_(3,3,1)=-2, c_(4,3)=-7. Conclusion FAILS.
 a3. C4 c1..c4 with a pendant p_i at every c_i (8 vertices, alpha 4, triangle-free, C4 dominating).
     FIRST FAILURE: T1 -> C4 Step 1: N_C(p1)={c1}, claw(c1; p1,c4,c2), so p1 is in none of C,D_*,E_*,Z. c_(4,3,1)=-4, c_(5,3)=-24. Conclusion FAILS.

(b) NET
 b1. net+ : p,q,r,x,y,z,x' (7 vertices, claw-free, alpha 4). S={p,x',y,z} is the only maximum stable set. No C4 or C5. Traces: x:{p,x'}, q:{p,y}, r:{p,z}.
     FIRST FAILURE: linking 6, bullet "One": s=p is linked to x',y,z with p_j=(x,q,r), q_j=(x',y,z); the only adjacent pair is q~r; net(p,q,r; x,y,z) exists, so deg_L(p)=3.
     c_(4,3)=-2. Conclusion FAILS.
 b2. 8 vertices 0..7, edges 01,15,24,26,34,37,47,56,57,67 (claw-free, connected, alpha 4). C=(2,4,7,6) is a non-dominating C4; no crossing homogeneous pair.
     FIRST FAILURE: closure 1 -> C4 Step 7a: z=1, x=5 (nbrs 7,6), y=3 (nbrs 4,7), z~x, z not~ y, x not~ y; net(5,6,7; 1,2,3) exists.
     X is e-positive here: the conclusion happens to hold.

(c) ALPHA = 3
 c1. H = 5-wheel (rim w0..w4, hub h) + x ~ w0,w1. Confirmed: connected, claw-free, net-free, alpha 3, no C4, not PCA, no crossing pair. S={x,w2,w4} is the only maximum stable set.
     C4, closure, T1 are vacuous; T2 holds; classes(a)-(c) hold; L is a triangle, so linking's "path or cycle" holds although its literal "on m>=4 vertices" is false (m=3).
     Pairs {i,i+1} and residues -2..2 mod 6 are still distinct. Classes, in cyclic order from w2: {w2}, {w3,h}, {w4}, {w0}, {x}, {w1}.
     FIRST FAILURE: compare Step 1, sentence "2<=d+d'<=4<=2m-4, so d+d'=2": K_c={w3,h}, v=h, u=w3, w+=w0 (d=2), w-=w1 (d'=2), w0~w1, and d+d'=4=-2 mod 6.
     So w3 and h are incomparable, and the total preorder and the cyclic order do not exist. X is e-positive.
 c2. 7 vertices, edges 02,03,14,15,24,26,35,36,46,56 (alpha 3, C4=(0,2,6,3) not dominating, no crossing pair, not PCA).
     FIRST FAILURE: closure 1 -> C4 Step 7e, first sentence ("Let P be a stable set with |P|>=4; it exists"): E_2={4}, E_3={5}, Z={1}. Neither (I) nor (II) holds. X is e-positive.

(d) DISCONNECTED
 d1. 2H (14 vertices, alpha 6). No C4, so T1 is vacuous.
     FIRST FAILURE: T2, Step 2, sentence "As G is connected, a shortest path from such a vertex to H has length at least 2": the rim C5 of copy 1 and any vertex of copy 2, no path.
     The next failure would be linking 1 (L disconnected). X = X_H^2 is e-positive.
 d2. K1 + 6 vertices (edges 14,15,24,26,35,36,46,56, isolated 0; alpha 4). FIRST FAILURE: closure 1 -> C4 Step 7c, "Since G is connected, some z' in Z_0 is adjacent to some z in Z_1", Z_0={0}. e-positive.
 d3. C6 + K1 (alpha 4, no C4, no C5). FIRST FAILURE: linking 1, "As G is connected, there are v',v''". e-positive.
 (C5 + 2K1 and H + K1 fail at T2 exactly like d1.)

Exhaustive sweeps (sweep.py). For each hypothesis I took all graphs violating exactly that one that are non-PCA with no crossing pair, up to isomorphism, and recorded the first failing step:
 * claw, n<=8: 4558 graphs, all fail somewhere. First failures: C4 1,2,3,4,6,7a,7c,7d; closure 4b; T2; classes a,c; linking 2,6; compare 1. Of these, 4017 are not e-positive.
 * net, n<=9: 293 graphs. First failures: C4 7a,7c; T2; linking 2, 6 (One), 6 (Three). (15 of those with n<=8 are not e-positive.)
   The net in compare 1 is first to fail in a hand-built 9-vertex example (more.py).
 * alpha<=3, n<=10: 7517 graphs. First failures: C4 5, 7e, 8; compare 1 (d+d'=2); and, for alpha=2 (m=2), the arrangement itself. None with n<=8 fails e-positivity.
 * disconnected, n<=10: 1823 graphs. First failures: C4 5, 7c, 8; T2; linking 1. None with n<=8 fails e-positivity.
 So every [CONN] tag in struct's proof, and every genuine use of alpha>=4 except compare 2 (w~w'), has a graph on which it is the first thing to break.
 * Inside the hypotheses (1789 graphs, n<=10): every claim checked held. That is C4 lemma for 592 C4's, closure for 542, arc model for all 5115 maximum stable sets, equivalence (a)<=>(b)<=>(c)
   against the independent PCA test, and reduction (a)-(d) for 2064 crossings. Reduction (e) with its weights w_k was checked exactly on 111 blow-ups of 31 base graphs.

## Task 4: how connectivity and alpha>=4 are maintained

* H=G' or G'' is claw-free and net-free by red (b), alpha(H)=alpha(G) exactly by red (c), connected by red (d) (the map theta), smaller by red (a). All four are proved, and all are needed as written:
  the induction hypothesis P(|V(H)|) is only about the class, and struct is applied to H again. red (c) and (d) need no other hypothesis.
* They could be avoided, but by a different proof: if H had alpha<=3 or were disconnected, Theorem A or multiplicativity would apply to its blow-ups.
* Only the base graph has to be in the class. The blow-up may be disconnected or have small alpha (mu may be 0). ThmB Case 1 needs PCA only, and V is applied to possibly disconnected or empty PCA graphs,
  which Definition F:def:pca covers.
* Assembly: the split is by component. A disconnected graph with alpha>=4 whose components all have alpha<=3 (e.g. 2H) uses Theorem A only, and never V. Theorem B is used only for components with alpha>=4.
  Theorem A needs no connectedness. The dichotomy is complete.

## (v) Implicit assumptions (all true; none is a gap)

* pca-blow 2,3: finiteness gives positive minima; L=l(v)+2delta is in (0,1).
* avg: p=0 allowed (one empty injection, w_0=1); for A empty every u is both complete and anticomplete to A. G_k depends on the enumeration of A only up to isomorphism.
* C4 6: "Every member of P\C is in D_* u E_*" uses Step 1 without citing it. 7b, 7c, 7d use non-emptiness of E_i, which holds in Step 7. 7c needs V\Z_0 non-empty (contains C).
* closure 1: x,z,j are choices. closure 3: C'=a a' b' b is labelled so that {a,a'} is the side carrying x. closure 4a: connectedness of the incomparability graph gives an edge between the
  non-empty parts B n N(u) and B\N(u). C' may contain vertices added later; J1 covers that. A_0 c A and B_0 c B are kept, which Step 5 needs for the crossing.
* T1: if any C4 exists then m=4 exactly; for m>=5 T1 is vacuous. S is an arbitrary fixed maximum stable set.
* arrangement: the numbering is not unique (path or cycle; rotation, reflection); any admissible one works. K_c may be empty; V_i is never empty. If L is a path, W_{m,1} is empty.
* compare: the relation is a preorder, not an order (twins are tied). The base graph need not be twin-free, and prop 4 handles N[v]=N[w] through strictly increasing g.
* prop: gamma is non-decreasing on Z since gamma(i+n)=gamma(i)+2m. R(i) is a maximum over a finite set by j<i+n.
* red: G' depends on the chosen crossing. mu may vanish on A or B, so p=0 or q=0 is allowed. The vertex b_2 (resp. a_2) is deleted.
* ThmB: strong induction with no base case, justified in the text.
* Main 1: r>=1 for a non-empty graph.

## (vi) Steps that do not follow / ambiguities

None that does not follow. Shortcuts, all checked to be legitimate:
* classes 4: "The hypothesis of (c) is symmetric in v and w, so exchanging the names v and w gives ..." - expanded enough.
* compare 3: "This is Step 2 for the reflected numbering" - the one mirror-image argument. I checked K_c -> K_{-2-c}, the exchange of N+ and N-, and that Step 2 is proved for any admissible numbering.
* compare 2: relabelling (u,v,w,w')->(v,u,w',w) - checked. red 1: exchange of A and B - checked, including p>q.
* prop 5: "exchanging the names of i and j in the previous sentence" - fine.
* linking lemma: "path or cycle on m>=4 vertices" is proved with "at least three vertices"; the sentence should quote m>=4.
* Notation: S is a colour set in the averaging section and the stable set later. In interval 3, t is an integer and also a vertex (announced).
* The manuscript's examples (K_{1,4}, net+, H, 2H) and its numbers -3 and -2 were recomputed and are correct.

## (vii) Not checked

* Theorem A / Part A; the truth, wording or citation of V; the formal-statement bridge lemma beyond a reading.
* The sweeps and exact checks are finite evidence (n<=10); the verdict "follows" rests on my line-by-line reading.
* When a hypothesis is dropped, the sweeps used only the first maximum stable set and first non-dominating C4. The named examples used all maximum stable sets.
* The PCA test relies on the known local-tournament characterisation, used only as an independent check of the examples.
* The PDF was not compared with the TeX.

Reproduce: g++ -O2 -o gen gen.cpp; ./gen 8 0 > all8.txt; ./gen 10 2 > cn10.txt; ./gen 9 1 > cf9.txt; python3 named.py; python3 more.py; python3 nec.py; python3 sweep.py {in,claw,net,alpha,conn}
