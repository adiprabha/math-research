# State

**No error in the mathematics or in the formalization has been found (phase 2, Stage 1, Stage 2).** Nothing announced,
nothing merged, nothing posted. (If a check finds an error it is written HERE, above everything else, and the affected
lemmas are downgraded.)

Last rewritten: 2026-12-22 21:51 UTC (director). **Paper version 5 is finished** (public archive, DOI, archive layout).
Deliverables: `manuscript/fhm-proof.pdf` (referee version, **version 3**, 49 pp., unchanged) ·
`manuscript/fhm-paper.pdf` (paper version 5, 62 pp.; `fhm-paper.tex`; `fhm-paper-arxiv.tar.gz`; change lists
`manuscript/CHANGES-paper-v5.md`, `-v4.md`, `-v3.md`, `-v2.md`) · `PROVENANCE.md` · `manuscript/verification-report.pdf` (17 pp.).

## Paper version 5 (LOG entry of 22 Dec, 21:51 UTC)

- The Lean code is public: DOI 10.5281/zenodo.25544627, Apache 2.0. Its content is `release/fhm-lean/` on branch
  `claude/release-bundle` (ANOTHER SESSION's work; this branch has no `release/`; do not touch `lean/`). The paper uses the
  archive's paths: `TheoremA`, `FHM`, `FHM/final`, `audit/{Bridge5,DefTests,FinalStatement}.lean`. No placeholder is left
  in the PDF.
- The paper's own checks (22 Dec) were made on `lean/` at commit `a49f690` and `experiments/lean-full/audit/`; the
  archive's `.lean` files equal these except one comment in `FHM/FHM/B/Components.lean` (said in Section 19.3).
- Counts: archive procedure = leanchecker on 79 modules (76 + 3 audit), taken from the archive's README and NOT rerun
  by us; 77 (replay of 22 Dec), 79 and 76 (two CI runs of 22 Dec) are kept and labelled as earlier runs.
- Open for the authors (reviewer points not applied): see the end of the review section in `manuscript/CHANGES-paper-v5.md`.
- Version 4 (addresses, final section without placeholder, Limits wording): `manuscript/CHANGES-paper-v4.md`.

## Paper version 3 (LOG entry of 22 Dec, 19:49 UTC)

- The paper no longer has Section 20 or Appendix B; structure: 1-5, Part A (6-11), Part B (12-18), 19 The Lean
  formalization, Appendix A, unnumbered "Use of AI systems" (`manuscript/paper/ai-use.tex`, the owner's text — do not
  reword), References. Removed LaTeX: `manuscript/paper/removed-v3/`.
- (Version 3 had two placeholders; version 4 has only **[ZENODO DOI]**, see above.) Acknowledgements still a `%%%` comment.
- Rules for this paper from now on: no AI/process wording outside the final section; the word "refereed" only there;
  no statement that a human read or checked anything unless the owner supplies it; keep every technical limit in
  Section 19 / Appendix A and every credit to prior work.
- Checks to rerun after any edit: `sh manuscript/assemble-paper.sh` (0 overfull);
  `git show 1f4c26d:manuscript/fhm-paper.tex > OLD; python3 manuscript/paper/check_proof_part_v3.py OLD manuscript/fhm-paper.tex`;
  the keyword search (result of this version: `reviews/paper-v3/keyword-search.txt`).
- Open for the owner: the two placeholders; the final section says the plan of Part B was proposed by the AI systems,
  while PROVENANCE.md (from the records) says the origin of `kit/` is not on record — the owner knows which is right;
  Part 4 of the earlier instruction never arrived.

## Paper version 2 (LOG entries of 22 Dec from 19:04 UTC; superseded in layout by version 3 above)

- What changed: `manuscript/CHANGES-paper-v2.md` (every item, applied or not, with the source it was checked against).
  Authors on the title page: Adithya Prabha and Yash Pattekar (owner's instruction); first-page footnote discloses AI
  production and that no human check is on record. No theorem changed. Four clarifications in the proof text of the
  paper only (remark after the definition of heaps; Lemma `A:lem:paths` now has parts (a), (b); "at least two" in the
  section on the role of the hypotheses; vertex `w` in Step 3 of `B:lem:interval`), applied through
  `manuscript/paper/paper_edits.py` (EDITS_A_V2, rename_vertex_t). fhm-proof stays version 3 and does NOT have them.
- Checks: `reviews/paper-v2/` — item11-thresholds.md (13 and 16 vertices: proved + computed), records-facts.md,
  item15-references.md, part6-review-mathematics.md / -records.md / -layout.md (fresh contexts). Mechanical check:
  `git show 4e2b121:manuscript/fhm-paper.tex > OLD; python3 manuscript/paper/check_proof_part.py OLD manuscript/fhm-paper.tex`
  must print "unlisted differences: 0" (listed: items 5, 6, 7, 8 and one citation of item 15). The last four corrections (after the fourth checker) were not re-checked.
- OPEN, needs the owner:
  1. Item 18: who or what produced `kit/` and the four outside documents; what human review took place; the role of
     each author. The paper still says "a human owner", "the records do not say who or what produced them", "of unknown
     authorship" (Sections 2.7 and 20). Nothing may be invented here.
  2. The owner's message had no Part 4; the final message was to report its outcome.
  3. (DONE) Item 15: the owner allowed math.mit.edu; Stanley 1995 was read (Theorem 2.5; net example p. 187, Fig. 5)
     and is cited directly; `literature/src/paper-v2/stanley95/README.md`. www.ams.org is still not allowed: the
     journal versions of Hikita and Hwang were not seen.
  4. Still open from before: acknowledgements, availability statement, release of the repository (owner's decision).
- Not changed on purpose: spellings "formalisation" (Section 5), "specialisations", "realised" (Part A), because that
  range may differ from the previous version only at the listed items.
- Record corrections: `leanchecker` exhausts memory on the root file TheoremA according to LOG only (no saved output);
  the root file of the third-party library WAS replayed locally (it is the 77th file; 77 = 76 modules with
  declarations + that root); nothing is logged for the root file FHM. The census had one complete implementation; the
  second method is partial at 13 and 14 vertices.

## PART 5 — work for a journal version (deferred by the owner; from section 5 of the outside review; not started)

- Merge Sections 1, 3, 4, 5: state each theorem once; move definitions before the statements; cut the overview to
  what the proofs do not say; shorten Section 2 (related work) to the comparisons that matter.
- Move Section 18 (sharpness examples) next to Theorem B and group the examples; move build details (Appendix A) and
  the process history (Appendix B, most of Section 20) to a supplement.
- Optional named proposition "reduction to proper circular arc graphs": X_G of a connected graph of the class with
  α ≥ 4 is a convex combination of X_H for PCA graphs H (it is what the recursion in Theorem B proves).
- Two diagrams (the arc model example in the overview; Step 2 of the lemma before `B:lem:interval`).
- Three proof simplifications suggested by the review, each to be checked blind before use: Lemma 8.6, Proposition
  15.1, Example 17.3.
- A worked example with three peelable pairs: the 13- and 16-vertex graphs of the review
  (verified in `reviews/paper-v2/item11-thresholds.md`, programs in `experiments/paper-v2/thresholds/`).
- Also from the review, not applied because the owner asked to keep title and layout: a shorter title, renamed
  headings, running heads. Uniform -ize spelling inside Parts A/B belongs here too.
- From the review's section 4 (needs people, not agents): a human reading of Part A's weighted insertion and of
  Part B Sections 14-16; a public, citable archive of the Lean sources and programs.

## Restyle of the paper (LOG entry of 18:33 UTC)

- Build: `sh manuscript/assemble-paper.sh` (amsart; sources `paper/*.tex`, `front.tex` from Definitions on, `part-A.tex`,
  `part-B.tex`). Parts A/B are shared with fhm-proof: `paper/untag.py` drops the blocks between `%%BEGIN-PROOF-ONLY` /
  `%%END-PROOF-ONLY`, prints the hypothesis tags as nothing and turns "(via X: tags)" into "(by X)" or removes it;
  `paper/paper_edits.py` then applies 16 listed rewordings (12 citations, 2 theorem headings, 2 section titles).
  NEVER edit fhm-paper.tex by hand; never change proof wording in the paper only, except through that list.
- Structure now: abstract, contents, 1 Introduction, 2 Background, 3 Overview, 4 Statements (`paper/statements.tex`),
  5 Definitions, Part A (6-11), Part B (12-18), 19 The Lean formalization, 20 How this work was produced,
  Appendix A (details of the formal verification), Appendix B (record of the process), References. (At that time:) author line and
  acknowledgements are blank placeholders (comment lines `%%%` in the .tex). Title is neutral; the owner may change it.
- (Restyle, 18:33) Checked: one fresh Opus proofreader compared Definitions + Parts A/B with fhm-proof by program — no unintended
  difference; Theorems 4.1-4.3 identical (`reviews/paper/restyle-proofread.md`). Its fixes were applied.
  NOT re-reviewed: the 16 rewordings (director's line diff only); the new summary paragraph Section 19.3.
- The mathematics, the lemma statuses and fhm-proof are unchanged.

## Stage 1 — outcome (details: LOG.md entries 16:31, 16:57, 17:3x, 17:5x UTC; verification report §11)

| item | outcome |
|---|---|
| 1 / A. File attachments | DONE: reviews/outside/{FHM-referee-report.pdf, FHM-referee-tests.zip, FHM-Lean-Statement-Audit.md}, literature/outside-priority-search-2026-12-22.md |
| 2. Referee's defects against the source | `reviews/outside/referee-report-check.md`: all 10 items real as wording/presentation defects; no statement wrong. Two in proofs (Lemma 13.2 Step 5: image of a walk is not a walk; Lemma 6.15 Step 1: "it need not be good" inaccurate and unused); repairs correct; Lean relies on neither sentence |
| 3. Manuscript fixed | **version 3**, change list `manuscript/CHANGES-v3.md` (20 items; no statement changed). Fresh blind review of nine changed passages: no error (`reviews/check8-v3-repairs.md`); later small additions not re-reviewed |
| 4. Referee's test archive | 12/12 programs pass, 12/12 outputs byte-identical (`experiments/outside-referee/`) |
| 5. Lemma 12.5 Step 2, one more blind review | no error (`reviews/check7-lemma12.5-step2.md`) |
| 6. LOG + verification report | done (report §11 = `manuscript/vr-stage1.tex`, rows S1–S9 + errata to §§0–10) |
| B. Statement audit | `reviews/outside/statement-audit-check.md`: every finding confirmed; IsExpansion / C8 / P7 located (experiments/lean-full/audit/Bridge5.lean l.18, DefTests.lean l.75–76) and mean what was assumed |
| C. Priority search | `literature/R3-outside-search-check.md`, `literature/R3-verified-citations.md`: no priority-relevant claim wrong; Brandstädt–Dragan 2003 and Nobili–Sassano read; relation to Theorem B stated; closest earlier work found (below) |
| D. CI workflow | `.github/workflows/lean.yml` (push to claude/round-1 + manual). Run 1 https://github.com/adiprabha/math-research/actions/runs/51113947974 FAILED for a resource reason (builds + axiom check passed; runner shut down in leanchecker on the import-only root file `TheoremA`, out of memory; reproduced locally). Workflow fixed. **Run 2 SUCCESS**: https://github.com/adiprabha/math-research/actions/runs/51125069747 (commit a49f690): three builds, axioms of FHM.fhm exactly [propext, Classical.choice, Quot.sound], leanchecker ok on 76/76 modules. Logs: `experiments/ci/`. Manual trigger not exercised (button needs the workflow on the default branch) |

**Findings that change what may be claimed (not errors in proofs):**
- The averaging identity (manuscript Theorem 10.1) is KNOWN in substance: Guay-Paquet arXiv:1306.2400 Props 3.1/4.1;
  Crew–Haithcock–Reynes–Spirkl arXiv:2209.14176 §5.3 via Cor. 26. The plan of Part B (induced C4 → homogeneous pair of
  cliques → averaging) is Crew et al.'s (Lemma 28 for (3+1)-free posets; §6 suggests the extension).
- "(b) ⇒ (a)" of the structure theorem is close to a Chudnovsky–Seymour theorem (seen only as quoted in King–Reed
  arXiv:1102.0805 Thm 4): connected quasi-line, no nonlinear (= crossing) homogeneous pair of cliques ⇒ circular
  interval (= PCA) or composition of linear interval strips; our class is quasi-line (Nobili–Sassano Lemma 4.2).
  Equivalence (a)⇔(b)⇔(c) not found in the literature consulted.
- The owner-supplied starting archive `kit/` (unknown authorship) already contained the plan of Part B incl. the use of
  Vailaya's theorem, the averaging identity, the two-part reduction and the suggestion of heaps. The paper says so.
- `memos/writeup/PACKET.md` Part 4 is superseded and has errors (see LOG 16:57). Use the two R3 files instead.
- Errata to the verification report §§0–10 (void negative control; unlogged leanchecker rejection; line count; others)
  are listed in vr-stage1.tex. The calibration reviewers (check 3) had missed the two faulty sentences.

## Stage 2 — outcome

`manuscript/fhm-paper.tex/.pdf` is built by `sh manuscript/assemble-paper.sh` from `manuscript/paper/*.tex` (abstract +
introduction, related work, overview, Lean section, how-produced, bibliography of 39 entries taken from verified
records) + front.tex (from "Statements"; the %%BEGIN/END-PROOF-ONLY block removed) + part-A.tex + part-B.tex — the proof
text is identical to fhm-proof v3. Title carries the condition; author line and acknowledgements blank (owner). The
script also packs `fhm-paper-arxiv.tar.gz` (single .tex; tested from an empty directory).
Three fresh reviews of the draft (`reviews/paper/`, RESPONSE.md): no error in any theorem, proof, number or quotation;
their corrections to the new sections were applied and NOT reviewed again.
Open points for the owner: author line, acknowledgements, availability statement (the paper now says the repository is
private); whether to name the AI systems as the paper does (Claude; "ChatGPT Astra Pro"; "Codex" produced nothing on
record); who or what produced `kit/` and the three outside documents is not on record; title wording.
BEFORE ANY ANNOUNCEMENT OR SUBMISSION: CLAUDE.md rule 5 (full literature re-check from an unrestricted network), and a
human reading of the proofs — no human has read or checked anything as far as the records show.

## Where the result stands (unchanged since 08:07 UTC except as noted)

    theorem FHM.fhm (V : Type) [Fintype V] [DecidableEq V] (G : SimpleGraph V) :
        ClawFree G → NetFree G → EPositive G        -- lean/FHM/final/FHMFinal.lean

No sorry, no added axiom, no native_decide; axioms [propext, Classical.choice, Quot.sound]. Built from `FHM.theoremA`
(lean/TheoremA), `FHM.conditionalMain` (lean/FHM) and Vailaya's formal theorem
`ProperCircularArc.pca_graph_epositive_infinite` (third-party library, commit 9c0f9ab; NOT ours). Evidence: three
builds and an independent audit on one machine on 22 Dec (reviews/lean-fhm-audit.md; nanoda 31,931 declarations;
leanchecker 77 files = 76 modules with declarations + the library's root file; textbook form derived in Lean, 55,089 declarations), all by automated agents; plus the CI
build above on a GitHub-hosted machine (run 2). Written proof: `manuscript/fhm-proof.pdf` v3, conditional on Vailaya's preprint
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

## Running now (19:20 UTC)

Nothing. PR #1 and #2 remain subscribed (events arrive as PR activity); never merge either.

## If you are resuming with no other context

1. Read PROBLEM.md, this file, the last 25 lines of LOG.md. `git log --oneline | head -20` shows the milestones.
2. Rebuild documents: `cd manuscript && sh assemble.sh` (fhm-proof), `sh assemble-paper.sh` (paper + archive),
   `pdflatex verification-report.tex` twice. Remove aux/log/out files; check 0 overfull lines.
3. Lean locally: `. experiments/lean-full/audit/env.sh` (scratchpad paths; temporary). On a new machine:
   `cd lean/FHM/final && lake exe cache get && lake build`; the workflow file shows every step. Do NOT call
   `leanchecker` on the import-only root file TheoremA: according to LOG it exhausts memory (FHM: not tried on record;
   the library's root was replayed locally).
4. Rules that still bind: CLAUDE.md; branch `claude/round-1`; PR #2 (draft) and PR #1 exist — never merge; announce and
   post nothing; subagents on Opus; reviewers in fresh contexts; LOG.md append-only with times from `date -u`; commit
   and push after each stage; rewrite this file each time. A push that does not touch lean/ or the workflow may carry
   `[skip ci]`; a push that does must not.
5. If any check finds a real error: stop, downgrade the affected lemmas and everything depending on them, put the error
   at the top of this file.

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
.github/workflows/lean.yml · reviews/ (outside/, paper/, check1/ … check8-…, L5–L14, L300–L307, lean-fhm-audit.md) ·
experiments/ (check1A … check5, check2B-ext, lean-full, outside-referee, outside-statement-audit, ci) · literature/
(R1–R3 files, outside-priority-search-2026-12-22.md, src/) · lemmas/ · memos/ · kit/.
PRs: #2 (claude/round-1 → main, draft), #1 (claude/collab-setup); both watched; never merge.
