# Structure of connected CN-free graphs with alpha >= 4 (structural memo, 2026-12-22)

CN-free = no induced claw, no induced net. PCA = proper circular arc graph. "Claw (c; x,y,z)" has centre c.
"Net (p,q,r; x,y,z)" is a triangle p,q,r with leaves x~p, y~q, z~r. A ~ B adjacency, "anti" = no edges.
Status labels: PROVED (full proof below), CHECKED (exhaustive), OPEN/CONJECTURED. No proof here has had an
independent review yet: all are author-proved plus machine-checked.

## 0. Results

**Definitions.** (A,B) disjoint cliques is a *homogeneous pair* if every outside vertex is complete or anti to A and
complete or anti to B. It is *crossing* if there are a1,a2 in A, b1,b2 in B with a1b1,a2b2 edges, a1b2,a2b1 nonedges.
A crossing gives the induced 4-cycle a1 a2 b2 b1.

**Theorem 1 (PROVED; CHECKED for all n<=13).** Let G be connected, CN-free, alpha(G)>=4. Equivalent:
 (a) G is PCA; (b) G has no crossing homogeneous pair of cliques; (c) every induced C4 of G is dominating (no induced C4+K1).
 
**Theorem 2 (PROVED; structure up to an explicit local operation).** Every connected CN-free G with alpha(G)=m>=4 arises from
a connected PCA graph H with alpha(H)=m by finitely many operations of the form: take vertices a1,a2,b of the current graph with
N[a1] = N[a2] u {b}, b not in N[a2]; replace {a1,a2} by a clique A and b by a clique B, |A|,|B|>=2, same outside neighbours,
and put an arbitrary crossing-containing bipartite graph between A and B. In reverse: G' = G-(A u B)+{a1,a2,b1} is an *induced subgraph* of G.

**Theorem 3 (PROVED; explicit clique arrangement).** Let G be connected CN-free, alpha=m>=4, with no crossing homogeneous pair, and
S={s_1..s_m} any maximum stable set. After relabelling S cyclically, V(G) is the disjoint union of cliques in the cyclic order
   V_1, W_12, V_2, W_23, ..., V_m, W_m1    (V_i = {v: N[v]nS={s_i}} contains s_i;  W_i,i+1 = {v: N[v]nS={s_i,s_i+1}}, possibly empty)
with edges only between classes at cyclic distance <=2 (for a linear arrangement nothing crosses from the end to the start). Within each class
vertices are linearly ordered by (N_out up, N_in down), and the resulting cyclic order is a proper circular arc order of G.

**Theorem 4 (PROVED, homogeneous pairs: answer to Q3).** In a connected CN-free G with alpha>=4 let C be an induced C4.
Either (type I) C is non-dominating, and exactly one of its two splittings into opposite edges extends to a homogeneous pair of cliques
(the minimal one is found by forced closure); or (type II) C is dominating, alpha(G)=4, and neither splitting extends to a homogeneous pair of cliques.
So for a crossing between cliques A,B the literal answer is NO in general (type II, witness sec. 5.2), but YES whenever A,B are consecutive
blocks of a decomposition into >=4 cyclically (or linearly) arranged cliques with K_{i-1} anti to K_{i+1} (sec. 3.4).

**Theorem 5 (PROVED, rook averaging; consequence for the target).** If (A,B) is a homogeneous pair of cliques of any graph G, |A|=p<=|B|, then
  X_G = sum_k Pr(h=k) X_{G_k},  h = #{a in A : a phi(a) is a non-edge}, phi a uniformly random injection A->B,
G_k = G with exactly k vertices of A anti to B and the other p-k complete to B.

**Corollary 6 (CONDITIONAL only on Vailaya, arXiv:2609.33124v3, Theorem 21 "PCA => e-positive").**
Every connected CN-free graph with alpha>=4, and every blow-up (vertices replaced by cliques, multiplicity 0 allowed) of one, is e-positive.
With the known alpha<=2 case, the Foley-Hoang-Merkel conjecture reduces to alpha=3, and there further to blow-ups of connected
twin-free CN-free non-PCA graphs with alpha=3 having NO crossing homogeneous pair (sec. 5.4 lists the first ones).

