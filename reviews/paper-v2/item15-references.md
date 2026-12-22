# Item 15: reference check (22 December 2026)

Rule used: "verified" means read by the checker in the named document on this date. Everything else is
marked "not verified". Line numbers refer to `manuscript/fhm-paper.tex` as it stood during the check, page numbers of
the paper to the 64-page PDF. Downloads are in `literature/src/paper-v2/` (file names given below).

## 1. Stanley 1995: NOT OBTAINED, nothing about it is confirmed

Tried, in order:

| request | outcome |
|---|---|
| `https://math.mit.edu/~rstan/pubs/pubfiles/100.pdf` | refused by the environment's proxy, not by the site: "curl: (56) CONNECT tunnel failed, response 403"; "math.mit.edu:443 - connect_rejected, HTTP 403 (this session's network settings don't allow this host)" |
| `https://doi.org/10.1006/aima.1995.1020` | resolves to `linkinghub.elsevier.com/retrieve/pii/S0001870885710201` (HTTP 200): a redirect page to ScienceDirect with no article content (`stanley95-linkinghub.html`) |
| `www.sciencedirect.com/science/article/pii/S0001870885710201` | HTTP 403 from the site itself: "Are you a robot? Please confirm you are a human by completing the captcha challenge below." (`stanley95-sciencedirect-captcha.html`) |
| the same with `/pdf` and `/pdfft` | HTTP 403 from the site: the captcha page for `/pdf`; a page of the same size for `/pdfft` (not opened separately) |

The captcha was not worked around. No other official copy was found among the reachable hosts. The article can be read if
`math.mit.edu` is allowed in the environment's network settings, or if the owner supplies the PDF.

- (i) Theorem 2.5: not verified in the original.
- (ii) Net example in Section 5, Fig. 5, coefficient -6: section, figure number and wording not verified.
- (iii) Definition of X_G and any statement on the claw: not verified.
- (iv) The only locator the paper attaches to [Stanley95] is "Theorem 2.5" (lines 680 and 2671): not verified.

What secondary sources, read today, say about the article:

- Dahlberg-Foley-van Willigenburg, arXiv:1703.05770v3 (`dfvw-v3.pdf`), p. 6: "Lemma 2.3. [31, Theorem 2.5] For a graph
  G with vertex set V and edge set E we have that X_G = sum_{S subseteq E} (-1)^{|S|} p_{lambda(S)}." This agrees with the
  paper's formula and with its wording "as quoted in [DFvW20, Lemma 2.3]". The definition of X_G is cited there (p. 5) as
  "[31, Definition 2.1]"; Vailaya (p. 3) also cites "[20, Definition 2.1]".
- Same source, p. 6, Example 2.4: the claw has "e_(2,1^2) - 2e_(2,2) + 5e_(3,1) + 4e_(4)". Agrees with c_(2,2) = -2.
- Hamel-Hoang-Tuero, arXiv:1709.03354v1 (`hht.pdf`), p. 6: Figure 4 draws a triangle with one pendant vertex at each
  corner, that is the net, labelled "3-sun", caption "Example from Stanley [9] of a graph that is not e-positive". Proof of
  Lemma 3.1: "recall from Stanley [9] that the chromatic symmetric function for the 3-sun is X_G = 6e_{3,2,1} - 6e_{3,3} +
  6e_{4,1,1} + 12e_{4,2} + 18e_{5,1} + 12e_6". Their [9] is Stanley's 1995 article (Adv. Math. 111, 166-194).
  **The paper cites this lemma, but not the fact that it attributes the net and this expansion to Stanley.**
- Foley-Hoang-Merkel, journal p. 2: "this is the example originally given by Stanley [19] of a claw-free, non-e-positive,
  graph".
- Bayer-Castellano-Celano, arXiv:2612.27462v1, p. 1 (Introduction): "the net is the smallest non-e-positive but still
  claw-free graph, as shown in Stanley's original paper [16]".

An independent computation (all edge subsets, power sums, Newton's identities, exact arithmetic; it uses the power-sum
expansion, so it does not test the source) gave claw: 1, -2, 5, 4 for (2,1,1), (2,2), (3,1), (4); net: 6, -6, 6, 12, 18,
12 for (3,2,1), (3,3), (4,1,1), (4,2), (5,1), (6). Both agree with the paper and with the expansions quoted above.

