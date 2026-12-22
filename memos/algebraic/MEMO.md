# Algebraic memo: length reduction, two-part coefficients, and a finite-base theorem

Labels: **[P]** proved here; **[C]** exact finite computer check; **[P+C]** proof whose finite base is an exact computer check; **[Conj]** conjecture supported by data only. Nothing here has been refereed. No literature search was done for novelty.

Conventions. e_0 = 1; c_mu = 0 if mu is not a partition of |V|; c_empty(empty graph) = 1. alpha = independence number.
T(H) = |[q] chi_H(q)| = number of acyclic orientations (AOs) of H whose unique sink is a prescribed vertex; T(H)=0 if H is disconnected or empty. u(H) = |H| T(H). Edges are written ij, e.g. "03" is {0,3}; graph names are graph6.

## 1. Length reduction

**Lemma 1 [P] (master identity).** For every graph G, j >= 0 and mu |- n-j,
  sum_{S stable, |S|=j} c_mu(G-S) = sum_{lambda |- n} N_j(lambda,mu) c_lambda(G),
where N_j(lambda,mu) = number of j-subsets I of the index set {1..l(lambda)} such that decreasing the parts lambda_i, i in I, by 1, deleting zeros and sorting gives mu.
*Proof.* Evaluate X_G in the variables x_0,x_1,x_2,... The colour class of 0 is a stable set, so X_G(x_0,x) = sum_S x_0^{|S|} X_{G-S}(x), S stable (S = empty and S = V allowed). Also e_k(x_0,x) = e_k(x)+x_0 e_{k-1}(x), k >= 1. So sum_lambda c_lambda prod_i (e_{lambda_i}+x_0 e_{lambda_i -1}) has x_0^j-coefficient sum_lambda c_lambda sum_{|I|=j} prod e_{lambda_i-[i in I]}. The e_mu(x) are linearly independent; compare coefficients. Parts equal to 1 become e_0=1 (deleted); repeated parts are handled because I ranges over indices, not values. QED

**Lemma 2 [P] (vanishing).** c_lambda(G)=0 if l(lambda) > alpha(G).
*Proof.* Let L be the maximal length with some c_lambda != 0, and suppose L > alpha. Put j=L in Lemma 1. The left side is 0 as there is no stable L-set. On the right only l(lambda)>=L, hence l(lambda)=L and I = everything, contributes: sum_{l(lambda)=L} c_lambda e_{lambda-1^L} = 0. The map lambda -> lambda-1^L (zeros deleted) is injective on partitions of length exactly L, so all these c_lambda vanish, a contradiction. QED

**Lemma 3 [P] (top length).** If l(lambda)=alpha(G)=:t then c_lambda(G) = sum_{S stable, |S|=t} c_{lambda-1^t}(G-S), zeros deleted, c_empty(empty)=1.
*Proof.* j=t in Lemma 1; by Lemma 2 only l(lambda)=t contributes, and with I = everything. QED

**Lemma 4 [P] (below the top).** For any lambda with l(lambda)=l <= alpha=t, and mu=lambda-1^l:
  c_lambda(G) = sum_{|S|=l} c_mu(G-S) - sum_{l < l(nu) <= t} N_l(nu,mu) c_nu(G).
*Proof.* Lemma 1 with j=l. Lengths < l admit no I; at length l only I = everything, giving nu=lambda. QED
Here N_l(nu,mu) != 0 with l(nu)=l+r forces l(mu) >= r, i.e. nu has at least l(nu)-l(mu) parts equal to 1.

**Lemma 5 [P] (two parts, alpha<=3).** Put F(p,q)=c_(p,q) for p != q, p,q>=1; F(p,p)=2c_(p,p); F(p,0)=F(0,p)=2c_(p), p >= 1. If alpha(G)<=3, a>=b>=2, a+b=n:
  F(a,b)(G) = sum_{xy non-edge} F(a-1,b-1)(G-x-y) - sum_{S stable triple} [F(a-2,b-1)+F(a-1,b-2)](G-S).
