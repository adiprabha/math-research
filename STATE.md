# State

**No error in the mathematics has been found in phase 2.** Nothing announced, nothing merged, nothing posted.
(If a check finds an error it is written HERE, above everything else, and the formalization stops.)

Last rewritten: 2026-12-22 08:07 UTC (director). Round 1, phase 2 (hardening + outside-review packet) and the owner's
overnight instruction: (1) Lean formalization of Theorem B and of the assembly, (2) extend the exhaustive checks of
Theorem B past 12 vertices, (3) commit/push at every milestone, both PDFs in the repo, STATE.md rewritten each time.

## Where things stand (read this first)

**Overnight task 1 (Lean): DONE — the formalization did not stall. The full statement is machine-checked:**

    theorem FHM.fhm (V : Type) [Fintype V] [DecidableEq V] (G : SimpleGraph V) :
        ClawFree G → NetFree G → EPositive G        -- lean/FHM/final/FHMFinal.lean

No sorry, no added axiom, no native_decide; axioms [propext, Classical.choice, Quot.sound]. Built from `FHM.theoremA`
(lean/TheoremA), `FHM.conditionalMain` (lean/FHM: Theorem B + assembly, 14 components, all proved) and Vailaya's formal
theorem `ProperCircularArc.pca_graph_epositive_infinite` (third-party library, commit 9c0f9ab).

Evidence (all 22 Dec 2026, all by automated agents, on one machine, one toolchain):
- director's clean build 06:30–06:36 UTC (`lake build` lean/FHM: 8965 jobs; FHMFinal as a single file);
- independent audit 06:37–07:10 UTC (`reviews/lean-fhm-audit.md`, `experiments/lean-full/audit/`): NO loophole, NO
  mismatch. Rebuilt lean/FHM and lean/FHM/final as Lake projects (9003 jobs); third-party library recompiled from a
  fresh clone at 9c0f9ab; second kernel nanoda accepts FHM.fhm with all dependencies (31,931 declarations, no errors);
  leanchecker passed on 77 modules; the auditor proved in Lean (nanoda, 55,089 declarations) that the formal
  definitions are equivalent to the textbook ones and derived the textbook wording: for every finite simple graph with
  no induced K_{1,3} and no induced net, the e-expansion of X_G exists, is unique, and all c_λ ≥ 0
  (`experiments/lean-full/audit/FinalStatement.lean`). Negative controls behave (sorry detected; weakened net breaks
  the proof; dropping either hypothesis is refuted in Lean). Director checked: the 55 audited source files have the
  same SHA-256 as the committed files; read the nanoda logs.
- Note from the audit: `#print axioms` alone can be fooled (a fake proof with the kernel check off shows no axiom);
  nanoda and leanchecker reject it. Cite the second-kernel result, not the axiom list.

