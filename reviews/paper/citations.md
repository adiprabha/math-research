<!-- Director's header (22 Dec 2026, 17:0x UTC). Report of a fresh agent (Opus) on the DRAFT paper assembled at 16:56 UTC
     (before the corrections it lists were applied; line numbers refer to that draft, not to manuscript/fhm-paper.tex).
     Copied unchanged below. What was done with each item: reviews/paper/RESPONSE.md. -->

# Citation check of fhm-paper.tex (22 December 2026)

Method: R3-verified-citations.md (V) and R3-outside-search-check.md (C) read in full. 28 arXiv PDFs (the cited versions), the FHM journal PDF
and Brandstaedt-Dragan 2003 downloaded and searched directly; arXiv API for 30 records; EJC pages for three papers.
Own script: code/ex.py. "OK" = the attributed statement was found in the source with that number, or in V/C.

## A. Required changes

A1. l.209, "This does not affect Conjectures 21 and 22." FHM p.17 has a sentence that appears to contradict this: "Then the following conjecture would be
    implied by Conjecture 22: Conjecture 23." Read with the disproof of 23 this would refute the main theorem, so the sentence cannot stand
    unexplained. FHM's implication holds only when G is (claw, net)-free (G' then is too); an e-positive G may contain a claw.
    Li-Li-Wang-Yang Thm 3.6: the counterexamples are twins of the tadpoles T<4,b>, b>=1. Computed for b=1,2,3 (twin at the degree-3 vertex):
    not e-positive, all contain an induced claw. In general the degree-3 vertex of a tadpole T<4,b> with its two cycle neighbours
    and its tail neighbour is an induced claw, and it survives twinning.
    Replacement: "Foley, Ho\`ang and Merkel write that Conjecture~23 would be implied by Conjecture~22. This holds for graphs $G$ with no
    induced claw and no induced net, since adding a true twin creates neither; but an $e$-positive graph may contain a claw. The
    counterexamples of \cite[Theorem~3.6]{LLWY20} are obtained from a $4$-cycle with a path attached at one vertex, and they contain induced claws. So
    they do not contradict Conjectures~21 and~22."
A2. l.727, Macdonald "Chapter~I, (2.4)" for the 2nd edition. V A3 and Correction 3: number seen only through Kravitz, for the 1st edition (1979) and
    only for the basis statement. Replacement: "see Chapter~I, Section~2; not seen by us". Not respected at present.
A3. l.738-739 and l.2813 (Example B:ex:net), Stanley 1995 Theorem 2.5: original not seen. Add
    "as quoted in \cite[Lemma~2.3]{DFvW20}" (confirmed there: "[31, Theorem 2.5]").
A4. l.368, formula m_(n,k)=p_n p_k-p_{n+k}: Rok-Szenes assume n>k; for n=k the formula is false (p_n^2-p_2n=2m_(n,n)).
    Replacement: "... to the formula $m_{(n,k)}=p_np_k-p_{n+k}$ for $n>k$."
A5. l.328, definition of proper W-join: with empty cliques allowed (Section B:sec:prelim: the empty set is a clique) the pair of two empty sets
    qualifies vacuously and "crossing iff proper W-join" is false. OPS Definitions 2.4, 2.5 and Lemma 2.8 say non-empty.
    Replacement: "is a homogeneous pair of non-empty cliques $(A,B)$ in which ...".
A6. l.317, "\cite{CS08III}" as the place of the quoted structure theorem. King-Reed attribute it to their [6] = Chudnovsky-Seymour, "The structure of
    claw-free graphs", Surveys in Combinatorics 2005 (and use [5] Claw-free graphs VII, [7] V), not to paper III. V B9 allows CS08III only for the
    introduction of circular interval graphs. Replacement: "The closest earlier results belong to the structure theory of
    claw-free graphs of Chudnovsky and Seymour, who introduced circular interval graphs (see \cite{CS08III})." and after "attribute to
    Chudnovsky and Seymour" add "(they refer to the survey \emph{The structure of claw-free graphs}, 2005)". Survey data in two reference lists
    (King-Reed [6]; Wang-Zhang-Zhao [2]): London Math. Soc. Lecture Note Ser. 327, Cambridge Univ. Press, 2005, 153-171 (pages in the latter only).
A7. TV26 is in the bibliography and never cited. Delete it, or cite it in the list of partial results.
A8. Lists of works not seen are incomplete. l.394-395 omits Stanley-Stembridge 1993; l.3328-3329 omits Stanley-Stembridge 1993
    and Enumerative Combinatorics 2 (V Group 2: seen in reference lists only).
