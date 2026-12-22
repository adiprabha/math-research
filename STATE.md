# State

**No error in the mathematics or in the formalization has been found (phase 2 and Stage 1).** CI (item D): first run FAILED at 17:31 UTC for a resource reason (leanchecker out of memory on an import-only root file; all builds and the axiom check had passed); workflow fixed, second run https://github.com/adiprabha/math-research/actions/runs/51125069747 started 17:36 UTC — RESULT PENDING. Nothing announced,
nothing merged, nothing posted. (If a check finds an error it is written HERE, above everything else, the affected
lemmas are downgraded, and Stage 2 is not started / its drafts are discarded.)

Last rewritten: 2026-12-22 16:59 UTC (director). Current task (owner, 22 Dec): STAGE 1 = process three outside
review documents (referee report + test archive, Lean statement audit, priority search) and add a CI workflow;
STAGE 2 = publication-style paper `manuscript/fhm-paper.tex/.pdf` + arXiv source archive. Owner's later instruction:
draft Stage 2 sections in parallel while CI runs, but do NOT finalize or build fhm-paper.pdf in the repo until every
Stage 1 item has passed.

## Stage 1 — status (details: LOG.md entry 16:57 UTC; verification report §11 = manuscript/vr-stage1.tex)

| item | status |
|---|---|
| 1 / A. File attachments | DONE: reviews/outside/{FHM-referee-report.pdf, FHM-referee-tests.zip, FHM-Lean-Statement-Audit.md}, literature/outside-priority-search-2026-12-22.md |
| 2. Referee's defects against the source | DONE, `reviews/outside/referee-report-check.md`: all 10 items real as wording/presentation defects; no statement wrong. Two in proofs (Lemma 13.2 Step 5: image of a walk is not a walk; Lemma 6.15 Step 1: "it need not be good" inaccurate and unused); repairs correct; Lean relies on neither sentence |
| 3. Manuscript fixed | DONE: **version 3**, `manuscript/fhm-proof.pdf` (49 pp.), change list `manuscript/CHANGES-v3.md` (15 items). Fresh blind review of the changed passages: no error (`reviews/check8-v3-repairs.md`) |
| 4. Referee's test archive | DONE: 12/12 programs pass, 12/12 outputs byte-identical (`experiments/outside-referee/`) |
| 5. Lemma 12.5 Step 2, one more blind review | DONE: no error (`reviews/check7-lemma12.5-step2.md`) |
| B. Statement audit | DONE, `reviews/outside/statement-audit-check.md`: every finding confirmed; IsExpansion / C8 / P7 located (experiments/lean-full/audit/Bridge5.lean l.18, DefTests.lean l.75–76) and mean what was assumed |
| C. Priority search | DONE, `literature/R3-outside-search-check.md`, `literature/R3-verified-citations.md`: no priority-relevant claim wrong; Brandstädt–Dragan 2003 and Nobili–Sassano read; relation to Theorem B stated; closest earlier work found (below) |
| D. CI workflow | `.github/workflows/lean.yml`. Run 1 (https://github.com/adiprabha/math-research/actions/runs/51113947974): builds of all three projects and the axiom check PASSED; then the runner was shut down in the leanchecker step (out of memory on the import-only root file `TheoremA`; reproduced locally; LOG). Workflow fixed (a49f690). **Run 2 IN PROGRESS** since 17:36 UTC: https://github.com/adiprabha/math-research/actions/runs/51125069747 — check with `gh api repos/adiprabha/math-research/actions/runs/51125069747` |
| 6. LOG + verification report | LOG done; report §11 drafted (`manuscript/vr-stage1.tex`; the macro `\CIresult` in it must be filled with the CI result, then rebuild `verification-report.pdf`: pdflatex twice in manuscript/, remove aux/log/out, check 0 overfull) |

**Findings that change what may be claimed (not errors in proofs):**
- The averaging identity (manuscript Theorem 10.1) is KNOWN in substance: Guay-Paquet arXiv:1306.2400 Props 3.1/4.1;
  Crew–Haithcock–Reynes–Spirkl arXiv:2209.14176 §5.3 via Cor. 26. The plan of Part B (induced C4 → homogeneous pair of
  cliques → averaging) is Crew et al.'s (Lemma 28 for (3+1)-free posets; §6 suggests the extension).
- "(b) ⇒ (a)" of the structure theorem is close to a Chudnovsky–Seymour theorem (seen only as quoted in King–Reed
  arXiv:1102.0805 Thm 4): connected quasi-line, no nonlinear (= crossing) homogeneous pair of cliques ⇒ circular
  interval (= PCA) or composition of linear interval strips; our class is quasi-line (Nobili–Sassano Lemma 4.2). Present
  it as a self-contained sharpening inside the class. Equivalence (a)⇔(b)⇔(c) not found in the literature consulted.
- `memos/writeup/PACKET.md` Part 4 is superseded on these points and has errors (1912.09717 is Li–Yang; Hamel–Hoàng–Tuero
  is not a special case of Theorem A; Stanley 1998 item numbers unconfirmed). Use the two R3 files instead.
- Errata to the verification report (void negative control "HasInduced without injectivity"; unlogged leanchecker
  rejection; line count 5,010; others): listed in vr-stage1.tex.

## Stage 2 — status

Drafts by four fresh agents in `manuscript/paper/` (BRIEF.md, abstract-intro.tex, related.tex, overview.tex, lean.tex,
produced.tex, refs.tex = bibliography built only from verified records). `manuscript/assemble-paper.sh [outdir]`
assembles `fhm-paper.tex` from these + front.tex (from "Statements" on, minus the %%BEGIN/END-PROOF-ONLY block) +
part-A.tex + part-B.tex, compiles, and packs `fhm-paper-arxiv.tar.gz`. Test build in the scratchpad only: 71 pages,
no undefined reference, 2 slightly overfull lines in the Lean section. Three fresh reviewers of the assembled draft are
running (over-claims; citations; overview vs proofs) — reports expected under
/tmp/claude-0/s/469761105518/scratchpad/papertest/{r1,r2/,r3/work}/REPORT.md (scratchpad is temporary). TO DO: apply
their findings; fill `% CI-RESULT` in paper/lean.tex; ONLY AFTER CI HAS PASSED run `sh manuscript/assemble-paper.sh`
(writes manuscript/fhm-paper.tex/.pdf and the archive), file the reviews under reviews/paper/, commit, push.
Open points for the owner in the draft: author line and acknowledgements blank; `% OWNER: confirm availability
statement` in produced.tex; who or what produced `kit/` and the three outside documents is not on record; title.

## Where the result stands (unchanged since 08:07 UTC except as noted)

    theorem FHM.fhm (V : Type) [Fintype V] [DecidableEq V] (G : SimpleGraph V) :
        ClawFree G → NetFree G → EPositive G        -- lean/FHM/final/FHMFinal.lean

No sorry, no added axiom, no native_decide; axioms [propext, Classical.choice, Quot.sound]. Built from `FHM.theoremA`
(lean/TheoremA), `FHM.conditionalMain` (lean/FHM) and Vailaya's formal theorem
`ProperCircularArc.pca_graph_epositive_infinite` (third-party library, commit 9c0f9ab; NOT ours). Evidence: three
builds and an independent audit on one machine on 22 Dec (reviews/lean-fhm-audit.md; nanoda 31,931 declarations;
leanchecker 77 modules; textbook form derived in Lean, 55,089 declarations), all by automated agents; plus the CI run
above once it finishes. Written proof: `manuscript/fhm-proof.pdf` v3, conditional on Vailaya's preprint
(arXiv:2609.33124v3, Lemma 6 + Theorem 21). NOT read by any human as far as the records show; not announced.
Weakest links: verification report §10 and §11 ("Still unchecked").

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

## Running now (16:59 UTC)

- CI run 51113947974 (see table). PR #1 and #2 are subscribed, so CI events arrive as PR activity.
- Three paper reviewers (fresh agents). Nothing else.

## If you are resuming with no other context

1. Read PROBLEM.md, this file, the last 25 lines of LOG.md. `git log --oneline | head -20` shows the milestones.
2. Finish Stage 1 item D: get the CI result (link above). If it FAILED, report the first error; if the failure is a
   real error in the formalization, apply the stop rule (top of this file). If it is an infrastructure problem
   (network, disk, timeout), fix the workflow and re-run; say so honestly.
3. Fill `\CIresult` (manuscript/vr-stage1.tex) and `% CI-RESULT` (manuscript/paper/lean.tex); rebuild the report.
4. Finish Stage 2 as described above. Final message to the owner must give: outcome of each Stage 1 item (1–6, A–D,
   with the Actions result and link), any error found, the list of manuscript changes, and the paths
   manuscript/fhm-proof.pdf, manuscript/fhm-paper.pdf, manuscript/verification-report.pdf, the arXiv archive.
5. Lean toolchain locally: `. experiments/lean-full/audit/env.sh` (scratchpad paths; temporary). On a new machine:
   `cd lean/FHM/final && lake exe cache get && lake build` (the workflow file shows every step).
6. Rules that still bind: CLAUDE.md; branch `claude/round-1`; PR #2 (draft) and PR #1 exist — never merge; announce and
   post nothing; subagents on Opus; reviewers in fresh contexts; LOG.md append-only with times from `date -u`; commit
   and push after each stage; rewrite this file each time. Commit messages of documentation-only pushes may carry
   `[skip ci]` to avoid a redundant 40-minute build; the final push must not.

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
- Not corrected by choice: notation clashes in Part A (s_i, e_i, c, H overloaded). The inaccurate, unused sentence
  ("it need not be good") in the incoming-weight lemma of Part A was corrected in manuscript version 3.
- Earlier notes said three peelable pairs "first possible at 12 vertices": on a path the first case needs 13 vertices,
  and a three-pair local sum in a good state 16 (deep review). The manuscript does not state a threshold.
- Process defects, recorded in LOG.md: one LOG timestamp written without reading the clock (corrected by an appended
  line); up to 14 agents at once; calibration round 1 instruction contained a hinting checklist (hence round 2).

## Priority / literature (phase 1; superseded where the Stage 1 section above says so)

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

manuscript/ (front.tex, part-A.tex, part-B.tex, assemble.sh → fhm-proof.tex/.pdf v3; CHANGES-v3.md; verification-report.tex
+ vr-*.tex → verification-report.pdf; paper/ + assemble-paper.sh → fhm-paper.*) · lean/TheoremA/ · lean/FHM/ (+ final/) ·
.github/workflows/lean.yml · reviews/ (outside/, check1/ … check8-…, L5–L14, L300–L307, lean-fhm-audit.md) ·
experiments/ (check1A … check5, check2B-ext, lean-full, outside-referee, outside-statement-audit) · literature/
(R1–R3 files, outside-priority-search-2026-12-22.md, src/) · lemmas/ · memos/ · kit/.
PRs: #2 (claude/round-1 → main, draft), #1 (claude/collab-setup); both watched; never merge.