For b=1, a>=3: c_(a,1)(G) = sum_{non-edges} c_(a-1)(G-x-y) - sum_{triples} c_(a-2)(G-S).
*Proof.* Lemma 4 with mu=(a-1,b-1). A length-3 nu contributing must have a part 1, with one index left unreduced: nu=(a-1,b,1) or (a,b-1,1). N_2=1 except: a-1=b gives N_2(b,b,1)=2; b=2, a>=3 gives N_2(a,1,1)=2; a=b gives a single nu=(a,a-1,1) with N_2=1, or N_2=2 if a=b=2. Lemma 3 gives c_(p,q,1)(G)=sum_S c_(p-1,q-1)(G-S). The multiplicities are exactly those absorbed by F. For b=1, mu=(a-1) and nu=(a-1,1,1), N_2=1 since a-1>=2. QED

**Corollary 6 [P].** Let G be a vertex-minimal counterexample in the CN-free class with alpha(G)=3. Then G is connected, c_lambda(G)>=0 for l(lambda) != 2, and c_(a,b)(G)<0 for some a>=b.
*Proof.* Connectedness: X is multiplicative. Length >3: zero. Length 3: Lemma 3 and minimality. Length 1: c_(n)=nT(G)>=0 (Prop. 7). QED
(For alpha<=2 Lemmas 2,3 and induction give the known positivity at once.)

## 2. Two-part formula

**Proposition 7 [P].** For every graph G on n vertices, c_(n)(G)=nT(G), and for a>=b>=1, a+b=n, with
  F(a,b)(G) := ab * sum_{S subset V,|S|=a} T(G[S]) T(G[V-S]) - n T(G):
  **c_(a,b)=F(a,b) if a>b; c_(a,a)=F(a,a)/2.**
*Proof.* Group Stanley's X_G=sum_F (-1)^{|F|}p_{lambda(F)} by the connected components' vertex sets: X_G=sum_pi prod_{B in pi} m(B) p_{|B|}, pi over set partitions, m(B)=sum of (-1)^{|F|} over F spanning and connecting B = [q]chi_{G[B]} = (-1)^{|B|-1}T(B). From log(1+sum e_k t^k)=sum (-1)^{k-1}p_k t^k/k we get (-1)^{k-1}p_k = k[t^k] log E(t) = k(e_k - (1/2) sum_{i+j=k, i,j>=1} e_i e_j + (length >=3)). So X_G = sum_pi prod_B T(B)|B| [t^{|B|}]log E. Length-1 terms: only pi={V}: nT(G)e_n. Length 2 from pi={V}: -(n/2)T(G) * (ordered pairs (i,j)), i.e. -nT(G) if a>b, -(n/2)T(G) if a=b. From pi={A,B}: |A||B|T(A)T(B)e_|A|e_|B|, unordered {A,B}: ab*sum_{|S|=a} if a>b and half that if a=b. QED
Controls: claw c_(2,2)=(0-4)/2=-2; net c_(3,3)=(0-12)/2=-6.

**Verification log [C]** (`verify.py`, `brute.py`; log `verify7.log`). e-expansion by stable partitions -> monomials -> triangular elimination (no power sums); T by deletion-contraction. All 1252 graphs with n<=7 (208 with n<=6):
two-part formula 3696 coefficients (564 for n<=6); c_(n)=nT 1252; Lemma 1: 52476 (graph,j,mu); Lemma 2: 7316; Lemma 5: 2495. No mismatch.

## 3. Positivity

### 3.1 Rooted form and its linear recurrence
For a graph K and D subset V(K) let A(K,D) = number of AOs of K all of whose sinks lie in D; A(empty,empty)=1, and A(K,empty)=0 for K nonempty. Note A(K,{v})=T(K) for v in K. For b>=1, |K|>b, D nonempty put
  **I_b(K,D) := b * sum_{B subset V(K),|B|=b} T(B) A(K-B, D-B) - A(K,D).**
