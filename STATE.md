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

## Position at 02:12 UTC 22 Dec 2026 — NOT announced; see "Before any claim"
THEOREM A (verified under CLAUDE.md rule 2): every claw-free, net-free graph with independence number ≤ 3 is
  e-positive. Proof: memos/indep/MEMO.md (L14; uses L10, L11 statements). Review: reviews/L14.md, no break.
THEOREM B (verified, CONDITIONAL): if every proper circular arc graph is e-positive, then every claw-free, net-free
  graph with α ≥ 4 is e-positive (L5, L7, L8 rev.2; reviews/L7.md, reviews/L8.md).
ASSEMBLY (L13, claimed): A + B + multiplicativity ⇒ FHM conjecture holds if every proper circular arc graph is
  e-positive (Vailaya arXiv:2609.33124, preprint + author's Lean formalization; statements match what we need —
  literature/vailaya-dependency-notes.md; proof/Lean audit running in scratchpad/vailaya, owner approved the clone/build).

Before any claim (none made so far):
 1. rule-5 priority re-check #2 under equivalent formulations (launch now; MathOverflow/citation indexes blocked here —
    Astra's literature answers are the fallback);
 2. referee_alpha3 report on the second proof (L12, Hall injections) — running since 01:49;
 3. Vailaya audit result;
 4. outside review by Astra (single-message A7, to be issued) — reviewer and author so far are the same model family;
 5. statement-only referee packet + clean numbered write-up with the L14 reviewer's presentational corrections;
 6. L1–L4, L9 are still `claimed` but are NOT needed for Theorem A (memo re-derives what it uses) nor B.
Astra reply #2 (received 02:09 UTC; memos/astra/R2-structural/): an independent full draft with the SAME architecture
  — L300 (claimed): α ≥ 4 via disjoint proper homogeneous pairs + averaging to proper Helly circular-arc graphs;
  L301 (claimed): α ≤ 3 via orientations on stable pairs + Hall-matching sink insertion (= the L12 construction).
  Different model family ⇒ strong corroboration, still not `verified` (rule 2). Script re-run by director, n ≤ 9, passes.
  QUEUED: blind referee for L300 (Lemmas 2.2–2.5, Thm 2.1) when an agent slot frees; L301 is covered by referee_alpha3
  (same construction as L12) — give that referee's verdict to both.
  Astra A7 (referee of L14) is now lower priority; better use of scarce Astra usage: literature/priority search with
  full web access and an independent look at Vailaya's proof.
Astra reply #1 (02:13; memos/astra/R1-full/): third full draft, same architecture — L302 (α ≤ 3), L303 (α ≥ 4,
  induction on (|V|, twin classes), uses Cao–Yuan–Wang Cor. 9), L304 (exact check: all 24.6M connected CN-free graphs
  n ≤ 13 e-positive; director re-run in progress in scratchpad/astra1_zip/FHM-checks/verify13).
Astra reply delivered as "#4" (02:16; memos/astra/R4/): fourth full draft — L305: same α ≤ 3 construction; α ≥ 4 by a
  different route (wing graph of a maximum stable set, periodic cover, umbrella order ⇒ Vailaya's trace input
  directly, no Cao–Yuan–Wang). Also proves our L15(b) independently. Which Astra chat produced it: ask the owner.
FOUR independent derivations now agree on Theorem A's construction and three structural routes agree on the α ≥ 4
  dichotomy. All of them rest on Vailaya's preprint for the circular-arc case. Remaining risk = that dependency.
Other claimed results: L15 (c_(n−1,1) ≥ 0 all graphs; c_(n−2,2) ≥ 0 all claw-free), L16 (recurrence; b=3,4; exact check
  n ≤ 12 for CN-free α ≤ 3). L6(c) unreviewed, unused.
Workers running: counterexample engineer (scratchpad/cex), referee_alpha3, vailaya audit, literature2 (priority re-check #2).
Astra: owner runs five own prompts; A6 held back; replies arrive by paste or astra/responses/.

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
