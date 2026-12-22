# Phase 1 (written before reading any proof)

Requirements a correct proof must meet
- (a)=>(b),(c): an induced C4 in a proper arc model covers the circle, so it dominates. (Non-covering => interval.)
- (c)=>(b): crossing gives C4 a1a2b2b1. If dominating, outside = P (complete to A only), Q (B only), R (both).
  P clique (else claw a1;p,p',b1), Q clique, alpha(R u P)<=2, alpha(R u Q)<=2, so alpha<=3. OK for alpha>=4.
- (b)=>(c) is the "moreover" clause: must grow a homogeneous pair from a non-dominating C4 in all cases,
  including a vertex mixed on both sides, and vertices adjacent to the witness of non-domination.
- (c)=>(a): the substantive step. Delicate: alpha exactly 4 (short cyclic arrangement of 8 cliques), linear v cyclic,
  twins, properness of the model, reach wrapping round.
- L8: G' connected: A u B connected, {a1,a2,b1} is a path, homogeneity transfers adjacency. alpha: a2b1 is a
  non-edge, so any (a,b) in an independent set can be replaced by (a2,b1). CN-free: induced. Expect no problem.
- L8(a) convexity, |A~|>|B~|: SUSPECT. Rook count: X_G = sum_j r_j Y_j, r_j = j-matchings of non-edges.
  For p<=q, E C(h,j) = r_j/(q)_j, gives L5. For p>q the injection goes B->A and splits B, not A.
  G' = {a1,a2,b1} has only one B-type, so with G' FIXED the claim for all m looks false.
  E.g. m(a2)=0, m(a1)=3, m(b1)=m(b2)=1: r1=3, r2=0 would need E k=3/2 with k<=1. To test by LP over all m'.
- L8(b) induction: |V(G')|<|V(G)|, alpha preserved, hypothesis is on all blow-ups; PCA closed under blow-up and
  deletion, m=0 may disconnect but the target is still PCA. Works also if G' may be either of two choices.