(Heap meaning: b*sum = number of (O,z), O an AO of K, z having exactly b elements in its up-set {x: x->...->z}, where either all sinks of O are in D, or z is the only sink outside D and K is not the up-set of z.)

**Lemma 8 [P].** For n=a+b, a>=b>=1: sum_{v in V} I_b(G,{v}) = F(a,b)(G).
*Proof.* For v not in B, A(G-B,{v})=T(G-B); for v in B it is A(G-B,empty)=0. So the sum is b*sum_B (n-b)T(B)T(G-B)-nT(G). QED
Thus I_b(G,{v})>=0 for all v implies c_(n-b,b)(G)>=0.

**Lemma 9 [P] (recurrence).** For x in D, D_x := (D-x) u N_K(x):
 (i) A(K,D)=A(K,D-x)+A(K-x,D_x).
 (ii) if |K|>=b+2 and |D|>=2: I_b(K,D)=I_b(K,D-x)+I_b(K-x,D_x);
 (iii) if |K|>=b+2 and D={x}: I_b(K,{x})=I_b(K-x,N_K(x)) if N_K(x) is nonempty, and I_b(K,{x})>=0 if x is isolated.
*Proof.* (i) AOs with sinks in D split by whether x is a sink. If it is not: sinks in D-x. If it is, all edges at x point to x, and O|(K-x) is an AO whose sinks are sinks of O or neighbours of x, i.e. lie in D_x; conversely every such AO extends uniquely. (Valid for K={x}: 1=0+1.) (ii),(iii) Apply (i) to A(K,D) and to every A(K-B,D-B) with x not in B; N_{K-B}(x)=N_K(x)-B, so the second term is A((K-x)-B, D_x-B). For x in B, A(K-B,D-B)=A(K-B,(D-x)-B). Summing with the common weights bT(B) gives (ii). For D={x}, all terms with D-x=empty are A(K-B,empty) with K-B nonempty, so 0; this gives (iii). If x is isolated and |K|>1 then A(K,{x})=0, so I_b>=0. QED

**Theorem 10 [P] (one-size base criterion).** Let C be a class of graphs closed under induced subgraphs, b>=1, M>=b+1. If I_b(K,D)>=0 for all K in C with |K|=M and all nonempty D, then I_b(K,D)>=0 for all K in C with |K|>=M and all nonempty D. In particular c_(n-b,b)(G)>=0 for all G in C with n>=max(M,2b).
*Proof.* Induct on (|K|,|D|) lexicographically. For |K|>M, |K|>=b+2, use Lemma 9: (ii) reduces to a smaller D and to K-x in C with |K-x|>=M; D_x empty happens in (ii) only if D={x}, excluded; (iii) likewise. Then Lemma 8. QED

**Lemma 11 [P] (disconnected K).** With rho_b(K,D)=1+I_b(K,D)/A(K,D): if K=K1 u K2 disjointly and D_i=D n K_i nonempty with both A>0, then rho_b(K,D)=rho_b(K1,D1)+rho_b(K2,D2) (defining rho_b by b*sum T(B)A(K_i-B,D_i-B)/A(K_i,D_i) also for |K_i|<=b). If some D_i is empty, I_b(K,D)>=0.
*Proof.* A is multiplicative and T(B)=0 unless B lies in one component. QED
Consequence: three disjoint cliques of size b-1 with D meeting each has rho=0. So with alpha<=3 the hypothesis of Thm 10 cannot hold at M=3b-3, and with alpha unbounded and b>=2 it never holds verbatim (take many small components).

### 3.2 Results
**Theorem 12 [P].** (b=1) For every connected graph G with n>=2 and every v, I_1(G,{v})>=0; so c_(n-1,1)(G)>=0 for *every* graph.
*Proof.* I_1(G,{v})=sum_{w != v}T(G-w)-T(G). Take an AO with unique sink v, delete a source w (w != v). The result has unique sink v. Conversely, an AO of G-w with unique sink v extends by making w a source (deg w>=1). So the sum counts pairs (O,source), and each O has at least one source. For disconnected G, T(G)=0. QED

