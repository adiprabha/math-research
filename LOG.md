# Log

- 2026-12-21: repo scaffolded. No research yet.
- 2026-12-22 (round 1, started 01:16 UTC): kit unpacked to kit/ (hypotheses only). Director baseline checker
  experiments/csf_baseline.py (stable partitions → m → e, exact). Controls ok. Identities L1–L3 exhaustively exact on
  all labeled graphs n ≤ 6. L5 averaging identity exact on 400 random instances. Lemma files L1–L6, L9 written (claimed).
  Workers launched: literature referee, structural, algebraic, counterexample, independent-α=3 (all blind, Opus).
  - 01:17–01:32 UTC priority check #1 (literature/R1-priority-check.md): no proof/counterexample/announcement found;
    arXiv:2612.27462v1 (16 Dec 2026) says FHM "remains open". Not checkable from here: citation indexes, MathOverflow,
    aiXiv/SymCat/Hexagon (hosts blocked). Vailaya Thm 21 = all proper circular arc graphs (standard def.) e-positive.
    No published "CN-free α≥4 ⇒ fuzzy circular interval/PCA" theorem found; Nobili–Sassano give only
    square-semi-homogeneous clique strips for G−X and assume twin-free. L1(b) is known (Sagan–Tom alpha-omega lemma).
  - Director experiment: L(K6) (15 vertices, CN-free, α=3, complement of GQ(2,2)) and ALL its 2^15 induced subgraphs:
    114,688 two-part coefficients, none negative (5,224 zero) ⇒ by L2 all are e-positive [conditional on L2,L3 claimed].
  - 01:36 UTC structural worker memo (memos/structural/MEMO.md): claims L7/L8 — connected CN-free α≥4: PCA ⟺ no crossing
    homogeneous pair ⟺ all C4 dominating; with L5 averaging and Vailaya Thm 21, all CN-free α≥4 graphs e-positive
    (conditional). Machine-checked n ≤ 13. Kit claim "α≥4 extremal graph is PCA via Nobili–Sassano interface" not needed.
    FALSE statements found: "α≥4 ⇒ PCA" (8-vertex witness), "consecutive-clique cyclic partition exists" (C_29^6).
  - Director: Schläfli graph (27 vertices, CN-free, α=3) — two-part coefficients of G and of 5,605 random induced
    subgraphs (34,765 coefficients): none negative (experiments/schlafli_sample.summary). Exact 128-bit C code.
  - 01:40 UTC owner addendum: collaborators Codex + Astra Pro. Branch claude/collab-setup (from main) with AGENTS.md,
    exchange/, astra/, codex/, kit/; PR https://github.com/adiprabha/math-research/pull/1 (owner merges).
    Standing instruction: at the start of each round fetch codex/* and read exchange/TO_CLAUDE.md.
  - 01:43 UTC certificate worker memo (memos/cert/MEMO.md): CLAIMS a full proof that every CN-free graph with α ≤ 3 is
    e-positive (L10–L12): linked-pair lemmas on 4/6/8 vertices + heaps of pairs and "blocks" give c_(b,b) ≥ 0;
    Hall-matching injections give c_(b+c,b) ≥ 0. Director independently re-checked the three local lemmas on all
    9/71/939 CN-free α≤3 graphs with 4/6/8 vertices (experiments/check_gamma.py): pass. With L8 this would give FHM
    conditional on Vailaya (L13). NOTHING VERIFIED YET: referees being launched; priority re-check required first.
  - 01:50 UTC owner had already sent five own prompts to Astra; added astra/requests/A7 (statement-only referee packet for L10–L12) and A7b (proof text) to claude/collab-setup at owner's request.
  - 01:52 UTC referee report on L5/L7/L8 (reviews/L7.md, code in reviews/code_L7_L8/): L7 no break (own enumeration
    of all connected CN-free graphs n ≤ 11, 10,226 with α≥4; line-by-line check); L5 no break; L8(a) GAP as written
    (single G' for all m; exact witness: house, m=(3,0,1,1,1)) — corrected to G'/G'' by smaller side (L8 rev.2);
    L8(b) no break (conditional on Vailaya). Status: L5, L7, L8(a'),(b) verified. L8(c) not reviewed (lives in L13).
  - 01:55 UTC independent α=3 worker memo (memos/indep/MEMO.md): second blind proof of the α≤3 theorem, same
    commutation rule on pairs, weighted insertion instead of injections. Filed as L14 (claimed).
    Failed routes it reports: rooted cut inequality t(G,v) ≤ Σ_{A∋v} t(A)T(V−A) (false: P3, middle vertex, a=1);
    monotonicity c_(a+1,b−1) ≥ c_(a,b) (false on paths); unit-weight insertion (not injective).
  - 02:01 UTC algebraic worker memo (memos/algebraic/MEMO.md): re-derives L1–L3 independently (checked on all 1252
    graphs n ≤ 7); L15 (claimed): c_(n−1,1) ≥ 0 all graphs, c_(n−2,2) ≥ 0 all claw-free graphs (injection);
    L16 (claimed): sink-deletion recurrence ⇒ one-size base criterion; exact bases give b=3,4 for CN-free α≤3;
    exact check: all CN-free α≤3 graphs with n ≤ 12 e-positive.
    Failed there: equal-share transport over non-edges (DEk, (3,2), slack −4); bounded-radius reorientation for b=3
    (GCQees, n=8); base of the recurrence at |K| = 3b−2 (false for b=2,3,4); monotonicity ρ_b ≥ ρ_{b+1} for singleton D.
  - 02:05–02:10 UTC director read-only pass on the external dependency (literature/vailaya-dependency-notes.md):
    Vailaya's theorem and its Lean statement `pca_epositive` assert e-positivity for ALL proper circular arc graphs
    (standard definition, no connectivity/twin hypothesis). Proof body NOT audited; Lean repo NOT cloned/built
    (agent launch for that was blocked by auto mode; awaiting owner decision).
  - 02:04 UTC referee report on L14 (reviews/L14.md, code reviews/code_L14/): no break on any step; own literal run of
    the weighted insertion on all 707 CN-free α=3 classes n ≤ 8 + 63 nine-vertex classes; exhaustive (II) for p=2
    (9 vertices) and p=3 (12 vertices, 599,654 configurations). L14, L10, L11 → verified. L12 (other proof) stays claimed.
    Director hand re-derivation of Lemma 3 ⇒ Prop 5 and Theorem 7 agrees. No announcement: see STATE "Before any claim".
  - 02:11 UTC owner approved the Vailaya clone/build audit; agent launched (scratchpad/vailaya).
  - 02:20 UTC clean numbered write-up of Theorem A with the L14 reviewer's corrections: memos/writeup/alpha3-proof.md; Astra prompt A7 (single message, full proof) and Codex request R6 on claude/collab-setup.
  - TIME CORRECTION (02:12 UTC, from `date -u` and git commit times): the labels "02:04", "02:05–02:10", "02:11",
    "02:20" in the entries above were the director's estimates and run up to ~12 min ahead. True times: algebraic memo
    filed 01:58; Vailaya statement pass ~01:59–02:00; L14 review filed 02:04; Vailaya audit agent launched ~02:02;
    clean write-up + Astra A7 committed 02:08.
  - 02:09 UTC owner delivered Astra reply #2 (structural prompt): 13-page draft "On the Foley–Hoàng–Merkel conjecture"
    + fhm_check.py (memos/astra/R2-structural/). It proposes a FULL proof conditional on Vailaya with the same
    architecture as ours: α ≥ 4 via disjoint proper homogeneous pairs of cliques + averaging to proper Helly
    circular-arc graphs (filed L300, claimed); α ≤ 3 via orientations on stable pairs with weight-3 corrections on
    P6/C6 six-sets and a Hall-matching sink insertion (filed L301, claimed) — the same construction as L12.
    Astra's draft states its literature check found no later resolution (scope not itemised).
    Director re-ran fhm_check.py for n ≤ 9 (python3 -I, 20 s): all assertions pass; census equals ours
    (connected CN-free 1,1,2,5,14,49,184,811,3932; α≥4: 3,34,242; with non-dominating C4: 3,39).
  - 02:13 UTC owner delivered Astra reply #1 (full-conjecture prompt): 12-page draft "Elementary positivity for
    claw-free, net-free graphs" + FHM-checks1.zip (memos/astra/R1-full/). Again a FULL proposed proof conditional on
    Vailaya (and on Cao–Yuan–Wang Cor. 9) with the same architecture: L302 (α ≤ 3; same sink-end injection as L12/L301),
    L303 (α ≥ 4 dichotomy + averaging, induction on (|V|, twin classes)), L304 (exact check: all 24,638,648 connected
    CN-free graphs n ≤ 13 e-positive). All filed `claimed`. Astra's stated literature scope: both versions of FHM,
    recent arXiv, full-text searches, two MathDB entries (no posted solution on 21 Dec 2026).
    Director re-ran local_checks.py (2.5 s): output identical. verify13/run.sh started in background 02:17.
  - 02:16 UTC owner delivered a further Astra draft ("astra 4"; memos/astra/R4/FHM.pdf, 16 pp.): full proposed proof
    conditional on Vailaya; α ≤ 3 by the same pair/six-set construction; α ≥ 4 by wings + periodic cover + umbrella
    order (no Cao–Yuan–Wang). Filed L305 (claimed). Its Prop 16 = our L15(b). Director reproduced its ten-vertex
    averaging example exactly with experiments/csf_baseline.py.
    Failed route recorded from that draft: local (even fractional) correspondence unique-sink orientations → ordered
    (2,4) splits preserving triangle invariants fails on the diamond with two leaves (edges 01 14 15 23 24 25 45).
  - 02:17 UTC Vailaya audit agent returned (literature/vailaya-audit/): hand check of all steps used for "PCA ⇒
    e-positive", no gap; own exact check of all 14,394 PCA classes n ≤ 10; Lean sources read, build FAILED
    (proxy refuses cache.mathlib.org; Mathlib not compiled from source) — so the formal proof is NOT machine-checked by us.
  - 02:16–02:19 UTC owner delivered Astra #3 (symmetric functions; L306), re-sent "astra 4" with the bijective prompt
    and scripts (identical PDF ⇒ L305 is chat #4; attribution corrected), and Astra #5 (counterexample prompt; L307:
    no counterexample, full draft, census α ≥ 3 to n = 14, exact-zero family). All filed `claimed`.
    Director checks: #4's four scripts re-run, outputs identical; #5's two zero witnesses confirmed with own code;
    #3's three-sun expansion confirmed.
  - 02:18:45 UTC director's re-run of Astra #1's verify13 finished: all 24,638,648 connected CN-free graphs n ≤ 13
    pass (same code as Astra's; reproduction).
  - 02:21 UTC owner approved adding cache.mathlib.org to the environment's allowed hosts; director started the Lean
    build of Vailaya's repository (scratchpad/vailaya_build/drive.sh; prebuilt Mathlib only).
  - 02:22 UTC referee_alpha3 (blind, own code) returned: no break in L10, L11, L12 or the theorem; four corrections
    to the write-up (memo §4 "explicit formula" false as a plain count — block-topped pairs count 3). L12 → verified.
    Owner: Astra usage fell from 59% to 44% for six prompts — conserve; no further Astra prompts planned.
  - 02:27 UTC Lean build of Vailaya's formalization finished (commit 9c0f9ab, Lean 4.34.0, prebuilt Mathlib):
    build rc 0; `Comparator.pca_epositive` depends only on propext, Classical.choice, Quot.sound; 67/67 audit lines
    standard. Not done: compiling Mathlib, comparator/nanoda run, leanchecker replay (olean path not found).
  - 02:28 UTC blind referee on the assembly returned (reviews/L13.md): no break in L13, L8 rev.2, L5, L6(a),(b); L7
    statement exhaustively confirmed n ≤ 10 with own PCA recognition; reduction run literally on all 394 non-PCA
    bases n = 8–10 (1,350 runs) exact. Wording corrections C1–C4 applied (Theorem B needs "connected").
    L13 → verified as a conditional statement; L6 → verified for (a),(b) only. Nothing announced; priority
    re-check #2 still running.
  - 02:36 UTC counterexample engineer stopped by the owner/app before reporting; director stopped its three leftover
    processes (n = 15 run incomplete) and recorded its finished logs in memos/cex/: own generator and evaluator, all
    connected CN-free α ≥ 3 graphs n ≤ 14 (18,387,659 at n = 14; 567,959,700 coefficients) — no negative; class counts
    equal Astra #5's.
  - 02:36 UTC owner delivered Astra #7 (outside referee of memos/writeup/alpha3-proof.md, not blind): no break; two
    wording defects (Consequence after Lemma 3 false as written; Theorem 7 needs n = 2b + d, |D_0| = d − b) — both
    confirmed against our text and corrected. Literature from Astra: L15(a) is known (Kravitz arXiv:2606.10176, checked
    on arXiv); FHM and Theorem A not found resolved as of 21 Dec 2026. Filed L308 (claimed): Astra's proof of
    c_(n−2,2) ≥ 0 for claw-free graphs; its --side check re-run (rc 0).
  - 02:36 UTC priority re-check #2 finished (02:05:08–02:36:32; literature/R2-priority-check.md, R2-query-log.md):
    R1 Theorem A, R2 FHM in full / α ≥ 4, R6 counterexamples/announcements — nothing found within scope; R3 structure —
    partial overlap (Hermelin–Mnich–van Leeuwen–Woeginger 1012.0012 Lemma 5.4, Thm 6.8; Brandstädt–Dragan 2003 not
    read); R4 heaps — vertices-as-pieces precedent (Hwang 2208.09857), pair pieces not found; R5 — (a) known (Kravitz),
    two-part formula = Stanley's homomorphism, (b) not found. Blocked: MathOverflow, Scholar, citation indexes.
  - 02:39 UTC director re-ran Astra #7's fhm_audit.py 9 9 4: "All checks passed", 5,547 graphs, 3,717,537 paths —
    same counts as reported (memos/astra/R7-referee/main9.director.out).
  Failed approaches this session (one line each; details in STATE "Falsified"): single-G′ reduction for all
  multiplicities (house-graph gap); rooted cut inequality; monotonicity c_(a+1,b−1) ≥ c_(a,b); unit-weight source
  insertion; equal-share transport; bounded-radius reorientation for b = 3; base at 3b − 2; log-concavity in a.

## Round 1, phase 2 — hardening and outside-review packet (started 2026-12-22 04:48 UTC, owner's instruction)
  - 04:48 UTC LaTeX toolchain installed from Ubuntu mirrors (texlive-latex-base/recommended/extra, lmodern); pdflatex works.
  - 04:48 UTC launched (all Opus, fresh contexts): two manuscript writers (Part A = Theorem A, Part B = Theorem B +
    assembly; writers, not reviewers); check 4 agent (Vailaya statement fidelity + comparator); check 5 agent (Lean
    attempt at Theorem A); two blind reviewers of outside α ≥ 4 routes (Astra #2 = L300, Astra #1 = L303), isolated
    folders scratchpad/h/revA, revB with neutral file names, no access to earlier reviews by instruction.
  - 04:58 UTC manuscript v1 assembled (manuscript/assemble.sh; front + Part A + Part B), 44 pp., commit 6408e18.
    Writers reported no failing step; changes against the source write-ups: old "Lemma 6" (now A:lem:choose) needs
    only α ≤ 3, not claw-freeness; the blow-up lemma B:lem:pca-blow needs a thicken-then-shift (the memo's bare
    shift fails for length-0 arcs and single-point contacts — a gap in memos/, repaired in the manuscript).
  - 04:58–05:02 UTC launched (all Opus, fresh, isolated folders under scratchpad/h/): check 1 (hypothesis audit,
    one agent per part), check 2 (lemma-level brute force with new code, one agent per part), check 6 (citations),
    check 7 (blind review of front matter + Part B; blind reviews of the remaining outside routes Astra #4 = L305,
    Astra #5 = L307 §§3–5, Astra #3 §6 = L306), check 3 round 1 (five reviewers: four planted copies + the real one).
    Up to 14 agents ran at once (more than the 2–3 of the original brief).
  - check 3 round 1 (reviews/check3/round1-doc*.md; generator experiments/check3/mkplant.py): planted errors
    P1 (A:lem:i4 Case B Step 8: K4 without one edge), P2 (A:lem:localsum Step 7: three choices silently distinct),
    P3 (B:lem:reduction (c) Step 4: vertex not in G′), P4 (B:lem:pca-blow: thickening removed) — ALL FOUR CAUGHT,
    each as the reviewer's only error-level finding; real copy: no gap found. Weaknesses, recorded plainly: every
    review ran 2–4 minutes; the common instruction contained a checklist written after the plants were chosen.
  - 05:07 UTC check 3 round 2 launched to remove the checklist bias (bare instruction "find the first step that
    does not follow"; experiments/check3/mkplant2.py): Q1 (A:prop:heaps: disjoint supports dropped), Q2 (two-part
    formula: exponent b for d), Q3 (B:lem:reduction (d): θ(a) = a_2), Q4 (main theorem: Theorem B applied to
    components of a graph with α(G) ≥ 4). By 05:11 UTC: ALL FOUR CAUGHT, each as the only finding; real copy: "no
    such step found" (reviews/check3/round2-m*.md). Reviews again ran 1.5–3 minutes each.
  - check 7 (outside routes): L300 (Astra #2), L303 (Astra #1), L307 §§3–5 (Astra #5): no break found, reviewers'
    own exhaustive structure checks to n = 12 (reviews/L300.md, L303.md, L307.md). Finding common to L303 and L307:
    those drafts' α ≥ 4 inductions leave the class (averaged graphs can have α ≤ 3 or be disconnected), so they
    depend on the same drafts' α ≤ 3 sections. (Our Part B does not: its reduction keeps α and connectivity.)
  - check 1 (reviews/check1/partA-hypothesis-audit.md, partB-hypothesis-audit.md; code experiments/check1A, check1B):
    no mathematical gap; every hypothesis is used and necessary for the proof; first failing steps named for claw,
    net, α = 4 (Part A) and K_{1,4}, extended net, α = 3, disconnected (Part B). DEFECTS FOUND (bookkeeping): the
    manuscript's claim "each use of a hypothesis is marked" is false — untagged α uses (A:lem:localsum Step 2 via
    A:lem:choose(i); A:prop:Mheaps Step 4; A:prop:heaps Step 3; A:lem:peel Steps 4–5; several m ≥ 3 uses in Part B),
    incomplete tables, [EXT Sym] promised as marked in Part A but not marked. To be corrected in manuscript v2.
  - 05:17 UTC check 6 (reviews/check6-citations.md): no citation error affects a proof step. DEFECTS FOUND and corrected
    in the front matter: first author of the conjecture paper is A. M. Foley (we had "J. Foley"); the conjecture is
    Conjecture 4.3 (equivalently 4.2) of arXiv:1808.03391v1 — journal numbering not checkable here; [EXT Sym] uses in
    Part B were unlisted/untagged; "no other external theorem is used" overlooked Stanley's power-sum expansion in one
    example (not in a proof); Lean statement had no source reference; additivity of the formal logarithm was used
    silently (now proved in A:lem:Dheaps Step 2). NOT verifiable here: Macdonald's numbering (2.4) (book unreachable;
    statement confirmed via arXiv:1505.06940v1 Cor. 1.23), journal version of Foley–Hoàng–Merkel.
  - correction (written 05:13 UTC): the check-6 entry above is stamped 05:17; it was written at 05:12 UTC (clock not read before writing).
  - 05:22 UTC check 2, Part B (reviews/check2/partB-bruteforce.md; code experiments/check2B): new code, no violation of any numbered statement; C4/closure/arc-model/structure theorem exhaustive on all connected CN-free α ≥ 4 graphs n ≤ 12 (44,704 at n = 12), averaging identity all graphs n ≤ 7, reduction (a)–(d) all graphs n ≤ 9; hypothesis-necessity matrix with witnesses; two deliberately broken variants of the arc construction were caught. Sampled only: blow-up construction, reduction (e) with random μ, full recursion (total multiplicity ≤ 13). Table discrepancies noted (bookkeeping).
  - 05:23 UTC check 7, our Part B + front matter (reviews/check7-theoremB.md; code reviews/code_check7B): fresh blind reviewer, one line-by-line pass + new code: NO BREAK FOUND; exhaustive n ≤ 11 (10,226 graphs) for C4 lemma/closure/reduction/arc model; three wording remarks (overstatement after the α = 3 example; two theorems both called Theorem B; table omissions).
  - 05:24 UTC check 7, outside route L306 §6 (Astra #3): no break found (reviews/L306.md); exhaustive structure checks n ≤ 12; depends on that draft's α ≤ 3 sections and on Cao–Yuan–Wang (MFCS numbering unverified, arXiv Cor. 2.6 matches); one harmless table typo in the draft.
  - 05:25 UTC check 4 (reviews/check4-vailaya-fidelity.md; experiments/check4): Lean statement Comparator.pca_epositive compared with the manuscript's use: NO MISMATCH (single P for all N; only hypothesis IsPCA; empty/disconnected/twins covered; manuscript's arc definition proved equivalent to IsPCA in Lean, Fidelity.lean; bridge Steps machine-checked, Bridge.lean). Comparator run on the repository's config with landrun sandbox: exit 0, 'Nanoda kernel accepts', 'Lean default kernel accepts'; nanoda directly: 25,169 declarations, axioms propext/Quot.sound/Classical.choice only; four negative controls rejected. Caveats: verify.sh not run unmodified (releases.lean-lang.org blocked; same pins fetched from GitHub release assets); comparator's Lean kernel is its pinned 4.32.0-rc1; paper's written proof not refereed in this check; the paper's prose definition is looser than the Lean one (closed arcs/point arcs unspecified) — the manuscript cites the Lean form. This supersedes the earlier 'comparator not run / leanchecker failed' note.
  - 05:25 UTC check 7, outside route L305 §§5–9 (Astra #4): no break found (reviews/L305.md); exhaustive structure n ≤ 11, n = 12 with ≤ 2 stable sets per graph; depends on that draft's α ≤ 3 theorem. All five outside α ≥ 4 routes now reviewed blind: L300, L303, L305, L306, L307 — no break in any; four of the five α ≥ 4 inductions (L303, L305, L306, L307) depend on the same drafts' α ≤ 3 parts.
  - 05:28 UTC manuscript v2, Part B: hypothesis tags and table corrected by an editor agent from the three Part B reports (49 edits; manuscript/CHANGES-partB-v2.md). Director diffed old against new with tags stripped: no statement or proof step changed; additions are tags, 'via' attributions, parentheses 'only m ≥ 3 is needed', the rebuilt table, and the three wording corrections from check 7. PDF now 46 pp.
  - 05:31 UTC check 2, Part A (reviews/check2/partA-bruteforce.md; code+logs experiments/check2A): new code, NO VIOLATION; Theorem A by direct expansion for all CN-free α ≤ 3 graphs n ≤ 10; all Part A lemmas n ≤ 9; weighted insertion exhaustive n ≤ 9 (1,432,322 starts at n = 9: no collision, out-weight ≥ c, in-weight ≤ 1). Limits: path steps with three peelable pairs never occur for n ≤ 9 — covered only by a local 12-vertex enumeration (92,199 configurations) and a 13-vertex sample (637 such steps). Over-listed hypotheses: i_3 ≤ s_3^2 without CLAW; local sum/out-weight with α ≤ 3 alone; paths lemma without α.
  - 05:33 UTC manuscript v2, Part A: tags/table corrected by an editor agent from the Part A audit (64 edits; manuscript/CHANGES-partA-v2.md); [EXT Sym] tagged; short subsection 'Independence number four' added (4K_1: first failing step). Director diffed old against new with tags stripped: unchanged apart from the convention paragraph and two remarks that the used part of (P4) needs no hypothesis. fhm-proof.pdf rebuilt: 47 pp., no undefined references.
  - 05:34 UTC lemmas/L8.md: phase-2 note on the blow-up step (gap in the memo's one-line argument; repaired proof is manuscript Lemma B:lem:pca-blow, reviewed blind). Launched one further fresh reviewer, on manuscript v2, restricted to the weighted-insertion section of Part A with a 60–75 minute brief and instructions to compute in the p = 3 / k = 3 regime (the part of Theorem A least covered by computation).
  - 05:55 UTC check 5 (lean/TheoremA/, REPORT.md): the Lean agent reports Theorem A fully formalized in Lean 4.34.0 / Mathlib 5ed2965 (18 modules, 5,032 lines; no sorry, no added axiom, no native_decide; finite cases by 'decide +kernel'), started 04:47, compiled 05:41 UTC. DIRECTOR RE-CHECK 05:51–05:54 UTC: clean copy of the committed sources, 'lake build' succeeded (8943 jobs, Mathlib prebuilt), 'lake env lean TheoremA/Audit.lean' prints FHM.theoremA : FHM.TheoremA depending only on [propext, Classical.choice, Quot.sound] (experiments/check5/director-clean-rebuild.log); grep for sorry/axiom/native_decide/unsafe/implemented_by/extern/opaque: none. Director read Statement.lean: definitions of chromSym, EPositive, ClawFree, NetFree, AlphaLeThree look right. Formalization follows memos/writeup/alpha3-proof.md, with stated departures from the text (heaps as level functions; table of five types replaced by a finite search; one insertion at a time). Theorem B is NOT formalized. Launched a fresh auditor: statement fidelity against the manuscript, escape hatches, independent rebuild, nanoda, negative controls.
  - 06:12 UTC OWNER'S OVERNIGHT INSTRUCTION received (owner away): finish current checks and the verification
    report; then (1) Lean formalization of Theorem B and the assembly on top of Vailaya's formal theorem, no sorry, no
    added axioms, record the exact step if it stalls; (2) extend the exhaustive check of Theorem B's lemmas past 12
    vertices; (3) commit/push every milestone, both PDFs in the repo, rewrite STATE.md each time; announce/merge/post
    nothing; on any error: stop the formalization, downgrade, error at the top of STATE.md.
  - launched (Opus, fresh): Lean architect for Theorem B (project lean/FHM/: Defs, components as Props, assembly proved
    from the components, PLAN.md); extension of the Part B exhaustive checks to n = 13/14 (≤ 2 niced processes).
  - manuscript/verification-report.pdf first build (10 pp.): one row per check, evidence separated by kind; the Lean
    audit of Theorem A's statement and the deep review of the insertion section are marked as still running.
  - STATE.md rewritten for phase 2 and the overnight instruction.
  - 06:12 UTC check 5 audit (reviews/check5-lean-theoremA-audit.md; experiments/check5): fresh auditor — Lean statement of Theorem A matches the manuscript's definitions (HasInduced ⇔ induced copy, AlphaLeThree ⇔ indepNum ≤ 3, tests on small graphs), no escape hatch, own clean rebuild OK, nanoda accepts FHM.theoremA (20,501 declarations; axioms propext, Classical.choice, Quot.sound), leanchecker OK on 18 modules, negative controls (sorry; Fin 5) behave. The auditor additionally proved in Lean that EPositive implies existence, uniqueness and non-negativity of the c_λ (Bridge5.lean; nanoda 22,068 declarations). Verification report rebuilt.
  - 06:24 UTC Lean Theorem B, stage 1 done (architect, ~15 min): lean/FHM/ — Defs, Basics, 14 components stated as Props (Components.lean), Reduction/Structure/Assembly proved from them: FHM.conditionalMain_of_components (no sorry; axioms propext, Classical.choice, Quot.sound; full 'lake build' succeeded on a scratch copy, 8949 jobs); final/FHMFinal.lean derives PCAPositive from the third-party library (compiled as a single file only). The 14 components are NOT yet proved, so nothing new is machine-checked about Theorem B yet. Architect's statement tests (Python, 15,558 random graphs of the class): no violation; thin for C4Stable, ForcedClosure, ReductionClass; PCABlow, ClassesToOrder, OrderToPCA checked by reading only. Stage 2 launched: four provers (bundles: C4Stable+C4Sides+ForcedClosure; C5Dom+LinkingGraph+CompareMixed+CompareOut+Between; ClassesToOrder+OrderToPCA+PathOrCycle; Averaging+PCABlow+ReductionClass).
  - 06:29 UTC Lean Theorem B, bundle III done: OrderToPCA, ClassesToOrder, PathOrCycle proved (lean/FHM/FHM/B/*.lean, reports/bundle-III.md); prover reports axioms propext/Classical.choice/Quot.sound only; single-file compilation only so far (full build + audit at the end). 3 of 14 components proved.
  - 06:29 UTC Lean Theorem B, bundle IV done: Averaging (permutation-sum route, not the manuscript's matching count), PCABlow (thicken, then shift all copies at once), ReductionClass proved (reports/bundle-IV.md); axioms as reported: the standard three. 6 of 14 components proved; single-file compilation only so far.
  - 06:30 UTC check 7 addition (reviews/check7-partA-insertion.md; code reviews/code_check7A): fresh blind reviewer, 55 min, weighted-insertion section + proof of Theorem A on manuscript v2: NO BREAK; all statements re-derived; exhaustive n ≤ 9; all 2,809 thirteen-vertex graphs of the k = 3 family (40.3M paths, 250,872 steps with three peelable pairs); 16-vertex graphs with reachable p = 3 (48,924 local sums); adversarial search ~1.8M graphs, lowest out-weight/constant = 1.0000; control (weights 1 instead of 1/k) produced 367 violations. Corrections to earlier notes: k = 3 on a path first needs n ≥ 13, reachable p = 3 needs n ≥ 16 (not 12). One inaccurate but unused sentence in the incoming-weight lemma (left as is).
  - 06:30 UTC Lean Theorem B, bundle I done: C4Stable, C4Sides (from C4Stable), ForcedClosure (from C4Sides) proved (reports/bundle-I.md). 9 of 14 components proved; remaining bundle II (C5Dom, LinkingGraph, CompareMixed, CompareOut, Between) running.
  - 06:36 UTC Lean Theorem B, bundle II done (C5Dom, LinkingGraph, CompareMixed, CompareOut, Between; helper
    TraceTools.lean; reports/bundle-II.md): all 14 components reported proved. Each prover ran only 4–5 minutes; the
    compiler, not the reports, is the evidence:
  - 06:30–06:36 UTC DIRECTOR BUILD. Wrote lean/FHM/FHM/Main.lean (FHM.conditionalMain := conditionalMain_of_components
    applied to the 14 proved components) and FHM/Audit.lean. Clean copy of lean/TheoremA + lean/FHM, 'lake build':
    success (8965 jobs, Mathlib prebuilt); 'lake env lean FHM/Audit.lean': FHM.conditionalMain : FHM.ConditionalMain,
    axioms [propext, Classical.choice, Quot.sound], same for each of the 14 components
    (experiments/lean-full/director-clean-build-FHM.log). grep for sorry/axiom/native_decide/unsafe/implemented_by/
    extern/opaque in lean/FHM: none. Then lean/FHM/final/FHMFinal.lean: FHM.pcaPositive from the third-party library
    (ProperCircularArc.pca_graph_epositive_infinite) and
        theorem FHM.fhm (V : Type) [Fintype V] [DecidableEq V] (G : SimpleGraph V) : ClawFree G → NetFree G → EPositive G
    compiled as a single file against the prebuilt library; '#print axioms FHM.fhm': [propext, Classical.choice,
    Quot.sound] (experiments/lean-full/director-final-audit.log).
    STATUS OF THIS CLAIM: accepted by the Lean kernel in one build by the director. NOT yet done: independent audit of
    the statement and of the sources, 'lake build' of final/ as a project (no manifest yet), second kernel (nanoda) on
    FHM.fhm, negative controls. Nothing announced.
  - 06:38 UTC STATE.md rewritten; verification report rebuilt (12 pp.) with §7a (full Lean formalization; audit pending). Independent audit of FHM.fhm launched 06:37 UTC (fresh Opus agent).
  - 07:11 UTC INDEPENDENT AUDIT of FHM.fhm filed (reviews/lean-fhm-audit.md; experiments/lean-full/audit/; fresh agent,
    06:37–07:10 UTC): no loophole, no mismatch. lean/FHM rebuilt (8965 jobs); lean/FHM/final built as a Lake project
    (9003 jobs; manifest now committed); third-party library recompiled from a fresh clone at 9c0f9ab, sources identical
    to the prebuilt copy; nanoda on FHM.fhm: "Checked 31931 declarations with no errors", axioms propext /
    Classical.choice / Quot.sound; leanchecker OK on 77 modules; textbook wording derived in Lean and checked by nanoda
    (55,089 declarations); negative controls: sorry detected; fake False proof with kernel check off is invisible to
    '#print axioms' but rejected by nanoda and leanchecker; weakened net / non-injective HasInduced break the proof;
    dropping a hypothesis refuted. Director: SHA-256 of the 55 audited sources equal the committed files; read
    nanoda-fhm.log, nanoda-textbook.log, leanchecker.log, nanoda-bad.log, build-final.log.
  - 07:11 UTC priority re-check #3 (arXiv API only; 6 queries: "e-positive"+"net-free"; "e-positivity"+"claw-free";
    "chromatic symmetric"+"net-free"; "chromatic symmetric function"+"claw"; "proper circular arc"+"e-positive";
    Foley+Merkel+conjecture): no new item since check #2; newest relevant is still arXiv:2612.27462v1 (16 Dec 2026),
    whose abstract says the conjecture "remains open". Not checked: MathOverflow, Scholar, citation indexes (unreachable).
    Nothing announced, posted or merged.
  - 08:07 UTC Part B exhaustive extension filed (reviews/check2/partB-extension.md; experiments/check2B-ext/; agent ran 06:10–08:05 UTC): all of the class at n = 13, 14, 15 (227,839 / 1,141,044 / 5,693,496 graphs): C4 lemma, forced closure, arc-model lemmas, structure theorem, reduction (a)–(d): 0 failures (director read table14/15.tsv '# FAILURES: 0', 285 chunks at n = 15, pcacmp.log 0 violations at n = 13, 14). n = 15 with one starting point, (a)⇒(c) untested there; n = 16 sample only. Lists for n = 14, 15 rest on an unreviewed deletion lemma. Added missing common.h, xg.h to experiments/check2B (both .cpp files now pass a syntax check). The agent ran read-only git log/show against its instruction (no effect on the repo). PR check 08:06 UTC: no comments/reviews on #1 or #2. Report rebuilt, STATE rewritten.
  - 16:31 UTC STAGE 1 (outside referee report, reviews/outside/). Item 4: referee's test archive run unmodified via its run.sh (16:15–16:25 UTC, 9m37s; Python 3.13.18 instead of the archive's 3.12, networkx 3.7, pynauty 2.8.8.1, g++): all 12 programs passed their assertions and all 12 outputs are byte-identical to the recorded results/ (experiments/outside-referee/run-all.log, rerun/). Item 5: fresh blind review of Lemma 12.5 (B:lem:compare) Step 2 (12 min, own code): NO ERROR; all graphs of the class with every C4 dominating n ≤ 11 (5,882+1,158+237 graphs), cycle-power families C_8–C_16, random walks to n = 21, 528 local configurations m = 3–8, negative controls fail as expected; two terse sentences noted (distinctness of named vertices; s_{i+3} ∉ C) — reviews/check7-lemma12.5-step2.md. Outside priority search filed (literature/outside-priority-search-2026-12-22.md). New environment 'math-research' approved by the owner (adds www.combinatorics.org, www.cs.kent.edu, sciencedirect/elsevier; sciencedirect answers 403 to this client).
  - 16:57 UTC STAGE 1 continued (director; all times from `date -u`). NO ERROR IN THE MATHEMATICS OR THE FORMALIZATION FOUND; no lemma downgraded.
    * Item 2 (referee's defects against the source; reviews/outside/referee-report-check.md): all ten reported items are real as defects of wording/presentation, none is an error in a statement. R1 Lemma 13.2 Step 5: image of a walk under the collapsing map is not a walk (edge a2a1 -> (a1,a1)); repair (delete repeated terms; G' induced; attach a2) correct; Lean `redSet_connected` uses reflexive Reachable, does not rely on the sentence. R2 Lemma 6.15 Step 1: "it need not be good" inaccurate (goodness is preserved when a source is removed) and unused; Lean has no removal process (`step_ineq` is one insertion). C1-C8 confirmed (Vailaya = Lemma 6 + Theorem 21, read in literature/src/2609.33124; journal numbering 21/22, p. 17, read in the journal PDF from www.combinatorics.org).
    * Item 3: manuscript version 3 (49 pp.), manuscript/CHANGES-v3.md (15 items: 2 repairs, 8 referee cosmetic items, 3 clarifying sentences in Lemma 12.5 Step 2, new subsection "Earlier work", a second overfull line, 4 small additions after the fresh review). No statement changed. 0 overfull lines.
    * Fresh blind review of the repaired/changed passages of v3 (isolated folder, not told what had changed; ~15 min; reviews/check8-v3-repairs.md, reviews/code_check8/): no error; reduction-lemma connectedness on all connected graphs n<=8 with all crossings (835 graphs, 23,460 crossings), Lemma 6.15 on all 348 graphs n<=7 and restricted cases n=8,9; four true-but-terse sentences N1-N4, then completed in the text (those additions not re-reviewed).
    * Item A: reviews/outside/FHM-Lean-Statement-Audit.md filed (commit 8373034); the re-attached priority search is byte-identical (sha256 ace969c0...) to literature/outside-priority-search-2026-12-22.md filed in 1e8e397.
    * Item B (statement audit; reviews/outside/statement-audit-check.md; experiments/outside-statement-audit/): every finding confirmed. IsExpansion = experiments/lean-full/audit/Bridge5.lean l.18 (Check5; partitions of n, products of elementary power series, X_G in infinitely many variables); P7, C8 = DefTests.lean l.75-76 (path, cycle; proved by decide in StatementAuditExtra.lean, compiled 5 min, no error; P7 instance axioms = the three standard ones). Audit's expansions of claw, net, P3, P7, C8 recomputed by enumerating all colourings: all agree. Two remarks of the audit corrected (pins and FHM.fhm source exist in the repo).
    * Item C / owner's message on the priority search: two separate fresh agents. literature/R3-outside-search-check.md: no checked claim affecting priority is wrong, six imprecisions; Brandstädt-Dragan 2003 (published text, www.cs.kent.edu) and Nobili-Sassano arXiv v2 READ; relation to Theorem B/structure theorem stated there; OMISSION FOUND in the outside search: Chudnovsky-Seymour theorem as quoted by King-Reed (arXiv:1102.0805 Thm 4), Hermelin et al., Oriolo-Pietropaoli-Stauffer are the closest earlier structure results. literature/R3-verified-citations.md: 19 works verified at the source, 6 originals not seen; the averaging identity is KNOWN in substance (Guay-Paquet; Crew-Haithcock-Reynes-Spirkl 5.3/Cor. 26) and the Part B strategy is Crew et al.'s (Lemma 28, Section 6): PACKET Part 4 is superseded on these points and on 1912.09717 (Li-Yang), Hamel-Hoàng-Tuero, Stanley 1998 item numbers. Credits added to the manuscript (v3 "Earlier work").
    * Item D: .github/workflows/lean.yml (fresh checkout; pinned toolchain v4.34.0, Mathlib 5ed2965 via cache, ProperCircularArc 9c0f9ab from source; builds lean/TheoremA, lean/FHM, lean/FHM/final; prints axioms of FHM.fhm and fails unless they are exactly the three standard ones; leanchecker on every compiled module of ours and of the third-party library). Pushed 16:46 UTC (commit 32bb105); run https://github.com/adiprabha/math-research/actions/runs/51113947974 started 16:47:04 UTC; at 16:56 UTC still in step "Build lean/TheoremA" (result logged below when it finishes).
    * Errata to the verification report found by the drafting agents (void negative control "HasInduced without injectivity": neg3.log shows only syntax errors; leanchecker rejection of the fake proof not logged; TheoremA line count 5,010 not 5,032; "13 or more vertices unchecked" outdated; others) recorded in manuscript/vr-stage1.tex.
    * Stage 2 drafting started at the owner's instruction while CI runs (four fresh agents: intro+related, overview, Lean section, how-produced; manuscript/paper/); three fresh reviewers of the assembled draft running; fhm-paper.pdf NOT built in the repo until Stage 1 (CI) has passed.
    * Process notes: director's `leanchecker --help` hung and was stopped by task id; a drafting agent was given, and copied, a not-yet-final v3 into the isolated review folder mid-review (only the "Earlier work" subsection differed).
    * Correction to the last process note: it was the director (not a drafting agent) who copied the updated v3 files into the isolated folder of the check-8 reviewer while that review was running.
  - 17:37 UTC STAGE 1 item D, first CI run: https://github.com/adiprabha/math-research/actions/runs/51113947974 (commit 32bb105, 16:47:04–17:31:58 UTC) ended "failure". NOT a Lean error. Steps passed: pins; toolchain v4.34.0; dependencies at the pinned commits; lake build lean/TheoremA (8,943 jobs, 17 min), lean/FHM (8,965 jobs), lean/FHM/final (9,003 jobs), each "Build completed successfully"; axioms step: 'FHM.fhm' depends on axioms: [propext, Classical.choice, Quot.sound] (exact line found, no sorryAx). FIRST ERROR: in the last step (leanchecker), after the list of 79 modules and before any module was reported, at 17:31:56 "The runner has received a shutdown signal" / "The operation was canceled" (20 min without output). Cause reproduced locally by the director: the first module in the list is the import-only root file TheoremA; 'lake env leanchecker TheoremA' grows to >13 GB and is killed (rc 137), while on an ordinary module (TheoremA.Chrom, TheoremA.Sanity) the same tool allocates ~45 MB beyond the memory-mapped files. So it is a defect of the workflow (director's: root files were not in the audit's list of 77 and were not tested locally before the push), not of the formalization.
    Fix (commit a49f690, pushed 17:36 UTC): the step asserts that the three root files (TheoremA, FHM, ProperCircularArc) contain only imports and re-checks the 76 modules that contain declarations. Tested locally on the audited build before the push (first modules ok, ~8 s each; full local run in progress). Second run: https://github.com/adiprabha/math-research/actions/runs/51125069747 started 17:36:48 UTC.
    * 16:57–17:06 UTC three fresh reviews of the paper draft (reviews/paper/: overclaims, citations, overview-vs-proofs; RESPONSE.md): no error in any theorem, proof, worked number or quotation; two overview sentences false as written (explicit counterexamples to the sentences, not to the lemmas), several status claims too strong, starting archive (kit/) under-described, calibration reviewers had missed the two faulty sentences later found by the outside referee. All corrected in manuscript/paper/*.tex; manuscript v3 items 16–20 (wording/citations only). Corrected sentences not re-reviewed.
  - 17:57 UTC STAGE 1 item D PASSED on the second run: https://github.com/adiprabha/math-research/actions/runs/51125069747 (commit a49f690, 17:37:03–17:55:16 UTC, conclusion success, GitHub-hosted ubuntu runner, 7.8 GB RAM): pins ok; elan + leanprover/lean4:v4.34.0; dependencies at Mathlib 5ed2965 (cache) and ProperCircularArc 9c0f9ab; lake build lean/TheoremA (8,943 jobs), lean/FHM (8,965), lean/FHM/final (9,003): "Build completed successfully" each; "'FHM.fhm' depends on axioms: [propext, Classical.choice, Quot.sound]" (exact-line check, no sorryAx); three root files asserted import-only; leanchecker ok on 76 of 76 modules (434 s), 0 FAILED (director counted the lines in the job log). Job logs of both runs filed: experiments/ci/ (plus the local run of the corrected step: 76 ok, 563 s, peak anonymous memory 5.2 GB at TheoremA.Finite6). Not in CI: nanoda; Mathlib from source; manual trigger not exercised (the Run-workflow button needs the workflow file on the default branch; nothing was merged). All Stage 1 items done; NO ERROR in the mathematics or the formalization; no lemma downgraded.
    STAGE 2: manuscript/fhm-paper.tex/.pdf built by manuscript/assemble-paper.sh after the CI success (73 pp., 0 overfull, no undefined reference; author line and acknowledgements blank; comments stripped); arXiv source archive manuscript/fhm-paper-arxiv.tar.gz (one self-contained .tex, bibliography inline; unpacked into an empty directory and compiled with pdflatex three times: rc 0, 73 pp.). verification-report.pdf rebuilt (17 pp.; section 11 rows S1–S9 with the CI result and errata). Final commit carries [skip ci]: lean/ and the workflow are unchanged since the commit that run 2 checked. Nothing announced, merged or posted.
  - 18:33 UTC PAPER RESTYLED at the owner's request ("is this the regular format for a math paper? ... can you fix that a bit. is everything also required in the paper?"). No mathematics changed; no lemma status changed; fhm-proof (version 3, 49 pp.) unchanged in content (pdftotext identical apart from line breaks; one long theorem name in front.tex now set with \path).
    What changed in manuscript/fhm-paper.tex/.pdf (now 64 pp., was 73; 0 overfull, no undefined reference): amsart class; neutral title "Chromatic symmetric functions of claw-free, net-free graphs" (the condition on Vailaya's theorem stays in the abstract and in Theorems 4.1/4.3; title is the owner's to change); Theorem A/B/Main Theorem typeset as theorems in the introduction; shorter Section 4 (manuscript/paper/statements.tex); hypothesis tags, tag tables and their explanations removed from the paper's copy of Parts A/B by manuscript/paper/untag.py (comment markers %%BEGIN/END-PROOF-ONLY in part-A.tex/part-B.tex; 91 "(via X: tags)" -> 16 "(by X)", 75 removed); 12 citations, 2 theorem headings, 2 section titles reworded by an explicit list (manuscript/paper/paper_edits.py); Lean section and "How this work was produced" shortened, details moved to Appendices A and B (paper/lean-details.tex, paper/produced-details.tex); arXiv archive regenerated and compiled 3x from an empty directory (rc 0, 64 pp.).
    Check: one fresh Opus proofreader (reviews/paper/restyle-proofread.md, code in reviews/paper/code/restyle/) compared the paper's Definitions section and Parts A/B with fhm-proof by program: no difference other than the intended ones; Theorems 4.1-4.3 identical. It found 2 places where a part of a cited lemma was no longer named (Lemma 8.5 Step 1: part (a); Lemma 15.4 Step 1: part (a)) and several awkward attributions; all fixed via paper_edits.py. NOT re-reviewed after these fixes: the 16 rewordings were checked by the director only with a line diff against the proofread copy (exactly those lines differ); the new summary paragraph Section 19.3 was not reviewed.
  - 19:04 UTC PAPER VERSION 2, stage "Parts 1-3 drafted" (owner's instructions with an outside review of the paper, filed as reviews/outside/FHM-paper-review.md; every claim treated as unverified). Three fresh Opus checkers first: (i) reviews/paper-v2/item11-thresholds.md + experiments/paper-v2/thresholds/: a good state with three peelable pairs needs >= 13 vertices, a move from one >= 16 (both proved; both witnesses of the review computed, no number differs; exhaustive: no good state with three peelable pairs on any class graph with <= 12 vertices, 1,645,267 graphs at 12; forward enumeration of all paths n <= 10; n = 11 forward run stopped without output); (ii) reviews/paper-v2/records-facts.md: module counts 77 = 76 + library root, CI 79 listed - 3 roots = the same 76; axiom line logged at CI commit a49f690 (lean/ identical to HEAD); per-claim coverage of the computations incl. reduced cases not in the paper so far (12 vertices one starting point; census method B every 40th at 13; averaging and three sampled checks have no saved output); Codex: no result on record; no record of any human check; no record of who produced kit/ or the outside documents; (iii) reviews/paper-v2/item15-references.md: Stanley 1995 NOT obtained (math.mit.edu refused by the proxy, ScienceDirect 403/captcha) - nothing about it confirmed; FHM19, Vailaya v3, BD03 Fig. 2 + Lemma 2.2, GP13, CHRS22, BCC26 verified; the paper's S_3^- sentence was wrong as written (fixed); Hikita/Hwang journal data only via Vailaya's bibliography + DOI redirects.
    Applied (manuscript/CHANGES-paper-v2.md): items 1-14, 16, 17, 19 and the feasible parts of 15 and 18. Corrections to STATE/LOG records found on the way: (a) LOG entry of 17:37 and STATE said leanchecker exhausts memory on all three root files and that roots were not among the 77 - the log shows this for root TheoremA only; root ProperCircularArc was replayed locally (leanchecker.log l.76), no log for root FHM; (b) verification-report sec. 2 "two independent implementations" for the census is too strong (one full implementation; second method partial at 13, 14).
    NOT applied: item 15 direct citation of Stanley (source unreachable); item 18 attribution of kit/ and of the outside documents (the owner's message refers to facts "stated above" but states only the authors); the owner's message has no Part 4. Mechanical check (manuscript/paper/check_proof_part.py old new): Section 5 and Parts A/B differ only at items 5, 6, 7, 8; 0 unlisted differences. Paper 66 pp., 0 overfull. Fresh-context review of the changed passages (Part 6) NOT yet done at this commit.
  - 19:20 UTC PAPER VERSION 2, Part 6 done. Fresh-context review of every changed passage by three Opus agents that had not seen the earlier checks (reports reviews/paper-v2/part6-review-{mathematics,records,layout}.md; scripts experiments/paper-v2/part6/). Mathematics: NO error in any proof or statement of Parts A/B; all four clarifications (items 5-8) correct; example, figure coefficients (-2, -6), S_3^- map, thresholds 13/16 recomputed independently. ERRORS FOUND IN THE REVISION (all corrected): (1) overview sentence "no target receives more than one unit" false once paths carry the sink weight (old sentence, new context); (2) my first justification of the 13/16 thresholds ("at least four pairs") wrong - the fourth piece of M may be a big piece; bounds themselves right; (3) averaging bullet named the wrong objects (program counts homogeneous pairs of cliques with |A| <= |B|); (4) part (e) and recursion bullets understated sampling (crossings are sampled too; depth 3 observed, not a cap); (5) 16-vertex sample has the two reductions of the 15-vertex run; (6) stale sentences ("Computations on samples...", "Three outside documents", "exhaustive computations for Part B", "36 modules", "Authors and reviewers were instances...", footnote "the reviews of both"); (7) root file TheoremA has two import lines, and the memory exhaustion is known from LOG only. A fourth fresh Opus agent then checked the corrections: mathematics confirmed; four further inaccuracies in record descriptions (CI log does not show the module list; library root imports 33 modules directly, 2 indirectly; the three-peelable-pair search covers 9-12 vertices, smaller sizes by counting; threshold justification tightened) - corrected, NOT checked again. New primary record: literature/src/paper-v2/network-checks.txt (DOI redirects; math.mit.edu and www.ams.org refused by the proxy).
    Mechanical check after all changes: Section 5 + Parts A/B differ from 4e2b121 only at items 5, 6, 7, 8 (18 lines; 0 unlisted). fhm-paper.pdf 66 pp., 0 overfull, no undefined reference; archive builds from an empty directory with identical text; fhm-proof v3, part-A/part-B/front.tex and lean/ untouched (git diff empty). Lemma statuses unchanged.
    NOT DONE, needs the owner: Stanley 1995 not read (host blocked) -> still cited secondhand; attribution of kit/ and outside documents and any statement on human review or the authors' roles (no facts given; paper says what the records say); the owner's message had no Part 4. Part 5 (shortening/merging) deferred by instruction -> STATE.md.
