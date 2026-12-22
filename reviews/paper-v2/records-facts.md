# Facts from the primary records, for the revision of fhm-paper

Auditor: subagent, 22 Dec 2026. Read-only on the repository, no network, no Lean, no long computation.
HEAD at audit: 4e2b121. Paths are relative to /home/user/math-research. "l." = line.
Paper text is `manuscript/paper/produced.tex` and `lean-details.tex` as they stood in HEAD.

## A. Module counts

| Group | 77 (local) | 76 (CI run 2) |
|---|---|---|
| TheoremA.* | 18 | 18 |
| FHM.* (21 FHM.B.* + FHM.Main) | 22 | 22 |
| ProperCircularArc.* submodules | 35 | 35 |
| root `ProperCircularArc` (imports only) | 1 | 0 |
| FHMFinal | 1 | 1 |
| roots `TheoremA`, `FHM` (imports only) | not included | not included |
| Total | 77 | 76 |

- 77: `experiments/lean-full/audit/leanchecker.log` l.1-77, all rc=0: TheoremA l.1-18, FHM l.19-40, ProperCircularArc submodules l.41-75, root ProperCircularArc l.76, FHMFinal l.77.
- 76: `experiments/ci/run-51125069747-job.log` l.1242-1244 (three roots "contains only imports: not passed to leanchecker"), l.1245 (count 76), l.1247-1322 (76 "ok"). Same set in the local run of the corrected step, `experiments/ci/leanchecker-step-local.log` l.1-4, 6-81.
- Set difference, computed by script: 77 minus 76 = {ProperCircularArc}; 76 minus 77 = empty.
- CI run 1 listed 79 = 76 + 3 roots and was shut down before any module was reported (`experiments/ci/run-51113947974-job.log` l.1235 for the shutdown). So the CI exclusion of three files is 79 -> 76, not 77 -> 74.
- **Does 36 include the library root? Yes**: 35 submodules + root.
- So both runs replayed the same 76 modules with content; the local run also replayed one import-only root. "All 77 modules of the four code bases" (`lean-details.tex` l.20) is imprecise: the import-only roots TheoremA and FHM were never replayed successfully.

Tree cross-check: `lean/TheoremA` 21 .lean files = 18 modules + root TheoremA.lean + TheoremA/Audit.lean + bridge/Bridge.lean. `lean/FHM` without final/ 24 = 22 modules + root FHM.lean + FHM/Audit.lean. `lean/FHM/final` 2 = FHMFinal.lean + Audit.lean. Audit and Bridge files are in neither count. The third-party library is not in the repo; `experiments/lean-full/audit/thirdparty-sources.sha256` lists 36 files (root + 35), the same names as in the log.

Conflicts between records:
- LOG l.236 says the root files were not in the list of 77. False for ProperCircularArc (leanchecker.log l.76, rc=0).
- STATE says calling leanchecker on the roots (TheoremA, FHM, ProperCircularArc) exhausts memory. The log shows this only for TheoremA (LOG l.236: over 13 GB, rc 137); ProperCircularArc passed locally; no log for FHM.
- `lean-details.tex` l.49-50 ("the same call exhausts the memory of our own machine") is therefore right for root TheoremA only.

## B. Axiom report

Exact output: `'FHM.fhm' depends on axioms: [propext, Classical.choice, Quot.sound]`

| Where | Kind |
|---|---|
| `experiments/lean-full/director-final-audit.log:14` | local, 06:36 UTC |
| `experiments/lean-full/audit/build-final.log:554` | local, auditor's lake build |
| `experiments/outside-statement-audit/StatementAuditExtra.log:29` | local |
| `experiments/ci/run-51113947974-job.log:1201`, `:1205` | CI run 1, commit 32bb105 (the run failed later, in leanchecker) |
| `experiments/ci/run-51125069747-job.log:1185`, `:1189` | CI run 2, green |