**Theorem 13 [P].** (b=2) For every connected **claw-free** G with n>=4 (any alpha, nets allowed) and every v, I_2(G,{v})>=0. Hence c_(n-2,2)(G)>=0 for all claw-free G with n>=4.
*Proof.* For an AO O write up(z) for the set of vertices with a directed path to z, and N(O)=#{z:|up(z)|=2}. By the heap meaning, I_2(G,{v}) = sum_{O: unique sink v}(N(O)-1) + #{O: sinks exactly {v,l}, |up(l)|=2}. (Remove B=up(z); the complement is closed downward, so its sinks are sinks of O.)
Call O (unique sink v) bad if N(O)=0. Let y be a source of O restricted to the non-sources (exists: v is not a source). In-neighbours of y are sources, hence stable. There are at most 2 by claw-freeness, and not exactly 1, else |up(y)|=2. Call them s1,s2. If y=v, then any vertex outside {v,s1,s2} has a directed path to v entering through s1 or s2, which are sources: impossible, so n=3. So y != v and y has an out-neighbour. Let O* be O with ys1,ys2 reversed. Then y is a source of O*, so O* is acyclic. The sinks of O* are v and those s_i of degree 1. Both cannot have degree 1, else y,s1,s2 and an out-neighbour of y form a claw.
In O* let W(y)={w: the only in-neighbour of w is y}. It contains s1,s2, is stable (an edge ww' would give a second in-neighbour) and is contained in N(y), so W(y)={s1,s2} by claw-freeness. Hence (O*,y) determines O.
Case A: O* has unique sink v. It has at most m preimages, m=#{sources y:|W(y)|=2}, and N(O*)=sum_y|W(y)|>=2m, so N(O*)-1>=2m-1>=m.
Case B: sinks {v,s1}. Then |up(s1)|=2, so O* is counted once in the second term, and y is the unique neighbour of s1, so there is at most one preimage.
So the bad O (contribution -1 each) are compensated. QED

**Theorem 14 [P+C].** (b=3,4) For every CN-free G with alpha(G)<=3: c_(n-3,3)(G)>=0 (n>=6) and c_(n-4,4)(G)>=0 (n>=8). For n>=8, resp. n>=11, even I_b(K,D)>=0 for every CN-free K with alpha<=3 (connected or not) and every nonempty D.
*Proof.* Thm 10 for C = CN-free graphs with alpha<=3. Base checks (`base.cpp`, exact int64, `basea3.log`, `b4_aa.log`,`b4_ab.log`):
 b=3, M=8: all 939 graphs, 239445 pairs (K,D), 0 negative.
 b=4, M=11: all 164985 graphs, 337724294 pairs (K,D), 0 negative.
Remaining sizes n=6,7 (b=3) and n=8,9,10 (b=4): I_b(G,{v})>=0 for all connected G and all v (`allroot.log`). QED
Checks on the base: graph lists for n<=8 agree with an unpruned geng plus separate Python filter; b=3,|K|=6,7,8 was recomputed by enumerating acyclic orientations with no shared code (`indep.py`, `indep.log`): 125, 102, 0 negatives, the same as `base.cpp`. The b=4, |K|=11 run has NOT been independently reimplemented, nor the 11-vertex graph list independently generated.

**Corollary 15 [P+C].** For CN-free G with alpha<=3, c_lambda(G)>=0 whenever l(lambda) != 2, 3; or lambda=(a,b) with b<=4; or lambda=(l1,l2,l3) with l2-l3<=4.
*Proof.* For length 3 apply Lemma 3 l3 times; at each stage graphs with alpha<3 contribute 0. This ends at coefficients (l1-l3,l2-l3) of graphs in the class. QED

**Proposition 16 [P+C].** Every CN-free G with alpha<=3 and n<=12 is e-positive. So a vertex-minimal counterexample with alpha=3 has n>=13, and its negative coefficients are all at (a,b) with a>=b>=5.
*Proof.* Lemma 8 with the exact check I_b(G,{v})>=0 for all v, all b<=n/2 and all connected members with n<=12 (n<=10: `allroot.log`; n=11: 150354 graphs, `allroot11.log`; n=12: 1525568 graphs, `allroot12_*.log`), then Cor. 6 and Thm 14. The n=11,12 lists come from the pruned generator only. QED

### 3.3 Conjectures suggested
**Conj A (every root) [Conj].** G connected CN-free, 1<=b<=n/2: for *every* vertex v, b*sum_{B not containing v,|B|=b}T(B)T(G-B)>=T(G).
Checked [C] for all v, b: all connected CN-free with alpha<=3 and n<=12, about 1.71 million graphs, 0 failures. It is strictly stronger than two-part positivity and false in general for b>n/2 (e.g. b=4, graph ECZ?, v=1).
**Conj B (stable base) [Conj].** For CN-free K, alpha<=3, |K|=3b-1, all nonempty D: I_b(K,D)>=0. True for b=2,3,4 (M=5,8,11), and false at 3b-2 for b=2,3,4. By Thm 10, Conj B for all b proves two-part positivity except for 2b<=n<=3b-2, which then needs Conj A in that window. Together, by Cor. 6, they would settle alpha=3.
**Conj C [Conj].** For D=V(K): rho_b(K,V) is the expected number of z with |up(z)|=b in a uniform random AO of K. (So sum_{b=1}^{|K|} rho_b=|K|, i.e. the average is exactly 1.) In all connected CN-free K, 5<=n<=9, rho_b>=rho_{b+1} for b+1<=n/2; this fails for net-containing GCQe][ (`mono.cpp`). It fails for singleton D already for DQo.

### 3.4 Approaches and status
1. **Deletion/recurrence on sinks (Lemma 9, Thm 10): PROVED for b<=4; INCOMPLETE for b>=5.** First unproved step: Conj B at b=5 (|K|=14, alpha<=3), then uniformly in b; plus the window 2b<=n<=3b-2. Claw obstruction: I_2(K_{1,3},{leaf})<0, so the base fails. Net obstruction: b=3 base fails for net-containing K, already with singleton D: FCQeW, D={1}: I_3=-4. The net-free hypothesis enters *only* through the finite base.
2. **Up-set injection (Thm 13): PROVED for b=2, INCOMPLETE for b>=3.** A bad O has a crossing z with |up(z)|>b, all covers <b, exactly two maximal in-covers x1,x2 and b<|up(z)|<=2b-1. Claw-freeness gives the "two". Purely local re-orientation inside up(z) FAILS for b=3 (max-flow, `flow.py`: ECuw, sink 0). Allowing up(z) plus 2 more vertices works for all n<=7 but FAILS for GCQees, sink 7, b=3, n=8. The net has 12 bad orientations and no tokens at b=3. No bounded-radius rule is known.
3. **Transport along Lemma 5: FAILS as stated.** Splitting each triple equally among its three non-edges and asking 3F(a-1,b-1)(G-xy)>=sum_z[...](G-xyz) per non-edge is false for CN-free DEk, (3,2), xy=12, slack -4 (`local.py`). Unequal shares were not tried.
4. **Independence polynomial.** T is the multilinear part of -log I_G(-t), used only as an algorithm for T. No extra constraint was found: NO PROGRESS beyond reformulation.
5. **Triple deletion.** I_b, being linear in X-type data, obeys G = (G-e1)+(G-e2)-(G-e1-e2) on a triangle, but with a negative term and without staying CN-free in general. NOT PURSUED; no result.
6. **Connected partitions.** Not needed; c_(a,b)>0 requires a connected (a,b)-partition, which the claw (2,2) and net (3,3) lack. Necessary only.

## 4. Data [C]
Two-part coefficients of all connected CN-free graphs with alpha=3 (`tp.cpp`; `data.log`, `data10.log`). Entries: min c / number of graphs with c=0. No negative value.

| n (#graphs) | b=1 | b=2 | b=3 | b=4 | b=5 |
|---|---|---|---|---|---|
| 5 (2) | 3/0 | 2/0 | | | |
| 6 (14) | 0/1 | 0/1 | 0/3 | | |
| 7 (77) | 0/1 | 0/1 | 0/4 | | |
| 8 (371) | 24/0 | 0/1 | 0/6 | 0/83 | |
| 9 (1797) | 84/0 | 0/1 | 0/10 | 0/152 | |
| 10 (8709) | 288/0 | 144/0 | 0/13 | 0/258 | 0/2147 |

Smallest F/(nT) where c>0 throughout: (4,1) .600 DQo; (3,2) .200 DEk; (7,1) .273 GCp`eO; (8,1) .267 HEu|z|~; (9,1) .233 IEu|z|~vw; (8,2) .0176 IEu|z|~vw.
Zero examples (edge lists):
- (5,1) EEh_ = C6: 03 04 13 15 24 25. (4,2) EElw: 03 04 13 15 24 25 34 35 45. (3,3) ECuw: 03 04 05 14 25 34 35 45; EEio: 03 04 05 13 24 25 35; EEuw: 03 04 05 13 14 25 34 35 45.
- (6,1) FCp`_ = C7: 03 04 14 15 25 26 36. (5,2) FCurW: 03 04 05 14 16 25 26 34 35 46 56. (4,3) FCf\w: 03 04 05 06 15 26 34 35 36 45 46 56; also FCv\w, FEv\w, FEu|w.
- (6,2) GCQurW: 03 05 06 14 16 17 25 27 35 36 46 47 57. (5,3) GCe]|{: 03 04 05 06 07 16 27 34 35 36 37 45 46 47 56 57 67. (4,4) GCQTmk: 03 05 06 07 14 17 26 35 36 37 56 57 67.
- (7,2) HCOethk: 03 06 07 14 16 18 25 27 28 36 37 46 48 57 58.
Pattern (observed for alpha=3, 6<=n<=9, `zeros.py`; not proved): if the clique number exceeds a, a>=b>=2, then c_(a,b)=0 without exception (252 cases: n=6:2, n=7:4, n=8:86, n=9:160). Only 10 zeros at b>=2 have clique number <=a: (3,3) 1, (4,2) 1 (the 3-sun EElw), (5,2) 1, (4,4) 3, (6,2) 1, (5,4) 1, (6,3) 1, (7,2) 1. The b=1 zeros are the cycles C6, C7. So a proof must be exact on all large-clique graphs and on a few sporadic graphs.

**Claw-free, alpha=3, containing a net** (`net*neg.txt`). Negative two-part coefficients:
n=6 (1 graph): (3,3) ECqg -6. n=7 (5): (4,3) FCQeW -4, FCrLW -12.
n=8 (43): (4,4) GCOebK -32, GCQTes -32, GCQucw -8, GCQuew -16; (5,3) GCQe][ -48, GCQREk -36, GCrM\[ -36, GCrL\[ -48.
n=9 (279): 10 at (5,4), 6 at (6,3). n=10 (1612): 37 at (5,5), 13 at (6,4), 9 at (7,3).
Never at b=1,2, as Thms 12,13 require. The number with *no* vertex v good for all 1<=b<=n-1 is 1,2,8,21,58; every CN-free graph checked has such a v.
Edges: FCQeW 03 05 06 14 16 25 46 56; FCrLW 03 04 05 06 14 15 26 45 46 56.

## 5. Reproduction
geng is built from the nauty 2.8.8 source in the PyPI pynauty sdist (`dl/`). `gena3` = geng + `prune_a3.c` (CN-free, alpha<=3), `gengcn` = geng + `prune_cn.c`.
`python3 verify.py 7`; `python3 indep.py`; `./gena3 -q 8 | ./base 3`; `./gena3 -q 11 | ./base 4` (about 10 CPU-min); `./gena3 -cq 11 | ./allroot`; `./geng -cq 9 | ./tp cn` (or `net`).
