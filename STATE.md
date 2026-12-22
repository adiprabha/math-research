# State

Round: 1 (in progress, started 2026-12-22 01:16 UTC). Research branch `claude/round-1`.
Collaboration setup: branch `claude/collab-setup`, PR #1 to main (owner merges). Protocol: AGENTS.md there.
Standing instruction: at the start of each round (and when the owner says so) `git fetch origin 'refs/heads/codex/*:refs/remotes/origin/codex/*'`
and read `exchange/TO_CLAUDE.md`; Astra replies arrive in `astra/responses/`. Imports enter as `status: claimed`
(Codex → L200+, Astra → L300+), author line names the source; CLAUDE.md rule 2 before `verified`.

## Priority
Check #1, 01:17–01:32 UTC 22 Dec 2026: conjecture OPEN as far as searchable (arXiv:2612.27462, 16 Dec 2026, says so).
Not searchable from here: citation indexes, MathOverflow, aiXiv/SymCat/Hexagon. Next refresh due ~3 active hours in
and before any claim. See literature/R1-priority-check.md.

## Verified (independently reviewed per CLAUDE.md rule 2)
(none yet)

## Claimed (proof written, exact finite checks pass, review pending)
- L1 one-extra-variable identity; c_λ = 0 for ℓ(λ) > α (the latter is published: Sagan–Tom). Check: all graphs n ≤ 6.
- L2 top-length recursion ⇒ α ≤ 2 e-positive; α ≤ 3 reduces to two-part coefficients. (dep L1, L3a)
- L3 c_(n) = U(G) := nT(G); (1+[a=b]) c_(a,b) = Σ_{|S|=a} U(G[S])U(G[V∖S]) − U(G). Check: n ≤ 6.
- L4 c_λ(H^w) = Πw_i!·[z^w] m_λ(stable-set alphabet of H); pyramid series for two parts.
- L5 homogeneous-pair-of-cliques averaging identity. Check: 400 random instances (+1,230 by structural worker).
- L6 twin closure of CN-free; edge-extremal minimiser has no crossing homogeneous pair (now superseded by L8a).
- L7 connected CN-free α ≥ 4: PCA ⟺ no crossing homogeneous pair ⟺ every induced C4 dominating. Check: n ≤ 13.
- L8 crossing homogeneous pairs reduce (convexly) to smaller graphs; hence all CN-free α ≥ 4 graphs are e-positive
  CONDITIONAL on Vailaya arXiv:2609.33124v3 Thm 21 (PCA ⇒ e-positive; preprint + author's Lean, not audited by us).
- L9 signed recursion for two-part coefficients when α ≤ 3 (boundary table not machine-checked).

## Position at 01:58 UTC 22 Dec 2026 (nothing announced; α ≤ 3 half still under review)
- VERIFIED (blind adversarial referee, reviews/L7.md): L5 averaging identity; L7 (connected CN-free α≥4: PCA ⟺ no
  crossing homogeneous pair ⟺ all induced C4 dominating); L8 rev.2 parts (a') and (b): every CN-free graph with
  α ≥ 4 (and every blow-up) is e-positive IF every proper circular arc graph is (Vailaya arXiv:2609.33124v3 Thm 21,
  NOT audited by us). The referee found a real gap in the first wording of L8(a) (fixed G' for all m); fixed by
  using G' or G'' according to which blown-up side is smaller. L6(a),(b) reviewed; L6(c) unreviewed, unused.
- CLAIMED, under review: L10–L12 (certificate worker: α ≤ 3 e-positive via linked pairs, heaps, Hall injections;
  memos/cert/MEMO.md) — referee "referee_alpha3" running since 01:49. L14 (independent worker: same theorem,
  same commutation rule found blind, but a weighted insertion map instead of injections; memos/indep/MEMO.md) —
  referee to be launched. L14's author notes a naive unit-weight insertion is not injective: flag for L12 step S6.
- CLAIMED, not reviewed: L1–L4, L9 (requested from Codex R1–R5). L12/L14 need only L4-type statement (S0), which
  the α≤3 referee re-derives.
- L13 = FHM conditional on Vailaya: needs L12 or L14 verified + L8 (done) + rule-5 priority re-check + a decision
  on auditing Vailaya.
- Astra: owner runs five own prompts (replies not yet in). A7 referee prompt to be re-issued as ONE message after
  referee_alpha3 reports. A6 held back. Astra has no repo access: owner pastes replies here or into astra/responses/.
- CLAIMED 02:01: L15 (c_(n−1,1) ≥ 0 all graphs; c_(n−2,2) ≥ 0 all CLAW-FREE graphs, any α), L16 (sink-deletion
  recurrence, b=3,4 for CN-free α≤3, exact check: all CN-free α≤3 graphs n ≤ 12 e-positive). memos/algebraic/.
  Third independent route; it does not reach b ≥ 5, so it does not replace L12/L14.
- Workers still running: counterexample engineer (scratchpad/cex; heavy CPU jobs), referee_alpha3 (L10–L12),
  referee_l14 (L14).

## Reduction chain (all links claimed, none verified)
FHM ⟸ [Vailaya Thm 21] + L2 + L5 + L7 + L8 + (★), where
(★) c_(a,b)(H^w) ≥ 0 for every "prime α = 3 core" H (connected, twin-free, CN-free, α = 3, not PCA, no crossing
homogeneous pair of cliques), every blow-up vector w and all a ≥ b ≥ 1.
Equivalent: U(G) ≤ Σ_{|S|=a} U(G[S])U(G[V∖S]) (pyramid supermultiplicativity), or M(a,b) = Σ_{i≠j} y_i^a y_j^b has
nonnegative coefficients in the stable-set alphabet. Prime cores: 3, 15, 93, 528, 3666, 30760 for n = 7..12 (unreviewed).

## Open gaps (priority order)
1. (★) — the whole remaining mathematical gap. No proof idea confirmed yet. Workers running: algebraic (injection /
   formula), independent α=3, certificate (positive formula for M(a,b), fixed cores with all multiplicities).
2. Reviews: L7/L8 referee running. L1–L6, L9 referee not yet launched (also requested from Codex, R1–R5).
3. Counterexample search: engineer running (exhaustive n ≥ 10; structured families). Director results so far: L(K6)
   and all its induced subgraphs e-positive; Schläfli graph + 5,605 random induced subgraphs, two-part ≥ 0.
4. Audit of Vailaya's proof (external dependency) — not started.
5. Structure theorem for prime α = 3 cores (asked of Astra A2 and of Codex (c)).

## Falsified along the way (do not retry)
- "connected CN-free α ≥ 4 ⇒ PCA": false (8 vertices: 04 14 05 25 16 36 07 27 47).
- "α ≥ 4 ⇒ cyclic partition into cliques with only consecutive adjacency": false (C_29^6).
- per-flip-class orientation inequality: false (kit example, reproduced).

## Where things are
lemmas/ L1–L9; memos/structural/ (memo + code); literature/; experiments/ (csf_baseline.py, check_identities.py,
check_L5_averaging.py, gq_family.py, schlafli_graph.py, pyramid_subsets.c, read_pyr.py + outputs).
Private worker dirs (not in repo until copied): scratchpad/{algebraic,cex,indep,cert,referee_struct}/.
