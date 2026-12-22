# The Foley–Hoàng–Merkel conjecture

## Priority search and source log • December 22, 2026

**Result.** I found no complete proof, disproof, or substantive announcement of a solution to the full conjecture. The most recent explicit status statement I located is in Bayer, Castellano and Celano, submitted December 16 and listed December 18. They describe the question as open. The strongest circular-arc result I located is Vailaya’s preprint with an accompanying Lean formalization. The search concerns existing work only. I did not construct a proof, run a graph enumeration, or rebuild the Lean files.

**Dates.** All searches and live record inspections in this log took place on December 22, 2026 in America/New_York. The arXiv submission date and announcement date can differ. The table gives both where I found a dated listing. A listing date means a bibliographic announcement day, not the exact instant a file first became readable. Older articles use issue dates when no earlier dated public copy was located. Inclusion here makes no claim to establish absolute priority. Each “proof” label describes the scope claimed in the cited work.

## Citation audit

| Target | Semantic Scholar live record | Independent checks |
|---|---|---|
| Foley, Hoàng and Merkel | [35 citing entries](https://www.semanticscholar.org/paper/2b0bd4586d5bbb8ae2153e96517c1bfa5f93e07f#citing-papers). Four pages screened, then all four in recency order. | [OpenAlex](https://openalex.org/works?page=1&filter=referenced_works:w2885679157) showed a count of 35 on the work and 32 returned records across four pages. [ResearchGate](https://www.researchgate.net/publication/338511537_Classes_of_Graphs_with_e-Positive_Chromatic_Symmetric_Function) had a 42-entry snapshot. Counts include versions and vary by service. |
| Vailaya | [3 entries](https://www.semanticscholar.org/paper/a21db904194356a4febfed640e8f893da781cff5#citing-papers). I checked the citation excerpts. | [OpenAlex](https://openalex.org/works?page=1&filter=referenced_works:w7214774945) returned two different works, both on Zenodo. All five are identified below. |
| Bayer, Castellano and Celano | [Record](https://www.semanticscholar.org/paper/22446603a0f9c5fb0c6f09b31912b778ee230f93) displayed references and no citing entries. | [OpenAlex](https://openalex.org/works/W7252841445) displayed no citing entries. Indexing lag is especially likely for a preprint this new. |

Google Scholar lookups for all three arXiv IDs failed in the search interface. In the live browser Scholar displayed an unusual-traffic page, including on retry. I could not read any of its three citing lists. No zero-citation inference follows. Direct Semantic Scholar API requests also failed, but its live site worked. The OpenAlex web interface worked even though direct API retrieval was unavailable. OpenCitations, Crossref and DataCite API requests did not supply usable extra lists.

## Dated bibliography

| First evidence located | Citation and link | Status and relevance |
|---|---|---|
| 1994-04-15, issue | Jørgen Bang-Jensen and Pavol Hell, [On chordal proper circular arc graphs](https://doi.org/10.1016/0012-365X(94)90130-9), *Discrete Mathematics* 128, 395–398. | Structural proof. Use the [connected formulation](https://www.graphclasses.org/classes/gc_380.html). The graph-class database flags a disconnected exception to the paper’s wording. |
| 1995-03, issue | Richard P. Stanley, [A symmetric function generalization of the chromatic polynomial of a graph](https://doi.org/10.1006/aima.1995.1020), *Advances in Mathematics* 111(1), 166–194. | Explicit negative example, the net, recalled by Hamel et al. and FHM. This rules out the variant allowing nets with independence number three. |
| 1999-01-13, publisher | Richard P. Stanley, [Enumerative Combinatorics, vol. 2](https://doi.org/10.1017/CBO9780511609589), Cambridge Studies in Advanced Mathematics 62, Cambridge University Press, exercise 7.47(j), original edition. | Established theorem on graphs with independence number at most two. Attribution and exercise number checked through Hamel et al. |
| 1999, WG extended abstract | Andreas Brandstädt, Feodor F. Dragan and Ekkehard Köhler, [Linear time algorithms for Hamiltonian problems on (claw,net)-free graphs](https://doi.org/10.1137/S0097539799357775), *LNCS* 1665, 364–376, then *SIAM Journal on Computing* 30(5), 1662–1677, published 2000-11-28. | Structural and algorithmic proofs on dominating paths and cycles. |
| 2003-08-01, issue | Andreas Brandstädt and Feodor F. Dragan, [On linear and circular structure of (claw, net)-free graphs](https://doi.org/10.1016/S0166-218X(02)00571-1), *Discrete Applied Mathematics* 129, 285–303, Theorem 2.8. | Structural proof, dominating pair or induced doubly dominating cycle. It includes proper circular-arc graphs among the examples of the class. |
| 2013-06-11, listed June 12 | Mathieu Guay-Paquet, [A modular relation for the chromatic symmetric functions of (3+1)-free posets](https://arxiv.org/abs/1306.2400), Theorem 5.1. | Proved reduction to unit interval orders. Its target was Stanley–Stembridge. |
| 2015-01-23, submission | Paolo Nobili and Antonio Sassano, [An O(n√m) algorithm for the weighted stable set problem in {claw, net}-free graphs with α(G) ≥ 4](https://arxiv.org/abs/1501.05851), [*Discrete Optimization* 19 (2016), 63–78](https://doi.org/10.1016/j.disopt.2016.01.002). | Structural proof and algorithm for connected graphs. Strongly bisimplicial clique plus at most two clique-strips. I found no e-positivity reduction in this record. |
| 2017-09-11, listed September 12 | Angèle M. Hamel, Chính T. Hoàng and Jake E. Tuero, [Chromatic symmetric functions and H-free graphs](https://arxiv.org/abs/1709.03354), [*Graphs and Combinatorics* 35 (2019), 815–825](https://doi.org/10.1007/s00373-019-02034-1). | Lemma 3.1 addresses the failed claw-free, 4K₁-free variant. Theorems 3.2–3.3 give positive paw and co-paw cases. |
| 2018-08-10, listed August 13 | Angèle M. Foley, Chính T. Hoàng and Owen D. Merkel, [Classes of graphs with e-positive chromatic symmetric function](https://arxiv.org/abs/1808.03391), [*Electronic Journal of Combinatorics* 26(3), P3.51](https://doi.org/10.37236/8211), published 2019-09-13. | Conjectures 4.2–4.3 became 21–22. Necessary direction, computer verification through nine vertices and proofs for special classes including Corollary 17 of the journal version. |
| 2018-12-31, listed 2019-01-03 | Sebastián González Hermosillo de la Maza, Yifan Jing and Masood Masjoody, [On the structure of (claw,bull)-free graphs](https://arxiv.org/abs/1901.00043). | Structural proof for a subclass highlighted by FHM. Connected cases are path or cycle expansions or complements of triangle-free graphs. FHM already refer to this work. |
| 2019-12-20, listed December 23 | Grace M. X. Li and Arthur L. B. Yang, [The e-positivity of two families of (claw, 2K₂)-free graphs](https://arxiv.org/abs/1912.09717), published as [On the e-positivity of (claw, 2K₂)-free graphs](https://doi.org/10.37236/9910), *Electronic Journal of Combinatorics* 28(2), P2.40, 2021-06-18. | Full proofs for generalized pyramids and 2K₂-free unit interval graphs. |
| 2020-10-27, listed October 28 | Ethan Y. H. Li, Grace M. X. Li, David G. L. Wang and Arthur L. B. Yang, [The twinning operation on graphs does not always preserve e-positivity](https://arxiv.org/abs/2010.14312), [*Taiwanese Journal of Mathematics* 25(6), 1089–1111 (2021)](https://doi.org/10.11650/tjm/210703). | Disproof of FHM’s separate twinning conjecture, journal number 23. The paper explicitly distinguishes strong e-positivity. |
| 2022-10-07, listed October 11 | Logan Crew and Yongxing Zhang, [e-basis Coefficients of Chromatic Symmetric Functions](https://arxiv.org/abs/2210.03803). | Proof for certain coefficient sums and discussion of the stability-two result. Their stronger interpretation for claw-free graphs is conjectural. |
| 2024-10-16, listed October 17 | Tatsuyuki Hikita, [A proof of the Stanley–Stembridge conjecture](https://arxiv.org/abs/2410.12758), [*Journal of the American Mathematical Society*](https://doi.org/10.1090/jams/1090). | Full proof for incomparability graphs of (3+1)-free posets using Guay-Paquet’s reduction. |
| 2025-03-25, listed March 26 | Foster Tom and Aarush Vailaya, [The chromatic symmetric function of graphs glued at a single vertex](https://arxiv.org/abs/2503.19344), [*Electronic Journal of Combinatorics* 33(2), P2.9](https://doi.org/10.37236/14403), 2026-04-14. Also *Séminaire Lotharingien de Combinatoire* 95B, Article 4, FPSAC 2026. | Proofs for specified gluings of unit interval graphs and cycles. This is the published joint paper. |
| 2025-04-09, listed April 10 | Sean T. Griffin, Anton Mellit, Marino Romero, Kevin Weigl and Joshua Jeishing Wen, [On Macdonald expansions of q-chromatic symmetric functions and the Stanley–Stembridge conjecture](https://arxiv.org/abs/2504.06936), [*Journal für die reine und angewandte Mathematik*](https://doi.org/10.1515/crelle-2026-0086), online 2026-11-05. | Another full proof of Stanley–Stembridge. |
| 2026-07-22, [public code](https://github.com/infinityscroll/claw-free-schur-counterexample) | Jitendra Prajapati, [A counterexample to the claw-free Schur-positivity conjecture](https://arxiv.org/abs/2607.26364), submitted July 29, listed July 30. | Explicit disproof of the broader Schur conjecture and a computational census. All connected claw-free graphs through eleven vertices were Schur-positive, with exactly two exceptions to Schur positivity on twelve vertices. This census did not establish the elementary claim. |
| 2026-07-23, listed July 24 | Jacob P. Matherne and Alejandro H. Morales, [Chromatic symmetric functions of claw-free graphs are not Schur positive](https://arxiv.org/abs/2607.21508). | Independent disproof for claw-free graphs, with explicit examples. See Remark 2.3 on the net and the [MathOverflow thread](https://mathoverflow.net/questions/513515), Taiyo Kodama, “Is this a counterexample to the claw-free Schur-positivity conjecture?”, July 23, and replies. |
| 2026-07-29, listed July 30 | David G. L. Wang, K. Zhang and T. Y. Zhao, [An infinite family of counterexamples to the Stanley–Gasharov conjecture](https://arxiv.org/abs/2607.27166). | Proof of an infinite family for the broader Schur question, plus computational checks. I found no claim of a net-free counterexample. |
| 2026-08-23, listed August 25 | David G. L. Wang and Watson Z. Y. Wang, [Schur positivity from signed elementary expansions. Clique-spiders and spiders S(a,b,2)](https://arxiv.org/abs/2608.22184), [version 2](https://arxiv.org/abs/2608.22184v2) dated October 11. | Proofs for special families. The citation to Vailaya is in the later record. The date of v1 predates Vailaya. |
| 2026-09-27, listed September 29 | Aarush Vailaya, [Proper circular arc graphs are e-positive](https://arxiv.org/abs/2609.33124v3), [Theorem 21](https://arxiv.org/pdf/2609.33124v3#page=15). Version 2 October 22, version 3 October 26. | Full preprint proof for proper circular-arc graphs at q = 1, with a [Lean 4 formalization](https://github.com/goombamaui/ProperCircularArcGraphs). See the audit below. |
| 2026-10-06, public release, manuscript dated September 24 | OpenAI, [Elementary positivity of chromatic quasisymmetric functions](https://github.com/openai/math/tree/main/preprints/Elementary-Positivity-of-Chromatic-Quasisymmetric-Functions-September-24-2026), [Lean scope 169](https://github.com/openai/math/blob/main/lean/docs/169.md). | Written and formalized proof for natural unit interval graphs with q retained. The public date is also reported in [Patrick Brosnan’s November 10 Princeton seminar abstract](https://www.math.princeton.edu/events/history-stanley-stembridge-positivity-conjecture-and-its-generalizations-richard-stanley). |
| 2026-11-24, [public issue 338](https://github.com/1337isnot1337/solved-conjectures/issues/338) | Cinna Davis / Solved conjectures, [Tom–Vailaya’s weighted trace conjecture](https://itsdavis.com/solved-conjectures/results/tom-vailaya-weighted-trace/), [scope audit](https://itsdavis.com/solved-conjectures/results/tom-vailaya-weighted-trace/audit/). | Proposed complete written proof for the endpoint trace identity in the joint paper, partial Lean formalization and finite checks. The authors expressly disclaim an elementary-positivity claim. |
| 2026-12-02 | Carptopus, [Elementary positivity and unimodality for directed circular squares](https://doi.org/10.5281/zenodo.24751240), Zenodo, v0.1-beta. | Preprint proof for steps 1 and 2, n ≥ 5, with the ascent parameter. External review pending according to the author. |
| 2026-12-08 | Carptopus, [Elementary positivity and unimodality in two families for directed circular cubes](https://doi.org/10.5281/zenodo.24971451), Zenodo, v0.1-beta. | Restricted proof with a computational certificate. For n = 4m + 2, m ≥ 2, two length-m families are covered, those without ones and the shapes (3m+1−k, 3, 2ᵏ, 1ᵐ⁻²⁻ᵏ) for 0 ≤ k ≤ m−2. External review pending. |
| 2026-12-11, listed December 14 | Ke Fan and Xinyue Shao, [Cycle lengths in 2-connected graphs with equal independence number and radius](https://arxiv.org/abs/2612.17920). | Structural proof under added radius and cycle hypotheses, including a simplicial-vertex result. No chromatic symmetric function conclusion. |
| 2026-12-16, listed December 18 | Margaret Bayer, Beth Anne Castellano and Kyle Celano, [Some positive Schur coefficients of claw-free graphs](https://arxiv.org/abs/2612.27462), [full-text mirror](https://borowiecki.dev/pdf/2612.27462), Theorem 1.1 and Conjectures 2.9–2.10. | Proof for Schur coefficients indexed by (a,b,1ᵏ) for claw-free graphs. The abstract explicitly treats the full FHM statement as open. The project’s 2024 workshop origin is not a dated public release of this theorem. |
| 2026-12-18, both listed December 21 | Shamil Asgarli, Jinting Liang, Peter R. W. McNamara, Stephanie van Willigenburg and Tamsen Whitehead McGinley, *Symmetry of the chromatic quasisymmetric function for oriented graphs*, [I. Symmetric families](https://arxiv.org/abs/2612.31201) and [II. Necessary conditions](https://arxiv.org/abs/2612.31202). | Proofs about symmetry. Both cite Vailaya in discussing Stanley–Stembridge. I found no independent verification or extension to all claw- and net-free graphs in those citations. |

## Vailaya’s formalization and public reception

The version history is [on arXiv](https://arxiv.org/abs/2609.33124v3). The [author’s repository](https://github.com/goombamaui/ProperCircularArcGraphs) points to [Arcs.lean](https://github.com/goombamaui/ProperCircularArcGraphs/blob/main/ProperCircularArc/Arcs.lean) and to the [comparison protocol](https://github.com/goombamaui/ProperCircularArcGraphs/blob/main/comparator/README.md). The comparison template contains bare statements with placeholders. The separate solution is checked against them. On October 26 GitHub recorded successful [Lean CI](https://github.com/goombamaui/ProperCircularArcGraphs/actions/runs/40352494302) and [Comparator CI](https://github.com/goombamaui/ProperCircularArcGraphs/actions/runs/40352494130) runs for commit 9c0f9ab. The earliest visible commit was dated October 21. A commit date alone cannot establish the public release date. The formalization was publicly linked by v3 at the latest. The author acknowledges AI assistance in §9 and assumes responsibility for the arguments.

I saw zero open and zero closed issues on the [repository issue tracker](https://github.com/goombamaui/ProperCircularArcGraphs/issues). The [Symmetric Functions Catalog](https://www.symmetricfunctions.com/chromaticEexpansion.htm) records Theorem 21, with no first-posting date established for that entry. I found no posted erratum, withdrawal, mathematical objection or acceptance notice. Automated checks and citations are different kinds of evidence from a referee report. The journal article and FPSAC record for Tom and Vailaya are a different work.

## Access and screening record

- **arXiv math.CO.** The requested 60 calendar dates run from October 24 to December 22 inclusive. I screened the complete returned title sets for [October](https://arxiv.org/list/math.CO/2026-10?show=2000&skip=0) (1,460), [November](https://arxiv.org/list/math.CO/2026-11?show=2000&skip=0) (1,547) and [December to date](https://arxiv.org/list/math.CO/2026-12?show=2000&skip=0) (1,326), including cross-lists. This deliberately includes early October. [Recent](https://arxiv.org/list/math.CO/recent) and [new](https://arxiv.org/list/math.CO/new) ended on December 21 at the time of both checks. I checked the latest replacements, not a complete historical archive of replacement notices. I supplemented the title screen with abstract and full-text searches and inspected relevant papers. I did not read all 4,333 papers. The unversioned Vailaya web lookup initially failed, but the versioned arXiv PDF and live record worked. For Bayer et al. I used the indexed abstract, official listing and a mirror of the paper.
- **Authors.** I opened the [Foley](https://wlu.ca/academics/faculties/faculty-of-science/faculty-profiles/angele-foley/index.html) and [Hoàng](https://wlu.ca/academics/faculties/faculty-of-science/faculty-profiles/chinh-t-hoang/index.html) institutional profiles, author bibliographies including [Merkel](https://arxiv.symmetricfunctions.com/author/owen-d-merkel) and [Vailaya](https://www.arxiv.symmetricfunctions.com/author/aarush-vailaya), their Semantic Scholar profiles and [Vailaya’s GitHub page](https://github.com/goombamaui). I did not identify a separate personal research site for Merkel.
- **Programs.** I checked [FPSAC 2026](https://www.mat.univie.ac.at/~slc/wpapers/FPSAC2026/) and its schedule, the FPSAC 2027 site, [SODA 2026](https://www.siam.org/conferences-events/past-event-archive/soda26/program/accepted-papers/) and [SODA 2027](https://www.siam.org/conferences-events/siam-conferences/soda27/program/accepted-papers/) accepted lists, and examples of combinatorics and related seminar listings in Berlin, SCMS, CART and Princeton. No complete FPSAC 2027 program was verified. AMS pages were blocked in the web index.
- **Discussion and proof searches.** I used web-indexed queries for [MathOverflow](https://mathoverflow.net/questions/513515) and [Math StackExchange](https://math.stackexchange.com/), then opened relevant threads. I checked GitHub and the two specific Lean projects, mathlib documentation, Google DeepMind Formal Conjectures, the Isabelle Archive of Formal Proofs and indexed Rocq/Coq and Metamath material. I searched MathDB, VibeMathed, OpenAI’s public math work, Solved conjectures and related public listings. Neither [MathDB entry 340073](https://mathdb.com/p/340073/the-strongly-e-positive-graph-characterization-conjecture) nor [340074](https://mathdb.com/p/340074/the-induced-claw-or-net-conjecture-for-non-e-positive-graphs) displayed a solution. Their progress sections had never been refreshed. I screened 27 [Zenodo records for “chromatic symmetric function”](https://zenodo.org/search?q=%22chromatic%20symmetric%20function%22) and eight for [“chromatic quasisymmetric”](https://zenodo.org/search?q=%22chromatic%20quasisymmetric%22). I did not have exhaustive private, unindexed or signed-in code search.
- **Interpretation.** The statement for all claw-free graphs with independence number at most three fails on the net. The additional net-free hypothesis matters. The connected chordal classification is a useful match for Vailaya’s scope. The clique-strip and dominating-cycle theorems supply no stated general reduction to proper circular-arc graphs. I found no full solution of the net-free independence-three case or of the unrestricted high-independence case.

## Query log • December 22, 2026

The strings below are grouped by purpose. They include exploratory queries, unsuccessful queries and repeated passes. The search service groups terms and can return overlapping results. Site filters indicate search intent, not successful retrieval of every page. Direct URL checks, live browser searches, pagination and retries are described above. No authentication or access restriction was bypassed.

### Original question, related wording and priority

- `"claw" "net" e-positive graphs Foley Hoàng Merkel conjecture 2026 proof Vailaya`
- `"strongly e-positive" graphs claw net conjecture 2026 arXiv proof`
- `"2612.27462" Bayer Castellano Celano "2609.33124" Vailaya`
- `"claw-free" "independence number" three "e-positivity" graphs e-positive chromatic symmetric functions`
- `"hereditarily e-positive" graphs "claw" elementary positivity`
- `"FHM conjecture" chromatic symmetric graph`
- `"claw, net)-free" "e-positive" conjecture -Foley graphs graph evidence up to verified`
- `"strongly e-positive" "net" graph proof more vertices verified Hoang graphs -classes`
- `"claw-free" "net-free" "Schur" positive conjecture chromatic graphs computational verified vertices 2026`
- `"claw" "co-diamond" e-positive chromatic symmetric function strongly net positive`
- `"claw" "net" "e-positivity" chromatic symmetric function "conjecture" computer graphs 10 11 12 vertices`
- `"claw" "net" e-positivity Foley Merkel evidence inequalities Stanley graphs Gasharov 2026 counterexample`
- `"Owen Merkel" "Foley" "chromatic" research 2018 before:2018-08-11 graph e-positive conference thesis`
- `"strongly e-positive" graphs before:2018-08-10 claw net computer`
- `"e-positive" "claw" "net" induced graphs before:2018-08-10 Foley Hoang Merkel conference CMS`
- `"strong e-positivity" claw net symmetric twinning strongly e-positive 2026 conjecture strong graph`
- `"hereditarily e-positive" graph chromatic symmetric`
- `"hereditary e-positivity" chromatic symmetric graphs`
- `"FHM conjecture" "claw" graphs chromatic symmetric function`
- `"Foley-Hoang-Merkel conjecture" graph net free e-positive`
- `"claw-free net-free" "chromatic symmetric"`
- `"net-free" "e-positive" graphs after:2026-12-16 conjecture arxiv graph e-positivity`
- `"Foley" "Merkel" e-positive counterexample after:2026-12-16 proof claw Hoàng Hoang`
- `"net" "e-positive" graph "4K" negative co-triangle claw net-independent set 3`
- `"claw" "net" "chromatic symmetric" "Foley" verification strongly e positive graphs Sage connected graphs counterexample exact up to 10 graphs 11 graphs 12 site:github.com OR site:mathdb.com OR site:zenodo.org`
- `"claw" "net" "e-positive" "verified" "vertices" 2026 Foley conjecture -site:combinatorics.org -site:arxiv.org -site:mathdb.com -site:researchgate.net`
- `"claw" "net" graphs chromatic symmetric function computational results balanced e-positivity table every graph up to 12 11 10 vertices August 2026`
- `"all" "claw-free" "net-free" e-positive checked arXiv counterexample Vailaya graphs mathematics proof solved claims after:2026-12-15`
- `"chromatic symmetric" "net-free" site:mathdb.com solved "elementary" graph conjecture December`
- `"claw, net" "e-positivity" site:arxiv.org OR site:github.com OR site:zenodo.org OR site:mathoverflow.net after:2026-12-17`

### Full-text literature index

- `"claw, net" "e-positive"`
- `"Foley" "Merkel" "net-free" chromatic`
- `"strongly $e$-positive" "Foley" graphs "net"`
- `"Foley" "Hoàng" "Merkel" "claw-free" conjecture graph net-free`
- `"Vailaya" "proper circular arc" "e-positivity" 2609.33124 chromatic symmetric graph`
- `"stability number" "claw-free" e-positivity chromatic symmetric graph alpha independence number three`
- `"claw, net"-free graph proper circular arc graphs independence alpha four stability strips structure theorem`

### Independence number, graph structure and related results

- `"(claw, net)-free" independence number proper circular arc graphs stability number structure theorem`
- `"claw-free net-free" graphs circular interval independence number alpha at least 4`
- `"claw, net" graphs stability number at least 4 quasi-line graphs bisimplicial Nobili Sassano circular`
- `"claw, net" "proper circular-arc" graphs forbidden subgraphs net-free circular interval graphs structure alpha 4`
- `"claw, net" "proper circular" graph independent set at least four graph structure theorem fuzzy circular interval quasi-line`
- `"claw-free net-free graphs" "independence number" structure theorem co-comparability graphs dominating`
- `"claw, net" graphs doubly dominating cycle cocomparability theorem circular structure claw net free Chudnovsky`
- `"claw,net"-free graph "stability number" strip composition clique partition strongly bisimplicial`
- `"independence number three" "chromatic symmetric" e-positivity`
- `"independence number 3" "e-positivity" claw-free graphs chromatic symmetric functions three`
- `"claw" "4K1" "e-positive" graphs claw-free co-diamond-free Li Yang proof e-positive chromatic symmetric functions`
- `"stability number" claw-free "chromatic symmetric function" at most three e-positivity stable sets co-triangle`
- `"co-diamond" "e-positivity" Li Yang Hamel Hoang claw conjecture 2026 prove (claw co-diamond)-free`
- `"claw, co-diamond" "positive" graph e-positive proved 2019 2026 chromatic`
- `"claw" "net" e-positive Schur positivity "independence number" 2026 Prajapati Matherne Morales examples graph net free`
- `"claw, net" free graphs "proper circular" alpha(G) Nobili Chudnovsky fuzzy circular interval reduction "clique-strips" chromatic`
- `"claw, net" "circular interval" graphs "stability number" bisimplicial graph claw net`
- `"claw, net" proper circular arc inclusion ISGCI class counterexample proper circular-arc`
- `"On chordal proper circular arc graphs" chordal claw net tent connected theorem 1994 graphs names`
- `"connected" "proper circular-arc" "claw, net" chordal graphs Huang 1994 theorem net-free`
- `"(claw, net)-free" chordal graph proper circular arc iff Wang circular graph connected Hsu`
- `"on linear and circular structure of" "net" conference Brandstädt 2000 2001 1999 LNCS`
- `Brandstadt Dragan linear circular structure claw net free "WG" conference earlier extended abstract 2003`
- `"On linear and circular structure of a" claw net Brandstadt  conference 1999 2000 proceedings conference version abstract`
- `"On linear and circular structure" "net-free" conference COCOON graph-theoretic workshop conference 1999 2000 WG 2001`
- `"linear and circular" "(claw,net)" extended abstract graph conference WG 1999 2000 2001 Brandstadt "On linear and circular structure" graphs Dragan pdf 1999`
- `"algorithm" "(claw,net)-free graphs" 1999 workshop Brandstädt DOI date Hamiltonian WG 1999`
- `"proper circular arc" "claw" "independence number" (claw,net)-free strip graph quasi-line graph circular interval 2026 new results graph local tournament orientable net free theorem`
- `"net-free" "circular arc" "claw-free" local tournament proper circular arc graphs no hole free vertex characterisation claw-free co-comparability`
- `"Linear time algorithms for Hamiltonian problems" "claw" net graphs Brandstädt Dragan theorem dominating pair 1998 date`
- `"(claw,net)-free graphs" "incomparability" graphs dominating pair cycle co-comparability independence number structure theorem`
- `"Linear Time Algorithms for Hamiltonian Problems" "1999" "WG" June 1999 workshop 364 date conference pages`
- `"On linear and circular structure" "claw" WG 1999 Hamburg conference 2000 "Brandstädt" appeared extended abstract interval graphs`
- `"claw-free" "net" "4K1" Stanleys graph conjecture "co-triangle" e-positivity graph chromatic symmetric function 4K1-free graph only`
- `"independence number three" "e-positive" chromatic symmetric function claw-free graph "3" -site:arxiv.symmetricfunctions.com`
- `"claw-free" "alpha(G)" "e-positive" s-positive 3 chromatic symmetric functions counterexample`
- `"(claw, bull)-free" e-positive chromatic symmetric function blow-ups cycles conjecture e-positive clan graphs Foley`
- `"claw, bull" "e-positive" "cycles" graph chromatic symmetric function 2026 clique extensions`
- `"e-positive" "co-triangle-free" Stanley Stembridge 3K1 first result e-positivity at most two 1993 chromatic functions`
- `Stanley chromatic symmetric stable set size at most 2 exercise 7.47 Stanley Stembridge 1993 enumeration 3K1 graphs`
- `"Crew" "Zhang" "claw-free" proved sink sequence chromatic symmetric e-coefficients conjecture graphs 2026`
- `"claw-free" "e-coefficients" chromatic proof coefficients "stability number" triple 3`
- `stanley "stability number" "e-positive" graphs exercise 7.47 original enumeration chromatic 1999 1998`
- `site:arxiv.org "stability number" "Stanley" "e-positive" co-triangle graphs elementary symmetric Stanley`
- `"co-triangle" "Stanley" chromatic symmetric function 1995 net example  e-positive 3K_1-free exercice 7.47 triangle-free complements Corollary`
- `"graph colorings" "stability" "Stanley" 3.6 stable graph e-positive 1998 e-basis coefficients sink sequence corollary chromatic`
- `"On the structure of (claw, bull)-free graphs" conference first date arxiv Hermosillo Jing Masjoody`
- `"graphs" "proper circular arc graphs" "clique expansions" blow up of cycles graphs e-positive expansion chromatic symmetric functions clan graphs`
- `site:math.mit.edu "a symmetric function generalization" e-positive graph "Figure" 1995 claw "Schur" Stanley Fig 2`
- `"claw" "net" chromatic e-positive "Stanley" Figure net 1995 counterexample pdf graph induced 4K1-free`
- `"elementary positivity" "net-free" "chromatic" proof conjecture graph e-positive alpha 3`
- `"co-triangle-free" "e-positive" complements of triangle-free graphs 3K1-free e-positivity 1999 1998 Stanley proved 2026 arxiv`
- `"claw, 4K1" e-positivity "net" Hoang proof H-free graphs 2026`

### Main papers, other theorems and possible scope confusion

- `"Chromatic symmetric functions and H-free graphs" Tuero Hamel Hoang arxiv date`
- `"claw" "e-positivity" Li Yang graphs 2K2 e-positive graphs arXiv H-free Li 2021 net`
- `arxiv 2026 Matherne Morales counterexamples Stanley Gasharov claw-free graphs Schur positive Prajapati Wang Zhang Zhao`
- `site:arxiv.org claw-free graph counterexample Schur-positivity conjecture Prajapati Wang Zhang Zhao 2026`
- `A proof of the Stanley Stembridge conjecture Hikita arxiv published 2026 DOI`
- `alternative proof Stanley Stembridge Griffin mellit Romero 2025 chromatic symmetric functions arXiv`
- `"A proof of the Stanley" Hikita 2026 DOI journal publication 2410.12758`
- `"on the stanley" Huh Hwang Kim Kim Oh Stanley-Stembridge new proof arxiv 2026`
- `site:arxiv.org "A modular relation" Guay-Paquet 2013 3+1 free`
- `"Chromatic symmetric functions and H-free graphs" Hamel 2019 DOI`
- `"The twinning operation on graphs" Li Li Wang Yang DOI`
- `"Classes of graphs" "Merkel" twinning counterexample another arxiv`
- `"Chromatic symmetric functions and H-free graphs" "815" Hamel Hoang pages 2019`
- `"The twinning operation on graphs" "Taiwanese" 2021 Li Li 25 6  e-positivity  Taiwanese J Math page`
- `"The twinning operation on graphs does not always preserve" DOI Li 2021 2022 Journal`
- `"On the e-positivity of" Li Yang 2K2 free 2021 P2.40 doi 10.37236`
- `Huh Hwang Kim "Stanley–Stembridge" conjecture 2026 preprint combinatorial proof positivity arxiv`
- `"2609.33124" "proof" claimed positivity Vailaya critique Stanley q "graphs" site:mathoverflow.net OR site:github.com OR site:arxiv.org`
- `site:arxiv.org/abs Lee Huh Kim Hwang Oh (3+1) e-positivity Stanley-Stembridge chromatic symmetric functions "Kim" 2026 q-chromatic positivity published`
- `site:arxiv.org/abs chromatic symmetric "Stanley-Stembridge" new proof 2026 Hwang Huh quantum Bruhat`
- `"A symmetric function generalization of the chromatic polynomial" 1995 April Stanley DOI net example stable set 3K1`
- `"Enumerative Combinatorics" Richard Stanley 1999 volume 2 date 7.47 Cambridge date graph chromatic symmetric`
- `"graph colorings and related symmetric functions" 1998 Stanley exercise 7.47 stability number 2 elementary`
- `site:arxiv.org "claw-free" Schur graphs "Foley" arxiv counterexamples 2026 "net" contained 12 vertices independence example net negative coefficient Stanley original net 1995`
- `"claw" "net" (claw, net)-free "Stanley" 1995 negative coefficient examples e-positive corollary chromatic`
- `site:arxiv.org "Elementary positivity of chromatic quasisymmetric functions" openai 2026 date Shareshian Wachs announced github 169`
- `"Shareshian-Wachs" positivity solution OpenAI date 2026 announcement github formal improvements`

### Vailaya, follow-ups, and criticism

- `"2609.33124" Vailaya chromatic symmetric functions`
- `Vailaya "proper circular" e-positive graphs arxiv Erratum`
- `"2609.33124" gap error erratum proof mistake Vailaya comments accepted v4`
- `"Vailaya" "circular arc" positivity preprint proof gap errata counterexample corrigendum`
- `"Vailaya" "circular arc graphs" chromatic symmetric function proved recently Ellzey extension 2026 -site:arxiv.symmetricfunctions.com`
- `"2609.33124" "Vailaya" theorem citation follow-up arXiv v3 accepted publication`
- `"2609.33124v4" OR "2609.33124v3" "circular" Aarush conjecture`
- `"Vailaya" "proper circular arc graphs" site:arxiv.org/html/ OR site:arxiv.org/pdf/ OR site:alphaxiv.org OR site:mathscinet.ams.org OR site:mathstodon.xyz`
- `"Vailaya" "circular arc" "proof" math 2026 site:reddit.com OR site:mathstodon.xyz OR site:bsky.app OR site:x.com OR site:combinatorics.org`
- `"Aarush Vailaya" "proper circular arc graphs" publication "accepted" submitted to journal e-positive 2026 seminar arxiv zbmath DOI crossref`
- `"proper circular arc graphs are" "Vailaya" paper arxiv:2609.33124 site:zbmath.org OR site:openalex.org OR site:scirate.com OR site:semanticscholar.org OR site:alphaxiv.org OR site:mathdb.com`
- `"Theorem 21" "proper circular arc" Vailaya "tableau" graph 2609.33124 pdf figures proof`
- `"2609.33124v3" 26 Oct pdf color matrices Hikita arxiv proof theorem 21 site:arxiv.org OR site:borowiecki.dev OR site:arxiv.cnoctave.top OR site:hexagonmath.org`
- `"proper circular arc graphs are" proof Vailaya accepted journal correction errata update Hikita site:scirate.com OR site:mathoverflow.net OR site:mathstodon.xyz OR site:github.com OR site:researchgate.net OR site:mathdb.com`
- `"Vailaya" "circular arc" e-positive misconception error proof gap withdrawn preprint November December 2026 after:2026-10-26`
- `"Symmetry of the chromatic quasisymmetric function for oriented graphs" arxiv I II graphs McNamara`
- `"Schur positivity from signed elementary expansions" clique spiders wang arxiv`
- `"proper circular arc" "Lean" "Vailaya" chromatic graph Lean github formalization Vailaya e-positive graph`
- `site:github.com "Vailaya" proper circular arc graphs Lean elementary positive Lean4 circular arc 2609.33124`
- `"Proper circular arc graphs" "Lean" Vailaya e-positive verified proof github repo formal`
- `"Vailaya" Lean arxiv formal "circular" site:zenodo.org OR site:reservoir.lean-lang.org OR site:vibemathed.com OR site:leanprover-community.github.io`
- `"Aarush Vailaya" formalization site:github.com OR site:gitlab.com OR site:zenodo.org OR site:figshare.com`
- `"Tom–Vailaya" weighted trace conjecture author name date November 2026 "proof" 1337isnot1337`
- `"2608.22184" Wang Watson 2026 v2 v3 Vailaya symmetry spiders August October published date`

### Author pages, conference programs and seminars

- `Angèle M Foley Waterloo combinatorics homepage publications Angele Foley Wilfrid Laurier graph`
- `Chính T. Hoàng Chinh Hoang graph publications webpage research Wilfrid Laurier`
- `"Owen D. Merkel" personal site mathematics graphs Owen Merkel publications`
- `"Aarush Vailaya" math research website publications proper circular arc graphs`
- `"Aarush Vailaya" mathematics personal webpage site:github.io OR site:sites.google.com OR site:edu OR site:github.com`
- `"Aarush Vailaya" mathematics website research -site:arxiv.org -site:arxiv.symmetricfunctions.com`
- `"Owen D. Merkel" research site:researchgate.net OR site:arxiv.symmetricfunctions.com OR site:dblp.org OR site:wlu.ca OR site:orcid.org`
- `site:fpsac.org "Vailaya" "circular" graph 2026 2027`
- `site:fpsac.org chromatic symmetric functions 2026 program claw free e-positivity graph Stanley FPSAC 2027`
- `FPSAC 2026 2027 accepted program posters "e-positivity" chromatic symmetric functions Vailaya`
- `site:siam.org SODA 2026 2027 "claw" "net" "chromatic symmetric" Vailaya`
- `SODA 2026 2027 accepted papers combinatorics chromatic symmetric functions claw-free graph program`
- `"Aarush Vailaya" combinatorics seminar "Proper circular arc graphs" talk`
- `"e-positive" "claw" "net" graph combinatorics seminar 2026 chromatic symmetric graphs Foley Hoang`
- `"Schur" "claw-free" chromatic symmetric function seminars 2026 Castellano Bayer Celano proof`
- `site:researchseminars.org "Vailaya" combinatorics`
- `site:researchseminars.org "chromatic symmetric" "claw" 2026 seminar`
- `"chromatic symmetric" "Vailaya" "seminar" 2026 site:edu OR site:ca OR site:org -site:arxiv.org -site:arxiv.symmetricfunctions.com`
- `"some positive schur coefficients" talk combinatorics Kyle Celano 2026 site:edu OR site:ams.org OR site:combinatorics.org`
- `"claw-free" "Schur" "combinatorics seminar" Matherne Morales 2026 talk announcement`
- `site:fpsac2026.org program "chromatic" OR site:fpsac2026.github.io 2026 schedule posters`
- `FPSAC 2026 programme schedule poster Vailaya Tom Seattle combinatorics 2026 proceedings`
- `"Aarush Vailaya" "circular arc" presentation talk seminar combinatorics MIT November December 2026 seminar 2027 site:mit.edu OR site:ams.org OR site:ias.edu OR site:uwaterloo.ca OR site:mathseminars.org`
- `site:siam.org SODA27 "Accepted Papers" 2027 accepted papers title SODA 27`
- `"some positive Schur coefficients of claw-free graphs" conference 2025 2026 talks preprint workshop prior to December Celano Castellano -site:arxiv.org -site:arxiv.symmetricfunctions.com`
- `"claw-free" "Celano" "Castellano" combinatorics seminar Gasharov claw free graphs Schur Bayer conference`

### Discussion sites, software, archives and AI records

- `site:mathoverflow.net "claw-free" Schur positivity net Induced net chromatic`
- `site:mathoverflow.net "e-positive" graphs "claw" "net" OR "Foley" OR "Vailaya"`
- `site:math.stackexchange.com "claw" "chromatic symmetric" graphs e-positive Schur`
- `site:math.stackexchange.com "claw" "net-free" "e-positive" Vailaya OR Foley`
- `site:mathoverflow.net "Vailaya" "circular" positivity`
- `site:mathoverflow.net "strongly e-positive" chromatic elementary symmetric graphs`
- `site:github.com "net-free" "claw-free" chromatic symmetric e-positive conjecture proof`
- `site:github.com "Foley" "Merkel" "e-positive" proof Lean Vailaya chromatic`
- `site:github.com "chromatic symmetric" e-positivity conjecture claw-free graphs AI proof computation Schur github`
- `site:github.com "2609.33124" Vailaya positivity "claw"`
- `site:github.com "claw-free" "net-free" e-positivity "chromatic" symmetric conjecture solved`
- `site:zenodo.org "chromatic symmetric" Stanley-S tembridge e-positive graphs claw`
- `"strongly e-positive" site:osf.io OR site:figshare.com OR site:arxiv.org OR site:zenodo.org "Foley"`
- `site:zenodo.org "claw-free" "chromatic symmetric" net-free conjecture e-positive`
- `site:zenodo.org "Foley" "Merkel" graph "e-positive" OR "proper circular arc" Vailaya`
- `site:zenodo.org "strongly e-positive" graph elementary chromatic positivity`
- `AI generated proofs math registry database AI solved problems recent arxiv 2026 AI for math open problems Erdős proofs formalization tracker GitHub`
- `AI solved problems "claw-free" Schur positivity net e-positivity AI proofs database`
- `"claw-free" "e-positive" site:mathdb.com OR site:epoch.ai OR site:openai.com OR site:firstproof.org OR site:deepmind.google`
- `"claw-free" "net-free" graph e-positive solved AI generated proof Aristotle Gemini GPT conjecture Foley`
- `site:leanprover-community.github.io "chromatic symmetric" graphs e-positive conjecture Lean net claw`
- `site:github.com "chromatic symmetric function" "Lean" formalization elementary positivity claw-free graph`
- `site:leansearch.net OR site:reservoir.lean-lang.org OR site:leanprover.zulipchat.com "chromatic symmetric" e-positive`
- `site:isa-afp.org OR site:rocq-prover.org OR site:coq-community.org OR site:formalizedformallib.org OR site:us.metamath.org "chromatic symmetric" graph elementary positivity`
- `site:github.com "claw" "net" "strongly e-positive" Lean proof mathlib OR Isabelle OR Coq OR Rocq`
- `site:github.com/google-deepmind/formal-conjectures "claw" "net" chromatic symmetric`
- `site:github.com/openai "elementary positivity" chromatic symmetric q claw independent number conjecture`
- `site:github.com "claw-free" Lean Stanley-Stembridge graph proof claw free`
- `"AI" "solved" proof registry mathematical conjectures solved by AI github database 2026 AI for math tracked online conjectures math`
- `site:github.com "claw-free Schur" AI solved problems tracker`
- `AI solved problems database Schur positive claw free AI solved problems mathematics registry math ai contributions wiki`
- `site:vibemathed.com "claw-free" "Schur" graphs`
- `site:github.com/1337isnot1337 "claw-free" "net-free" or "Vailaya" e-positivity`
- `site:vibemathed.com "e-positivity" "chromatic" Stanley net free Foley`
- `site:mathdb.com "Vailaya" "e-positive" net-free conjecture`
- `"claw-free" "net" "claw-free graphs" "e-positive" Schur positivity FHM graphs 2026 site:mathdb.com OR site:mathoverflow.net OR site:math.stackexchange.com OR site:vibemathed.com OR site:github.com`
- `site:itsdavis.com OR site:vibemathed.com OR site:epoch.ai OR site:mathdb.com "claw-free" graph chromatic symmetric "Schur" "net-free"`
- `site:github.com "Tom–Vailaya" "conjecture" proof date lean weighted trace solved AI math 2026`

### Citation indexes and follow-up searches on the second pass

- `site:scholar.google.com "classes of graphs with e-positive chromatic" Foley`
- `site:semanticscholar.org "Classes of graphs with e-positive chromatic symmetric function" Merkel`
- `site:semanticscholar.org "proper circular arc graphs are" Vailaya`
- `site:scholar.google.com "Proper circular arc graphs are" Aarush Vailaya`
- `site:semanticscholar.org "Some positive Schur coefficients of claw-free"`
- `site:scholar.google.com "some positive Schur coefficients of claw-free"`
- `"Classes of Graphs with e-Positive Chromatic Symmetric Function" cited by citations Foley site:openalex.org OR site:scite.ai OR site:ouci.dntb.gov.ua OR site:researchgate.net OR site:arxiv.org`
- `"10.37236/8211" citations on references graphs "Citations" Cited by DOI`
- `"proper circular arc graphs are e-positive" "Vailaya" cited by site:openalex.org OR site:ouci.dntb.gov.ua OR site:researchgate.net OR site:scite.ai OR site:inspirehep.net`
- `"arXiv:2609.33124" Vailaya -site:arxiv.symmetricfunctions.com -site:scirate.com e-positive references`
- `"Some positive Schur coefficients of claw-free graphs" "Bayer" site:openalex.org OR site:ouci.dntb.gov.ua OR site:scite.ai OR site:researchgate.net OR site:mathdb.com`
- `"2612.27462" references theorem arxiv schur FHM net free -site:arxiv.symmetricfunctions.com -site:scirate.com`
- `"Foley" "Hoàng" "Merkel" "net" claw chromatic counterexamples strongly e-positive December 2026 conjecture proof`
- `"Foley" "Hoang" "Merkel" "net" "Vailaya" 2026 e-positive`
- `"elementary positivity" "claw-free net-free" proof chromatic symmetric independent set size three`
- `"hereditarily e-positive" "FHM conjecture" chromatic symmetric function`
- `after:2026-12-16 "claw-free" e-positivity Vailaya strongly graphs elementary positivity chromatic symmetric function net proof arxiv`
- `site:arxiv.org/list/math.CO "Tue, 22 Dec 2026" new combinatorics e-positive graph "claw" 22 Dec 2026`
- `"claw-free" "net-free" "chromatic symmetric" December 2026 site:github.com OR site:zenodo.org OR site:mathoverflow.net OR site:leanprover.zulipchat.com OR site:mathstodon.xyz`
- `"goombamaui/ProperCircularArcGraphs" Lean proofs 2026 formalization Vailaya`
- `"ProperCircularArcGraphs" "e-positive" Lean issues verifying proof discussions goombamaui 9c0f9ab`
- `site:arxiv.org "claw, net" graphs elementary positivity Vailaya strongly e-positive after:2026-12-18`
- `site:arxiv.org "claw,net" conjecture counterexample chromatic symmetric function partial "proper circular" reduction arXiv graphs 2026`
- `site:arxiv.org "e-positivity" "independence number three" chromatic symmetric 2026 claw free "claw-free net-free"`
- `"Foley–Hoàng–Merkel" site:github.com OR site:zenodo.org OR site:mathdb.com OR site:mathoverflow.net OR site:leanprover-community.github.io OR site:itsdavis.com`
- `"proper circular arc graphs are" "Lean 4" site:github.com OR site:leanprover-community.github.io OR site:arxiv.org OR site:mathlib.org`
- `site:github.com/goombamaui/ProperCircularArcGraphs "ProperCircularArcGraphs" Lean theorem Vailaya`
- `"Elementary positivity and unimodality for directed circular squares" Carptopus elementary positivity Vailaya graphs Zenodo`
- `"Elementary positivity and unimodality in two families for directed circular cubes" Carptopus zenodo doi`
- `Carptopus "e-positivity" proof claw-free net-free graphs directed circular elementary positivity Zenodo Vailaya CSF chromatic quasisymmetric proofs`
- `"24751239" OR "24971450" directed circular chromatic elementary carptopus graph site:zenodo.org OR site:github.com`
- `site:zenodo.org "chromatic quasisymmetric" "circular" elementary positivity 2026 claw`
- `"directed circular" e-positive elementary new Carptopus 2026 site:github.com OR site:zenodo.org OR site:mathstodon.xyz OR site:mathdb.com`

### Announcement dates and publication records

- `"1808.03391" Aug 13 2018 math.CO new listings yesterday Foley arxiv 10 August 2018 scirate`
- `"1808.03391" listings "Aug" 2018 site:arxiv.org/list OR site:scirate.com OR site:arxiv.symmetricfunctions.com`
- `"2609.33124" "Sep" arXiv new listings 2026 September arxiv listing 28 29 math.co site:arxiv.org OR site:scirate.com OR site:arxiv.symmetricfunctions.com`
- `"2609.33124" September 29 28 2026 math.CO circular arc graph announcement`
- `"2612.27462" new listings "Dec" 18 December 2026 math.co site:arxiv.org/list OR site:scirate.com OR site:arxiv.symmetricfunctions.com`
- `"2612.27462" before:2026-12-20 claw free announcement arxiv Dec 18 2026 submission`
- `site:scirate.com "2607.26364" July 2026 "2607.27166" graph Schur`
- `site:scirate.com "2607.21508" Jul 2026 arxiv Matherne Morales`
- `site:scirate.com "2503.19344" Tom Vailaya March 2025`
- `site:scirate.com "2410.12758" Oct 2024 Hikita`
- `site:scirate.com "2504.06936" Apr 2025 Griffin`
- `site:scirate.com "1306.2400" Guay Paquet Jun 2013`
- `site:scirate.com "1709.03354" Hamel 2017`
- `site:scirate.com "1912.09717" 2019 Yang`
- `site:scirate.com "2010.14312" 2020 graphs Li`
- `"1501.05851" cs.DM arXiv Jan 26 2015 Nobili Sassano abstract announcement date`
- `"1501.05851" site:scirate.com OR site:dblp.org OR site:arxiv.org/list/cs.DM`
- `site:scirate.com "2607.27166" math.CO arXiv`
- `site:scirate.com "2607.26364" math.CO arXiv`
- `site:scirate.com "2503.19344" math.CO arXiv`
- `site:scirate.com "2612.17920" math.CO arXiv`
- `site:scirate.com "2608.22184" math.CO arXiv`
- `site:scirate.com "1501.05851" math.CO arXiv`
- `site:scirate.com "2210.03803" math.CO arXiv`
- `site:scirate.com "1901.00043" math.CO arXiv`
- `site:scirate.com "2612.31201" math.CO arXiv`
- `site:scirate.com "2612.31202" math.CO arXiv`