## 2. Statements that a work was not seen

| line | paper p. | statement | action |
|---|---|---|---|
| 98-99 | 1-2 | net "originally given by Stanley" [FHM19] | accurate as attributed; keep [FHM19], do not cite Stanley95 directly |
| 197-198 | 4 | "attributed to Stanley's 1995 paper by [FHM19] and by [BCC26]; we have not seen the original" | must stay; [HHT17, Fig. 4 and Lemma 3.1] can be added as the source that gives the expansion |
| 212-213 | 4 | Enumerative Combinatorics 2, "which we have not seen" | must stay (not tried) |
| 314-316 | 7 | Chudnovsky-Seymour originals and 2005 survey not seen | must stay (not tried) |
| 361 | 8 | Stanley 1998, "We have not seen the original" | must stay (not tried) |
| 369 | 8 | Viennot, "not seen by us" | must stay (not tried) |
| 371 | 8 | Greene-Zaslavsky, "which we know through Gebhard and Sagan" | must stay (not tried) |
| 390-393 | 9 | list of works not seen; sites "could not be reached" | must stay, including "Stanley's papers of 1995 and 1998" |
| 440, 454 | 10 | "as quoted in" [RS23], [GS00] | must stay |
| 574 | 13 | Chudnovsky-Seymour theorem "as quoted by King and Reed" | must stay |
| 680, 2671 | 14, 52 | Stanley95 Theorem 2.5 "as quoted in [DFvW20, Lemma 2.3]" | must stay; the quotation was checked and is right |
| 2947-2951 | 58 | list of originals not seen | must stay, including [Stanley95] |

None can be removed on the basis of what was read today.

## 3. Foley-Hoang-Merkel: verified, no discrepancy

- The local copy `literature/src/1808.03391` is TeX dated 10 August 2018. The arXiv page shows one version only: "[v1] Fri, 10 Aug
  2018". arXiv PDF v1 (`fhm-arxiv.pdf`), p. 18: Conjecture 4.2 "A graph is strongly e-positive if and only if it is (claw,
  net)-free." and Conjecture 4.3 "If G is not e-positive, then G contains an induced claw or an induced net."
- Journal PDF (`fhm-ejc.pdf`), p. 17: Conjecture 21 and Conjecture 22 with the same wording. The quotations in the
  introduction match.
- p. 17 also has "All (claw, net)-free graphs up to and including 9 vertices were verified by computer to be e-positive"
  and Conjecture 23, introduced by "the following conjecture would be implied by Conjecture 22".
- p. 7: Theorem 4, items 2 (C_k) and 4 (co-triangle-free, citing Enumerative Combinatorics 2). p. 16: Corollary 17, with a
  computer-assisted proof. Both as the paper says.
- Bibliographic data: Electron. J. Combin. 26(3) (2019), #P3.51, doi 10.37236/8211, published 13 September 2019; authors
  Angele M. Foley, Chinh T. Hoang, Owen D. Merkel. The entry [FHM19] is correct.
- Terminology: journal p. 11 says "the complement of the net is called the 3-sun", while [HHT17] calls the net itself the
  3-sun. The paper's sentence about [HHT17] is right.

## 4. Vailaya: verified

The arXiv PDF v3 (`vailaya-v3.pdf`) is stamped "arXiv:2609.33124v3 [math.CO] 26 Oct 2026". The local TeX has the same wording
in the passages below; the local file carries no version stamp, so the page numbers are from the v3 PDF.

- p. 4, Definition 3: "... A proper circular arc graph is then the intersection graph of finitely many arcs of a circle,
  none of which contains another."
- p. 4, Lemma 6: "Every proper circular arc graph is tr G for some G = (G, (n+1, ..., n+k), (1, ..., k)), where G is a NUIG
  on [n+k] whose first k and last k vertices form cliques."
- p. 15, Theorem 21: "Let Gamma = tr G be a proper circular arc graph on n vertices, where G = (G, (n+1, ..., n+k), (1, ...,
  k)) as in Lemma 6. For any N in N, X_Gamma(x_1, ..., x_N) = tr M_G^(N), which is e-positive. In particular, Gamma is
  e-positive."