A9. l.214-216: Enumerative Combinatorics 2 is named with no bibliography entry (the source has a NEEDS-REF comment). Data seen in
    the lists of HHT [11] and DFvW [33]: R. P. Stanley, Enumerative Combinatorics, Vol. 2, Cambridge University Press, 1999.

## B. Smaller accuracy points

B1. l.357, OPS Theorem 4.3 is for connected G. Add "in a connected graph".
B2. l.303-304, Nobili-Sassano Theorem 4.3 takes a canonical stable set S of G with t>=4 elements. Add "(stated there for a canonical stable set with at
    least four elements)".
B3. l.291, "misses $u'$" can be read as "does not contain". Better: "$u'$ has no neighbour on the induced $4$-cycle".
B4. l.294: Lemma B:lem:C4 does not mention S_3^-. Better: "the cycle together with two vertices $e_i,e_{i+1}$ of Lemma~\ref{B:lem:C4}(II) induces the graph
    $S_3^-$ of \cite{BD03}" (checked by script on the 8-vertex example).
B5. l.703: the preprint has "If" with a capital in the quotation.
B6. Comments to remove before the source is distributed: "NOTE TO DIRECTOR" l.165, "NEEDS-REF" l.215, "CI-RESULT" l.3085, "OWNER" l.3352, and the SOURCES
    blocks. The comment l.3407-3409 says every entry was checked; the entries Lean4 and Mathlib are not in V or C (now confirmed, see D).

## C. Citations by place

Introduction
- Stanley95 introduced X_G: OK (general attribution). FHM19 Conj. 22/21 = 4.3/4.2, quotations, "strongly e-positive": OK, read in the journal PDF.
- Kravitz26 claw smallest: OK ("the smallest non-e-positive graph", Section 1.2). FHM19 net by Stanley: OK (p.2).
- Vailaya26 Lemma 6 + Theorem 21: OK, read. GP13, CHRS22 (use and suggestion): OK.

