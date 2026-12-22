# A7b — Referee request, second message: the proof text (send only after the reply to A7)

Here is the collaborator's proof of the chain (S0)–(S7) you were shown. Read it line by line and find the first step you cannot confirm. For every claimed adjacency, non-adjacency, stable set, claw or net, check it under exactly the stated hypotheses. Where the argument is terse but correct, write out the missing details. Where it is wrong or you cannot complete it, say so precisely and give the smallest configuration on which it fails. Then give the same verdict lines again (S0–S7 and T), each one of `no break found`, `gap in <step>: <what is missing>`, `counterexample: <explicit>`. Notation: "CLAIM" is (S0) for all twin blow-ups; L-i, L-ii, L-iii are (S3)(i)–(iii); "Prop R" is (S4); M1, M2 are (S5); section 4 is (S6).

--- proof text (unreviewed) ---

# Certificate memo (2026-12-22)

Labels: PROVED (written proof below, by one author, NOT yet refereed) / EXACT FINITE CHECK / OPEN.

## 0. Result

**THEOREM (PROVED here, needs independent review).** Let G be a finite graph with no induced claw, no induced net
and stability number alpha(G) <= 3. Then c_lambda(G) >= 0 for every lambda.

G need not be connected; there is no restriction on size, circular-arc structure or twins. This gives the conjecture
for alpha <= 3 only. alpha >= 4 is OPEN here.

## 1. The CLAIM (PROVED; EXACT FINITE CHECK on 89 pairs (H,w), |w|<=7)

prod_j I_H(x_j z) = prod_j sum_k x_j^k e_k^H(z) = sum_lambda m_lambda(x) e_lambda^H(z). The coefficient of z^w counts
sequences of stable sets S_j of H covering vertex i exactly w_i times, weighted prod x_j^{|S_j|}; lifting to H^w chooses
which twin of i goes to which colour, prod w_i! ways, so it is X_{H^w}/prod w_i!. By the dual Cauchy symmetry
sum m_lambda(x)e_lambda(y) = prod(1+x_iy_j) = sum e_lambda(x)m_lambda(y), applying phi_H in y gives
sum_w z^w X_{H^w}/w! = sum_lambda e_lambda(x) phi_H(m_lambda). Compare coefficients of e_lambda(x). QED

**Squarefree form used below.** Take H=G, w=(1,..,1), and compute in R = Z[z_v]/(z_v^2). Then c_lambda(G) is the
coefficient of prod z_v in phi_G(m_lambda). "A >= B" means coefficientwise. All objects multiplied together
have disjoint supports. Since the class is closed under induced subgraphs, statements are made for all supports.

## 2. Reduction for alpha <= 3 (PROVED)

y1,y2,y3 formal roots, e_i=e_i(y)=sum over stable i-sets. phi(m_lambda)=0 if lambda has >3 parts;
m_(a,b,c)=e3^c m_(a-c,b-c). m_(n)=p_n =: L_n = sum of pyramids >= 0 (Viennot/Cartier-Foata).
Let q_k = e3/y_k (the three products y_iy_j) and R_b = p_b(q) = m_(b,b)(y). L_0 = R_0 = 3.
For a=b+c, b,c>=1: m_(a,b) = sum_{i != k} y_i^c q_k^b (y_i^{a-b}(y_iy_j)^b, k the third index), hence

    m_(b+c,b) = L_c R_b - e3^b L_{c-b}   if c >= b,
    m_(b+c,b) = L_c R_b - e3^c R_{b-c}   if c <  b.                                          (*)

So it suffices to prove R_b >= 0 and the two inequalities L_cR_b >= (subtracted term).

## 3. The graph Gamma and R_b >= 0

A *pair* is a nonadjacent 2-set of G. Two disjoint pairs f,g are *linked* if f∪g contains a stable triple of G.
Gamma_k = sum of z^{f1∪..∪fk} over sets of k pairwise disjoint, pairwise linked pairs.
  prod_k(1-q_k t) = 1 - e2 t + e1e3 t^2 - e3^2 t^3.

**L-i (claw-free, alpha<=3): Gamma_2 = e1e3.** 4-set W with a stable triple T, W=T+d. d has 1 or 2 neighbours in T
(0 gives a stable 4-set, 3 a claw). One neighbour a, T=abc: stable triples abc, dbc (2); linked matchings {ab,dc},{ac,db} (2).
Two neighbours a,b: only triple abc (1); d must pair with c: {dc,ab} (1). No stable triple: 0=0. QED