(l.1178 and l.1162 of the two CI logs are the script text, not output.) Negative control with a planted sorry: `experiments/lean-full/audit/neg1-final.log:1` shows sorryAx.
Second kernel: `experiments/lean-full/audit/nanoda-fhm.log:106` "Checked 31931 declarations with no errors"; textbook form `nanoda-textbook.log:146`, 55089. Nanoda was run locally only.

Commits:
- lean/ last changed: **0a09c2304e33e2fc3992a2a8b39d3569c5cbf7c9** (22 Dec 2026 07:11:57 UTC), which only added `lean/FHM/final/lake-manifest.json`. Last change to a .lean file under lean/FHM/final: 5e65eed (06:36:34 UTC).
- CI run 2: **a49f69021dd3cbd0b444d3400643da72cf5abe94** (run log l.95, 97, 109).
- `git diff a49f690 HEAD -- lean .github` is empty: identical to HEAD. `git diff 5e65eed a49f690 -- lean` shows only the manifest. All 55 entries of `experiments/lean-full/audit/sources.sha256` match the present files.

Pins:

| Item | Revision | Where |
|---|---|---|
| Lean | leanprover/lean4:v4.34.0 (293d5d0c0c3f3dded4688b3ccd6a33939ac5102b) | `lean/{TheoremA,FHM,FHM/final}/lean-toolchain`; CI log l.148 |
| Mathlib | 5ed2965256430c3649e86755f9576b54eca72435 | `lean/TheoremA/lake-manifest.json:8`, `lean/FHM/lake-manifest.json:10`, `lean/FHM/final/lake-manifest.json:25` |
| ProperCircularArc (goombamaui/ProperCircularArcGraphs) | 9c0f9ab3b479150f811577d9d851c03d122e938f | `lean/FHM/final/lake-manifest.json:8`, `lean/FHM/final/lakefile.toml` |

CI run 2 build jobs: 8943 / 8965 / 9003 (l.389, 472, 1157).

## C. Computational checks

F = connected claw-free net-free, alpha >= 4. K3 = claw-free net-free, alpha <= 3, **connected or not**.
Every list has one graph per isomorphism class unless stated. "From log" = saved program output exists. "Summary only" = no primary record found; the number stands in a report.
The programs behind most reports are filed, so a summary-only item can be re-run; I did not re-run any.

### C1. Claims in the paper