WHAT THIS IS NOT: not announced, not posted, not merged; not read by any human; hours old. A kernel does not check
that the formal statement is the conjecture — that now rests on a handful of lines (Mathlib's SimpleGraph, induced
containment, K_{1,3}, esymm, power series; the net's edge list; chromSym as a sum over proper colourings). An outside
reader should start there: `lean/TheoremA/TheoremA/Statement.lean` and `experiments/lean-full/audit/FinalStatement.lean`.
Priority re-check #3 (07:11 UTC, arXiv only, 6 queries): nothing new; arXiv:2612.27462v1 (16 Dec 2026) still says the
conjecture is open. CLAUDE.md rule 5 (full literature re-check incl. sources not reachable here) still applies before
any announcement.

| item | status |
|---|---|
| Manuscript `manuscript/fhm-proof.pdf` (47 pp., version 2) | written; built by `manuscript/assemble.sh`; unchanged tonight |
| Verification report `manuscript/verification-report.pdf` (12 pp.) | built; §7a = the full Lean formalization and its audit; final for tonight |
| Theorem A (α ≤ 3) | machine-checked in Lean (`lean/TheoremA/`), audited (statement, nanoda 20,501 declarations, negative controls) |
| External theorem V (Vailaya) | machine-checked (two kernels, comparator exit 0); statement matched (check 4) |
| Theorem B + assembly | **machine-checked in Lean** (`lean/FHM/`, `FHM.conditionalMain`), audited, second kernel. Also: blind review no break; structural lemmas exhaustive on the whole class for n ≤ 15 (0 failures) |
| Full statement | **machine-checked in Lean** (`FHM.fhm`, `lean/FHM/final/`, manifest committed), audited, second kernel (nanoda 31,931 declarations) |

Weakest remaining links (verification report §10): (1) the formal proof is hours old; three builds and one
independent kernel, all by agents on one machine; (2) fidelity of the formal statement to the conjecture: reduced by
Lean theorems to Mathlib notions plus a few lines, which no human has read; (3) the manuscript's TEXT of Parts A and B
is certified only indirectly — the Lean proofs take different routes in places (report §7, §7a); (4) no human has read
anything; (5) priority search limited to reachable sources.

Surprising and recorded: the four Lean provers for Theorem B each returned within 5 minutes (stage 1 took 15). The
evidence is the compiler, not their reports.

## The seven checks of phase 2

1. Hypothesis audit — PASS. All hypotheses used and needed; first failing steps named for claw, net, α = 4 (Part A),
   K_{1,4}, extended net, α = 3, disconnected (Part B). Defect found: tags/tables incomplete — corrected (manuscript v2).
   `reviews/check1/`, `experiments/check1A`, `check1B`.
2. Lemma-level brute force, new code — PASS, no violation. Part A exhaustive n ≤ 9 (insertion) / n ≤ 10 (Theorem A);
   Part B exhaustive n ≤ 12. Hole: Part A path steps with three peelable pairs (need ≥ 12 vertices) only by a local
   enumeration and a 13-vertex sample (extended in check 7's deep review). `reviews/check2/`, `experiments/check2A`, `check2B`.
3. Planted-error calibration — 8 of 8 planted errors caught (two rounds), 0 false alarms, both reviewers of the real
   manuscript "no gap". WEAK: reviews ran 1.5–4 minutes; plants are local slips; round 1 had a hinting checklist.
   `reviews/check3/`, `experiments/check3/`.
4. Vailaya statement fidelity — PASS, no mismatch; comparator + nanoda ran (exit 0); negative controls rejected.
   verify.sh not run unmodified (blocked host; same pins). `reviews/check4-vailaya-fidelity.md`, `experiments/check4/`.
5. Lean formalization of Theorem A — PASS: complete, no sorry, no added axioms. `lean/TheoremA/` (+REPORT.md),
   `experiments/check5/`. Statement audit + second kernel (nanoda) + negative controls: PASS (`reviews/check5-lean-theoremA-audit.md`).
6. External citations — PASS for the mathematics; bibliographic defects corrected (author initial, conjecture number,
   tagging); unverifiable here: Macdonald's item number, journal numbering of the conjecture. `reviews/check6-citations.md`.
7. Blind review of Theorem B and of the five outside α ≥ 4 routes — PASS (no break in any). `reviews/check7-theoremB.md`,
   `reviews/L300.md, L303.md, L305.md, L306.md, L307.md`. Four outside routes depend on their own α ≤ 3 parts.
   Added: 55-minute blind review of the weighted-insertion section of Part A (v2) with computation up to 20 vertices:
   no break (`reviews/check7-partA-insertion.md`).

## Running now

Nothing. All three overnight tasks are finished (08:1x UTC 22 Dec 2026):
1. Lean: `FHM.fhm` machine-checked and independently audited (above). Did not stall.
2. Exhaustive extension (`reviews/check2/partB-extension.md`, `experiments/check2B-ext/`): C4 lemma, forced closure,
   arc-model lemmas, structure theorem, reduction (a)–(d) on ALL graphs of the class with n = 13, 14, 15
   (227,839 / 1,141,044 / 5,693,496 graphs): 0 failures. n = 13, 14: all numberings, and (a) ⇔ (c) against an independent
   list of PCA graphs. n = 15: one starting point; (a) ⇒ (c) not tested. n = 16: sample only (252,807 graphs).
   Limits: checker = check-2 program + added tests; lists for n = 14, 15 rely on a vertex-deletion lemma proved in the
   report but not separately reviewed. Not extended: averaging identity, reduction (e), recursion, e-positivity.
   F_16 in full would be ≈ 29M graphs, ≈ 8 CPU hours — not run.
3. Everything committed and pushed on claude/round-1; both PDFs in manuscript/.
Also done tonight: deep blind review of the weighted-insertion section (55 min; no break;
`reviews/check7-partA-insertion.md`). Repo fix: `experiments/check2B/` lacked common.h and xg.h — added.

Next steps for the owner (nothing here is urgent, nothing has been announced):
- Read the ~40 lines that define the formal statement (`lean/TheoremA/TheoremA/Statement.lean`) and the auditor's
  textbook form (`experiments/lean-full/audit/FinalStatement.lean`).
- Have a human, or a different toolchain/machine, rebuild `lean/FHM/final` (`lake exe cache get && lake build`).
- Full literature/priority re-check from an unrestricted network before any claim (CLAUDE.md rule 5).
- Decide whether the manuscript should be revised to follow the Lean routes where they are simpler (report §7a).

## If you are resuming with no other context

1. Read PROBLEM.md, this file, the last 40 lines of LOG.md.
2. `git log --oneline | head -20` shows the milestones. Uncommitted agent output may exist under
   `reviews/lean-fhm-audit.md`, `experiments/lean-full/audit/`, `reviews/check2/partB-extension.md`,
   `experiments/check2B-ext/`.
3. Lean toolchain: `B=/tmp/claude-0/s/469761105518/scratchpad/vailaya; export HOME=$B/home MATHLIB_CACHE_DIR=$B/cache
   XDG_CACHE_HOME=$B/cache PATH=$B/lean/bin:$PATH`; a project builds with `.lake/packages` symlinked to
   `$B/build/.lake/packages` (the scratchpad is temporary: on a new machine use `lake exe cache get`).
   Rebuild: `cd lean/FHM && lake build && lake env lean FHM/Audit.lean`; then `lean/FHM/final/` (needs the third-party
   library github.com/goombamaui/ProperCircularArcGraphs at 9c0f9ab; see experiments/lean-full/ for what was run).
4. Rules that still bind: CLAUDE.md; branch `claude/round-1`; PR #2 (draft) and PR #1 exist — never merge; announce and
   post nothing; subagents on Opus; reviewers in fresh contexts; LOG.md append-only with times from `date -u`.
5. Owner's rule for the night: if any check finds an error, stop the formalization, downgrade the affected lemmas
   (and everything depending on them), and put the error at the top of this file.

## Collaboration (unchanged)

Branch `claude/collab-setup`, PR #1 to main (owner merges); protocol in AGENTS.md there. At the start of each round and
when the owner says so: `git fetch origin 'refs/heads/codex/*:refs/remotes/origin/codex/*'` and read
`exchange/TO_CLAUDE.md` (none existed at the start of phase 2). Astra has no repo access; its replies are filed under
memos/astra/. Imports enter as `status: claimed` (Codex → L200+, Astra → L300+); rule 2 before `verified`.
Astra usage is to be conserved: no further Astra prompts unless decisive.

## Lemma status (CLAUDE.md headers)

verified: L5 (averaging), L6(a),(b), L7 (structure α ≥ 4), L8 rev.2 (reduction; (b) conditional on V; phase-2 note:
  the memo's one-line argument for "blow-ups of PCA graphs are PCA" had a gap — repaired proof is manuscript Lemma
  B:lem:pca-blow, reviewed blind), L10, L11, L12 and L14 (Theorem A, two proofs; now also machine-checked),
  L13 (assembly; conditional on V).
claimed (ours): L1, L2, L3, L4, L6(c), L9, L15, L16 (not needed for the result).
claimed (Astra): L300–L308. Their α ≥ 4 routes were reviewed blind in phase 2 (no break), but they stay `claimed`:
  their α ≤ 3 parts were not re-reviewed, and nothing of ours depends on them.
refuted / downgraded in phase 2: none.

## Defects found in phase 2 (all corrected unless stated)

- Manuscript v1: hypothesis tags and tables incomplete; "each use is marked" false (checks 1, 2).
- Front matter: "J. Foley" → A. M. Foley; conjecture number (4.3 ≡ 4.2 of arXiv v1); unlisted uses of [EXT Sym]; uncited
  power-sum expansion in an example; no source for the Lean statement; additivity of the logarithm used silently (check 6).
- Part B: three imprecise sentences (check 7).
- Source memo: blow-up of PCA graphs (see L8 note); old "Lemma 6" listed claw-freeness unnecessarily.
- Not corrected by choice: notation clashes in Part A (s_i, e_i, c, H overloaded); one inaccurate, unused sentence
  ("it need not be good") in the incoming-weight lemma of Part A (deep review).
- Earlier notes said three peelable pairs "first possible at 12 vertices": on a path the first case needs 13 vertices,
  and a three-pair local sum in a good state 16 (deep review). The manuscript does not state a threshold.
- Process defects, recorded in LOG.md: one LOG timestamp written without reading the clock (corrected by an appended
  line); up to 14 agents at once; calibration round 1 instruction contained a hinting checklist (hence round 2).

## Priority / literature (unchanged from phase 1)

Checks #1 and #2 (01:17–02:36 UTC 22 Dec 2026): no prior proof or counterexample found within scope; MathOverflow, Google
Scholar, citation indexes NOT reachable; Brandstädt–Dragan 2003 not read. Refresh before any public claim. Overlaps to
cite: `memos/writeup/PACKET.md` Part 4. By-products (all `claimed`): c_(n−1,1) ≥ 0 is known (Kravitz 2606.10176);
c_(n−2,2) ≥ 0 for claw-free graphs (three proofs, no reference found); the two-part inequality is tight (L307 App. A).

## Falsified along the way (do not retry)

- "connected CN-free α ≥ 4 ⇒ PCA": false (8 vertices: 04 14 05 25 16 36 07 27 47).
- "α ≥ 4 ⇒ cyclic partition into cliques with only consecutive adjacency": false (C_29^6).
- per-flip-class orientation inequality; local triangle-invariant-preserving map orientations → (2,4) splits.
- L8(a) with a single G′ for all multiplicities (house graph) — fixed in rev. 2.
- rooted cut inequality, monotonicity c_(a+1,b−1) ≥ c_(a,b), unit-weight source insertion, equal-share transport,
  log-concavity in a of Σ T(S)T(V∖S).
- "copy an arc and shift it" for blow-ups of PCA graphs without first thickening (fails for point arcs and
  single-point contact).

## Where things are

manuscript/ (sources, both PDFs, CHANGES-part{A,B}-v2.md) · lean/TheoremA/ · lean/FHM/ (FHM/B/*.lean, FHM/Main.lean,
final/FHMFinal.lean, PLAN.md, reports/) · experiments/lean-full/ (build logs) ·
reviews/ (check1/, check2/, check3/, check4-…, check5-…, check6-…, check7-…, L5–L14, L300–L307) ·
experiments/ (check1A, check1B, check2A, check2B, check2B-ext, check3, check4, check5, lean-full) · lemmas/ · memos/ · literature/.
PRs: #2 (claude/round-1 → main, draft), #1 (claude/collab-setup). PR watch: 08:06 UTC check found no comments or reviews on either PR.
