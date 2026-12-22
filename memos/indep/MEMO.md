# CN-free graphs with independence number <= 3 are e-positive (independent memo, 2026-12-22)

Status key: PROVED / EXACT FINITE CHECK / CONJECTURE. Author's own checks only; not yet adversarially reviewed. No literature search was done for this memo.

**Main Theorem (PROVED; the only computational ingredient is the 5-column table in Lemma 4(b), which can be redone by hand).**
Every (claw, net)-free finite graph G with alpha(G) <= 3 is e-positive.

## 0. Conventions
G has n vertices, vertex set V; **B = complement of G**. alpha(G)<=3 means B is K4-free. "Triple" = triangle of B = stable triple of G; "pair" = edge of B.
R = Z[z_v]/(z_v^2); [z^S] = coefficient of prod_{v in S} z_v. s_i in R = sum of z^S over stable S, |S|=i (i=1,2,3).
r_1,r_2,r_3 = formal roots: e_i(r)=s_i. Symmetric polynomials in r are elements of R. q_k = r_i r_j ({i,j,k}={1,2,3}), so q_k r_k = s_3 and
e_1(q)=s_2, e_2(q)=s_1 s_3, e_3(q)=s_3^2. p_d(r), p_b(q) = power sums.

CLAW: G claw-free iff every vertex outside a triple T is B-adjacent to at least one vertex of T. (With K4-freeness: to one or two of them.)
NET: G net-free iff B has no induced 3-sun (triangle x1x2x3 plus independent y1,y2,y3, y_i ~ exactly x_j, j != i).

## 1. Which coefficients are at stake
**Lemma 1 (PROVED; any G with alpha<=3).** c_lambda(G)=0 if l(lambda)>3, and otherwise c_lambda(G)=[z^V] m_lambda(r1,r2,r3).
Proof. X_G=[z^V] prod_i (1+s1 x_i+s2 x_i^2+s3 x_i^3) = [z^V] prod_j prod_i (1+r_j x_i) = [z^V] prod_j sum_k r_j^k e_k(x) = sum_lambda [z^V] m_lambda(r) e_lambda. QED

**Lemma 2 (PROVED).** (i) For c>=1, c_(a,b,c)(G) = sum_{T triple} c_(a-1,b-1,c-1)(G-T) (drop zero parts).
(ii) c_(n)(G)=[z^V]p_n(r) = number of acyclic orientations with a unique sink >= 0.
Hence, by induction on n in the hereditary class, only two-part coefficients c_(a,b), a>=b>=1, are at stake.
Proof. (i) m_(a,b,c)(r) = s3 m_(a-1,b-1,c-1)(r). (ii) Lemma 3 below. QED

**Two-part formula.** With a=b+d: c_(b,b)=[z^V]p_b(q); and for b,d>=1
  c_(b+d,b) = [z^V] ( E - K ),  E = p_b(q) p_d(r),  K = sum_k q_k^b r_k^d.      (*)
Proof. m_(b+d,b) = sum_{i<j}(r_i r_j)^b (r_i^d+r_j^d) = sum_k q_k^b (p_d(r)-r_k^d). QED
As q_k r_k=s3, with m=min(b,d): K = s3^m p_{b-d}(q) (b>d), s3^m p_{d-b}(r) (d>b), 3 s3^b (b=d).

## 2. Heaps
For a finite graph N ("non-commutation graph") on a set C of pieces, a *heap* on C is an acyclic orientation of N; edges point downward. *Sink* = no piece below, *source* = no piece above. Sources pairwise commute (are N-nonadjacent). "Connected heap" = unique sink.
**Lemma 3 (classical: Cartier-Foata, Viennot, Greene-Zaslavsky).** If J=sum_k (-1)^k (sum over k-sets of pairwise commuting pieces of the product of their weights), then the coefficient of prod_{g in C} x_g in -log J is t(C) = number of heaps on C whose unique sink is a prescribed piece (independent of that piece), and 1/J has nonnegative coefficients.
Consequently, if piece g has t-degree w(g), then b[t^b](-log J) = sum over C of degree b of sum of w(sink) over connected heaps on C.
*D-heaps:* pieces = vertices, non-commuting iff G-adjacent. J=1-s1 t+s2 t^2-s3 t^3=prod(1-r_i t), so [z^S]p_d(r) = number of connected D-heaps on S (|S|=d).
This proves Lemma 2(ii).