At the level of the statements, Lemma 6 supplies exactly the presentation that Theorem 21 assumes, so together they give
"every proper circular arc graph is e-positive". The introduction says the same (p. 2: "every proper circular arc graph is
e-positive (Theorem 21)"). In the local `Challenge.lean`, `pca_epositive` assumes only `IsPCA G`, as the paper says. The
proofs were not refereed here.

Bibliography, p. 21, exactly:
- "[11] T. Hikita. A proof of the Stanley-Stembridge conjecture. J. Amer. Math. Soc., published electronically August 28,
  2026. doi:10.1090/jams/1090. arXiv:2410.12758."
- "[12] B.-H. Hwang. Chromatic quasisymmetric functions and noncommutative P-symmetric functions. Trans. Amer. Math. Soc.,
  377(4):2855-2896, 2024. doi:10.1090/tran/9096. arXiv:2208.09857."

## 5. Hikita and Hwang

- arXiv pages: Tatsuyuki Hikita, v1 16 October 2024, v2 25 December 2025. Byung-Hak Hwang, v1 21 August 2022, v2 19 April
  2024. Neither page shows a journal reference or a publisher DOI, only the arXiv DOI.
- `doi.org/10.1090/jams/1090` exists and redirects (302) to `https://www.ams.org/jams/earlyview/#jams1090`.
- `doi.org/10.1090/tran/9096` exists and redirects (302) to `https://www.ams.org/tran/2024-377-04/S0002-9947-2024-09096-7/`.
- Both targets are on `www.ams.org`, refused by the environment's proxy ("connect_rejected, HTTP 403 (this session's
  network settings don't allow this host)"). The DOI metadata service (`api.crossref.org`) is refused in the same way.

Confirmed from the redirects alone: each DOI is registered to the journal the review names (J. Amer. Math. Soc., early
view; Trans. Amer. Math. Soc., 2024, volume 377, number 4). Not verified on a publisher page: author and title attached to
each DOI, Hwang's pages 2855-2896, Hikita's electronic date 28 August 2026. For these the only source read is Vailaya's
bibliography. No volume or pages for Hikita were found.

Locators: [Hikita25] is cited with "Corollary 1.8" (line 191). In arXiv v2, p. 5: "Corollary 1.8. The Stanley-Stembridge
conjecture is true." v1 has a different numbering (Theorem 3, Theorem 9; no Corollary 1.8), so the locator depends on the version. Keep "arXiv:2410.12758v2" in the entry if the DOI is added; the numbering of the
journal version was not seen (Vailaya cites "[11, Theorem 1.6 and Corollary 1.8]"). [Hwang24] is cited without a locator (line
372). The clause "using this reduction" (line 191) was not checked.

## 6. Brandstadt-Dragan: verified; the paper's sentence is imprecise

Source: `brandstadt-dragan-LinCircStr.pdf`, the journal version, pp. 285-303.

- p. 289, Fig. 2, graph S_3^-: vertices a, b, c, d, e, f; edges ae, eb, bf, fc, ad, dc, ed, df (eight). It is S_3 without the
  edge ef. Its induced 4-cycle is b-e-d-f. Vertex a is attached to the side ed, vertex c to the consecutive side df, and
  a, c are not adjacent.
- p. 289, Lemma 2.2: "Every induced subgraph of a CN-free graph G which is isomorphic to S_3 or S_3^- (see Fig. 2) doubly
  dominates G."
- p. 288, Lemma 2.1: "Every hole of a CN-free graph G doubly dominates G." (hole: induced cycle of length at least 5).
  p. 292, Theorem 2.8: quoted correctly in the paper. p. 287: "all proper circular arc graphs [30] are CN-free".

The paper's Lemma 14.1 (label B:lem:C4, lines 2092-2106) does use the names E_i: E_i is the set of vertices outside C whose
neighbours in C are exactly c_i, c_{i+1}, i in Z/4.
- Type I (C not dominating): only one of E_1 u E_3, E_2 u E_4 is non-empty. No two consecutive sides are used.
- Type II (C dominating): all E_i are non-empty and every stable set with at least four elements is {e_1, e_2, e_3, e_4}
  with e_i in E_i. So the lemma supplies four vertices, not two; "the two vertices found in Lemma 14.1" has no referent.

Which two: e_i and e_{i+1} for any i, from the same stable set. Check for i = 1 with the map c_1 -> e, c_2 -> d, c_3 -> f,
c_4 -> b, e_1 -> a, e_2 -> c:

| pair | adjacent? | reason | S_3^- |
|---|---|---|---|
| c1c2, c2c3, c3c4, c4c1 | yes | cycle | ed, df, fb, be: edges |
| c1c3, c2c4 | no | C induced | ef, db: non-edges |
| e1c1, e1c2 | yes | e1 in E_1 | ae, ad: edges |
| e1c3, e1c4 | no | e1 in E_1 | af, ab: non-edges |
| e2c2, e2c3 | yes | e2 in E_2 | cd, cf: edges |
| e2c1, e2c4 | no | e2 in E_2 | ce, cb: non-edges |
| e1e2 | no | same stable set | ac: non-edge |

All 15 pairs agree (the edge sets were also compared by program). Opposite sides (e_1, e_3) do not give S_3^-: no vertex
of the cycle would then be adjacent to both. If e_1 and e_2 were adjacent the graph would have nine edges, so the
stability condition is needed.

The review's wording is mathematically correct, and E_1, E_2 are the paper's own notation. But "stable transversal" is not a
term of the paper, and E_1, E_2 are not yet defined in Section 2.4, so they need a reference to the lemma. Proposed replacement for lines
290-292:

> There is one overlap. Suppose that the $4$-cycle $C=c_1c_2c_3c_4$ is dominating, and let $\{e_1,e_2,e_3,e_4\}$ be a stable set as in
> Lemma~\ref{B:lem:C4}(II), where the neighbours of $e_i$ in $C$ are exactly $c_i$ and $c_{i+1}$. Then $C$ together with $e_1$ and $e_2$, one vertex from
> each of two consecutive sides, induces the graph called $S_3^-$ in \cite[Fig.~2]{BD03}, which is doubly dominating by Lemma~2.2 of \cite{BD03}.

## 7. Guay-Paquet; Crew-Haithcock-Reynes-Spirkl: locators verified

Guay-Paquet, arXiv:1306.2400v1 (`gp-v1.pdf`):
- p. 6 (Section 4) defines F_k(b_12(G)) as "the probability that G and M have exactly k edges in common", M "a random matching with min{r,
  s} edges ... taken uniformly at random".
