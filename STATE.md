# State

Round: 1 (in progress, started 2026-12-22 01:16 UTC). Research branch `claude/round-1`.
Collaboration setup: branch `claude/collab-setup`, PR #1 to main (owner merges). Protocol: AGENTS.md there.
Standing instruction: at the start of each round (and when the owner says so) `git fetch origin 'refs/heads/codex/*:refs/remotes/origin/codex/*'`
and read `exchange/TO_CLAUDE.md`. Astra has NO repo access: replies arrive by upload in the chat; the director files
them under memos/astra/ and astra/responses/ (collab branch). Imports enter as `status: claimed`
(Codex → L200+, Astra → L300+), author line names the source; CLAUDE.md rule 2 before `verified`.

## Position at 02:20 UTC 22 Dec 2026 — NOTHING ANNOUNCED
THEOREM A (verified, rule 2): every claw-free, net-free graph with independence number ≤ 3 is e-positive.
  Proof: memos/indep/MEMO.md (L14; uses L10, L11). Review: reviews/L14.md, no break. Clean write-up:
  memos/writeup/alpha3-proof.md.
THEOREM B (verified, CONDITIONAL): if every proper circular arc graph is e-positive, then every claw-free, net-free
  graph with α ≥ 4 is e-positive (L5, L7, L8 rev.2; reviews/L7.md, reviews/L8.md).
ASSEMBLY (L13, claimed): A + B + multiplicativity ⇒ the FHM conjecture holds IF every proper circular arc graph is
  e-positive. That statement is Vailaya, arXiv:2609.33124v3, Thm 21 (unrefereed preprint, 26 Oct 2026).
  Our audit (literature/vailaya-audit/AUDIT.md): hand check of every step, no gap; exact check of all PCA graphs
  n ≤ 10; Lean sources read but NOT built (proxy refuses cache.mathlib.org).

So: FHM is reduced to one external preprint. No counterexample exists on ≤ 13 vertices (exhaustive, reproduced here)
and none with α ≥ 3 on 14 vertices (Astra's run, not reproduced).

## Before any claim (none made so far)
 1. Priority re-check #2 (agent running, scratchpad/literature2/) — rule 5.
 2. DONE 02:22: referee_alpha3 found no break in the Hall-injection proof ⇒ L12 verified (Theorem A now has two
    independently reviewed proofs).
 3. Statement-level blind review of L13 (assembly) — launched 02:24 (scratchpad/referee_l13/REVIEW.md).
 4. Vailaya's Lean proof: owner allowed cache.mathlib.org at 02:21; build running in background
    (scratchpad/vailaya_build/drive.log; driver drive.sh). Owner wants Astra usage conserved: no new Astra prompts.
 5. Statement-only referee packet, numbered proof, novelty comparison, dependency table, reproduction instructions.
 6. Counterexample engineer's report (scratchpad/cex/REPORT.md) — running.
 Not needed for A or B but still `claimed`: L1–L4, L9, L15, L16, L6(c).

## Lemma status
verified: L5 (averaging), L7 (structure α ≥ 4), L8 rev.2 (reduction; (b) conditional), L10, L11 (each reviewed twice),
  L12 (Theorem A, Hall-injection proof; reviews/L12.md), L14 (Theorem A, weighted-insertion proof).
claimed (ours): L1, L2, L3, L4, L6, L9, L13, L15, L16.
claimed (Astra, five independent full drafts — all same α ≤ 3 construction, four different α ≥ 4 routes):
  L300/L301 (#2 structural), L302/L303/L304 (#1 full; L304 = exhaustive n ≤ 13, reproduced by director 02:18),
  L305 (#4 bijective; scripts re-run, identical output), L306 (#3 symmetric functions; script not delivered),
  L307 (#5 counterexample: none found; census α ≥ 3 to n = 14; exact-zero family c_(p,q) = 0; two zero witnesses
  confirmed by director).
refuted: none filed as lemma (see "Falsified").

## Useful by-products recorded (all claimed)
- c_(n−1,1) ≥ 0 for all graphs (L15a; Astra #3 eq. (8) with equality iff complete or cycle).
- c_(n−2,2) ≥ 0 for all claw-free graphs (L15b; Astra #4 Prop 16, different injection).
- claw-free, α ≤ 3, nets allowed: c_(a,b,c) < 0 ⟹ b − c ≥ 3 and an induced net (L307 §2.5).
- two-part inequality is tight: infinite CN-free α = 3 family with c_(p,q) = 0 (L307 App. A).
- X_G of a CN-free α ≥ 4 graph is a convex combination of X of PCA graphs / α ≤ 3 graphs (L8, L306).

## Priority
Check #1, 01:17–01:32 UTC: conjecture OPEN as far as searchable (arXiv:2612.27462, 16 Dec 2026, says so);
literature/R1-priority-check.md. Astra #1 and #5 (full web access) also report it open as of 21 Dec 2026.
Not searchable from here: citation indexes, MathOverflow, Google Scholar. Check #2 running.

## Queued work (in order)
a. Process referee_alpha3, literature2, cex reports when they return (write reviews/L12.md; copy reports).
b. Launch blind statement-level referee for L13 (give only statements of A, B, Vailaya's theorem and definitions).
c. Blind referee for Astra's α ≥ 4 routes (L300, L303, L305, L306 §6, L307 §3–5) — optional corroboration; and check
   Cao–Yuan–Wang Cor. 9 against the source if any of those is to be relied on (ours, L7, does not need it).
d. Referee packet + final write-up; reviews of L1–L4, L9, L15, L16 if they are to be cited.
e. Open PR for claude/round-1 at session end (do not merge).

## Falsified along the way (do not retry)
- "connected CN-free α ≥ 4 ⇒ PCA": false (8 vertices: 04 14 05 25 16 36 07 27 47).
- "α ≥ 4 ⇒ cyclic partition into cliques with only consecutive adjacency": false (C_29^6).
- per-flip-class orientation inequality: false (kit example); local (even fractional) triangle-invariant-preserving
  map orientations → (2,4) splits fails on the diamond with two leaves (Astra #4).
- L8(a) with a single G′ for all multiplicities: gap (house graph witness) — fixed in rev. 2.
- rooted cut inequality, monotonicity c_(a+1,b−1) ≥ c_(a,b), unit-weight source insertion, equal-share transport,
  log-concavity in a of Σ T(S)T(V∖S) (three-sun: 96² < 150·108).

## Where things are
lemmas/ L1–L16, L300–L307; reviews/ (L5–L8, L10, L11, L14 + referee code); memos/{structural,cert,indep,algebraic,
writeup,astra/R1-full,R2-structural,R3-symfn,R4-bijective,R5-counterexample}; literature/ (R1 check, sources,
vailaya-dependency-notes.md, vailaya-audit/); experiments/.
Scratchpad (temporary, /tmp/claude-0/s/469761105518/scratchpad): cex/, referee_alpha3/, literature2/, collab/ (worktree
of claude/collab-setup).
