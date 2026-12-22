# State

Round: 1 (in progress, started 2026-12-22 01:16 UTC). Research branch `claude/round-1`.
Collaboration setup: branch `claude/collab-setup`, PR #1 to main (owner merges). Protocol: AGENTS.md there.
Standing instruction: at the start of each round (and when the owner says so) `git fetch origin 'refs/heads/codex/*:refs/remotes/origin/codex/*'`
and read `exchange/TO_CLAUDE.md`. Astra has NO repo access: replies arrive by upload in the chat; the director files
them under memos/astra/ and astra/responses/ (collab branch). Imports enter as `status: claimed`
(Codex → L200+, Astra → L300+), author line names the source; CLAUDE.md rule 2 before `verified`.

## Position at 02:30 UTC 22 Dec 2026 — NOTHING ANNOUNCED
THEOREM A (verified twice, rule 2): every claw-free, net-free graph with independence number ≤ 3 is e-positive.
  Proofs: L14 (memos/indep; reviews/L14.md) and L12 (memos/cert + errata; reviews/L12.md). Clean write-up:
  memos/writeup/alpha3-proof.md.
THEOREM B (verified, CONDITIONAL on V): every CONNECTED claw-free, net-free graph with α ≥ 4, and every clique blow-up
  of one, is e-positive (L5, L6(a),(b), L7, L8 rev.2).
ASSEMBLY L13 (verified as a conditional statement, reviews/L13.md): V ⇒ the Foley–Hoàng–Merkel conjecture.
V = Vailaya, arXiv:2609.33124v3, Thm 21 "every proper circular arc graph is e-positive": unrefereed preprint;
  hand audit by us, no gap (literature/vailaya-audit/AUDIT.md); its Lean formalization BUILT HERE 02:27 UTC — final
  theorem depends only on propext, Classical.choice, Quot.sound (literature/vailaya-audit/lean-build/README.md;
  caveats: prebuilt Mathlib trusted, comparator/nanoda not run).

So every link of "FHM is true" is now either independently reviewed here or machine-checked, modulo the caveats on V.
Exhaustive evidence: no counterexample on ≤ 14 vertices — two independent implementations (ours, memos/cex; Astra #5,
  L307) agree on every class count; n ≤ 13 additionally by Astra #1's program (reproduced here).
Outside referee (Astra #7, not blind) on the α ≤ 3 write-up: no break; two wording defects fixed (memos/astra/R7-referee/).

## Before any claim (none made so far)
 1. Priority re-check #2 (agent running, scratchpad/literature2/) — rule 5. THE remaining gate.
 2. Counterexample engineer: STOPPED 02:36 (by owner/app) without a report; its finished runs are recorded in
    memos/cex/README.md — own code, all connected CN-free α ≥ 3 graphs n ≤ 14 e-positive (18,387,659 at n = 14).
 3. Owner decides what to do with the result (nothing is to be submitted/posted by the director). Packet draft:
    memos/writeup/PACKET.md (statement-only part first). Novelty section to be completed from re-check #2.
 4. Optional hardening: run the repository's comparator (second kernel); clean numbered write-up of Theorem B;
    outside (non-Claude) referee of memos/writeup/alpha3-proof.md — Astra A7 if the owner sends reply #7.
 Not needed for the result but still `claimed`: L1–L4, L6(c), L9, L15, L16.

## Lemma status
verified: L5 (averaging), L6(a),(b), L7 (structure α ≥ 4), L8 rev.2 (reduction; (b) conditional), L10, L11,
  L13 (assembly; conditional on external V),
  L12 (Theorem A, Hall-injection proof; reviews/L12.md), L14 (Theorem A, weighted-insertion proof).
claimed (ours): L1, L2, L3, L4, L6(c), L9, L15, L16.
claimed (Astra, five independent full drafts — all same α ≤ 3 construction, four different α ≥ 4 routes):
  L300/L301 (#2 structural), L302/L303/L304 (#1 full; L304 = exhaustive n ≤ 13, reproduced by director 02:18),
  L305 (#4 bijective; scripts re-run, identical output), L306 (#3 symmetric functions; script not delivered),
  L307 (#5 counterexample: none found; census α ≥ 3 to n = 14; exact-zero family c_(p,q) = 0; two zero witnesses
  confirmed by director), L308 (#7: proof of c_(n−2,2) ≥ 0 for claw-free graphs; + referee report on Theorem A).
refuted: none filed as lemma (see "Falsified").

## Useful by-products recorded (all claimed)
- c_(n−1,1) ≥ 0 for all graphs (L15a) is KNOWN — Kravitz arXiv:2606.10176 (all hooks). Do not claim.
- c_(n−2,2) ≥ 0 for all claw-free graphs (L15b; Astra #4 Prop 16; Astra #7 L308 — three proofs, no reference found).
- claw-free, α ≤ 3, nets allowed: c_(a,b,c) < 0 ⟹ b − c ≥ 3 and an induced net (L307 §2.5).
- two-part inequality is tight: infinite CN-free α = 3 family with c_(p,q) = 0 (L307 App. A).
- X_G of a CN-free α ≥ 4 graph is a convex combination of X of PCA graphs / α ≤ 3 graphs (L8, L306).

## Priority
Check #1, 01:17–01:32 UTC: conjecture OPEN as far as searchable (arXiv:2612.27462, 16 Dec 2026, says so);
literature/R1-priority-check.md. Astra #1 and #5 (full web access) also report it open as of 21 Dec 2026.
Not searchable from here: citation indexes, MathOverflow, Google Scholar. Check #2 running.

## Queued work (in order)
a. Process literature2 (priority re-check #2) and cex reports when they return; complete PACKET.md Part 4.
b. Final session report to the owner; open PR for claude/round-1 (do not merge).
c. Optional: blind referee for Astra's α ≥ 4 routes (L300, L303, L305, L306 §6, L307 §3–5); reviews of L1–L4, L9,
   L15, L16; comparator run; write-up of Theorem B.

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