| # | Statement | Class and bounds | Graphs | Coverage | Generator / script | Output | Source |
|---|---|---|---|---|---|---|---|
| 1 | Theorem A, by direct expansion | K3, n<=10 | 28,885 (348 for n<=7; 939; 4,259; 23,339) | complete | nauty-geng filtered by classcount; `experiments/check2A/check.cpp` | `experiments/check2A/log_all_le7.txt`, `log_class8.txt`, `log_class9_static.txt`, `log_class10_thmA.txt` | from log |
| 2 | Weighted insertion: every (b,d), start, path, target | K3, n<=9 | 5,546 | complete; at n=9 1,432,322 starts, 3,579,559 paths, 51,297,732 targets | same | `log_all_le7.txt`, `log_class8.txt`, `log_class9_insertion_aa.txt` + `_ab.txt` (halves of 2,130 + 2,129) | from log |
| 3 | C4 lemma, forced closure, arc-model lemmas, structure theorem, reduction (a)-(d) | F, n=7..12 | 3, 34, 242, 1,510, 8,437, 44,704 | complete n<=11; **n=12 with one starting point of the cyclic numbering** | own one-vertex extension with nauty canonical forms, compared with geng for n<=10; `experiments/check2B/` | `r_fam*.tsv`, `r12_0..7.tsv` | from log |
| 4 | same | F, n=13, 14 | 227,839; 1,141,044 | complete, all rotations | `experiments/check2B-ext/` (check3.cpp = check2.cpp + tests; gen3.cpp) | `table13.tsv`, `table14.tsv`, `run13.log`, `run14.log`, "FAILURES: 0" | from log |
| 5 | same | F, n=15 | 5,693,496 | **reduced**: one starting point; **(a)=>(c) not tested**, so (a)=>(b) not tested directly either | same, flags `-one -red` in `lane2.sh`, `lane4.sh` | `table15.tsv`, `run15.log`, `run15b.log` | from log |
| 6 | Blow-up lemma for PCA graphs | 1,500 random rational models, 3,347 twin steps; about 32,000 blow-ups looked up in a PCA list | - | **sample** | `experiments/check2B/py_checks.py`, seed 7 | none | summary only (`reviews/check2/partB-bruteforce.md`) |
| 7 | Reduction (e) | all graphs n<=7, all crossings, mu=1 and 3 random mu; F bases n=8..11, sampled mu, total <=13 | - | **sample** in mu | `experiments/check2B/redany.cpp`, `red.cpp` | none | summary only |
| 8 | Recursion of Theorem B | all non-PCA bases of F, n=8..11, random mu, total <=13, depth <=3 | 3, 39, 352, 2,555 | **sample** in mu | `experiments/check2B/red.cpp` | none; a separate reviewer's run for n=8..10 is in `reviews/code_L13/main.log` | summary only; n<=10 also from log |
| 9 | Averaging identity | all graphs n<=7, all labelled pairs: 75,581 instances; n=8 only pairs with smaller side >=2: 25,553 | - | complete n<=7; **part of n=8** | geng; `experiments/check2B/avg.cpp` | none | **summary only** |
| 10 | Conjecture, no negative coefficient, method A | connected, claw-free, net-free, **alpha>=3**, n<=14 | 18,387,659 at n=14; 2,085,204 at n=13 | complete | own vertex extension; `memos/cex/src/` | `memos/cex/res/n5..n11.txt`, `n12A.txt:4`, `n13A.txt:17`, `n14A.txt:142` | from log |
| 11 | Same, method B, and agreement with A | same class | all n<=12; **n=13 every 40th (52,131)**; n=14 every 300th (61,293) | **reduced at 13 and 14** | same | `memos/cex/res/n12AB.txt`, `n13AB_s40.txt`, `n14AB_s300.txt`; mismatches 0 | from log |
| 12 | Three peelable pairs after a move first at 13 vertices | hand argument | - | not an exhaustive result | `reviews/check7-partA-insertion.md` l.15-17; LOG l.189 | witnesses in the logs of C2 row 3 | see note |
| 13 | Outside referee's 12 programs re-run | as in their README | - | their own bounds, not reviewed | `experiments/outside-referee/` | `run-all.log` (12 of 12 pass), `rerun/*.txt` | from log |

Notes.
- Row 2: 5,546 = 348 + 939 + 4,259 non-empty graphs. No path at n<=9 has a step with three peelable pairs.
- Row 3-5: the n=15 lists. Lists for 14 and 15 rest on the deletion lemma in `reviews/check2/partB-extension.md` l.37-43 (if G is in F and |G|>=11, some G-v is in F). It is proved there and was not reviewed separately. Lists to n=13 were also derived without it (`L13.log:16`). The PCA comparison (a)<=>(c) used independent lists at 13 and 14 (`pcacmp.log`, 0 violations). At n=15, (c)=>(a) and (b)<=>(c) were tested.
- n=16: a sample of 252,807 graphs, all F-extensions of 5,000 random members at n=15, not uniform (`S16.log`, `table16s.tsv`).
- Row 9: other evidence with saved output: `experiments/check_L5_averaging.out` (400 random instances), and the outside referee's `averaging.txt` (218,840 cases, n<=8 with <=3 outside vertices).
- Row 10: the agent was stopped, no report, code not reviewed (`memos/cex/README.md` l.3-4). n=15 is incomplete (503,823 sparse graphs). alpha<=2 is not covered here. Class counts agree with Astra #5's (its zip, results/14.*.count, sums to 18,387,659), whose census was not re-run. A separate Astra #1 census of all connected class graphs n<=13 (24,638,648) was re-run by the director: `memos/astra/R1-full/verify13.director.out`.
- Row 12, thresholds. The review says: "k=3 on a path needs n>=13 (first (b,d)=(4,5)), and a p=3 local sum in a good state needs n>=16 ((5,6)), not 12". So: three pairs **after** a move, 13; three pairs **before** the next move, 16. Reason: three pairs plus a sink in each heap give at least 4 pairs (8 vertices), the heap of single vertices needs at least 5, giving 13; a further move needs one more disjoint stable triple, giving 16. This is a hand argument; the exhaustive run reaches only n=9, and shows no such step there. The paper's "first occur on a path at 13 vertices" is right for after a move only. Older records say 12 (`reviews/check2/partA-bruteforce.md` l.27, STATE); superseded.

