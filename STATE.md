# State

Round: 1 (in progress, started 2026-12-22 01:16 UTC). Branch `claude/round-1`.

## Verified (independently reviewed per CLAUDE.md rule 2)
(none yet — everything below is `claimed`)

## Claimed (proof written, exact finite checks pass, review pending)
- L1 length bound / one-extra-variable identity. Check: all labeled graphs n ≤ 6.
- L2 top-length recursion ⇒ α ≤ 2 e-positive; α = 3 reduces to two-part coefficients. (dep L1, L3a)
- L3 c_(n) = nT(G); (1+[a=b]) c_(a,b) = ab Σ_{|S|=a} T(G[S])T(G[V∖S]) − nT(G). Check: n ≤ 6.
- L4 c_λ(H^w) = Πw_i!·[z^w] m_λ(stable-set alphabet of H); pyramid series for two parts.
- L5 homogeneous-pair-of-cliques averaging identity. Check: 400 random instances.
- L6 edge-extremal minimiser has no crossing homogeneous pair of cliques. (dep L5)
- L9 signed recursion for two-part coefficients when α ≤ 3 (case table not machine-checked).

## Not yet written / unaudited (kit hypotheses)
- L7 structure of connected CN-free graphs with α ≥ 4 (Nobili–Sassano interface) — blind structural worker running.
- L8 bridge: edge-extremal counterexample with α ≥ 4 is a proper circular arc graph ⇒ contradiction with
  Vailaya arXiv:2609.33124 Thm 21 (hypotheses being checked by literature referee).

## Open gaps (priority order)
1. Literature/priority check (referee running; arXiv API confirmed the four cited papers exist; no verdict yet).
2. Exhaustive search for a counterexample n ≥ 10 (engineer running; original authors stopped at n = 9).
3. Two-part inequality for CN-free α = 3:  Σ_{|S|=a} U(G[S])U(G[V∖S]) ≥ U(G), U = |V|·T (pyramid supermultiplicativity).
4. Audit L7/L8 (structural bridge).  5. Independent adversarial reviews of L1–L6, L9.

## Running workers (round 1; private dirs under scratchpad, memos to be copied into memos/)
literature referee → literature/R1-priority-check.md; structural; algebraic; counterexample engineer; independent α=3.
Not yet launched: certificate/optimisation researcher (role 6); proof referee (role 7b).

## Baseline facts reproduced by director (experiments/)
claw c_(2,2) = −2; net c_(3,3) = −6; K_n = n! e_n; seed H (W5 + vertex on rim edge) CN-free, α=3, e-positive;
kit scripts reproduce (bound 2; 5,117 cross-checks; flip classes (6,4),(6,4),(6,12),(6,12)).