**L-ii (claw-free, net-free, alpha<=3): Gamma_3 <= e3^2.** Let f,g,h be pairwise linked, W their union.
Between two linked pairs there are 1 edge or 2 edges sharing a vertex (from L-i), so G[W] has 3..6 edges, never
two disjoint edges joining the same two pairs. No vertex u of G[W] is isolated: u in f, and g∪h contains a stable
triple, giving a stable 4-set. alpha<=3 gives at most 3 components, each of size >=2.
 * 3 components: 3K2.
 * 2 components: one has alpha=1 (clique), the other alpha=2 (alpha sum <=3; if both are cliques they are K2+K4 or K3+K3, and
   K4 is impossible as its vertices lie in different pairs; K3+K3: pairs {a,x},{b,y} would have disjoint edges ab,xy).
   K3+P3: vertices of K3 are in three different pairs {a,x},{b,y},{c,z}; an edge xy of P3 is disjoint from ab: impossible.
   K2 + 4-vertex connected graph Q: K2=uv, pairs {u,x},{v,y},{z,w}; ab-type argument gives x,y nonadjacent, and z,w nonadjacent,
   so the complement of Q contains 2K2, and Q is connected: Q = P4 or C4.
 * connected, 5 edges: a claw-free tree, P6.
 * connected, 6 edges (unicyclic): every two pairs have exactly 2 edges, sharing a vertex. A cycle of length 4 or 5 with
   something attached has a claw. Triangle uvw, in pairs uu',vv',ww': the second edge between uu' and vv' meets uv, so is uv' or vu';
   hence all edges meet the triangle, u',v',w' are pairwise nonadjacent, each has a neighbour in the triangle, and claw-freeness gives
   each triangle vertex at most one of them: this is the NET, excluded. Remaining: C6, where Gamma_3=0: its matchings into nonadjacent
   pairs with 6 cross edges are three antipodal pairs, or one antipodal and two distance-2 pairs, and both contain two pairs joined by disjoint edges.
 Counts (Gamma_3 , number of ordered partitions into two stable triples = coefficient of e3^2):
   3K2 (8,8); P4+K2 (4,4); C4+K2 (4,4); P6 (1,2). [net: (2,0)]. All satisfy <=. QED
 (The counts are short hand enumerations and also machine-checked. The computer check over all 71 six-vertex graphs agrees.)

**L-iii (same hypotheses): Gamma_k = 0 for k>=4.** Take four pairwise linked pairs, W their union, |W|=8.
Any three of them span 3K2, P4+K2, C4+K2 or P6, all triangle-free. A triangle in G[W] would lie in <=3 pairs; so G[W] is triangle-free.
Claw-free + triangle-free => max degree <=2. So G[W] is a disjoint union of paths and cycles of length >=4 on 8 vertices, with
alpha >= (8 - #odd cycles)/2, and #odd cycles <= 1 (each has >=5 vertices), so alpha >= 4. Contradiction. QED

**Prop R.** Put Delta = e3^2 - Gamma_3 >= 0. By L-i,ii,iii,  K(t) := prod(1-q_kt) = 1-Gamma_1t+Gamma_2t^2-Gamma_3t^3 - Delta t^3.
K is the signed clique polynomial of a commutation graph with pieces: pairs (size 1; two disjoint pairs commute iff linked)
and *blocks* (size 3; for each 6-set U, Delta_U blocks supported on U; blocks commute with nothing). Cartier-Foata/Viennot give
   R_b = [t^b](-t K'/K) = sum over pyramids of total size b, on such pieces, of size(top piece) >= 0.
So c_(b,b)(G) >= 0. QED  (sum over cliques C of (-1)^{|C|+1} size(C) z^C/K = sum_p size(p) * pyramids with top p.)
Pyramid convention: unique MAXIMAL piece; non-commuting pieces are comparable. A block-top pyramid carries a label j in {1,2,3}.

## 4. The injections (only alpha <= 3 used)

**M1.** T1,T2 disjoint stable triples: the bipartite graph between them has a perfect matching (Hall: if |N(S)|<|S|,
S ∪ (T2-N(S)) is stable of size >3). If v1 in T1 is matched to v2 in T2, then T1-v1 and T2-v2 are not linked:
a stable triple in their union has two elements in one and one in the other, but that one is matched into the first pair.
**M2.** f a pair disjoint from a stable triple T: by the same Hall argument f is matched into T; if v is the unmatched
element of T, T-v and f are not linked.

**c >= b.** Element of e3^bL_{c-b}: disjoint (T1,..,Tb, pi), pi a pyramid on c-b vertices with top x (nonadjacent vertices commute).
Choose v1 in T1 adjacent to x (exists, alpha<=3); if c=b, pi is empty and the factor L_0=3 is the free choice of v1 in T1.
Choose v_{i+1} in T_{i+1} matched to v_i by a fixed matching (M1). Put f_i = T_i - v_i. Map to
  pi' = pi with v1,...,vb dropped on top in this order (each is adjacent to the previous top, so again a pyramid; top v_b),
  rho = f1 < f2 < ... < fb (consecutive ones unlinked = non-commuting, so a pyramid).
(pi',rho) is counted in L_cR_b (rho has a size-1 top, weight 1). Injective: removing tops successively recovers
v_b,...,v_1,pi and f_b,...,f_1, and T_i = f_i + v_i.

**c < b.** Element of e3^cR_{b-c}: (T1,..,Tc, rho0, label). If top(rho0) is a pair f0, choose v1 by M2 so f1=T1-v1 is unlinked to f0.
If top(rho0) is a block with label j, let v1 be the j-th element of T1. Continue with M1. Map to pi' = v1<...<vc and
rho = rho0 with f1,...,fc dropped on top; top f_c is a pair, weight 1. Injective: strip c tops from each; if the exposed top is a block,
the label is the position of v1 in T1.

With (*) both give c_(b+c,b)(G) >= 0, and the theorem follows. QED

Where hypotheses enter: claw-free: L-i, L-ii, L-iii. Net-free: only L-ii (excluding (2,0)) and via it L-iii. alpha<=3: throughout.
Explicit formula: c_(b+c,b) = #(pairs in L_c x R_b not in the image); c_(b,b) = weighted number of pair/block pyramids.