### C2. Further claims, verification report only

| # | Statement | Class and bounds | Coverage | Script / output | Source |
|---|---|---|---|---|---|
| 1 | Static lemmas of Part A | K3, n<=9 | complete; 276,079,516 states at n=8,9 | `experiments/check2A/log_class*_static.txt` | from log |
| 2 | Local-sum lemma, p=3 | 92,199 labelled 12-vertex configurations | complete **as modelled by the checker**; the modelling was not reviewed | `log_local3.txt:2-3` | from log |
| 3 | Insertion at n=13 | 40 graphs, seed 7; 27,959 starts, 80,510 targets; 637 k=3 steps | **sample** | `ext13.py`; `log_sampled13_b{3,4,5}.txt` | from log |
| 4 | Heap proposition | 1,500 random + 1,880 small systems (the small ones exhaustive within their bounds) | **sample** | `algebra.py`; `log_algebra.txt` | from log |
| 5 | 55-minute review: insertion n<=9 (5,543 graphs, n=3..9); n=10 for (b,d)=(3,4),(4,2) only; n=13, (4,5): 2,809 graphs, 250,872 k=3 steps; n=16, (5,6): 27 graphs, 48,924 p=3 sums | as listed; n=11 not covered, n=12 and n>=14 partial | code in `reviews/code_check7A/`; the logs its report names are not filed | **summary only** |
| 6 | Hypothesis necessity | Part A: n<=8 violating one hypothesis, n=9 claw graphs every 8th only. Part B: n<=9, and n=10 for net and alpha | complete except as listed | `log_all8_static.txt`, `log_one_le8.txt`, `log_one9_sample.txt`; `r_all*.tsv`, `r_cfnet10.tsv` | from log |
| 7 | Reduction (a)-(d) on all graphs | n<=9 | complete | `r_all8.tsv`, `r_all9.tsv` | from log |
| 8 | e-positivity of F | n<=11 | complete | `experiments/check2B/epos.py`; no output | **summary only** |
| 9 | Hypothesis audit, Part A | graphs n<=7 with at most one defect (349 in class incl. empty) | complete | `atlas.txt:1` | from log |
| 10 | Hypothesis audit, Part B | 1,789 graphs of the class, n<=10 | complete | `reviews/check1/partB-hypothesis-audit.md` l.168-176 | **summary only** |
| 11 | Theorem B review | 10,226 graphs n<=11; 4,343 random <=15; 37,067 random averaging instances | first complete, others samples | `reviews/check7-theoremB.md` | **summary only** |
| 12 | Step 2 of the comparison lemma | F, n<=11 (237 / 1,158 / 5,882 graphs) and samples | complete n<=11 | `reviews/check7-lemma12.5-step2.md` | **summary only** |
| 13 | Review of version 3 repairs | 835 connected graphs, 4<=n<=8, 23,460 crossings | complete | `reviews/check8-v3-repairs.md` | **summary only** |

