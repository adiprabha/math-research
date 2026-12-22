# Astra #7 — outside referee report on memos/writeup/alpha3-proof.md (prompt A7), delivered by the owner 2026-12-22 ~02:36 UTC

Director's record of the reply pasted by the owner (condensed; the reply's full text is in the session transcript).
Source: ChatGPT Astra Pro, chat #7. Attachments: claw_free_two_part.md, fhm_audit.py (this folder).

## Verdicts (Astra's words)
Lemma 1, Lemma 2, Formula (*), Lemma 3, Lemma 4(a), 4(b), 4(c), Proposition 5, Lemma 6, Theorem 7(I), Theorem 7(II),
Theorem A — each "no break found". "It does not constitute formal verification." Procedural limitation stated by the
referee: the whole attachment was visible on first read, so the first pass was not blind.

## Defects found in the written argument (neither invalidates the theorem)
1. The unnumbered "Consequence" after Lemma 3 is false as written: (i) it needs square-zero piece weights — one piece
   with x_g = t gives 2[t²](−log(1−t)) = 1 but no heap of degree 2; (ii) the middle expression omits the product of
   monomial weights. Correct form: for x_g = t^{w(g)} a_g, a_g² = 0:
   b[t^b](−log J) = Σ_{C′, w(C′)=b} t(C′)(Σ_{g∈C′} w(g)) Π a_g. Proposition 5 only uses this corrected form.
2. Theorem 7 must assume n = 2b + d and that D_0 has exactly d − b vertices. Literal counterexample to the
   start-counting equality otherwise: V = {1,2,3,4}, E = {14}, b = 1, d = 3 (two "starts", but [z^V]K = 0).
Also requested: state X_∅ = 1; state the invariant that nonempty heaps in insertion states have unique sinks; expand
the six-vertex enumeration and the second tournament argument.

## Mathematical audit (points actually re-derived by the referee)
Independent derivation of the heap identity by sink inclusion–exclusion ([x^A](1/J) = #acyclic orientations;
−x_g ∂_g log J = J_{N−g}/J − 1); several big pieces on one support (C6: 2·3 + 6 = 12 = c_(3,3)(C6)); mixed degrees;
Lemma 4(a); (#) and both tournament cases of 4(b),(c) with every K4 witness checked; Lemma 6 (does not need
net-freeness); P1–P3; (I) injectivity into removal sequences and exact probabilities; (II) cases p = 1, 2, 3 (bound
k ≤ 3 tight: example with (3,3,3)); the ω bookkeeping in the double count.

## Computation (Astra's own Python, exact)
All 5,547 CN-free α ≤ 3 graphs n ≤ 9 (4,259 at n = 9): 153,003 coefficients, 0 discrepancies with the heap formulas;
3,717,537 insertion paths, 0 violations of (I) or (II); 367 targets receive several paths. Lemma 4(c): 8^6 = 262,144
local configurations, 0 survive (260,256 K4, 1,696 claw, 192 net). 25-vertex twin expansion, b = 7, d = 11: 243 paths
from one start, states with p = 0,1,2,3 visited 1, 61, 77, 11 times.

## Literature (Astra had web access; searched to 21 Dec 2026)
- No proof or counterexample of Theorem A or of the full FHM conjecture found; Bayer–Castellano–Celano
  (arXiv:2612.27462, 16 Dec 2026) states it open. Hikita's theorem does not cover Theorem A (C7).
- c_(n−1,1) ≥ 0 for all graphs is KNOWN: Kravitz, arXiv:2606.10176 (hook partitions; "do not claim as new").
- c_(n−2,2) ≥ 0 for claw-free graphs: no reference found (Crew–Zhang arXiv:2210.03803 Cor. 31 is conditional).
  Astra supplies its own proof: claw_free_two_part.md.
- Pair-heap technique: classical machinery (Viennot; Greene–Zaslavsky; Gebhard–Sagan; Bernardi–Nadeau); closest
  precedent Josuat-Vergès arXiv:1203.3157. Not found earlier: non-edges as pieces with commutation by a stable
  triple, degree-3 correction pieces with multiplicity [z^A]Δ, weighted insertion with random reverse peeling.
Director verified on arXiv (02:38 UTC) that 2606.10176, 1203.3157, math/9907078, 1904.01262, 2210.03803 exist with
the stated titles/authors; Kravitz's abstract: the partitions with always-nonnegative e-coefficients are precisely hooks.

## Recommendation (Astra)
"continuing toward publication of Theorem A, subject to revision and another independent mathematical review."