- p. 7, Proposition 4.1(iv): "Every vector of the form b_12(G) in V_r^s is a convex combination of udu vectors or dud
  vectors." The proof identifies the coefficients with the F_k. The definition of the matching is therefore just before the
  proposition; "Section 4, Proposition 4.1" would be the most exact locator.
- p. 5, Proposition 3.1 (modular law). p. 7, Theorem 5.1: the paper's quotation (line 190) is exact.

Crew et al., arXiv:2209.14176v1 (`chrs-v1.pdf`):
- p. 16, Section 5.3 "Homogeneous Partitions", Corollary 26: "... Then Lift(L; H*) is an element of Ker(X_{k+1})."
- pp. 17-19: Lemma 28 (poset case; its conclusion on p. 18: "Then V_1 and V_2 are a homogeneous pair of cliques in the
  incomparability graph G of P") and its combination with Guay-Paquet's argument.
- p. 21, Section 6: "it seems plausible that the proof above in Lemma 28 (...) can work in a larger class of graphs"; "it is not
  the case that each C_4 in a claw-free graph necessarily extends to a homogeneous pair of cliques, but it may be true
  upon adding a much smaller number of forbidden induced subgraphs".

The sentences at lines 168, 342-350 and 535-538 agree with these. The three quoted fragments are exact.

## 8. arXiv:2612.27462: verified

`bcc-v1.pdf`, stamped "arXiv:2612.27462v1 [math.CO] 16 Dec 2026", p. 1 (abstract): "It remains open whether graphs that are
claw-free and net-free are e-positive (and hence Schur-positive), as conjectured by Foley-Hoang-Merkel (2018)." The paper's
quotation is exact. The introduction (p. 1) cites the conjecture as "[8, Conjecture 4.2]", the numbering of the preprint.

## Addendum (director, later on 22 December 2026): Stanley 1995 obtained

After the owner allowed the host math.mit.edu, the article was downloaded and read as page images. Theorem 2.5 and the
example of the net are as cited; see `literature/src/paper-v2/stanley95/README.md`. The statements above that the
article was not obtained describe the situation before this. A fresh checker compared every citation of the article in
the paper with the scan and found all correct.
