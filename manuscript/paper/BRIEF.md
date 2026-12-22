# Shared brief for the drafting agents of manuscript/fhm-paper (22 December 2026)

You are drafting ONE section of a publication-style paper. Another agent drafts each other section; the director
assembles them. Write a LaTeX FRAGMENT only (no \documentclass, no \begin{document}), into the file named in your
task, inside /home/user/math-research/manuscript/paper/ . Do not edit any other file. Do not run git. Do not use
the network. No model names, no agent ids.

## The paper
Title (working): "Claw-free, net-free graphs are e-positive". Author line and acknowledgements are left blank.
Order of sections: 1 Introduction (P:) · 2 Background and related work (R:) · 3 Overview of the proof (O:) ·
4 Statements, conventions, external results, definitions (existing text: ../front.tex) · Part A (../part-A.tex) ·
Part B (../part-B.tex) · The Lean formalization (L:) · How this work was produced (H:) · Acknowledgements (blank) ·
References. Prefix every \label you create with the letter given for your section. You may \ref labels of the
existing text (read ../front.tex, ../part-A.tex, ../part-B.tex for them), e.g. F:thm:main, F:thm:A, F:thm:B,
F:def:epos, F:lem:bridge, B:thm:B, B:thm:avg, B:lem:C4, B:lem:closure, B:thm:structure, B:lem:reduction,
A:lem:in, A:sec:insertion. Macros and theorem environments: see ../preamble.tex (use only those, plus standard
amsmath; \EXT{V} and \EXT{Sym} are the tags of the two external inputs).

## What is proved (exact status; claim NOTHING beyond this)
- Theorem A (unconditional): every claw-free, net-free graph with independence number at most 3 is e-positive.
- Theorem B: IF every proper circular arc (PCA) graph is e-positive, THEN every connected claw-free, net-free graph
  with independence number at least 4 is e-positive (indeed all its blow-ups are).
- Main theorem (the Foley–Hoàng–Merkel conjecture, journal Conjecture 22) follows from A, B, multiplicativity over
  components, and the external theorem "every PCA graph is e-positive" = Lemma 6 + Theorem 21 of Vailaya,
  arXiv:2609.33124v3 (26 Oct 2026), a preprint. So the conjecture is proved GIVEN Vailaya's theorem. We do not
  reprove Vailaya's theorem and have not refereed his written proof.
- Lean: the full statement `FHM.fhm` (for every finite simple graph, ClawFree → NetFree → EPositive) is proved in
  Lean 4 (v4.34.0, Mathlib commit 5ed2965) with no sorry, no added axioms, no native_decide; axioms used: propext,
  Classical.choice, Quot.sound. The Lean proof of the PCA theorem is NOT ours: it is Vailaya's own formalization
  (github.com/goombamaui/ProperCircularArcGraphs, commit 9c0f9ab), imported at that pinned commit and compiled
  from source. So in Lean the statement is unconditional relative to the kernel, Mathlib and that library; in the
  written paper it is conditional on Vailaya's preprint.
- Nobody has announced, posted or submitted this work. NO HUMAN has checked the written proofs or the Lean
  development line by line as far as the project records show. All proofs, reviews, audits and computations in the
  repository were produced by AI systems under the direction of the project owner; three outside review documents
  (a referee report on the manuscript with a test archive, a priority search, an audit of the Lean statement) were
  supplied by the owner and the project records do not say by whom or how they were produced.