**The pair monoid.** Pieces: pairs e (edges of B), weight t z_u z_v. Disjoint pairs e,f **commute iff e u f contains a triple** (overlapping pairs never occur together, as z_v^2=0). i_k := sum of products over k-sets of disjoint pairwise commuting pairs.

**Lemma 4 (PROVED).**
(a) [CLAW] i_2 = s_1 s_3.
(b) [NET, CLAW] i_3 <= s_3^2 coefficientwise.
(c) [NET, CLAW] i_k = 0 for k>=4.
Proof. (a) On a 4-set A: s1s3 counts triples in A, i_2 counts perfect matchings of B[A] if A contains a triple. K4-free: 0,1 or 2 triples. One triple 123: 4 has a neighbour, exactly one (two would give a second triple), so exactly one matching. Two triples: B[A]=K4-e, two matchings.
Notation: e->f if an endpoint of e is B-adjacent to both ends of f. e,f commute iff e->f or f->e. (#) One endpoint x cannot do this for two commuting f,g: a triple in f u g plus x is a K4.
(b) Let e,f,g be pairwise commuting on a 6-set A.
 Transitive case e->f, e->g: by (#) e1 over f, e2 over g; {e1}uf, {e2}ug split A into two triples.
 Cyclic case e->f->g->e by e1,f1,g1: e1f1g1 is a triple; K4-freeness forbids e2f1, f2g1, g2e1; so if e2,f2,g2 is independent, A induces a 3-sun, excluded by NET. If say e2f2 is an edge, {e1,e2,f2},{f1,g1,g2} are triples (the other two cases are cyclic images).
 So i_3>0 on A forces A = S u S', two triples. By CLAW and K4-freeness the bipartite graph between S and S' has all degrees 1 or 2 and no C4 (a C4 is a K4), so it is one of 3K2, P4+K2, P3+P3 (centres on opposite sides), P6, C6. Direct listing (five.py):
   type            3K2  P4+K2  P3+P3  P6  C6
   #splits TT       1     1      2     2   4
   2TT=[z^A]s3^2    2     2      4     4   8
   i_3              0     1      4     4   8
(c) Suppose e,f,g,h pairwise commute; choose one arrow per couple. By (#) the arrows out of a pair use distinct endpoints, so all out-degrees are <=2, and the tournament has score sequence (2,2,2,0) or (2,2,1,1) (each is a unique tournament).
 (2,2,2,0): e->f->h->e, all three ->g. Name e1 over f, f2 over h, h1 over e; e2,f1,h2 over g. Then e1f2h1 is a triple; e2,f1,h2 are pairwise nonadjacent (K4 with g); e2f2, f1h1, h2e1 are non-edges (e.g. e2~f2 makes e1e2h1f2 a K4). So {e1,f2,h1,e2,f1,h2} is an induced 3-sun, contradiction to NET.
 (2,2,1,1): e->f, e->g, f->g, h->e, h->f, g->h. Name e1 over f, e2 over g, f1 over g, h1 over e, h2 over f, g1 over h. K4s forbid: f1h1 (f1g1h1h2), g2h1 (e2g1g2h1), e1g1 (e1e2h1g1), e2h2 (e2g1h1h2), f2g1 (f1f2g1h2), h2g2 (f1g1g2h2), h2e1 (e1f1f2h2). NET on the triple f1g1h2 with f2,g2,h1: one of f2g2, f2h1 is an edge (g2h1 is not). If f2h1 is, then f2e2 is not (K4 e1e2h1f2), and CLAW for the triple e2g1g2 and the vertex f2 (f2g1 not an edge) gives f2g2. So f2g2 is an edge, whence e1g2 is not (K4 e1f1f2g2). Now the triple e2g1h1 with g2 (~e2,g1), e1 (~e2,h1), h2 (~g1,h1) is an induced 3-sun, contradiction. QED
 (Also confirmed by exhaustive computation, twice: local.py and extra.py.)

**Prop 5 (PROVED).** Let Q = 1 - s2 t + s1s3 t^2 - s3^2 t^3 = prod(1-q_k t). Then Q = J - t^3 Delta, J the pair-monoid polynomial, Delta = s3^2 - i_3 >= 0. So Q is the polynomial of the enlarged monoid H+ = pairs + [z^A]Delta "big pieces" on each 6-set A (degree 3) that commute with nothing. By Lemma 3
  [z^S] p_b(q) = sum of w(sink) over connected H+-heaps ("M-heaps") covering S, w=1 for pairs and 3 for big pieces.   >= 0
**In particular c_(b,b)(G) >= 0 for all b.** (Net: Delta=-2, giving c_(3,3)=-6. Claw: i_2 != s1s3.)

## 3. E >= K: the weighted insertion map
**Lemma 6 (PROVED; CLAW, not NET).** T, T'={x}u{y,z} disjoint triples. There is u in T with u G-adjacent to x AND T-u not commuting with {y,z}. Also for any pair f={y,z} disjoint from T there is u in T with T-u not commuting with f.
Proof. N(.) = B-neighbours in T, of size 1 or 2. A pair P of T commutes with yz iff P=N(y) or P=N(z) or P meets N(y)nN(z). |N(y)nN(z)|<=1 (K4). If N(y)nN(z)={u}: P=T-u works (P=N(y) impossible as u in N(y)); and u~x would make x,y,z,u a K4. If N(y)nN(z) is empty: both of size 1: no P commutes, take u not in N(x). Sizes 1,2: say N(z)={2,3}, N(y)={1}; u=2 and u=3 both make T-u non-commuting; if both were in N(x), {x,z,2,3} is a K4. QED

**Theorem 7 (PROVED).** [z^V]E >= [z^V]K for b,d>=1.
Proof. [z^V]E = sum of w(sink M) over *targets* (M,D): M a connected M-heap of degree b, D a connected D-heap on d vertices, disjoint, covering V. [z^V]K counts *starts*: ordered lists (T_1..T_m) of disjoint triples and a base on the rest: (M0,empty) with M0 connected of degree b-d, weighted by w(sink), if b>d; (empty,D0) if d>b; if b=d both empty and each list counts 3.
From a start process T_1,...,T_m in order. For T choose u in T, put u on top of D and the pair e=T-u on top of M. The choice is *valid* if both heaps stay connected, i.e. u is G-adjacent to something in D (or D empty) and e does not commute with something in M (or M empty). Sinks of nonempty heaps are preserved.
 *Peelable pair* of (M,D): a source pair e' of M and source v' of D with e'u{v'} a triple. For given v' at most one e' (two would commute, giving a triple + v' = K4), and for given e' at most one v' (two would be B-adjacent: K4). So peelable pairs are pairwise disjoint, their v' pairwise B-adjacent, their e' pairwise commuting; at most 3 of them.
 Give a choice the weight 1/k, k = number of peelable pairs of the heap pair after insertion; a path gets the product.
 (I) *Each target receives total path weight <=1.* Run backwards: remove a uniformly random peelable pair, m times. A path corresponds to exactly one peeling sequence and its weight is the probability of that sequence.
 (II) *At each step sum over valid u of 1/k(u) >= 1* (and =3 at the first step if b=d). Let P_i=(e_i,v_i), i=1..p be the peelable pairs before the step. Afterwards (e,u) is peelable, and by uniqueness the only others are the P_i that stay uncovered, i.e. u B-adjacent to v_i and e commuting with e_i.
  - both heaps empty: 3 choices, k=1.
  - D empty, M not: Lemma 6 for a pair of M (or any u, if M has a big piece); k=1 as D={u}.
  - M empty, D not: some u in T is G-adjacent to a given x in D (K4-free); k=1 as M={e}.
  - both nonempty: an earlier triple T'={v'}ue' was inserted, v' in D, e' in M.
    p=0: Lemma 6 for T' gives a valid u, k=1.
    p=1: Lemma 6 for P_1 gives a valid u that covers P_1; k=1.
    p=2: let u_i be the choice of Lemma 6 for P_i; it is valid and covers P_i, so k(u_i)<=2. If some u_i covers both, k=1. Otherwise u_1 != u_2, and 1/2+1/2=1.
    p=3: each u in T is G-adjacent to some v_i (K4), and T-u, e_1,e_2,e_3 do not pairwise commute (Lemma 4(c)), so all three u are valid. Also each covers some P_i, so k<=3; the sum is >=1.
 By (II) each start emits weight >=1 (>=3 if b=d) times its w(sink), which is inherited; by (I) each target receives at most w(sink). So K<=E. QED

**Proof of Main Theorem.** (*), Prop 5 and Theorem 7 give all two-part coefficients >=0; Lemma 2 gives the rest by induction. QED

**Cor. 8 (PROVED).** Positive formula for the balanced coefficient: c_(b,b)(G) = sum of w(sink) over connected M-heaps covering V.

## 4. Where the hypotheses enter
alpha<=3: Lemma 1, K4 arguments throughout. CLAW: Lemma 4(a) (claw gives c_(2,2)=-2), Lemma 6. NET: Lemma 4(b) (net gives c_(3,3)=-6), 4(c).
The class includes graphs that are not proper circular arc: e.g. all antiprismatic graphs (in B every vertex outside a triangle has exactly one neighbour in it, so no claw and no net), such as the complement of the 27-line collinearity graph GQ(2,4).

## 5. Computation (exact; Python 3.13, igraph, sympy; scripts in this directory)
- local.py: 4-vertex count i_2=s1s3 (59 labelled graphs); (2TT,i_3) over all 2^15 labelled 6-vertex graphs; no 4 pairwise commuting pairs.
- five.py: the table in Lemma 4(b).
- local2.py: Lemma 6 over all 93 allowed cross patterns; step (II) for p=2 over all 9-vertex configurations, minimum 1. The p=3 enumeration was started but not finished; p=3 rests on the hand proof.
- gen.py 9: CN-free, alpha<=3 iso classes: 2,4,9,23,71,238,939,4259 for n=2..9 -> graphs.pkl.
- check.py 8, nine.py: all c_lambda from stable-partition counts by inverting e->m (independent of the root formalism): no negatives for n<=9. Controls claw -2, net -6 reproduced.
- heaps.py 8: for EVERY alpha=3 class with n<=8 (1,2,9,33,131,529) heap formulas for c_(b,b) and E-K equal the independently computed coefficients, and the insertion map itself was executed: every start emits >=1 (>=3 if b=d), every target receives <=1.
- nine.py: the same on n=9 for a sample of 50 classes (25 with most triples + 25 random, seed 5), all passed (n9.txt).
- extra.py: random induced subgraphs of the GQ(2,4) example, n=9,12,15,16 (56 samples): no negatives.

## 6. Failed or abandoned routes
- Rooted cut inequality t(G,v) <= sum_{A∋v,|A|=a} t(A)T(V-A): false for P3 with v the middle vertex, a=1 (right side 0).
- Monotonicity c_(a+1,b-1) >= c_(a,b): S_b=sum_{|A|=b}T(A)T(V-A) increases with balance on paths (P4: 6 for b=1, 8 for b=2).
- Unit-weight insertion (always k=1): fails to be injective; two peelable pairs can coexist, hence the weights 1/k.
- "All three u non-valid" worry: Lemma 6 excludes it.

## 7. Beyond alpha=3 (not attempted)
Nothing here proves the conjecture for alpha>=4. First obstacle: for alpha=k the roots r_1..r_k give a pair polynomial prod_{i<j}(1-r_i r_j t) of degree k(k-1)/2, whose coefficients are no longer monomials in the s_i, so a commutation rule for pairs replacing Lemma 4 has to be found.