## 1. The C4 lemma

**Lemma 1.** G connected CN-free, alpha>=4, C=c1c2c3c4 an induced C4. For u not in C let N_C(u) be its neighbours on C. Let
E_i={u: N_C(u)={c_i,c_i+1}} (sides), D={u: |N_C(u)|>=3}, Z={u: N_C(u)=empty}. Then V=C u D u E u Z (E = union of E_i) and either
 (I) exactly one opposite pair of sides is nonempty (E1 u E3 != 0 = E2 u E4 or vice versa), and some z in Z is adjacent to some x in E; or
 (II) all four E_i are nonempty, Z is empty, alpha(G)=4, and every stable 4-set is {e1,e2,e3,e4} with e_i in E_i.

Proof.
1. |N_C(u)|=1 or N_C(u)={c1,c3}: claw (c1;u,c2,c4). So the listed sets cover V.
2. E_i is a clique: nonadjacent e,e' in E1 give claw (c1;e,e',c4).
3. No Z-D edges: u in D has two opposite neighbours c,c' on C; z~u gives claw (u;z,c,c').
4. A stable P inside C u D has |P|<=2. If P contains c1,c3, no u in D misses both, so |P|=2. If PnC={c1} and u,u' in PnD, both miss c1 only,
   so both ~c2 and (c2;c1,u,u') is a claw. If PnC=empty and |P|>=3, three members give >=9 incidences on 4 vertices, so some c_i has 3 stable neighbours: claw.
5. E is nonempty: otherwise by 3 and connectivity Z=empty, so V=C u D and alpha<=2.
6. If P is stable, PnZ=empty and |P|>=4 then P consists of exactly one vertex of each E_i.
   (i) PnC=empty: each c_i has <=2 neighbours in P (claw), so total incidence <=8; each member has >=2; so |P|=4, all incidences are 2, all of P is in E, one per side by 2.
   (ii) c1 in P, c3 not: the others miss c1 and have >=2 neighbours in {c2,c3,c4}, whose remaining capacities are 1,2,1; so <=2 others, |P|<=3.
   (iii) c1,c3 in P: every vertex outside Z u C is adjacent to one of them, so |P|=2.
7. Suppose two consecutive sides are nonempty, say E1, E2. Let z in Z, z~x in E1, y in E2, and suppose z not~ y.
   If x~y: claw (x;z,y,c1). If x not~ y: net (x,c1,c2; z,c4,y). Both impossible, so z~y. By symmetry (either order of a consecutive pair), and because the nonempty sides are
   then connected in the cyclic order of sides, any z in Z with a neighbour in E is complete to E.
   If z' in Z has no neighbour in E but z'~z with z complete to E: take x in E1,y in E2; x not~ y gives claw (z;z',x,y); x~y gives net (z,x,y; z',c1,c3).
   So by 3 and connectivity Z is complete to E, and Z is a clique (claw (x;z,z',c1)).
   Let P be a stable set, |P|>=4. If PnZ!=empty then PnE=empty, |PnZ|=1, |P|<=1+2=3 by 4, contradiction. So by 6 P is a transversal; all sides nonempty, |P|=4.
   If z in Z, claw (z;e1,e2,e3). So Z=empty. This is (II).
8. Otherwise only one opposite pair is nonempty, say E1 u E3. If Z=empty, 6 contradicts E2=empty for a stable 4-set. So Z!=empty and by 3 and connectivity some z in Z has a neighbour x in E. This is (I). QED

Remark: (I) contains C4+K1 (C and z), (II) does not. In a PCA model, the arcs of an induced C4 cover the circle, so C4+K1 is not PCA:
an arc disjoint from C would have to lie in a gap. So a type I C4 forces "not PCA".

## 2. The closure lemma

**Lemma 2.** G as in Lemma 1, C an induced C4 of type I with E1 u E3 nonempty. Then there is a homogeneous pair of cliques (A,B) with c1,c2 in A, c3,c4 in B.

Proof. By symmetry (exchange {c1,c2} with {c4,c3}) take x in E1, z in Z, z~x. Start with A={c1,c2}, B={c3,c4}. Call a,a' in A incomparable if N_B(a), N_B(a') are
incomparable sets; similarly for B. Maintain:
 (inv1) A,B disjoint cliques, x,z outside; x complete to A, anti to B; z anti to A u B;
 (inv2) the incomparability graphs on A and on B are connected (each on >=2 vertices).
True at the start. Suppose (A,B) is not homogeneous: some u outside A u B is mixed on A or on B (so u != x,z).
 1. *Key fact.* Let a,a' in A be incomparable, b in N(a)-N(a'), b' in N(a')-N(a) (b,b' in B). C'=a a' b' b is an induced C4, x is in its side {a,a'}, z misses C'. So C' is not of type II,
    hence type I with only the sides {a,a'} and {b,b'} possibly nonempty. So any u outside C' that is mixed on {a,a'} or on {b,b'} has |N_C'(u)|>=3, i.e. exactly 3 when mixed; and then u not~ z by Lemma 1 step 3.
 2. *u mixed on A.* By inv2 there are incomparable a,a' in A, u~a, u not~ a'; choose b,b' as above; by 1 u~b,b' and u not~z. If u~x: claw (x;z,u,a'). So u not~x.
    If u were also mixed on B: by inv2 there are incomparable b1,b2 in B, u~b1, u not~b2, and a1,a2 in A with a1b1,a2b2 edges, a1b2,a2b1 non-edges; by 1 u~a1,a2, and (a2;x,u,b2) is a claw. So u is complete to B.
    Replace B by B u {u}. inv1 clear. inv2: rows only grow, old incomparable pairs stay incomparable; u and b' are incomparable columns (a versus a').
 3. *u mixed on B, not on A.* Take b1,b2,a1,a2 as in 2. Then u~a1,a2, so u is complete to A; u not~z by 1; and u~x, else claw (a2;x,u,b2). Replace A by A u {u}. inv1 clear; inv2: u and a2 are incomparable rows (b1 versus b2).
The process is forced and stops, giving the pair (A,B), which is minimal. QED

**Type II C4s never lie across a homogeneous pair of cliques**: a vertex of E2 is mixed on both parts of the splitting {c1,c2}|{c3,c4} and nonadjacent to a vertex in each part, so it can be in neither clique and violates homogeneity if outside;
E1 does the same for the other splitting. For type I the splitting not covered by Lemma 2 is excluded in the same way by x. This proves Theorem 4 up to the decomposition statement (3.4).

## 3. No type I C4 => PCA

Assume G connected CN-free, alpha=m>=4 and **no type I C4**. Fix a maximum stable set S={s_1..s_m}. tr(v)=N[v]nS.

3.0 *Two tools.*
 (T1) An induced C4 must have every member of every stable 4-set on one of its sides: in particular disjoint from S, and each vertex in any 4 members of S has exactly two neighbours on it. (Type II.)
 (T2) If H=h1..h5 is an induced C5 in a connected CN-free graph (any alpha) then every vertex is in or adjacent to H. Proof: let y be adjacent to H with a neighbour z' not adjacent to H and not in H. N_H(y) has no isolated vertex in H (claw (h1;y,h2,h5)).
   If N_H(y) contains two nonadjacent vertices: claw at y with z'. Else N_H(y)={h1,h2} say: net (y,h1,h2; z',h5,h3). 
 
3.1 *Classes.* 1<=|tr(v)|<=2 (maximality; claw). V_i={v: tr(v)={s_i}}, W_ij={v: tr(v)={s_i,s_j}}.
 V_i is a clique (nonadjacent v,v' in V_i: S-s_i+v+v' is a larger stable set). W_ij is a clique (nonadjacent w,w': induced C4 s_i w s_j w' meets S, against T1).
 Adjacent vertices with disjoint traces are both in V's (if tr(w)={s_i,s_j}, w~v, v misses both: claw (w;s_i,s_j,v)).

3.2 *Linking graph L on S.* i linked to j if W_ij!=empty or there is a V_i-V_j edge. L is connected since G is (3.1). **L has maximum degree 2.** Suppose 0 is linked to 1,2,3. For j=1,2,3 pick p_j~s_0 and q_j:
 either p_j in W_0j, q_j=s_j, or p_j in V_0, q_j in V_j, p_j~q_j. 
 (a) v in V_0 has no neighbours q in V_j and q' in V_k, j!=k: q not~q' gives claw (v;s_0,q,q'), q~q' gives net (v,q,q'; s_0,s_j,s_k). (Uses neither alpha nor type I.)
 (b) So the p_j are distinct and p_k is not~ q_j for k!=j (by (a), or by 3.1).
 (c) If p1,p2,p3 are pairwise adjacent: net (p1,p2,p3; q1,q2,q3) unless some q_j~q_k; then q_j in V_j, q_k in V_k and claw (q_j; s_j, p_j, q_k).
 (d) If p1~p2 and p3 is adjacent to neither: net (s_0,p1,p2; p3,q1,q2), unless q1~q2, which is excluded as in (c) (q1 in V_1,q2 in V_2: claw (q1;s_1,p1,q2)). If p3~p2, p3 not~p1: claw (p2;p1,p3,q2). If no two are adjacent: claw at s_0.
 So L is a path or a cycle on m>=4 vertices; number S along it. The classes in cyclic order V_1,W_12,V_2,W_23,...,V_m,W_m1 have edges only at cyclic distance <=2; orient cross edges clockwise (unambiguous since there are 2m>=8 positions).
 For v let N_out(v), N_in(v) be its cross out-/in-neighbours.

3.3 *Comparability inside a class.* Claim: for u,v in the same class K, u<=v or v<=u where u<=v means N_out(u) c N_out(v) and N_in(v) c N_in(u). A failure gives one of (up to exchanging u,v):
 (i) w+ in N_out(v), w- in N_in(v), both not~u. If w+ not~ w-: claw (v;u,w+,w-). If w+~w-:
   K=V_1: the only adjacent out/in class pair is W_12,W_m1 (V_2-V_m not linked as m>=4; the others by 3.1). Net (v,w+,w-; u,s_2,s_m).
   K=W_12: the only one is w+ in V_2, w- in V_1. Then s_1 w- w+ s_2 u is an induced C5 whose vertices have traces in {s_1,s_2}; s_3 is not adjacent to it: against T2.
 (ii) w in N_out(v)-N(u), w' in N_out(u)-N(v). 
   If w~w': induced C4 u v w w'. K=V_1: all traces inside {s_1,s_2}, s_3 has no neighbour on it, against T1. K=W_12: all traces inside {s_1,s_2,s_3}, s_4 has none, against T1.
   If w not~w': they are in different classes. K=V_1: one in W_12, one in V_2 and, with w the one in W_12 (rename u,v if needed), u v w s_2 w' is an induced C5 with s_3 not adjacent to it: against T2.
   K=W_12: say w in V_2, w' in W_23 (rename u,v if needed): net (s_2,u,w'; w,s_1,s_3).
 (iii) the mirror image for N_in: same proof reflected.
 "<=" is transitive, so each class is linearly (pre)ordered. Order the classes cyclically and each class by <=, ties arbitrary: v_1,...,v_n.

3.4' *Out-neighbourhoods are intervals.* Let v~y be a cross edge v->y. Every vertex t between v and y (clockwise) is adjacent to both:
   t in the class of v, t>=v: y in N_out(v) c N_out(t). t in the class of y, t<=y: N_in(y) c N_in(t).
   t in an intermediate class. Case v in V_1,y in V_2,t in W_12: if t is not~v and t~y, s_1 v y t is an induced C4 meeting S, against T1; if t is not~v and t not~y, s_1 v y s_2 t is an induced C5 missed by s_3, against T2. So t~v, and by reflection t~y.
   Case v in W_12, y in W_23, t in V_2: if t not~v and t~y, claw (y;t,v,s_3); if t is not~v, not~y, net (s_2,v,y; t,s_1,s_3). So t~v, and by reflection t~y.
 Let R(i)>=i be the last position (in the cyclically repeated numbering) reached from v_i by an in-class later vertex or an out-neighbour. Then v_i is adjacent to v_i+1..v_R(i), all edges arise this way, R(i)<i+n, and R(i)<=R(i+1) (as v_i+1 is adjacent to v_R(i) when R(i)>i+1).
 The arcs [i, R(i)+eps_i] on a circle with n marked points, with small eps_i>0 chosen increasing along each maximal cyclic run of equal R(i) (runs are proper since R(i+n)=R(i)+n), have starts and ends in the same strict cyclic order; none contains another and have intersection graph G. So **G is PCA** and Theorem 3 holds. QED

*Proof of Theorem 1.* (c)=>(a): sec. 3 ("no type I C4" is "every C4 dominating", Lemma 1). (a)=>(c): Remark after Lemma 1. (c)=>(b): a crossing in a homogeneous pair of cliques is a C4 that is type I by the end of sec. 2. (b)=>(c): Lemma 2. QED

*Proof of Theorem 2.* Induct on |V|. If G is not PCA, Theorem 1 gives a crossing homogeneous pair (A,B), with crossing a1b1,a2b2. G'=G[(V-A-B) u {a1,a2,b1}] is an induced subgraph, so CN-free; connected (homogeneity, a1~a2, a1~b1);
alpha(G')=alpha(G) (a stable set meets A u B in one vertex or a nonadjacent pair; replace a by a2 and b by b1, a2 not~b1); smaller, as |A|+|B|>=4. In G', N[a1]=N[a2]u{b1}. QED

3.4 *Consecutive-block crossings (Q3).* Suppose V is partitioned into cliques K_1..K_m, m>=4, cyclic or linear, edges only inside or between consecutive blocks. A crossing a1b1,a2b2 between K_i and K_i+1 is always contained in a homogeneous pair of cliques inside (K_i,K_i+1).
 Proof (no CN or alpha hypothesis beyond claw-free). Do forced closure inside K_i,K_i+1; every vertex of K_i is complete to A, every vertex of K_i+1 complete to B, so closure never fails there. Let z in K_i-1 (anti to K_i+1) be mixed on A at some stage. For a in A~z, a' in A not~z: N_B(a) c N_B(a') (else claw (a;z,a',b)).
 Put A1=AnN(z), B1=N_B(A1). Then A-A1 is complete to B1 and A1 is anti to B-B1, so any crossing lies inside (A1,B1) or (A-A1,B-B1), and closure started there never leaves that part. So the minimal pair is not split by z. Symmetrically for K_i+2. All other blocks are anti to both. QED

## 4. Averaging and the e-positivity corollary

*Theorem 5.* Let Omega be the colourings proper on all edges of G except possibly those between A and B. For kappa in Omega, M(kappa)={(a,b): kappa(a)=kappa(b)} is a partial matching. Sym(A)xSym(B) acts on Omega preserving monomials (homogeneity), so conditional on |M|=j, M is uniform among
j-matchings of K_{A,B}. kappa is proper for G iff M(kappa) c N, the non-edge board. With omega_j the weight sum over |M|=j, X_G=sum_j omega_j Pr(M_j c N), and M_j can be sampled as a random injection phi:A->B restricted to a random j-subset of A, so Pr(M_j c N)=E[C(h,j)/C(p,j)].
omega_j does not depend on the A-B edges, and for G_k h=k always. So X_G=E_h[X_{G_h}]. QED

*Corollary 6.* Claim by induction on |V(G)|: for G connected CN-free alpha>=4 and any multiplicities m:V->Z>=0, the blow-up G[m] is e-positive.
 G PCA: G[m] is PCA (copy/delete arcs, shifting by eps), apply Vailaya. Otherwise take (A,B),G' as in Theorem 2. The blown-up A~,B~ is a homogeneous pair in J=G[m]; if |A~|>|B~| exchange the roles of A and B throughout (then G' keeps b1,b2,a1 instead; crossings are symmetric). By Theorem 5 J is a convex combination of the J_k, and
 J_k = G'[m_k]: multiplicity k on a2, |A~|-k on a1, |B~| on b1, unchanged elsewhere. G' is smaller and in the class. QED (m=1 gives G.)
 The induction step does not use alpha>=4 except to stay in the class: for any connected CN-free G with a crossing homogeneous pair, G' is connected CN-free with the same alpha. So for alpha=3 only blow-ups of graphs without crossing homogeneous pairs remain, and twins are absorbed in m.
 Dependency: Vailaya v3 (26 Oct 2026) Theorem 21: "Let Gamma=tr G be a PCA graph on n vertices ... X_Gamma = tr M_G^(N), which is e-positive. In particular Gamma is e-positive." Lemma 6 there: every PCA graph is such a trace. Read from the TeX source: PCA is defined as intersection graph of arcs none containing another; no connectivity,
 Helly or covering hypothesis. **I checked the hypotheses, not the proof.** It is a recent preprint.

## 5. Witnesses and false statements

5.1 *"Connected CN-free, alpha>=4 => PCA" is FALSE.* None on n<=7; exactly three on n=8 (all alpha=4), edges:
 - G?qadO: 04 14 05 25 16 36 07 27 47   (C4 0-4-7... = 0,5,2,7 with tail 4 on side {0,7}, path 4-1-6-3)
 - G?otTG: 04 14 25 35 06 26 46 07 27 57 (C4 0,6,2,7; triangles 4-0-6 and 5-2-7; pendants 1 at 4, 3 at 5)
 - G?r@dS: 04 14 05 15 26 36 07 27 47 67 (C4 0,4,1,5; 7 on side {0,4}; triangle 7-2-6; pendant 3 at 6)
5.2 *"Every crossing between adjacent cliques lies in a homogeneous pair" is FALSE*: 8-vertex PCA graph s1..s4,x1..x4 with s_i~x_i,x_i-1 and x_i~x_i+1 (mod 4), alpha=4: the C4 x1x2x3x4 is type II.
5.3 *"alpha>=4 => V partitions into >=4 cliques in cyclic/linear order with edges only between consecutive cliques" is FALSE in general*, though CHECKED true for all n<=12. Counterexample: C_29^6 (i~i+-1..+-6 mod 29), a PCA graph with alpha=4.
 Proof: cliques have <=7 vertices, so m>=5 blocks. Let w be the winding number of block index along 0,1,...,28,0 (well defined: each 7 consecutive vertices form a clique, so lie in <=2 consecutive blocks). The closed walk of 29 steps +6 has winding 6w, and each step moves <=1 block, so 6|w|m<=29, forcing w=0.
 Then the block index lifts to Z, giving a linear arrangement; but a linearly clique-layered graph has no induced cycle of length >=5 (each interior level used twice gives a chord) while C_29^6 has the induced cycle 0,6,12,18,24. Confirmed by exhaustive search (part.cpp). I do not know whether 29 is minimal (>12).
 This is why Theorem 3 uses 2m classes with adjacency up to distance 2.
5.4 *alpha=3 without crossing homogeneous pair and not PCA ("prime")*, twin-free. Smallest: three on n=7:
 - FEhbo: 03 13 04 24 15 25 16 26 36 46
 - FEhtg: 03 13 04 24 15 25 35 06 26 36 56
 - FEhtw: 03 13 04 24 15 25 35 06 26 36 46 56  = the suggested graph (C5 01234, hub 5, vertex 6~0,1); isomorphism checked.
 So that graph is not PCA and not obtainable by the operation of Theorem 2.
 Smallest non-PCA at alpha=3 is n=6, EEio: 03 13 04 24 05 25 35 (C4 0,4,2,5, triangle 0-3-5, pendant 1 at 3), which does have a crossing homogeneous pair. (The prism, co-C6, is non-PCA with alpha=2.)

## 6. alpha = 3: what is proved
Let {s1,s2,s3} be a stable set in connected CN-free G with alpha=3. Six types V_i, W_ij as in 3.1. PROVED: every other vertex has exactly 1 or 2 neighbours in S; V_i is a clique; V_i is anti to W_jk ({i,j,k}={1,2,3}); no vertex of V_i has neighbours in both V_j and V_k (3.2(a));
an induced C5 dominates G (T2). NOT forced (both edges and non-edges occur already at n<=7): V_i-V_j, V_i-W_ij, W_ij-W_ik, and W_ij need not be a clique.
Where sec. 1-3 break: Lemma 1 step 6-8 (needs a stable 4-set), L may be a triangle, and T1/T2 contradictions use s_3,s_4 far from a local configuration.
Sec. 3.2(b)-(d) and Theorem 5 and the reduction step still hold.
Census of connected CN-free alpha=3 graphs (a3.cpp), "irregular" = some N(v) not covered by two cliques:
 n:                                   6   7   8    9     10    11     12
 connected CN-free, alpha=3:          14  77  371  1797  8709  45288  263394
 not PCA:                             1   15  110  738   4573  29233  201394
 not PCA, no crossing hom. pair:      0   3   28   233   1739  13377  111028
   of these twin-free:                0   3   15   93    528   3666   30760
   twin-free with no irregular vertex: 0  2   5    15    15    17     11
OPEN: (1) e-positivity for blow-ups of the prime alpha=3 graphs. This is the whole remaining gap to the conjecture given Vailaya's theorem and alpha<=2. (2) a structure theorem for them; nearly all large ones contain a vertex with non-cobipartite neighbourhood,
the quasi-line ones are rare (numbers above), which suggests (CONJECTURED only) a few explicit families.

## 7. Computation
geng (nauty 2.8.8, from the pynauty sdist) with PRUNE hook prune_cn.c rejecting induced claws/nets: `./gengcn -c -q n | ./verify`. One core, <1 min each up to n=12.
Connected CN-free counts n=4..12: 5,14,49,184,811,3932,22386,158791,1570272.
verify.cpp tests on every such graph with alpha>=4: neighbour types, Lemma 1 dichotomy on every labelled C4, closure (Lemma 2) for every type I C4, equivalence (a)<=>(b)<=>(c), and for graphs without type I C4 builds the explicit order of sec. 3 and re-derives G from the arcs (every edge compared).
 n:            7   8    9    10    11    12
 alpha>=4:     3   34   242  1510  8437  44704
 not PCA:      0   3    39   352   2555  16584
 arc models:   3   31   203  1158  5882  28120
 failures:     0   0    0    0     0     0
 n=13 (22882200 connected CN-free graphs, 4m21s): alpha>=4 227839, not PCA 99681, arc models 128158, failures 0.
PCA tester (common.h pca): orientability as a local tournament (Skrien 1982; Hell, Bang-Jensen, Huang 1990; connected graphs), by parity union-find. Used only in checks, not in proofs. Validated against definitional generation of all arc models (genpca.cpp): identical sets of connected graphs for all graphs n=5,6,7 and among CN-free n=8,9; counts 5,14,46,155,574,2166 for n=4..9.
avg.py: Theorem 5 verified exactly (counts of stable partitions by type, rational arithmetic) for 1230 pairs on all 406 connected CN-free graphs n<=8 with a crossing homogeneous pair.
part.cpp: cyclic consecutive partition exists for all alpha>=4 graphs n<=12; none for C_29^6.

## 8. Literature used
- Vailaya, arXiv:2609.33124v3, Thm 21 (only for Corollary 6; not re-derived).
- Nobili-Sassano, arXiv:1501.05851v2, read for guidance: Prop. "PropertiesWings" (a node lies in a single wing; my 3.2(a)), Thm "3WingedNormal" (at most two wings; my 3.2(b)-(d)), Thm "CliqueStripTheorem" (for alpha>=4 there is a clique X with G-X a union of at most two clique-strips, consecutive cliques square-semi-homogeneous).
  Nothing from it is used as a hypothesis; the results above are proved independently and are stated differently (labels are TeX labels, not printed numbers). Its Theorem allows an exceptional clique X, consistent with 5.3.
- Brandstadt-Dragan 2003, Chudnovsky-Seymour, Tucker: not consulted directly, not used. Theorem 2 is likely close to "CN-free alpha>=4 => fuzzy circular interval" in Chudnovsky-Seymour terms; I did not check that comparison or novelty.

## 9. First uncertain implication
None known in sec. 1-4 as mathematics; they need an independent reviewer. The single external dependency is Vailaya Thm 21. The conjecture itself is open here at alpha=3.
