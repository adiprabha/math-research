# Phase 1 (written before opening the memo)
## What a proof must handle / where it can silently fail
S0. Dual Cauchy: prod_i sum_k e_k x_i^k = sum m_mu(x) e_mu = sum e_lam(x) m_lam[e]; z^V-coefficient of LHS is X_G.
    Repeated parts harmless only if Cauchy is used with monic m_lam (no factorials) - check numerically.
S1. L_c R_b = sum_i sum_pairs y_i^c (y_j y_k)^b. i in pair -> m_(b+c,b) for c>=1 (ordered (i,j), monic).
    i not in pair -> e3^b y_i^(c-b) (c>=b; c=b gives 3 e3^b, so L_0=3) or e3^c q_i^(b-c). c=0 must be separate (R_b),
    b=0 separate (L_c), >3 parts gives 0, and reduction by e3^c needs e3>=0 only.
S2. Needs K=1-e1t+e2t^2-e3t^3 = clique polynomial of non-adjacency: uses alpha<=3 only to stop at t^3.
S3. (i),(ii),(iii) are coefficientwise on squarefree monomials of degree 4, 6, 8; each depends on G[W] only
    (linked is defined inside f u g) so exhaustive check on 4, 6, 8 vertices is a PROOF; k>=5 reduces to k=4 by sub-collections.
    This is the only place where net-freeness may enter, so control graphs with nets must fail it.
S4. The identity must be proved in Z[z,t] first (no squarefree quotient) or be compatible with the quotient. Commuting pieces are
    disjoint, so no clique term dies in R; heaps with overlapping pieces are sent to 0. Blocks commute with nothing, incl. copies on the same U.
    -t d/dt log K = sum_C (-1)^(|C|+1) size(C) w(C)/K = sum_p size(p) sum_{C ni p} ...: sizes enter additively, OK.
    Needs Delta>=0 as actual number of blocks.
S5. Hall's theorem from alpha<=3 (T1,T2 disjoint). Non-linked: 3 of the 4 vertices always contain a matching edge.
S6. Output must be pyramids (consecutive tops non-commuting), top of R-part must be a PAIR (weight 1) - true since b,c>=1.
    Domain is ORDERED tuples (T_1..T_b) - matches e3^b. Fixed choices must depend only on data recoverable from the image. Label j / free
    v_1 must be recoverable. Disjoint supports: from squarefree monomial.
S7. No connectivity anywhere allowed. alpha<=2: e3=0, still OK. c_lam for (a,b,c) with a=b=c: e3^c.
## Planned attack: see scripts common.py, run_small.py, run_large.py; results in REVIEW.md.
