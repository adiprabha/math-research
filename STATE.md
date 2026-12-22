# State

**No error in the mathematics has been found in phase 2.** Nothing announced, nothing merged, nothing posted.
(If a check finds an error it is written HERE, above everything else, and the formalization stops.)

Last rewritten: 2026-12-22 06:12 UTC (director). Round 1, phase 2 (hardening + outside-review packet) and, since
06:00 UTC, the owner's overnight instruction: (1) Lean formalization of Theorem B and of the assembly, (2) extend the
exhaustive checks of Theorem B past 12 vertices, (3) commit/push at every milestone, both PDFs in the repo, STATE.md
rewritten each time.

## Where things stand (read this first)

| item | status |
|---|---|
| Manuscript `manuscript/fhm-proof.pdf` (47 pp., version 2) | written; built from `manuscript/{preamble,front,part-A,part-B}.tex` by `manuscript/assemble.sh` |
| Verification report `manuscript/verification-report.pdf` (10 pp.) | built; rebuilt as the items below finish |
| Theorem A (α ≤ 3) | **machine-checked in Lean** (`lean/TheoremA/`, `FHM.theoremA`, axioms propext / Classical.choice / Quot.sound; director's clean rebuild 05:54 UTC). Independent audit (reviews/check5-lean-theoremA-audit.md): statement matches the manuscript, no escape hatch, nanoda accepts (20,501 declarations), negative controls behave; the bridge to "all c_λ ≥ 0" is also proved in Lean (experiments/check5/Bridge5.lean) |
| External theorem V (Vailaya: PCA graphs are e-positive) | machine-checked (two kernels, comparator run exit 0); statement matched to our use (check 4) |
| Theorem B (connected, α ≥ 4; conditional on V) | NOT machine-checked. Blind review: no break. Exhaustive on all graphs of the class n ≤ 12. Lean formalization: STARTED 06:00 UTC (architecture stage). Extension of exhaustive checks to n = 13/14: RUNNING |
| Assembly (main theorem from A, B, V) | proved in the manuscript; in Lean `conditionalMain_of_alpha_ge_four` reduces it to the α ≥ 4 case; the rest is part of the Theorem B formalization |

Weakest remaining link: Theorem B is not machine-checked (verification report §10).

## The seven checks of phase 2

1. Hypothesis audit — PASS. All hypotheses used and needed; first failing steps named for claw, net, α = 4 (Part A),
   K_{1,4}, extended net, α = 3, disconnected (Part B). Defect found: tags/tables incomplete — corrected (manuscript v2).
   `reviews/check1/`, `experiments/check1A`, `check1B`.
2. Lemma-level brute force, new code — PASS, no violation. Part A exhaustive n ≤ 9 (insertion) / n ≤ 10 (Theorem A);
   Part B exhaustive n ≤ 12. Hole: Part A path steps with three peelable pairs (need ≥ 12 vertices) only by a local
   enumeration and a 13-vertex sample. `reviews/check2/`, `experiments/check2A`, `check2B`.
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

## Running now (background agents; results arrive as hand-backs; all Opus, fresh contexts)

- Deep blind review of the weighted-insertion section of Part A (manuscript v2), 60–75 min brief, with computation in
  the three-peelable-pairs regime → scratchpad `h/deepA/REPORT.md`, to be filed as `reviews/check7-partA-insertion.md`.
- Lean Theorem B, stage 1 (architect): project `lean/FHM/` with Defs, the components as Props, the assembly proved from
  the components, PLAN.md. Stage 2 (after it returns): parallel provers, one component each. Stage 3: `FHM.fhm` on top
  of `Comparator.pca_epositive`; clean rebuild; axiom audit; nanoda.
- Extension of the Part B exhaustive checks to n = 13 (and 14 if practical) → `reviews/check2/partB-extension.md`,
  `experiments/check2B-ext/`.

## If you are resuming with no other context

1. Read PROBLEM.md, this file, the last 40 lines of LOG.md.
2. `git log --oneline | head -20` shows the milestones. Uncommitted agent output may exist under `lean/FHM/`,
   `reviews/check2/partB-extension.md`, `experiments/check2B-ext/`, `reviews/check5-lean-theoremA-audit.md`.
3. Lean toolchain: `B=/tmp/claude-0/s/469761105518/scratchpad/vailaya; export HOME=$B/home MATHLIB_CACHE_DIR=$B/cache
   XDG_CACHE_HOME=$B/cache PATH=$B/lean/bin:$PATH`; a project builds with `.lake/packages` symlinked to
   `$B/build/.lake/packages` (the scratchpad is temporary: on a new machine use `lake exe cache get`).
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
- Not corrected by choice: notation clashes in Part A (s_i, e_i, c, H overloaded).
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

manuscript/ (sources, both PDFs, CHANGES-part{A,B}-v2.md) · lean/TheoremA/ · lean/FHM/ (in progress) ·
reviews/ (check1/, check2/, check3/, check4-…, check5-…, check6-…, check7-…, L5–L14, L300–L307) ·
experiments/ (check1A, check1B, check2A, check2B, check2B-ext, check3, check4, check5) · lemmas/ · memos/ · literature/.
PRs: #2 (claude/round-1 → main, draft), #1 (claude/collab-setup). PR watch check-in scheduled 08:06 UTC.
