# Fact check, range B (title block, abstract, intro paragraphs, "Formalization and provenance" to end)
Mechanical list of changes: work/word.diff (git word diff, -U0); hunks in range are at new.tex l. 38-66, 67-70(toc moved), 92-112, 148-151, 192-194, 2882-2888, 2924, 2933(removed bullet), 2946-2960, 2964, 2989, 2999-3001, 3032, 3034, 3060-3064, 3176, 3237, 3239.

## Title block, footnote, abstract
- Authors: owner instruction only; git authors show "Adithya Prabha" (2 commits) and "Claude"; no record of what the second author did.
- Footnote "no human ... as records show": SUPPORTED. verification-report.tex:43, :151; vr-stage1.tex:107.
- Footnote "the reviews of both were produced by AI systems": OVERSTATED. l.2978 says the records do not say who produced the outside referee report and the statement audit; those are reviews too. Same at l.155 and l.2914.
- Abstract last sentence: SUPPORTED (FHMFinal; library ProperCircularArc).
## Introduction
- a49f690 and axiom line: SUPPORTED. experiments/ci/run-51125069747-job.log:109 (hash), :1185 (line).
- Net expansion: SUPPORTED. hht.pdf p.6, proof of Lemma 3.1, "6e3,2,1 - 6e3,3 + 6e4,1,1 + 12e4,2 + 18e5,1 + 12e6"; Fig. 4 (p.5) shows triangle + 3 pendants labelled "3-sun", "Example from Stanley [9]". Own computation: experiments/check1A/examples.txt:10; memos/cex/controls.txt l.2. Figure values: Section 11 computes both.
## Section 19.3
- Hash, exact line, second machine: SUPPORTED (above). lean/ tree f287e5c identical at a49f690 and HEAD.
- First machine: SUPPORTED. director-final-audit.log:14 (06:36:19 UTC), audit/build-final.log:554 (committed 07:11), a49f690 is 17:36:44. All 55 files of audit/sources.sha256 match HEAD (recomputed). Only lean/FHM/final/lake-manifest.json was added later, so ".lean files" is accurate.
## Section 20
- "Two AI systems contributed, according to the records": OVERSTATED. Records leave author of kit and outside documents open. Codex clause SUPPORTED: AGENTS.md table; exchange/TO_CLAUDE.md "(no entries yet)"; no codex/* branch.
- Theorem A bullet: SUPPORTED. log_class10_thmA.txt (23339), log_class9_static, class8, all_le7 (348): 28885.
- Insertion bullet: numbers SUPPORTED (5546 = 348+939+2130+2129; log_local3.txt 92199; log_sampled13_b4 637; check7-partA-insertion.md 2809, 5+22). "only partial checks: ..." INCOMPLETE: experiments/paper-v2/thresholds/forward.out (10 vertices, 23339 graphs), states3.out (no good state with 3 peelable pairs, n=9..12), and the same reviewer's n=10,12,14-20 runs and his 686988 local configurations.
- Structural bullet: numbers SUPPORTED (partB-bruteforce.md; partB-extension.md; table13-15.tsv headers; S16.log; ST.a=>c in r_fam12.tsv:98; pcacmp.log 13, 14). 16 vertices: MISSING reductions (one starting point, (a)=>(c) untested; run.sh 16 ... -one -red; no PCA list).
- Lemma for lists: SUPPORTED (partB-extension.md "Lemma"); no review found.
- Blow-up lemma: SUPPORTED (py_checks.py `for it in range(1500)`; partB-bruteforce.md); no output found.
- Part (e): OVERSTATED. red.cpp: "if(t==0&&N<=9) all crossings; else reduce(... cs[rng()%cs.size()])": for 8-11 vertices crossings are sampled too.
- Recursion: 2949 = 3+39+352+2555 SUPPORTED; crossings chosen at random at each node (red.cpp rec) not stated: OVERSTATED. Reviewer output reviews/code_L13/main.log SUPPORTED. Depth 3 is the depth observed, not a cap.
- Averaging: WRONG object. avg.cpp counts 75581 under "hypotheses hold" = cliques AND homogeneous AND |A|<=|B|. Not "all labelled pairs of cliques". Program present, no output for these runs. (A separate 400-instance random run has output: experiments/check_L5_averaging.out.)
- Census: SUPPORTED. res/n14A.txt:142; n13AB_s40 step=40; n14AB_s300 step=300; n5..n12AB step=1; mismatches 0; memos/cex/README.md.
- "Computations on samples belong to this group, not to the previous one" (unchanged): now WRONG, since the previous group lists samples.
- "twelve citations ... four later clarifications": SUPPORTED. EDITS_* = 1+6+5 citations, 2 headings, 2 titles; V2 items 5,6,7,8. The pointer to Appendix B is WRONG: appendix does not mention the four clarifications.
- "not seen": Stanley attempt: ScienceDirect captcha page saved (literature/src/paper-v2); refusal of math.mit.edu only in LOG l.244. dfvw-v3 Lemma 2.3 "[31, Theorem 2.5]" SUPPORTED. Vailaya bib [11],[12] match. DOI check: Hikita literature/R3-outside-search-check.md:36; Hwang UNSUPPORTED by a primary record (LOG l.244 only).
- Thresholds: SUPPORTED. witness.out (13: last move peelable=3, deg 4,5; 16: "p before = 3", deg 5,6), states3.out (0 good states n<=12), check7-partA-insertion.md remark 3 (count, both thresholds). "AI agent checked": outputs exist.
- "Three outside documents": WRONG now. reviews/outside/ holds a fourth (review of the paper, 18:43), from which the clarifications come (LOG l.244).
## Appendix A
- 77/76/79/18/22/35/1: SUPPORTED (recount; CI list differs from leanchecker.log only by ProperCircularArc). Audit.lean x3 and Bridge.lean in neither: SUPPORTED.
- "TheoremA, which only imports the other modules of that project": WRONG in detail; it imports TheoremA.Main and TheoremA.Sanity.
- Shutdown during TheoremA: inferred (run-51113947974-job.log:1234 "79", :1235 shutdown, no module line; TheoremA sorts first). Memory exhaustion on own machine: only LOG l.236, no saved output.
- Negative control: SUPPORTED. FinalStatement.lean:111-121; finalstatement.log:18. Modified graph = triangle, two pendants, one isolated vertex. Net satisfies the modified hypothesis not the original; modified graph the reverse: incomparable.
## Appendix B
- Walk item: SUPPORTED (Step 5: "Deleting every term that is equal to its predecessor").
- "exhaustive computations for Part B were extended until 08:05" (unchanged): 15-vertex run is reduced; conflicts with new wording.
## Author line
Misleading now: "Authors and reviewers were instances of the same family of AI systems"; "A human owner" (two named authors, roles unstated).