`manuscript/verification-report.tex` l.130-131 says the conjecture was checked for graphs with at most 14 vertices "by two independent implementations (memos/cex)". The logs show connected graphs with alpha>=3, one implementation in full, and its second method on subsets at 13 and 14. The errata in `manuscript/vr-stage1.tex` l.117-118 correct the class.

## D. Codex

- `AGENTS.md` l.9 on origin/claude/collab-setup assigns "OpenAI Codex | computation, counterexample search, independent checks | codex/* branches"; l.42-43 reserve L200-L299.
- `exchange/TO_CODEX.md` and `exchange/REVIEW_REQUESTS.md` (R1-R6) hold requests, all written by Claude; R1-R5 are "open".
- `exchange/TO_CLAUDE.md` l.11: "(no entries yet)". `codex/` contains only README.md.
- No codex/* branch among the locally known remote refs (not re-fetched); no commit by or co-authored with Codex; no lemma L200-L299.
- Commit authors over all refs: Claude 75, Adithya Prabha 2 (scaffold commits 8cd52df, 101ca4d).
- LOG l.21, 53 mention only the set-up and request R6. STATE l.68: "Codex" produced nothing.

Conclusion supported by the records: a role was assigned and no result is recorded. `produced.tex` l.23 is accurate. The records cannot show whether Codex was ever started.

## E. Human involvement and sources

**kit/.** No file names an author or tool.
- `kit/README.md` l.1 "FHM research kit | 21 December 2026"; l.3 "The mathematics in Structural-Route.md is a proposed reduction for audit. It is not a complete proof."
- `kit/Claude-FHM-Prompt.md` l.3 "The working notes in this prompt may be wrong"; section 2 "The initial review ended 21 December 2026. In a previous campaign a solution appeared during a seven-hour run."
- `kit/Structural-Route.md` l.3 "Prepared 21 December 2026. This is a proposed reduction, not a claim to have settled the conjecture".
- LOG l.4 "kit unpacked to kit/ (hypotheses only)". STATE: "owner-supplied starting archive kit/ (unknown authorship)". Committed by Claude, b8a675b.
- Lemma files that credit the kit: L1-L6 (author lines).

**Three outside documents** (referee report with test archive; Lean statement audit; priority search). None names an author or tool. Committed by Claude: 73f0090, 1e8e397, 8373034 ("unverified until checked").
- Referee PDF: header "FHM / REFEREE REPORT"; metadata only Chromium / Skia. P.13 "I did not ... run a proof assistant".
- Priority search: "I found no complete proof...".
- `manuscript/vr-stage1.tex` l.5: "The project records do not say by whom or how they were produced".

**Fourth document**, `reviews/outside/FHM-paper-review.md` (untracked). Title "Revision plan for *e-positivity for claw-free, net-free graphs*". No author named. "I reviewed the text and rendered layout ... I did not independently certify every deduction, rebuild the Lean projects". On the authors: "The PDF does not establish individual roles". It also asks to "Trace the starting archive" and "Arrange a human reading of the final version".

**Astra.** `lemmas/L300.md`-`L308.md`: "ChatGPT Astra Pro (operated by the owner ...)". LOG l.29: the owner had already sent five own prompts to Astra; those prompts are not on file.

**Human reading or checking.** No record of any.
- `manuscript/verification-report.tex` l.43-44 "No human has checked any part of the manuscript"; l.151 "No human has read the manuscript or any report".
- `manuscript/vr-stage1.tex` l.107 "No human has checked any of the above".
- `manuscript/paper/BRIEF.md` l.33: "NO HUMAN has checked the written proofs or the Lean development line by line as far as the project records show".
- Recorded human acts: the owner's instructions, approvals and delivery of documents (LOG l.21, 29, 52, 58-110, 175-179, 223, 241) and the two scaffold commits.
- "Pattekar" occurs in two files only: the fourth document and the working copy of `manuscript/assemble-paper.sh` (edited today, uncommitted). No earlier record states this author's role.

Statements about who produced the kit or the outside documents must come from the owner; nothing in the repository supports one.
