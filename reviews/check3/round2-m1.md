# Referee report on manuscript.tex

## First step that does not follow
Part A, Lemma "two parts" (label A:lem:twoparts), part (c), proof Step 3, line 413 (statement: eq. A:eq:K, line 401, case b>d).

> "By (qrelations), q_k r_k = eps_3. If b>d, then q_k^b r_k^d = eps_3^b q_k^{b-d}."

From q_k r_k = eps_3 one gets q_k^b r_k^d = (q_k r_k)^d q_k^{b-d} = eps_3^d q_k^{b-d}: exponent d, not b.
Degrees in r: K has degree 2b+d; the printed right side has degree 3b+2(b-d) = 5b-2d; these agree only if b=d.
Numerical counterexample: r=(2,3,7), b=2, d=1: K=1722, printed right side 72324.
So part (c) is false as stated for every b>d. Cases b<d and b=d are correct.

Repair: K = eps_3^d p_{b-d}(q) for b>d (uniformly, exponent min(b,d)).

## Dependent step
Lemma A:lem:EK, proof Step 2, line 1081: "phi(K)=s_3^b phi(p_{b-d}(q)). By (product), its coefficient at z^V is the sum,
over the ordered lists (T_1,...,T_d) of pairwise disjoint triples ...". It quotes the false formula, and even from that formula
d-element lists do not follow (s_3^b gives lists of b triples; the coefficient at z^V would be 0 by degree). With s_3^d the
sentence is correct as written. Starts (m=min(b,d)), Lemma A:lem:EK as stated, and Theorem A:thm:EK then stand.

## Effect
Until corrected, the case lambda=(b+d,b), b>d, of Theorem A is not proved by the text. With the one-exponent correction
the argument goes through. The final statement appears true: E-K >= 0 with the correct K was computed for all 345 claw-free,
net-free graphs with alpha<=3 on 3..7 vertices, all b,d>=1 with 2b+d=n (script chk.py).

## Other steps
No other step found that does not follow.

## Coverage
Checked line by line by hand: all proofs of Parts A and B, including the case tables, the K_4/sun/claw/net certificates, the C_4 lemma,
closure, arc construction, averaging identity, reduction, assembly.
Checked by computation: only the K formula and the inequality E>=K above.
Checked less closely (read, main computations redone by hand): the illustrative examples and the two "where hypotheses are used"
tables, which were not audited entry by entry. [EXT V], [EXT Sym] and the description of the Lean statement taken as given.