- Details: /home/user/math-research/STATE.md (written before today's "Stage 1"; Stage 1 facts are below),
  /home/user/math-research/LOG.md, /home/user/math-research/manuscript/verification-report.tex (+ vr-*.tex),
  /home/user/math-research/reviews/lean-fhm-audit.md, /home/user/math-research/memos/writeup/PACKET.md.

## Stage 1 facts (22 Dec 2026, after STATE.md was written)
- An outside referee report on version 2 of the manuscript reported two locally repairable sentences (Lemma 13.2
  Step 5: the image of a walk under the collapsing map is not a walk — fixed by deleting repeated terms; Lemma 6.15
  Step 1: the remark "it need not be good" was inaccurate and unused) and eight presentation items. All were
  checked against the source and fixed in version 3 (manuscript/CHANGES-v3.md). The Lean proof uses neither
  faulty sentence. The referee's test archive (12 programs) was re-run: all outputs identical to its recorded ones.
- An outside audit of the Lean statement found the explicit statement faithful; its open points (definitions of
  IsExpansion, C8, P7) were checked.
- Literature check (literature/R3-verified-citations.md, literature/R3-outside-search-check.md): READ THESE for
  anything about prior work. Key consequences: (i) the averaging identity (B:thm:avg) is known in substance
  (Guay-Paquet Props. 3.1, 4.1 for (3+1)-free posets; Crew–Haithcock–Reynes–Spirkl Section 5.3 / Cor. 26) — do not
  call it new; (ii) the strategy "induced C4 ⇒ homogeneous pair of cliques ⇒ averaging" is that of Crew et al.
  (their Lemma 28 for (3+1)-free posets; their Section 6 suggests the extension to claw-free graphs) — credit it;
  (iii) the implication "no crossing homogeneous pair ⇒ PCA" is close to a theorem of Chudnovsky–Seymour as quoted
  by King–Reed (arXiv:1102.0805v1, Theorem 4): a connected quasi-line graph with no nonlinear homogeneous pair of
  cliques is a circular interval graph or a composition of linear interval strips; graphs of our class are
  quasi-line (Nobili–Sassano Lemma 4.2); also Hermelin et al. Lemma 5.4, Oriolo–Pietropaoli–Stauffer Lemma 2.7.
  Present our structure theorem as a self-contained sharpening within this class, not as a new kind of dichotomy.
- These Stage 1 statements are provisional until the director confirms them; write so that single sentences can be
  edited.

## Rules
1. Claim nothing beyond the status above. No "we verified" about things no one verified. No hype words
   (breakthrough, remarkable, elegant, novel). Plain declarative sentences; define terms before use.
2. Cite ONLY with \cite{KEY} using the keys below, and only for statements that the two R3 files mark as verified
   (or "as quoted in"). If you need a reference that is not in the list, do not invent it: write the sentence
   without it and add a line `% NEEDS-REF: ...`. Never give a theorem/page number that the R3 files do not confirm.
3. Where the R3 files say an original was not seen (Stanley 1995, Stanley 1998, Macdonald, Viennot, Greene–Zaslavsky,
   Chudnovsky–Seymour III), cite it only for general attribution or "as quoted in [seen source]".
4. End your file with a LaTeX comment block `% SOURCES:` listing, for every factual sentence that is not
   mathematics proved in the paper, the repo file (and line or section) it comes from.

## Citation keys (bibliography is written by the director)
FHM19 (Foley–Hoàng–Merkel, EJC 2019) · Vailaya26 · BCC26 (Bayer–Castellano–Celano) · ChoHong22 · LiYang21
(Li–Yang, EJC 28(2) 2021 P2.40 / arXiv:1912.09717) · LLWY20 (Li–Li–Wang–Yang arXiv:2010.14312, disproves FHM Conj. 23)
· HHT17 (Hamel–Hoàng–Tuero) · Hikita25 · HMLW19 (Hermelin–Mnich–van Leeuwen–Woeginger) · OPS11 · NS15
(Nobili–Sassano) · BD03 (Brandstädt–Dragan) · KR11 (King–Reed) · CS08III (Chudnovsky–Seymour III; not seen) · GP13
(Guay-Paquet) · CHRS22 (Crew–Haithcock–Reynes–Spirkl) · GS00 (Gebhard–Sagan) · BN20 (Bernardi–Nadeau) · Hwang24 ·
JV13 (Josuat-Vergès) · Kravitz26 · RS23 (Rok–Szenes) · Paunov17 · PS17 (Paunov–Szenes) · DFvW20
(Dahlberg–Foley–van Willigenburg) · Stanley95 · Stanley98 · StanleyStembridge93 · GZ83 (Greene–Zaslavsky) ·
Viennot86 · Macdonald95 · GMRWW25 (Griffin–Mellit–Romero–Weigl–Wen arXiv:2504.06936) · MM26 (Matherne–Morales
arXiv:2607.21508) · Prajapati26 (arXiv:2607.26364) · WZZ26 (Wang–Zhang–Zhao arXiv:2607.27166) · CZ22 (Crew–Zhang
arXiv:2210.03803) · TV26 (Tom–Vailaya EJC 2026) · Lean4 (de Moura–Ullrich system description) · Mathlib (the
mathlib community).