Section 2
- StanleyStembridge93/Stanley95 conjecture: OK. GP13 Thm 5.1 quotation: OK, exact. Hikita Cor. 1.8 "using this reduction": OK. GMRWW25 quotation: OK, exact.
- DFvW20 Example 2.4: OK, exact; also recomputed. Net attributed by FHM19 and BCC26: OK. HHT17 Lemma 3.1, "3-sun": OK; (claw,4K1)-free gives alpha<=3.
- FHM19 9-vertex sentence: OK, exact. Conj. 23: OK. LLWY20 disproof: OK; "does not affect": see A1.
- FHM19 Thm 4 items 4 and 2, Cor. 17 "partly by computer"; HHT17 Lemma 2.6, Thms 3.2, 3.3: OK.
- CZ22 corollary: OK (abstract: "when the stability number of G is 2"; the underlying result is Stanley's).
- LiYang21: OK, in the abstract of the journal page as well as in arXiv v1. ChoHong22: OK. BD03 for unit interval graphs being CN-free: OK (p.287).
- BCC26 quotation, date and theorem: OK. MM26, Prajapati26, WZZ26: OK. "contain one of these two graphs": OK (family 1 contains G2; Q = G1 plus a twin).
- Vailaya26 quotations (q=1; formalized in Lean 4; AI statement): OK, exact. No occurrence of claw, net, Foley: OK.
- BD03 conventions, Thm 2.8 quotation, Lemmas 2.1, 2.2, triangle case, PCA are CN-free, no "homogeneous", no symmetric functions: OK.
- NS15 Lemma 4.2, Defs 4.2-4.4, Thm 4.3, claims (iii.1)-(iii.2), "circular" only in a reference title: OK, with B2.
- OPS11 Section 2, Lemmas 2.7, 2.8, Theorem 4.3: OK, with A5 and B1. KR11 Theorem 4 quotation: OK, exact. CKPS11 3.1.3: OK.
- HMLW19 Lemma 5.4 quotation, Theorem 6.8 summary: OK.
- GP13 Props 3.1, 4.1, random matching; CHRS22 Cor. 26, Section 5.3, Lemma 28, Section 6 quotations: OK, exact.
- Stanley98 via Paunov17 Section 2 and RS23 Section 2, Theorem 2.2: OK. RS23 4.1: see A4. PS17 Theorem 1.21: OK.
- Viennot86, BN20 Thm 2.4, GZ83 via GS00 Thm 1.2, "three further proofs", Hwang24, JV13: OK. Kravitz26 Thm 1.1: OK; the use for (n), (n-1,1) is right (hooks).

Section 3: Vailaya26, Stanley98 as quoted in RS23, Viennot86, GZ83 as quoted in GS00, GP13, CHRS22, KR11, OPS11, NS15: OK.
Section 4: Vailaya data, Definition 3, Lemma 6, Theorem 21: OK. Challenge.lean `pca_epositive`, `IsPCA`: OK in the local copy. Macdonald, Stanley 2.5: A2, A3.
Part C: Lean4, Mathlib, Vailaya26 general: OK. Outside audit verdict "faithful with caveats": OK, exact. Commit id not re-checked.
Line numbers, module counts and log figures of Part C were not part of this check.

## D. Bibliography

All 40 entries compared; no missing keys. Titles, authors, versions and years of all 29 arXiv-identified entries agree with the arXiv API (LiYang21 has the journal title, which differs from the arXiv title; correct as printed).
FHM19, LiYang21, TV26: agree with the EJC metadata (volume, number, article number, DOI). JV13, GS00: journal data agree with the arXiv record.
Lean4, Mathlib: agree with the reference list of Vailaya v3 ([7], [13]); Mathlib DOI also in the arXiv record 1910.09336.
No wrong field found. Confirmed from reference lists only, original page not seen: Stanley95, Stanley98, StanleyStembridge93, GZ83, Viennot86, CS08III,
Macdonald95, Lean4, Mathlib pages. BD03: from C and the page headers of the author's copy. Macdonald95: some lists give 1998 (reprint), others 1995.
For information, from Vailaya v3's list and not checked at the publisher: Hikita appeared in J. Amer. Math. Soc. (electronically 28 August 2026, doi 10.1090/jams/1090),
Hwang in Trans. Amer. Math. Soc. 377(4) (2024), 2855-2896.

## E. Corrections listed in the R3 files

V Corrections: 1 done; 2 done; **3 not done (A2)**; 4 done (in Sections 1-3); 5-14 done as far as they concern the paper.
C section 4: 1 done (v2 title, two families); 2 done (Theorem 4.3, not the abstract); 3 done (Chudnovsky-Seymour); 4 done; 5, 6 done.

## F. Relation statements

- BD03: accurate. Theorem 2.8 holds for the whole connected class, so it does not separate PCA from non-PCA. The derivation that (c) is equivalent to
  "every induced cycle of length >= 4 is doubly dominating" is proved in the text and correct.
- NS15: accurate, with B2. "Homogeneous implies semi-homogeneous" is proved in the text and correct.
- Chudnovsky-Seymour via King-Reed: accurate (connected, quasi-line, direction of implication, nonlinear = crossing). See A6 for the source.
- "crossing iff proper W-join": proved in the text, correct after A5.
- "For a dominating 4-cycle no such extension exists": follows from Step 4 of the proof of B:thm:structure (type II gives e in E_2 mixed on A). Correct.

## G. Example graphs (code/ex.py)

PCA was tested by solvability of the local-tournament orientation constraints, not through the paper's theorem.

| graph | claw-free | net-free | alpha | other claims checked |
|---|---|---|---|---|
| claw | no | yes | 3 | expansion as cited, c_(2,2)=-2 |
| net | yes | no | 3 | c_(3,3)=-6; contains induced paw and co-paw |
| C7 | yes | yes | 3 | PCA; not an incomparability graph |
| H (7 vertices, 12 edges) | yes | yes | 3 | induced C5; no induced C4; not PCA; not an incomparability graph; e-positive; no crossing pair |
| P7 | yes | yes | 4 | PCA; ends are a dominating pair |
| P5 | yes | yes | 3 | expansion as printed |
| F (8 vertices) | yes | yes | 4 | connected; {u',v'} dominating pair; u' has no neighbour on the C4; not PCA; crossing homogeneous pair; c_(4,4)=48=(32+64)/2; averaging identity for all coefficients; alpha(G_0)=3; G_2 disconnected |
| F - b_2 | yes | yes | 4 | connected, 7 vertices |
| F + a_3 (9 vertices) | yes | yes | 4 | pair semi-homogeneous, not homogeneous |
| C4 with a vertex on each edge | yes | yes | 4 | C4 dominating; C4 plus two consecutive vertices = S3^-; no crossing pair |
| K_{1,4} | no | yes | 4 | c_(2,2,1)=-3; not PCA |
| net plus one vertex | yes | no | 4 | c_(4,3)=-2; not PCA |
| two 12-vertex graphs (graph6 in Prajapati) | yes | no | 4, 5 | 12 and 8 induced nets |

All claims in the text about these graphs are correct.
