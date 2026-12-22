# R3: check of the outside priority search (literature/outside-priority-search-2026-12-22.md)

Started Tue Dec 22 16:32:50 UTC 2026; written Tue Dec 22 16:42:41 UTC 2026.
Quotations were read by the checker in the source named; "p." = page of the PDF of that version. PDF extraction loses
some sub/superscripts, which are restored here; ligatures are repaired. Nothing from memory is used as evidence.

## 0. Summary

1. The status statements of the outside search are correct as far as they can be checked. No error that changes a
   priority conclusion was found. Imprecisions are listed in section 4.
2. The full published text of Brandstädt–Dragan 2003 WAS obtained and read (sections 1–2 completely, the rest searched).
3. **The outside search omits the closest prior structure theory**: the Chudnovsky–Seymour theorem on quasi-line graphs
   without nonlinear homogeneous pairs of cliques, and Hermelin–Mnich–van Leeuwen–Woeginger. "Nonlinear homogeneous pair"
   is the manuscript's "crossing homogeneous pair". See section 3.4. These must be cited beside the structure theorem.

## 1. Key claims

| Claim in the outside search | Verdict | Source, location, quotation |
|---|---|---|
| (i) Bayer–Castellano–Celano: conjecture open | CONFIRMED | arXiv:2612.27462v1 (only version; submitted 16 Dec 2026), abstract: "It remains open whether graphs that are claw-free and net-free are e-positive (and hence Schur-positive), as conjectured by Foley–Hoàng–Merkel (2018)." |
| (i) Theorem 1.1: Schur coefficients (a,b,1^k), claw-free | CONFIRMED | p. 2: "Let G be a claw-free graph on \|V(G)\| ≥ λ1+λ2 vertices and set k = \|V(G)\|−λ1−λ2. The coefficient of s_(λ1,λ2,1^k) in X_G is the number of G-labeled tunnel hook coverings (S,T) with the identity permutation such that …". Conjectures 2.9 (e-positive) and 2.10 (Schur-positive) are as described |
| (ii) Vailaya: title, dates | CONFIRMED | arXiv:2609.33124, "Proper circular arc graphs are e-positive"; v1 Sun 27 Sep 2026, v2 Thu 22 Oct 2026, v3 Mon 26 Oct 2026 (arXiv history) |
| (ii) Theorem 21 | CONFIRMED | v3 p. 15: "Let Γ = tr G be a proper circular arc graph on n vertices, where G = (G,(n+1,…,n+k),(1,…,k)) as in Lemma 6. For any N ∈ ℕ, X_Γ(x1,…,xN) = tr M_G^(N), which is e-positive. In particular, Γ is e-positive." Same number in v1 and v2 |
| (ii) Lean repository linked in the paper | CONFIRMED | v3 p. 3 (local TeX l. 119): the words "Lean formalization repository" are a link to https://github.com/goombamaui/ProperCircularArcGraphs |
| (ii) AI acknowledgement in §9 | CONFIRMED | v3 §9 Acknowledgments, p. 20: "During the preparation of this manuscript, the author used Claude Opus 5.0, Opus 5.5, and GPT-6-Sol for exploratory discussion, computationally checking conjectures, and improving prose. All arguments presented above were independently verified by the author who assumes full responsibility for the mathematics in the paper." |
| (iii) FHM Conjectures 4.2/4.3 became 21/22 | CONFIRMED | Electron. J. Combin. 26(3) (2019), P3.51, published 2019/09/13 (journal page metadata), PDF read. p. 17: "Conjecture 21. A graph is strongly e-positive if and only if it is (claw, net)-free." "Conjecture 22. If G is not e-positive, then G contains an induced claw or an induced net." |
| (iii) twinning conjecture is no. 23 | CONFIRMED | p. 17: "Conjecture 23. If G is e-positive, then G′ is e-positive." (G′: a true twin of a vertex added) |
| (iii) Corollary 17 | CONFIRMED | p. 16: "If G is a (claw, co-claw)-free graph that is not isomorphic to the net, then G is e-positive." The proof is partly by computer: "all graphs in F1 and F2 were verified by computer program to be e-positive" |
| (iii) computer verification through nine vertices | CONFIRMED | p. 17: "All (claw, net)-free graphs up to and including 9 vertices were verified by computer to be e-positive." Also p. 2: "We have verified our conjecture for graphs up to 9 vertices." |
| (iii) necessary direction | CONFIRMED | p. 17: "Clearly if a graph is strongly e-positive, then it is (claw, net)-free since both the claw and net are not e-positive." |
| (iv) Hamel–Hoàng–Tuero Lemma 3.1 | CONFIRMED | arXiv:1709.03354v1 p. 6: "A graph that is H-free for H equal to {claw, diamond}, {claw, K4}, {claw, 4K1}, {claw, C4}, {claw, 2K2}, or {claw, co-claw}, is not necessarily e-positive." The proof uses one graph, which they call "the 3-sun graph (Figure 4)"; it is diamond-free there, so it is the net, NOT the usual 3-sun. Do not copy their name |
| (iv) Theorems 3.2, 3.3 | CONFIRMED | "If G is (claw, paw)-free, then X_G is e-positive."; "If G is (claw, co-paw)-free, then X_G is e-positive." |
| (v) Li–Yang | CONFIRMED | arXiv:1912.09717v1 abstract: "we establish the e-positivity of generalized pyramid graphs and 2K2-free unit interval graphs"; journal version EJC, title "On the e-Positivity of (claw, 2K2)-Free Graphs", 2021/06/18, P2.40 (metadata; URL v28i2p40) |
| (vi) Li–Li–Wang–Yang disproves only the twinning conjecture | CONFIRMED | arXiv:2010.14312v1: "Conjecture 1.1 [2, Conjecture 23] If G is e-positive, then so is G_v for any vertex v …"; abstract: "we disprove the latter conjecture of Foley, Hoàng and Merkel" |
| (vii) Guay-Paquet Theorem 5.1 | CONFIRMED | arXiv:1306.2400v1 p. 7: "If every (3+1)- and (2+2)-free poset is e-positive, then every (3+1)-free poset is e-positive." |
| (viii) Hikita | CONFIRMED (arXiv part) | arXiv:2410.12758v2 (v1 16 Oct 2024, v2 25 Dec 2025), Corollary 1.8: "The Stanley–Stembridge conjecture is true." It uses Guay-Paquet's reduction. JAMS: the DOI 10.1090/jams/1090 resolves to the JAMS early-view page; bibliographic record not read |
| (ix) Matherne–Morales | CONFIRMED | arXiv:2607.21508v2 (v1 23 Jul 2026, v2 31 Jul 2026): two line graphs on 12 vertices, not Schur-positive. Remark 2.3 (p. 3) says G1 "has a net … as a subgraph". The abstract says both examples "were found using ChatGPT-5.6 Sol Pro" |
| (ix) Prajapati | CONFIRMED | arXiv:2607.26364v2 (v1 29 Jul, v2 22 Aug 2026), abstract: "over all 216,777 connected claw-free graphs on at most 11 vertices shows that every one is Schur-positive"; "1,728,404 connected claw-free graphs on 12 vertices finds exactly two non-Schur-positive isomorphism classes". The date of the public code (22 July) was not checkable |
| (ix) Wang–Zhang–Zhao | CONFIRMED, TITLE OUT OF DATE | arXiv:2607.27166: v1 (29 Jul) "An infinite family …"; current v2 (31 Jul 2026) is titled "Two infinite families of counterexamples to the Stanley–Gasharov conjecture", with a second, non-line-graph family from a 13-vertex graph Q |
| (ix) any net-free counterexample? | NO (checked by computation and reading) | Both 12-vertex graphs (graph6 K?`CRAWWUXIM, K?`CR@`bAbRB, the codes in Prajapati's README and abstract) contain induced nets (12 and 8 of them; own script). Q contains G1 as an induced subgraph (v2 §4.1), and the infinite families contain G2 resp. Q as induced subgraphs, so all contain induced nets. None of the three papers discusses net-freeness; they do not bear on the Foley–Hoàng–Merkel conjecture |
| (x) Crew–Zhang | CONFIRMED | arXiv:2210.03803v3 (v1 7 Oct 2022, v3 15 May 2025), abstract: "this result also admits as a corollary a simple proof of the e-positivity of X_G when the stability number of G is 2"; the claw-free interpretation is conjectural (Conjecture 29) |
| (xi) Tom–Vailaya | CONFIRMED | arXiv:2503.19344v1: "gluing a sequence of unit interval graphs and cycles results in an e-positive graph"; EJC 2026/04/14, P2.9 (metadata; URL v33i2p9). The FPSAC/SLC record was not checked |
| (xii) Griffin–Mellit–Romero–Weigl–Wen | CONFIRMED (arXiv part) | arXiv:2504.06936v1 abstract: "we obtain another proof of the Stanley-Stembridge conjecture and rederive Hikita's formula". Crelle: DOI resolves to the De Gruyter page; record not read |
| (xiii) Stanley 1995: the net | SECONDARY ONLY | FHM p. 2: "The net … is the example originally given by Stanley [19] of a claw-free, non-e-positive, graph". HHT p. 6: "recall from Stanley [9]" X = 6e_321 − 6e_33 + 6e_411 + 12e_42 + 18e_51 + 12e_6. Crew–Zhang state the same expansion for the net. The original was not opened |
| (xiii) EC2 Exercise 7.47(j) | SECONDARY ONLY | HHT, "Lemma 2.6. [11, Exercise 7.47j] If G is co-triangle-free, G is e-positive." ([11] = EC2). Original not opened |
| (xiv) González Hermosillo de la Maza–Jing–Masjoody | CONFIRMED (abstract) | arXiv:1901.00043v1: "every connected (claw, bull)-free graph is either an expansion of a path, an expansion of a cycle, or the complement of a triangle-free graph" |
| (xiv) Fan–Shao | CONFIRMED (abstract) | arXiv:2612.17920v2 (v1 11 Dec, v2 14 Dec 2026): "every connected claw-free, net-free graph G with α(G)=rad(G) ≥ 3 and no induced cycle of length at least five has a simplicial vertex". No chromatic symmetric functions |
| (xiv) Brandstädt–Dragan–Köhler | CONFIRMED | Full text read in part (author's PDF, hamcycle.pdf): "Theorem 2.3. Every connected CN-free graph G has an induced dominating path"; bibliographic data from the author's publication list: SIAM J. on Computing 30 (2000), 1662–1677; WG'99, LNCS 1665, 364–376. Day of publication and issue number not checked |
| (xiv) Bang-Jensen–Hell 1994 | NOT CHECKABLE HERE | the DOI resolves to Elsevier (403); graphclasses.org not reachable |
| Asgarli et al. I, II cite Vailaya | CONFIRMED | arXiv:2612.31201v1, 2612.31202v1 (18 Dec 2026): both list [Vai26] |
| D. Wang–W. Wang: citation to Vailaya only in the later version | CONFIRMED | arXiv:2608.22184: v1 has no occurrence of "Vailaya", v2 (11 Oct 2026) cites it |
| Vailaya repository, comparator protocol | CONFIRMED (files) | raw.githubusercontent.com, README.md and comparator/README.md at main; README.md also at commit 9c0f9ab, identical size. "Challenge.lean imports only Mathlib … with sorry proofs" |
| Repository CI runs, issue counts, commit dates | NOT CHECKABLE HERE | github.com and api.github.com returned 403 (session policy). A successful CI run is therefore unconfirmed; the repo's own audit (literature/vailaya-audit/) built the files |
| OpenAI math, scope 169 | CONFIRMED (file) | raw file lean/docs/169.md: "The formalization proves this over ℕ[q]" for "every natural unit interval graph". Public release date not checkable; the manuscript date September 24 2026 is in the directory name. BCC and Vailaya v3 both cite this work |
| 1337isnot1337/solved-conjectures, issue 338 | PARTLY | the repository README lists "Tom–Vailaya's weighted trace conjecture" with the partial-verification mark. Issue, date and disclaimer not checkable |
| Carptopus, two Zenodo records | CONFIRMED | 10.5281/zenodo.24751240 (2026-12-02) and .24971451 (2026-12-08), both v0.1-beta: "Public Beta preprint; internally audited, external review pending." Neither concerns net-free graphs in general |
| Citation counts, MathOverflow 513515, seminar pages, program lists, MathDB, Symmetric Functions Catalog, listing dates, date screen of math.CO | NOT CHECKABLE HERE | hosts not reachable, or not attempted (listing dates, screen). The MathOverflow question is cited in 2607.21508v2 as [Kod], so its existence is confirmed second-hand |

## 2. Brandstädt–Dragan 2003

**Source.** A. Brandstädt, F.F. Dragan, "On linear and circular structure of (claw, net)-free graphs", Discrete Applied
Mathematics 129 (2003) 285–303. Published version, 19 pages, from the second author's page
https://www.cs.kent.edu/~dragan/LinCircStr.pdf (linked from fpapers.html; not from publ.html).

**Text.** Convention (p. 288): "In this paper we consider finite connected undirected graphs G = (V,E) without loops and
multiple edges."

- p. 288: "We say that a set S ⊆ V dominates G if N[S] = V, and S doubly dominates G if every vertex of G \ S has at least
  two neighbors in S." "A dominating pair of G is a pair of vertices v,u ∈ V such that every induced path between v and u
  dominates G." "A hole H_k is an induced cycle of length k ≥ 5." A cycle has length k ≥ 3, so an induced triangle counts as an induced cycle.
- Lemma 2.1 (p. 288): "Every hole of a CN-free graph G doubly dominates G."
- Lemma 2.2 (p. 289): "Every induced subgraph of a CN-free graph G which is isomorphic to S3 or S3^− (see Fig. 2) doubly dominates G."
  (S3^−: triangles a,d,e / b,e,f / c,d,f with the edge ef removed, i.e. edges ad, ae, be, bf, cd, cf, de, df.)
- **Theorem 2.8 (p. 292): "Every CN-free graph G has an induced doubly dominating cycle or a dominating pair."**
  In the proof, for S3^−, "the induced cycle (e,b,f,d,e) doubly dominates G"; for S3 the cycle is the TRIANGLE (e,f,d,e).
- Proper circular arc graphs occur only in the introduction (p. 287): "Clearly, all proper circular arc graphs [30] are CN-free,
  and circular arc graphs [29] which are not interval graphs have a dominating cycle and, hence, enjoy such a kind of
  circular structure", and "Examples of those families are unit interval graphs, claw-free AT-free graphs and proper circular
  arc graphs."
- Independence number: no structural hypothesis on it; it occurs only as an algorithmic problem (Section 4).
- Induced C4: no statement about every induced C4; one C4 occurs in the proof of Theorem 2.8 (above).
- Homogeneous pairs: not mentioned.

**Relation to the structure theorem.**
1. B–D does not state or imply any of (a)⇔(b)⇔(c). Theorem 2.8 is an existence statement true of EVERY connected
   (claw, net)-free graph, PCA or not, so it cannot separate the two sides. It gives no reduction to PCA graphs.
2. *Condition (c) in B–D's terms.* In a claw-free graph a dominating induced C4 is doubly dominating (if u has the single
   neighbour c_i in C, then c_i; u, c_(i−1), c_(i+1) is a claw). So (c) says: every induced C4 is a doubly dominating cycle.
   With B–D Lemma 2.1, (c) is equivalent to: **every induced cycle of length at least 4 is doubly dominating**. B–D ask for
   ONE doubly dominating cycle or a dominating pair; (c) asks it of ALL induced C4s (longer cycles are automatic by Lemma 2.1).
   This reformulation is a derivation of this check, not a quotation.
3. *Separating examples* (all connected, (claw, net)-free, α = 4; checked by script):

   | Graph | doubly dominating cycle | dominating pair | every C4 dominating | PCA |
   |---|---|---|---|---|
   | path P7 | no | yes | yes (none) | yes |
   | cycle C8 | yes | no | yes (none) | yes |
   | F8: path u′–u, u adjacent to a1,a2; a1a2, b1b2, a1b1, a2b2; b1,b2 adjacent to v; v–v′ | no | yes (u′,v′) | **no** (a1a2b2b1 misses u′,v′) | **no** |
   | F8 plus a vertex w adjacent to u′,v′ (9 vertices) | yes (length 7) | no | **no** | **no** |

   So each alternative of Theorem 2.8 occurs with G PCA and with G not PCA. In F8, ({a1,a2},{b1,b2}) is a crossing homogeneous pair.
   Over all connected (claw, net)-free graphs with α ≥ 4 and n ≤ 10 (3, 34, 242, 1510 graphs for n = 7..10; non-PCA 0, 3, 39, 352)
   the script confirms Theorem 2.8, Lemma 2.1, (a)⇔(c), and the reformulation in item 2, with no exception. PCA was tested
   by solvability of the local-tournament orientation constraints, not through the manuscript's theorem.
4. *Real overlap to acknowledge.* If a dominating C4 is of type II in the manuscript's C4 lemma (B:lem:C4), with e1,…,e4
   stable, then C ∪ {e_i,e_(i+1)} induces S3^−. B–D Lemma 2.2 and the proof of Theorem 2.8 therefore already contain the fact
   that such a C4 dominates. The parts α(G) = 4 and "type I otherwise" are not in B–D (for α = 4 see Nobili–Sassano below).

**Relation to Theorem B.** None beyond the common graph class; B–D contains no symmetric functions and no statement from
which e-positivity of the class follows.

## 3. Nobili–Sassano

**Source.** arXiv:1501.05851v2 (23 Oct 2015; v1 23 Jan 2015); local TeX compared with the v2 PDF for numbering.
Journal data (Discrete Optimization 19 (2016) 63–78) NOT verified; the DOI resolves to Elsevier only.

### 3.1 Text
- Definition 4.1 (p. 8): "A maximal clique Q in a graph G(V,E) is said to be bisimplicial if N(Q) is partitioned into two
  cliques K1, K2. The clique Q is said to be strongly bisimplicial if K1 is null to K2 and dominating if each edge uv ∈ E with
  u ∈ K1 and v ∈ K2 satisfies N[{u,v}] ⊇ V \ Q."
- Definition 4.2 (cited there from Oriolo et al.): "A pair of cliques (X,Y) in G is semi-homogeneous if for all
  u ∈ V \ (X ∪ Y), u is either universal to X or universal to Y or null to X ∪ Y."
- Definition 4.3 (p. 9): "A pair of disjoint cliques (A,B) in G is square-semi-homogeneous if for any induced square C contained
  in A ∪ B the sets C ∩ A and C ∩ B define a semi-homogeneous pair of cliques in G."
- Definition 4.4: "A connected graph G(V,E) is a clique-strip if there exists a partition {H_0,…,H_p} of V in cliques (not
  necessarily maximal) with the property that H_i is adjacent to H_j only if |i−j| = 1".
- Lemma 4.2 (p. 7): "Let G(V,E) be a connected {claw, net}-free graph with α(G) ≥ 4. Then each node in G is regular." (So G is quasi-line.)
- **Theorem 4.3 (p. 15): "Let G(V,E) be a connected {claw, net}-free graph and let S = {s_1,…,s_t} be a canonical stable set
  of G (t ≥ 4). Then G contains a clique X such that G − X is the union of at most two clique-strips. Moreover, any pair of
  consecutive cliques K_i, K_(i+1) in one of the clique-strips is square-semi-homogeneous. The clique X and the clique families
  defining the clique-strips can be found in O(|E|) time."**
- Abstract: "a connected {claw, net}-free graph G(V,E) with α(G) ≥ 4 is the union of a strongly bisimplicial clique Q and at
  most two clique-strips." This is looser than the body: Claim (iii) in the proof of Theorem 4.3 gives a clique that "is either
  dominating or strongly bisimplicial". With Definition 4.1 (maximal cliques) the alternative is needed: C4 with a vertex
  attached to each of its four edges (8 vertices, α = 4) has no strongly bisimplicial maximal clique (checked by hand and script).
  **Cite Theorem 4.3, not the abstract.**
- Lemma 5.1 (p. 19): a connected claw-free SQUARE-FREE clique-strip has a consistent ordering; the text concludes that it "is an interval graph".

Word search of the TeX source: "circular", "W-join", "chromatic", "fuzzy", "Chudnovsky", "positiv" 0 occurrences; "quasi-line" 1.
"Homogeneous" occurs only as (square-)semi-homogeneous, except once in the proof of Theorem 4.2 ("define a homogeneous pair"), where
semi-homogeneous is what the assumption gives.

### 3.2 Relation to (a)⇔(b)⇔(c)
Theorem 4.3 holds for every graph of the class, PCA or not. The paper states no converse, does not mention PCA graphs, and
describes the edges at the removed clique X only partially. So **it states neither the equivalence nor the dichotomy "PCA or
crossing homogeneous pair", and neither follows from it alone.** It is a one-way decomposition. Combined with (c) it
does give information (consecutive cliques then contain no square, hence nested neighbourhoods, G − X interval), but
extending this over X to a circular model is what the manuscript's Proposition B:prop:arc does by its own argument.

### 3.3 Crossing homogeneous pair versus semi-homogeneous pair
- Homogeneous ⇒ semi-homogeneous: YES (an outside vertex not mixed on A or on B is complete to one of them or anticomplete to both).
- Semi-homogeneous ⇒ homogeneous: NO. Example K9: F8 plus a3 adjacent to u,a1,a2,b1. For the square a1a2b2b1 the pair
  ({a1,a2},{b1,b2}) is semi-homogeneous, but a3 is mixed on {b1,b2}. (Connected, (claw,net)-free, α = 4, checked by script.)
  The manuscript's closure lemma (B:lem:closure) enlarges such a pair to a homogeneous one; nothing of this kind is in N–S.
- Exact link: by the manuscript's C4 lemma, an induced C4 in this class is NON-dominating iff its vertex set, split into two
  opposite edges in one of the two ways, is a semi-homogeneous pair; for dominating C4s neither splitting is. (Derived here from
  B:lem:C4; confirmed on all 7 ≤ n ≤ 10.) So N–S's squares inside consecutive strip cliques are the manuscript's type-I squares.
- *Overlap to acknowledge:* N–S Claims (iii.1)–(iii.2) (pp. 16–17) prove, when the two parts X, Y of N(Q) are not null to each
  other, "The stable set S contains exactly four nodes and there exists a square C …" and "The square C dominates V (N[C] = V)".
  This is close to the manuscript's type II (α = 4, C4 dominating). The dichotomy for EVERY induced C4 is not stated there.

### 3.4 Closest prior results that the outside search does not mention
- **King–Reed, arXiv:1102.0805v1, Theorem 4 (p. 6), attributed to Chudnovsky–Seymour: "Any connected quasi-line graph
  containing no nonlinear homogeneous pair of cliques is either a circular interval graph or a composition of linear interval strips."**
  (Also Kennedy–King 1103.6222v2, Theorem 5; Chudnovsky–King–Plumettaz 1109.2112v2, Theorem 13, with "no clique cutset" added.)
  A homogeneous pair (A,B) of cliques is nonlinear if G[A∪B] contains an induced C4 (1109.2112v2 §3.1.3). Such a C4 has two
  vertices in each clique, so *nonlinear = crossing* exactly. Circular interval graph = PCA graph: Oriolo–Pietropaoli–Stauffer,
  arXiv:1104.2251v1 §2, "Circular interval graphs … are also called proper circular arc graphs".
- Hermelin–Mnich–van Leeuwen–Woeginger, arXiv:1012.0012v3, Lemma 5.4 (p. 31): "Let graph G be a thickening of a circular interval
  trigraph. Then G is a proper circular-arc graph or G contains a proper W-join." Theorem 6.8 (p. 45): a connected claw-free graph
  with α > 3 and without twins or proper W-joins is a thickening of an XX-trigraph, a proper circular-arc graph, or has a listed strip-structure.
- Oriolo–Pietropaoli–Stauffer Lemma 2.7: "Let G be a fuzzy circular (resp. linear) interval graph. If G has no proper and
  homogeneous pairs of cliques, then G is a circular (resp. linear) interval graph."
- G has a crossing homogeneous pair iff it has a proper one: a proper pair contains an induced C4 (their Lemma 2.8); conversely,
  delete repeatedly from A and B the vertices that are not mixed on the other clique; the pair stays homogeneous and the four crossing vertices stay.

**Consequence.** With N–S Lemma 4.2 (quasi-line) and Theorem 4 above, a graph of the class without a crossing homogeneous pair is
PCA *or a composition of linear interval strips*. The manuscript's (b)⇒(a) is therefore a sharpening in this class: it says that the
second outcome adds nothing beyond PCA graphs, by a self-contained proof, and it adds the C4 criterion (c). It should be presented as a sharpening of,
and an elementary alternative to, the Chudnovsky–Seymour theorem, NOT as a new kind of dichotomy. Whether excluding the strip
case is a short argument was not investigated. I did not find (a)⇔(b)⇔(c) stated anywhere. The original
Chudnovsky–Seymour papers were not opened; the theorem was read as quoted in the three arXiv papers above.

**Relation of Theorem B to N–S.** N–S contains no symmetric functions. Theorem B is not implied by, and does not use, their result.

## 4. Errors and imprecisions in the outside search
1. arXiv:2607.27166 is cited by its v1 title and as one family. Current v2 (31 Jul 2026): "Two infinite families of counterexamples to the Stanley–Gasharov conjecture".
2. Nobili–Sassano is summarised from the abstract ("Strongly bisimplicial clique plus at most two clique-strips"); Theorem 4.3 is different (3.1).
3. **Omission:** the quasi-line / fuzzy circular interval structure theory of 3.4 appears only in its query log, not among its findings. Its remark that
   "The clique-strip and dominating-cycle theorems supply no stated general reduction to proper circular-arc graphs" is true of those
   two works, but a reader would miss that Chudnovsky–Seymour is a near-reduction.
4. Brandstädt–Dragan 2.8 is quoted without the connectedness convention and without noting that the "cycle" may be a triangle.
5. "The formalization was publicly linked by v3 at the latest": the sentence announcing the Lean repository is already in v2 (22 Oct 2026); v1 has none.
6. HHT call the counterexample graph "3-sun"; the outside search silently says net. The identification is right, but the source's term differs.
No claimed theorem number, arXiv number or arXiv date that could be checked was wrong.

## 5. Safe to cite (statement and data seen by this checker)
- A. M. Foley, C. T. Hoàng, O. D. Merkel, Classes of graphs with e-positive chromatic symmetric function, Electron. J. Combin. 26(3) (2019), P3.51, doi 10.37236/8211: Conjectures 21, 22, 23; Corollary 17; verification up to 9 vertices. Preprint arXiv:1808.03391v1, numbering 4.2, 4.3. (front.tex says the journal numbering was not available; it is now.)
- A. Vailaya, arXiv:2609.33124v3 (26 Oct 2026), Theorem 21.
- M. Bayer, B. A. Castellano, K. Celano, arXiv:2612.27462v1 (16 Dec 2026): status sentence, Theorem 1.1.
- A. M. Hamel, C. T. Hoàng, J. E. Tuero, arXiv:1709.03354v1: Lemmas 2.6, 3.1, Theorems 3.2, 3.3 (journal data not checked).
- G. M. X. Li, A. L. B. Yang, Electron. J. Combin. 28(2) (2021), P2.40, doi 10.37236/9910; arXiv:1912.09717v1.
- E. Y. H. Li, G. M. X. Li, D. G. L. Wang, A. L. B. Yang, arXiv:2010.14312v1: disproves FHM Conjecture 23 only. (Taiwanese J. Math. 25(6), doi 10.11650/tjm/210703: volume and issue seen in the DOI target URL; pages not checked.)
- M. Guay-Paquet, arXiv:1306.2400v1, Theorem 5.1. T. Hikita, arXiv:2410.12758v2, Corollary 1.8.
- S. T. Griffin, A. Mellit, M. Romero, K. Weigl, J. J. Wen, arXiv:2504.06936v1.
- J. P. Matherne, A. H. Morales, arXiv:2607.21508v2; J. Prajapati, arXiv:2607.26364v2; D. G. L. Wang, K. Zhang, T. Y. Zhao, arXiv:2607.27166v2 (Schur-positivity fails for claw-free graphs; every counterexample contains an induced net, the last clause by our own check).
- L. Crew, Y. Zhang, arXiv:2210.03803v3. F. Tom, A. Vailaya, Electron. J. Combin. 33(2) (2026), P2.9, doi 10.37236/14403.
- S. González Hermosillo de la Maza, Y. Jing, M. Masjoody, arXiv:1901.00043v1 (abstract read). K. Fan, X. Shao, arXiv:2612.17920v2 (abstract read).
- A. Brandstädt, F. F. Dragan, Discrete Appl. Math. 129 (2003) 285–303, doi 10.1016/S0166-218X(02)00571-1: Lemmas 2.1, 2.2, Theorem 2.8.
- P. Nobili, A. Sassano, arXiv:1501.05851v2: Lemma 4.2, Theorem 4.3.
- A. D. King, B. Reed, Asymptotics of the chromatic number for quasi-line graphs, arXiv:1102.0805v1, Theorem 4 (for the Chudnovsky–Seymour theorem). D. Hermelin, M. Mnich, E. J. van Leeuwen, G. J. Woeginger, Domination when the stars are out, arXiv:1012.0012v3, Lemma 5.4, Theorem 6.8. G. Oriolo, U. Pietropaoli, G. Stauffer, arXiv:1104.2251v1, Lemma 2.7.
- Cite only "as quoted in": Stanley 1995 (net) via FHM p. 2; EC2 Exercise 7.47(j) via HHT Lemma 2.6; Chudnovsky–Seymour via King–Reed.

## 6. Commands and sources
16:32–16:45 UTC, curl with a generic User-Agent, PDFs read with `pdftotext -layout`; files under /tmp/claude-0/s/469761105518/scratchpad/lit3/ (not kept).
- export.arxiv.org/api/query (id_list of 20 papers; searches "quasi-line graphs", "homogeneous pair(s) of cliques", "circular interval graphs", net-free+claw); arxiv.org/pdf/<id> for every version named above; arxiv.org/abs/ for the submission histories of 2609.33124, 2612.27462, 2607.21508, 2607.26364.
- www.combinatorics.org/ojs/index.php/eljc/article/view/v26i3p51 and /article/download/v26i3p51/pdf; doi.org for 10.37236/9910, 10.37236/14403 and redirect targets of ten other DOIs.
- www.cs.kent.edu/~dragan/: publ.html, CV-Dragan.html, papers.html, fpapers.html, LinCircStr.pdf, hamcycle.pdf.
- raw.githubusercontent.com (5 README files, openai/math lean/docs/169.md); zenodo.org/api/records/24751240 and /24971451.
- Not reachable: www.sciencedirect.com (403), github.com HTML and api.github.com (403); proxy refusal for Crossref, OpenAlex, Semantic Scholar, Springer, SIAM, MathOverflow, graphclasses.org, dblp and others.
- Own scripts (lit3/code: cmp.py, run.py, ex.py, net.py; Python 3, pynauty 2.8.8.1, networkx 3.7): all connected (claw, net)-free graphs with n ≤ 10 (1, 2, 5, 14, 49, 184, 811, 3932, 22386 for n = 2..10), exact, no failures. These support the examples and comparisons above, not the manuscript's proof.
