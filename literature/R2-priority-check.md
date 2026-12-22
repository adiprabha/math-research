# R2 priority re-check (literature referee, check #2)

Start 02:05:08 UTC, end 02:36:32 UTC, 22 Dec 2026. Read-only: nothing posted, submitted or registered. Only generic keywords and public paper titles were used as queries.
"Opened" = TeX or PDF read at the cited place. "Mine" = my deduction, not a statement in the source.

## Verdicts

| Item | Verdict |
|---|---|
| R1 | no prior result found within scope (special cases known) |
| R2 | no prior result found within scope; still stated as open on 16 Dec 2026 |
| R3 | partial overlap: components known, the equivalence and the reduction not found |
| R4 | partial overlap: heaps already used for e-coefficients, with vertices as pieces; the pair-piece version not found |
| R5 | **split. b=1: prior result (Kravitz 2026). General two-part formula: follows at once from Stanley's G-homomorphism; do not claim as new. b=2 for all claw-free graphs: not found, known for (3+1)-free posets** |
| R6 | no counterexample, resolution, announcement or withdrawal found within scope |

"Not found" is limited by the unreachable hosts listed at the end. In particular, citation indexes and MathOverflow could not be queried.

## R1. Claw-free, net-free, alpha <= 3
**No prior result found within scope.** Special cases:
- alpha <= 2: every graph (Stanley; Foley-Hoang-Merkel 1808.03391 Thm 2.3(4); Hamel-Hoang-Tuero 1709.03354, co-triangle-free lemma).
- alpha = 3, unit interval graphs only: Cho-Hong, arXiv:1910.07308 (abstract, opened): "We give a proof of the Stanley-Stembridge conjecture on chromatic symmetric functions for the class of all unit interval graphs with independence number 3."
- alpha = 3, proper circular arc graphs: covered by Vailaya 2609.33124v3 Thm 21 (preprint).
- alpha = 3, generalized pyramid graphs and 2K_2-free unit interval graphs: Li-Li-Wang-Yang 1912.09717 (opened). Partial results for (claw, co-diamond)-free graphs with alpha = 3: 1709.03354.
- Only an asymptotic statement for fixed alpha: GitHub AIMath-Lab/almost-all-fixed-independence-number-e-positive, Thm 1 (self-labelled ChatGPT output, HEAD 5bff4e9, 20 Dec 2026 16:43 UTC). "Almost all" connected graphs; it does not imply R1.
- Computation: 2511.20019v3 (Aliniaeifard-Li) reports e-positivity of connected graphs on 10 or 11 vertices that are claw-free AND claw-contractible-free. A different class; it is not a check of claw-free net-free graphs at those orders.
- Complement form (K_4-free complement, no induced 3-sun): searches for 3-sun, Hajos graph, co-triangle, antiprismatic found nothing on e-positivity.

## R2. Foley-Hoang-Merkel, in full or for alpha >= 4
**No prior result found within scope**, conditional or not.
- Latest status statement, Bayer-Castellano-Celano 2612.27462v1 (abstract page re-fetched: still v1, 16 Dec 2026): "It remains open whether graphs that are claw-free and net-free are e-positive (and hence Schur-positive), as conjectured by Foley--Hoàng--Merkel (2018)." Their theorem concerns the Schur coefficients s_(l1,l2,1^k) of claw-free graphs. It neither implies nor follows from R2 in full.
- 1808.03391: still v1, comment "20 pages". 2609.33124: still v3 (26 Oct 2026), no comment and no erratum.
- Vailaya proves the proper circular arc case only and does not mention FHM (check #1). I found no paper that derives FHM, or its alpha >= 4 part, from it.
- Web-search summaries say 2010.14312 disproves "the Foley-Hoang-Merkel conjecture". That is the separate TWINNING conjecture. Its counterexamples contain claws (check #1).

## R3. Structure and reduction
**Partial overlap.** I found neither the three-way equivalence nor the reduction to proper circular arc graphs. The closest results:
- Hermelin-Mnich-van Leeuwen-Woeginger, 1012.0012v3 (opened).
  - Lemma 5.4: "Let graph G be a thickening of a circular interval trigraph. Then G is a proper circular-arc graph or G contains a proper W-join." A proper W-join is a homogeneous pair of cliques with mixed adjacency for every member, so this is one direction of the "no crossing homogeneous pair" criterion, for thickenings.
  - Theorem 6.8: a connected claw-free graph with alpha > 3 and no twins or proper W-joins is a thickening of an XX-trigraph, a proper circular-arc graph, or admits a listed strip-structure. **R3's first equivalence should be compared with Lemma 5.4 and Theorem 6.8 and both cited.** Mine: net-freeness may exclude the other outcomes; I did not verify this.
- Oriolo-Pietropaoli-Stauffer 1104.2251, Theorems 4.3 and 5.4 (located, statements not studied in full): recognition of fuzzy circular interval graphs by replacing proper homogeneous pairs of cliques. Same reduction pattern, for recognition only.
- Nobili-Sassano 1501.05851 Lemma 4.2 and Theorem 4.3 (claw, net)-free, alpha >= 4: quasi-line, and two clique-strips after deleting a clique (check #1).
- Brandstadt-Dragan, DAM 129 (2003) 285-303, doi 10.1016/S0166-218X(02)00571-1: doubly dominating induced cycle or dominating pair. **Full text not opened.** Extracts seen in check #1 say that holes in these graphs are doubly dominating. This is close to the C4 condition; a human must read it before the C4 equivalence is called new.
- Chudnovsky-Seymour, "Claw-free graphs III: Circular interval graphs": excluded-subgraph characterisation of LONG circular interval graphs (search extract only).
- Averaging identity: Guay-Paquet 1306.2400 Props 3.1 and 4.1 (convex combinations in the poset setting) and Crew-Haithcock-Reynes-Spirkl 2209.14176 Cor. 26 (lifting relations over homogeneous collections). R3's identity should be presented as an application or extension of these. The latter raise, without proving, that extending each C4 to a homogeneous pair may work after forbidding a few more induced subgraphs (check #1).

## R4. Heaps with non-adjacent pairs as pieces
**Partial overlap in technique; the specific construction was not found.**
- B.-H. Hwang, 2208.09857v2 (opened): proper colourings of natural unit interval graphs as heaps, with "local flips". Theorem 4.29 (partitions 2^l 1^(k-l)) and Theorem 4.34 (hooks) express e-coefficients as sums over heaps. Pieces are poset elements, i.e. vertices. This is the main technique precedent to cite.
- Heaps and pyramids for the chromatic polynomial and its linear coefficient: Deb 1902.02240; Arunkumar 1907.08864. Lyndon heaps for power-sum expansions of Kromatic functions: Pierson 2502.21285. Pieces are vertices in all three.
- No hit had pairs of vertices as pieces, commutation defined by a stable triple, or c_(b,b) as a weighted count of pyramids.

## R5. Two-part e-coefficients
### (a) [e_(n-1,1)] X_G >= 0 for every graph: **PRIOR RESULT**
Noah Kravitz, "e-positive partitions for chromatic symmetric functions", arXiv:2606.10176v2 (v1 submitted 8 Jun 2026), opened.
- Theorem 1.1: "The e-positive partitions are precisely the hook partitions."
- Proposition 2.3: "If λ is a hook partition, then c_λ(G) >= 0 for every graph G." The partition (n-1,1) is a hook, so (a) is a special case.
- Corollary 2.8, for G without isolated vertices: c_(m,1^(n-m))(G) = sum over acyclic orientations with a unique sink of binom(s-1, n-m), s = number of sources. For (n-1,1) this counts unique-sink orientations weighted by s-1.
- Earlier, for unit interval orders only: Paunov 1702.05787, Remark 3.8.

### (b) [e_(n-2,2)] X_G >= 0 for every claw-free graph: **no prior result found within scope; partial overlap**
- Known for (3+1)-free posets, i.e. claw-free incomparability graphs: Rok-Szenes 2305.00963, Theorem 1.20 (quoting Paunov's earlier work): "c_(n-k,1^k), c_(n-2,2), c_(n-3,2,1) and c_(2^k,1^(n-2k)) are non-negative integers." All two-part partitions for indifference graphs: Abreu-Nigro 2304.10644, Cor. 1.10; for unit interval orders: Rok-Szenes Theorem 4.1.
- Claw-freeness (or some hypothesis) is needed: Kravitz Lemma 2.2, "Let n >= 4. Then c_(n-k,k)(Star_n) < 0 for every 2 <= k <= n/2."
- Kravitz, section 1.2, explicitly asks which partitions have negative coefficients when G ranges over claw-free graphs. (b) is a partial answer to that published question and can be positioned that way.
- Crew-Zhang 2210.03803v3 Conjecture 29 / Cor. 31 is conditional and concerns sums of coefficients, so it does not give (b).

### (c) General formula for c_(a,b): **known ingredients; not novel**
- Stanley's G-homomorphism, as quoted by Paunov 1702.05787, Theorem 2.3 and Remark 2.4 (opened), for every finite graph G: c_λ is read off as the coefficient of v^α in m_λ^G.
- Rok-Szenes, section 4.1 (opened): "we will use the formula m_nk = p_n · p_k − p_(n+k) in Λ. Applying Stanley's homomorphism, this implies" m_nk = #P_n·#P_k − #P_(n+k). They then prove #P_n·#P_k >= #P_(n+k) for unit interval orders (Theorem 4.1).
- Mine: these steps before Theorem 4.1 need no interval hypothesis once #P_k is replaced by p_k^G. The coefficient of the vertex product of a set S in p_|S|^G is |S| T(G[S]), so extracting the multilinear coefficient gives the stated formula, with factor 2 when a = b. I did not find the formula printed in this form for arbitrary G. It should be called a direct consequence of Stanley (1995/98).
- Related: Abreu-Nigro 2304.10644 Appendix A gives csf(G) = sum_k (n-k) e_(n-k) g_k(G,v_0) for every graph. The recurrence for T in 1708.06382 eq. (1.2) also sums products T(G_1)T(G_2) over ordered vertex bipartitions, with an edge-count weight.
- Exact check (mine, brute force, all labelled graphs with n = 4 and 5): formula holds in all 2,176 cases; no negative c_(n-1,1); no negative c_(n-2,2) among claw-free graphs. This checks the statements, not their novelty.

Not a hit: Kaliszewski 1404.7531 concerns SCHUR hook coefficients, not e-coefficients.

## R6. Counterexamples, announcements, withdrawals
**None found within scope.**
- openai/math, HEAD 25d68c071 (19 Dec 2026): text search of CONTENTS.md for e-positivity, chromatic symmetric/quasisymmetric, claw, circular arc and Stanley found only item 169 (Shareshian-Wachs elementary positivity, natural unit interval graphs). The clone hit my time limit during checkout, so the preprint PDFs were not searched.
- GitHub: repository-name/description searches (log below). toandreyras/schur-positivity-counterexample is unchanged (HEAD 9 Aug 2026).
- Zenodo: no record on claw-free net-free e-positivity. The 27 chromatic-symmetric-function records shown (newest 20) concern trees or spiders.
- The refuted claw-free SCHUR-positivity conjecture (2607.26364, 2607.21508) is a different statement; its 12-vertex graphs contain nets (check #1).
- Web search for announcements by OpenAI, DeepMind, AlphaProof, Harmonic, Math Inc. and Epoch: nothing relevant. The labs' own sites were not opened individually.

## Scope
- **arXiv listings:** complete math.CO and cs.DM monthly lists for November and December 2026 (math.CO 1,547 + 1,355 entries; cs.DM 232 + 176) plus both "new" pages; 3,075 distinct ids parsed. This contains the requested 15 Nov - 22 Dec window. **Titles were filtered by a keyword pattern, not read one by one**; abstracts were opened for selected hits. Date-windowed abstract queries on claw-free, chromatic + positivity, stable sets, heaps and chromatic symmetric supplement this. Newest listing available: Monday 21 December 2026.
- **arXiv API:** queries below, newest first, normally capped at 25 results. Where the total exceeds "got", older hits were not seen.
- **Sources:** e-prints and PDFs in `src/`; repositories in `src/gh/`.

## Not checked
1. Blocked, each tried once at about 02:05 (proxy 403): mathoverflow.net, api.semanticscholar.org, api.openalex.org, scholar.google.com, www.combinatorics.org. onlinelibrary.wiley.com answered 403 itself. So no citing-works lists, no MathOverflow (including question 513515), no journal version of FHM.
2. Full texts not opened: Brandstadt-Dragan 2003; Brandstadt-Dragan-Kohler; Hempel-Kratsch; Chudnovsky-Seymour series; Deng-Hell-Huang; Bang-Jensen-Hell; Lin-Szwarcfiter; Stanley 1995 and 1998 (used through quotations); Wolfe 1998; Paunov's 2016 thesis. For Hempel-Kratsch, Deng-Hell-Huang, Bang-Jensen-Hell and Lin-Szwarcfiter no dedicated search was run either.
3. doi.org was only probed; no doi was resolved.
4. "Wang-Wang" on e-positivity for two-part partitions: no such paper surfaced; only author + "chromatic symmetric" queries were run.
5. aiXiv, SymCat, Hexagon, Erdos-problem sites, lab blogs, personal pages, theses, FPSAC programmes: not opened.
6. Correctness of any cited preprint, including Kravitz and Vailaya.

## Recommended before any claim
1. Drop (a) as a new result; cite Kravitz. Present (c) as a consequence of Stanley's homomorphism.
2. Position (b) against Kravitz's question and Paunov / Rok-Szenes.
3. Have a human with library access read Brandstadt-Dragan 2003 and the Chudnovsky-Seymour survey for R3, and run citing-works lists for 1808.03391, 2606.10176 and 2609.33124.

## Query log
All times UTC, 22 Dec 2026.

**Web searches** (tool gives no timestamps; run between 02:27 and 02:35): (1) FHM proof or counterexample December 2026; (2) (claw, net)-free structure, alpha >= 4, proper circular arc, homogeneous pair; (3) Wolfe "Symmetric chromatic functions"; (4) independence number three, e-positive; (5) heaps, Cartier-Foata, pyramids, e-coefficients; (6) Brandstadt-Dragan; (7) AI announcements; (8) dominating C4 / fuzzy circular interval; (9) two-part e-coefficients for arbitrary graphs; (10) 3-sun-free, K_4-free complements; (11) MathOverflow FHM. No resolution in any.

**arXiv API.** `au:Last_F` rows showing 0 are not evidence: that form returned 0 even for authors with known papers (e.g. Hikita). They were redone as `au:Last`. `au:Paquet` and `au:Wolfe` also returned 0; Guay-Paquet's 1306.2400 was found by topic. The two rows marked FAIL (429) were re-run successfully at 02:21.

| Time | Query | Hits | Ids returned (at most 25) |
|---|---|---|---|
| 02:07:11 | `all:"claw-free" AND all:"net-free"` | 5 (got 5) | 2612.27462v1 2612.17920v2 2006.09160v1 1808.03391v1 1501.05775v7 |
| 02:07:28 | `all:"claw, net"` | 7 (got 7) | 2010.14312v1 2006.09160v1 1809.08608v2 1808.03391v1 1501.05851v2 1501.05775v7 math/0607234v1 |
| 02:07:44 | `all:"chromatic symmetric"` | 186 (got 120) | 2612.27462v1 2612.16504v1 2611.25505v1 2611.18940v1 2610.39481v1 2610.34772v1 2610.31785v1 2610.25036v1 2610.16001v1 2610.04110v1 2609.38876v1 2609.33124v3 2609.22708v1 2609.13464v2 2609.07728v2 2609.03959v2 2608.22184v2 2608.18179v1 2608.08692v2 2607.26364v2 2607.21508v2 2607.09563v1 2606.10176v2 2606.03436v3 2605.27828v1 |
| 02:07:58 | `all:"stability number three"` | 1 (got 1) | 1703.06556v1 |
| 02:08:14 | `all:"stability number at most three"` | 1 (got 1) | 1501.05775v7 |
| 02:08:24 | `all:"independence number three" AND cat:math.CO` | 3 (got 3) | 2611.26645v1 2508.04083v2 1609.06961v2 |
| 02:08:43 | `all:"independence number 3" AND all:"claw-free"` | 0 (got 0) |  |
| 02:09:32 | `all:"independence number" AND all:"e-positive"` | FAIL HTTP Error 429: Unknown Error | |
| 02:10:19 | `all:"antiprismatic"` | 9 (got 9) | 2610.03023v1 2512.24399v1 2408.01328v2 2205.04861v3 2108.01950v2 2101.10669v1 2008.00411v1 2006.02059v1 1910.11001v1 |
| 02:11:23 | `all:"co-triangle"` | FAIL HTTP Error 429: Unknown Error | |
| 02:12:41 | `all:"heaps of pieces" AND all:chromatic` | 3 (got 3) | 2502.00867v2 1907.08864v1 1902.02240v2 |
| 02:12:52 | `all:"heaps" AND all:"chromatic symmetric"` | 2 (got 2) | 2502.21285v3 1904.01262v3 |
| 02:13:04 | `all:"heaps of pieces"` | 24 (got 24) | 2611.33485v1 2502.00867v2 2411.03567v3 2401.12701v1 2112.04377v3 2103.12332v1 2012.03878v2 2009.12540v2 2002.00618v2 2001.02084v2 1912.08859v1 1907.08864v1 1904.10720v1 1902.02240v2 1407.5879v3 1406.6903v2 1209.3996v3 1104.5121v1 0906.4536v3 0810.0842v1 math/0404061v1 math/0304483v1 math/0302347v1 cs/0112012v2 |
| 02:13:15 | `all:"pyramids" AND all:"e-positivity"` | 1 (got 1) | 1912.09717v1 |
| 02:13:27 | `all:"Cartier-Foata" AND all:symmetric` | 1 (got 1) | 1203.3157v1 |
| 02:13:38 | `all:"trace monoid" AND all:chromatic` | 0 (got 0) |  |
| 02:13:50 | `all:"homogeneous pair" AND all:chromatic` | 3 (got 3) | 2611.01068v1 2511.03234v1 2209.14176v1 |
| 02:14:01 | `all:"homogeneous pairs" AND all:"claw-free"` | 4 (got 4) | 2611.01068v1 1309.1547v1 1212.3036v1 1103.2601v1 |
| 02:14:14 | `all:"circular arc" AND all:"e-positive"` | 4 (got 4) | 2609.33124v3 2503.19344v1 1705.10353v2 1612.04786v2 |
| 02:14:26 | `all:"circular arc" AND all:"chromatic symmetric"` | 3 (got 3) | 2609.33124v3 2503.19344v1 1612.04786v2 |
| 02:14:43 | `all:"circular indifference"` | 1 (got 1) | 1709.00454v2 |
| 02:14:55 | `all:"circular interval" AND all:claw` | 2 (got 2) | 2202.04476v3 1104.2251v1 |
| 02:15:12 | `all:"quasi-line"` | 30 (got 25) | 2611.15497v1 2509.00929v1 2409.05288v1 2408.08382v1 2311.12938v3 2308.00170v4 2302.06125v2 2206.12244v2 2106.01136v2 2103.01205v3 1904.01600v1 1805.11437v1 1608.07723v2 1510.06839v1 1508.03574v1 1505.04122v2 1501.05775v7 1309.1020v1 1208.5188v2 1110.5111v2 1110.2933v3 1109.2112v2 1103.6222v2 1102.0805v1 0907.4848v2 |
| 02:16:51 | `all:"two-part" AND all:"chromatic symmetric"` | 0 (got 0) |  |
| 02:16:55 | `all:"hook" AND all:"chromatic symmetric"` | 12 (got 12) | 2612.27462v1 2612.16504v1 2611.25505v1 2610.34772v1 2609.22708v1 2606.10176v2 2604.26158v1 2505.06486v3 2409.00943v2 2112.06619v1 2001.00181v2 1404.7531v4 |
| 02:17:00 | `all:"acyclic orientations" AND all:"chromatic symmetric"` | 16 (got 16) | 2609.38876v1 2601.13390v2 2503.09484v2 2502.21285v3 2408.01395v2 2302.05992v1 2210.03803v3 2108.04850v2 2007.13725v1 1910.10920v2 1904.01262v3 1604.06931v2 1404.7531v4 1004.2685v2 0709.0430v1 math/9712230v2 |
| 02:17:05 | `all:"sinks" AND all:"chromatic symmetric"` | 4 (got 4) | 2302.05992v1 2210.03803v3 2108.04850v2 1910.10920v2 |
| 02:17:10 | `all:"elementary basis" AND all:chromatic` | 5 (got 5) | 2509.02841v3 2401.11165v1 2210.07567v3 2006.08418v1 2006.00657v2 |
| 02:17:15 | `all:"e-coefficients"` | 15 (got 15) | 2610.34772v1 2607.19110v2 2606.10176v2 2509.02841v3 2503.09484v2 2405.01166v3 2210.03803v3 2112.06619v1 2106.07749v1 1709.09097v2 1705.10353v2 1702.05791v1 0709.0430v1 quant-ph/0312151v1 math/9712230v2 |
| 02:17:26 | `all:"e-positivity"` | 86 (got 80) | 2612.27462v1 2612.21013v1 2611.25505v1 2610.39481v1 2610.35465v1 2610.34772v1 2610.26303v2 2609.33124v3 2608.22184v2 2608.08692v2 2607.19110v2 2607.00940v2 2606.10176v2 2603.23879v3 2601.20665v2 2512.21864v2 2511.20019v3 2509.02841v3 2507.10427v1 2504.09123v1 2504.06936v1 2503.19344v1 2503.09484v2 2410.21762v1 2410.07581v2 |
| 02:17:37 | `all:"e-positive"` | 86 (got 86) | 2612.27462v1 2612.21013v1 2611.25505v1 2610.39481v1 2610.35465v1 2610.34772v1 2610.26303v2 2609.33124v3 2608.22184v2 2608.08692v2 2607.19110v2 2607.00940v2 2606.10176v2 2603.23879v3 2601.20665v2 2512.21864v2 2511.20019v3 2509.02841v3 2507.10427v1 2504.09123v1 2504.06936v1 2503.19344v1 2503.09484v2 2410.21762v1 2410.07581v2 |
| 02:21:19 | `all:"independence number" AND all:"e-positive"` | 1 (got 1) | 1909.12394v2 |
| 02:21:23 | `all:"co-triangle"` | 3 (got 3) | 2509.12347v1 2001.00763v2 1110.1229v1 |
| 02:21:26 | `all:"claw-free" AND all:"symmetric function"` | 14 (got 14) | 2612.27462v1 2610.41502v1 2607.26364v2 2607.21508v2 2511.20019v3 2409.00943v2 2408.15074v1 2301.02177v3 2210.03803v3 1812.03476v4 1808.03391v1 1709.03354v1 1707.04058v1 1703.05770v3 |
| 02:21:30 | `all:"claw-free" AND all:"elementary symmetric"` | 2 (got 2) | 2210.03803v3 1703.05770v3 |
| 02:21:33 | `all:"circular-arc" AND all:"chromatic symmetric"` | 3 (got 3) | 2609.33124v3 2503.19344v1 1612.04786v2 |
| 02:21:37 | `all:"circular-arc graphs" AND all:claw` | 8 (got 8) | 2501.11192v3 2409.02733v2 1803.03663v1 1801.02253v1 1705.06425v2 1612.01513v2 1206.7105v2 1104.2251v1 |
| 02:21:41 | `all:"proper circular arc"` | 30 (got 25) | 2609.33124v3 2503.19344v1 2501.11192v3 2410.04874v1 2210.08782v3 2202.10527v3 2202.08006v1 2202.00854v1 2102.11475v3 2010.08664v3 2008.07104v1 1906.00321v1 1811.02699v2 1808.09344v1 1612.04786v2 1610.04544v1 1609.01266v3 1509.05828v1 1509.01301v1 1408.3443v2 1312.1172v1 1206.7105v2 1203.4822v1 1202.4406v5 1111.3548v1 |
| 02:21:44 | `all:"chromatic quasisymmetric"` | 59 (got 59) | 2612.31202v1 2612.31201v1 2612.25997v1 2612.11330v1 2610.41555v2 2610.41502v1 2610.04110v1 2607.20595v2 2607.03284v1 2606.27497v1 2602.06338v1 2601.23170v2 2511.13913v1 2508.20200v1 2507.05614v1 2506.23082v3 2503.23597v1 2503.15440v4 2412.10556v2 2412.09446v1 2411.05096v2 2410.12758v2 2408.14455v2 2311.09685v1 2311.08020v2 |
| 02:21:48 | `all:"dually" AND all:"net-free"` | 0 (got 0) |  |
| 02:21:51 | `all:"asteroidal" AND all:"claw-free"` | 2 (got 2) | 1807.05065v1 math/9807022v1 |
| 02:21:55 | `all:"dominating pair" AND all:claw` | 0 (got 0) |  |
| 02:21:59 | `all:"sun-free" AND all:"clique number"` | 0 (got 0) |  |
| 02:22:02 | `all:"3-sun"` | 5 (got 5) | 2005.11373v1 1705.00040v1 1410.2075v1 1402.0024v1 1011.3652v1 |
| 02:22:06 | `all:"Hajos graph"` | 1 (got 1) | 1510.09192v1 |
| 02:22:09 | `all:"homogeneous pair of cliques"` | 2 (got 2) | 1212.3036v1 1103.2601v1 |
| 02:22:13 | `all:"partitions with two parts" AND all:chromatic` | 0 (got 0) |  |
| 02:22:16 | `all:"two parts" AND all:"e-positivity"` | 0 (got 0) |  |
| 02:22:20 | `all:"length two" AND all:"chromatic symmetric"` | 0 (got 0) |  |
| 02:22:23 | `all:"sink" AND all:"chromatic symmetric function"` | 4 (got 4) | 2302.05992v1 2210.03803v3 2108.04850v2 1910.10920v2 |
| 02:22:28 | `all:"source and sink" AND all:"elementary"` | 11 (got 11) | 2609.14238v1 2504.07651v1 2408.07887v3 2304.11723v1 2304.04182v1 2209.12963v2 2107.01511v1 1503.00507v2 1212.1025v1 1010.3850v2 1002.1496v1 |
| 02:22:32 | `all:"chromatic polynomial" AND all:"linear coefficient"` | 4 (got 4) | 1908.08198v2 1901.00899v2 0706.2918v1 math/9907078v1 |
| 02:22:35 | `all:"Stanley-Stembridge" AND submittedDate:[202609010000 TO 202612232359]` | 1 (got 1) | 2609.33124v3 |
| 02:22:39 | `all:"chromatic symmetric" AND submittedDate:[202609010000 TO 202612232359]` | 16 (got 16) | 2612.27462v1 2612.16504v1 2611.25505v1 2611.18940v1 2610.39481v1 2610.34772v1 2610.31785v1 2610.25036v1 2610.16001v1 2610.04110v1 2609.38876v1 2609.33124v3 2609.22708v1 2609.13464v2 2609.07728v2 2609.03959v2 |
| 02:22:43 | `abs:"claw-free" AND submittedDate:[202611010000 TO 202612232359]` | 22 (got 22) | 2612.29226v1 2612.27462v1 2612.23603v1 2612.21764v1 2612.20429v1 2612.17920v2 2612.15887v1 2612.09037v1 2612.05115v1 2612.04870v1 2611.39956v1 2611.27414v1 2611.24297v1 2611.23576v1 2611.22690v1 2611.22507v1 2611.19256v1 2611.18474v1 2611.13439v1 2611.11205v2 2611.09072v1 2611.05509v1 |
| 02:22:46 | `abs:"stable sets" AND cat:math.CO AND submittedDate:[202611010000 TO 202612232359]` | 6 (got 6) | 2612.28170v1 2611.38718v2 2611.36316v2 2611.33535v1 2611.13065v1 2611.12780v1 |
| 02:22:50 | `abs:"heaps" AND cat:math.CO AND submittedDate:[202606010000 TO 202612232359]` | 9 (got 9) | 2612.10523v2 2611.33485v1 2611.31336v2 2611.29198v2 2611.22780v1 2610.15145v1 2610.06925v1 2607.27989v1 2607.00646v1 |
| 02:22:53 | `abs:"modular law" AND cat:math.CO` | 7 (got 7) | 2504.09123v1 2310.16235v1 2307.01130v2 2205.09064v4 2201.13346v3 2006.00657v2 1306.2400v1 |
| 02:22:57 | `abs:"chromatic" AND abs:"positivity" AND submittedDate:[202611010000 TO 202612232359]` | 18 (got 18) | 2612.27462v1 2612.23844v1 2612.16504v1 2612.13499v1 2612.11330v1 2612.04527v1 2612.03637v2 2611.41700v1 2611.33681v2 2611.32770v1 2611.32465v1 2611.29111v1 2611.25505v1 2611.22341v1 2611.19221v1 2611.17265v1 2611.26646v1 2611.03151v2 |
| 02:23:01 | `all:"generalized nets"` | 72 (got 25) | 2609.37289v1 2606.25999v2 2606.25704v2 2606.10268v1 2606.07472v1 2606.02614v1 2606.00063v1 2603.25136v1 2603.22404v1 2603.20809v1 2603.17521v1 2602.15309v1 2512.18443v1 2512.13596v1 2510.15092v2 2510.06416v3 2505.06870v1 2503.11396v3 2409.00943v2 2404.04413v1 2404.02458v2 2402.17201v3 2401.13852v2 2311.18792v1 2311.15712v2 |
| 02:23:05 | `all:"e-positive" AND all:"claw"` | 11 (got 11) | 2612.27462v1 2511.20019v3 2210.03803v3 2010.14312v1 1912.09717v1 1901.02468v2 1812.03476v4 1808.03391v1 1709.03354v1 1707.04058v1 1703.05770v3 |
| 02:23:08 | `au:Foley_A` | 19 (got 19) | 2604.11974v2 2401.01418v1 2312.13497v2 2111.05673v1 2107.01344v1 1909.10141v3 1909.05534v1 1906.06409v4 1811.12363v2 1804.01933v1 1708.09465v2 1606.02929v1 1602.04435v1 1310.4403v2 1309.7626v4 1209.0479v1 1012.3648v1 astro-ph/0009348v2 astro-ph/9903044v1 |
| 02:23:12 | `au:Hoang_C AND cat:math.CO` | 0 (got 0) |  |
| 02:23:15 | `au:Merkel_O` | 0 (got 0) |  |
| 02:23:19 | `au:Bayer_M AND cat:math.CO` | 22 (got 22) | 2509.21705v2 2411.12034v1 2411.04601v2 2407.08158v1 2403.07387v1 2403.04129v1 2304.13675v2 2211.12559v2 2209.13503v2 2209.02803v1 2005.09628v3 1906.03328v3 1901.04939v2 1710.00118v2 math/0610940v1 math/0607396v1 math/0404430v1 math/0312112v1 math/0101076v1 math/0101075v1 math/0001053v1 math/9907144v1 |
| 02:23:22 | `au:Castellano AND cat:math.CO` | 4 (got 4) | 2612.27462v1 2501.18030v2 2304.14528v2 2106.14140v2 |
| 02:23:26 | `au:Celano` | 29 (got 25) | 2612.29599v1 2612.27462v1 2610.31785v1 2608.20002v1 2512.04304v1 2511.18156v1 2510.23573v4 2508.11587v1 2507.13527v1 2507.07243v2 2504.09994v2 2501.11649v1 2410.12055v1 2405.17649v2 2404.00739v1 2309.07240v2 2108.05239v1 2101.08686v2 2011.07819v2 2010.08246v2 2008.12903v1 2004.12903v2 2004.02024v2 2003.10405v3 2001.08106v1 |
| 02:23:30 | `au:Vailaya` | 4 (got 4) | 2609.33124v3 2603.27129v1 2503.19344v1 2410.21762v1 |
| 02:23:33 | `au:Tom_F` | 30 (got 25) | 2609.03132v1 2608.05083v1 2608.03386v1 2608.04049v1 2607.21872v1 2603.20274v1 2507.18193v1 2507.17701v1 2411.09505v1 2405.02631v2 2403.10404v1 2312.13842v2 2305.07285v2 2202.05041v2 2202.04513v1 2101.12499v1 2011.04626v1 2003.05065v1 1910.07861v1 1808.00257v1 1806.06984v1 1802.09971v1 1801.08009v2 1702.02092v1 1611.10003v1 |
| 02:23:37 | `au:Sagan_B AND submittedDate:[202401010000 TO 202612232359]` | 0 (got 0) |  |
| 02:23:40 | `au:Hikita_T` | 0 (got 0) |  |
| 02:23:44 | `au:Spirkl_S AND all:chromatic` | 0 (got 0) |  |
| 02:23:49 | `au:Crew_L` | 0 (got 0) |  |
| 02:23:53 | `au:Prajapati AND all:chromatic` | 1 (got 1) | 2607.26364v2 |
| 02:23:56 | `au:Matherne_J` | 0 (got 0) |  |
| 02:24:00 | `au:Morales_A AND all:chromatic` | 0 (got 0) |  |
| 02:24:03 | `au:Wang_D AND all:"chromatic symmetric"` | 1 (got 1) | 2406.01418v3 |
| 02:24:07 | `au:Alexandersson_P AND all:chromatic` | 0 (got 0) |  |
| 02:24:10 | `au:Nigro_A` | 23 (got 23) | 2510.18696v1 1812.09957v1 1801.00306v1 1603.04445v1 1405.7127v2 1405.6915v2 1405.5068v2 1404.6376v1 1312.4438v2 1210.5511v1 1208.6138v2 1205.6153v1 1203.6592v2 1111.4905v1 1111.3901v3 1111.3526v2 1111.2133v2 1104.5444v1 1101.3692v3 1011.6518v2 1006.2251v1 1005.3396v1 cond-mat/0406185v1 |
| 02:24:14 | `au:Guay_Paquet_M` | 0 (got 0) |  |
| 02:24:32 | `au:Hamel_A AND cat:math.CO` | 2 (got 2) | math/0507479v2 math/0312169v1 |
| 02:24:36 | `au:Tuero` | 16 (got 16) | 2609.29244v1 2607.02752v1 2605.30664v2 2511.18951v2 2510.01595v1 2509.15983v1 2506.07255v3 2502.06962v2 2403.02819v2 2305.00346v1 2209.03309v1 2012.07197v2 1812.09254v2 1709.03354v1 1511.01866v1 0801.1037v1 |
| 02:24:39 | `au:Yang_A AND all:"chromatic symmetric"` | 0 (got 0) |  |
| 02:24:43 | `au:Tsujie_S AND all:chromatic` | 0 (got 0) |  |
| 02:24:46 | `au:Dahlberg_S` | 0 (got 0) |  |
| 02:24:50 | `au:Willigenburg AND all:chromatic` | 16 (got 16) | 2612.31202v1 2612.31201v1 2604.26158v1 2409.00943v2 2408.14455v2 2208.08458v2 2108.04850v2 2010.00147v2 1909.12394v2 1904.09298v2 1901.02468v2 1703.05770v3 1702.06974v3 1604.03954v3 1508.07670v3 0706.2918v1 |
| 02:24:53 | `au:Aliniaeifard_F` | 2 (got 2) | 1411.4163v1 1411.4159v1 |
| 02:24:57 | `au:Hwang_B AND all:chromatic` | 0 (got 0) |  |
| 02:25:00 | `au:Wolfe_M AND all:chromatic` | 0 (got 0) |  |
| 02:25:03 | `au:Kaliszewski_R` | 0 (got 0) |  |
| 02:25:07 | `au:Szenes_A AND all:chromatic` | 0 (got 0) |  |
| 02:25:13 | `au:Hikita AND cat:math.CO` | 3 (got 3) | 2503.23597v1 2410.12758v2 1203.5878v1 |
| 02:25:16 | `au:Hoang AND all:"chromatic symmetric"` | 2 (got 2) | 1808.03391v1 1709.03354v1 |
| 02:25:20 | `au:Foley AND cat:math.CO` | 20 (got 20) | 2209.10075v1 2112.09937v2 2011.06063v2 2007.04714v2 2002.11796v1 1904.08180v1 1812.03476v4 1808.03391v1 1710.00638v1 1709.03354v1 1703.05770v3 1607.06982v1 1509.09251v1 1506.05719v2 1501.03561v1 1403.8027v2 1402.6733v2 0902.1663v1 math/0507479v2 math/0312169v1 |
| 02:25:23 | `au:Merkel AND cat:math.CO` | 6 (got 6) | 2206.09268v3 2108.00001v1 2106.11087v2 2106.08602v1 1809.00739v1 1808.03391v1 |
| 02:25:27 | `au:Tuero AND cat:math.CO` | 1 (got 1) | 1709.03354v1 |
| 02:25:30 | `au:Hamel AND all:chromatic` | 3 (got 3) | 1709.03354v1 1506.05719v2 1403.8027v2 |
| 02:25:33 | `au:Spirkl AND all:chromatic` | 21 (got 21) | 2602.11990v1 2511.03234v1 2506.10227v2 2503.20045v1 2407.18346v1 2301.02177v3 2209.14176v1 2202.10412v2 2202.09118v1 2201.08204v4 2110.00278v2 2108.07066v1 2108.03188v2 2107.11780v1 2104.07927v2 2103.06335v2 2009.14141v2 2007.11042v3 1910.11859v4 1707.03747v1 1701.07217v3 |
| 02:25:37 | `au:Crew AND all:"chromatic"` | 12 (got 12) | 2611.13273v1 2301.02177v3 2210.03803v3 2209.14176v1 2110.15291v3 2108.03188v2 2106.04417v1 2103.06335v2 2009.14141v2 2007.11042v3 1910.11859v4 astro-ph/0505474v2 |
| 02:25:41 | `au:Matherne AND cat:math.CO` | 24 (got 24) | 2610.20234v1 2607.21508v2 2605.24348v1 2510.01086v2 2507.13153v2 2504.16776v2 2504.01623v2 2411.17572v4 2411.04070v3 2406.19962v3 2212.03190v3 2201.07333v4 2108.12927v2 2108.02757v2 2104.00715v2 2010.06088v5 2002.03341v2 2001.08822v2 1906.09633v3 1811.01687v1 1807.10217v1 1612.04343v3 1506.08927v2 1412.3365v1 |
| 02:25:44 | `au:Morales AND all:"chromatic symmetric"` | 4 (got 4) | 2607.21508v2 2201.07333v4 2104.07599v3 2012.00913v2 |
| 02:25:48 | `au:Sagan AND cat:math.CO AND submittedDate:[202401010000 TO 202612232359]` | 13 (got 13) | 2607.03293v1 2512.21401v1 2508.20026v1 2508.09305v5 2506.23355v3 2501.07692v1 2410.20460v1 2409.11268v3 2408.13874v1 2408.06959v2 2408.02782v2 2407.06155v1 2406.12610v2 |
| 02:25:51 | `au:Tom AND all:"chromatic"` | 23 (got 23) | 2607.03573v1 2601.13390v2 2511.11375v1 2503.19344v1 2410.21762v1 2409.12934v2 2407.06155v1 2311.08020v2 2304.09830v2 2110.07984v1 2110.06181v2 2109.11438v3 2101.04698v3 2012.08348v1 1911.02672v2 1911.02661v2 1811.11806v2 1803.01051v1 1501.00036v1 1009.1785v2 0901.2061v2 0808.2367v1 0707.0465v1 |
| 02:25:55 | `au:Alexandersson AND cat:math.CO` | 50 (got 40) | 2611.16899v1 2610.41502v1 2610.26303v2 2610.26294v1 2609.38084v1 2609.07325v2 2609.05131v2 2607.18746v2 2605.22378v2 2605.03473v2 2604.25440v3 2601.17174v3 2601.15128v1 2502.05939v2 2410.00127v3 2405.19932v2 2311.07382v1 2309.13870v3 2206.02276v2 2201.08168v2 2105.08455v3 2104.04220v2 2010.11157v2 2007.10478v1 2004.09198v2 |
| 02:25:59 | `au:Nigro AND cat:math.CO` | 8 (got 8) | 2411.05096v2 2304.10644v1 2212.13497v1 2206.00073v2 2205.14835v2 2006.08418v1 2006.00657v2 1907.08102v2 |
| 02:26:02 | `au:Paquet AND cat:math.CO` | 0 (got 0) |  |
| 02:26:06 | `au:Tsujie AND all:chromatic` | 5 (got 5) | 2412.08290v2 2403.09985v3 2101.03018v2 1707.04058v1 1610.03908v3 |
| 02:26:09 | `au:Dahlberg AND cat:math.CO` | 19 (got 19) | 2409.13898v1 2312.11744v2 2212.12576v2 2010.15758v1 1909.12394v2 1907.08024v1 1907.08019v2 1906.05689v1 1904.09298v2 1901.02468v2 1811.04885v2 1805.05306v2 1805.05305v2 1709.08252v1 1703.05770v3 1702.06974v3 1605.04807v3 1502.00056v1 1410.7356v2 |
| 02:26:13 | `au:Willigenburg AND all:chromatic` | 16 (got 16) | 2612.31202v1 2612.31201v1 2604.26158v1 2409.00943v2 2408.14455v2 2208.08458v2 2108.04850v2 2010.00147v2 1909.12394v2 1904.09298v2 1901.02468v2 1703.05770v3 1702.06974v3 1604.03954v3 1508.07670v3 0706.2918v1 |
| 02:26:16 | `au:Aliniaeifard AND cat:math.CO` | 20 (got 20) | 2610.21289v3 2610.16873v1 2511.20019v3 2506.12868v3 2409.00177v1 2408.14455v2 2208.08458v2 2112.06457v2 2111.03131v1 2110.13949v1 2110.05648v2 2108.04850v2 2105.09964v2 2010.00147v2 1909.01418v2 1810.01826v1 1810.01353v1 1804.00360v3 1710.03925v3 1603.08569v1 |
| 02:26:20 | `au:Hwang AND all:"chromatic"` | 5 (got 5) | 2504.09123v1 2305.08132v1 2208.09857v2 1910.10920v2 1708.04512v1 |
| 02:26:23 | `au:Wolfe AND all:"chromatic"` | 0 (got 0) |  |
| 02:26:27 | `au:Kaliszewski AND cat:math.CO` | 8 (got 8) | 1802.04856v1 1710.00801v1 1612.04260v1 1611.04973v2 1611.04956v1 1412.3475v2 1404.7531v4 1205.2858v1 |
| 02:26:30 | `au:Szenes AND all:chromatic` | 2 (got 2) | 2305.00963v1 1702.05791v1 |
| 02:26:34 | `au:Paunov AND cat:math.CO` | 3 (got 3) | 1702.05791v1 1702.05787v1 1508.01094v2 |
| 02:26:37 | `au:Kravitz AND all:"chromatic symmetric"` | 1 (got 1) | 2606.10176v2 |
| 02:26:41 | `au:Wang AND all:"chromatic symmetric"` | 13 (got 13) | 2612.16504v1 2610.39481v1 2608.22184v2 2512.21864v2 2408.01385v3 2406.01418v3 2401.01027v3 2308.03980v3 2112.06619v1 2108.04850v2 2010.14312v1 2010.00147v2 2001.00181v2 |
| 02:26:45 | `au:Yang AND all:"chromatic symmetric"` | 3 (got 3) | 2501.04245v1 2408.13127v1 2010.14312v1 |
| 02:26:48 | `au:Prajapati AND cat:math.CO` | 10 (got 10) | 2612.28495v1 2608.08478v2 2608.00900v2 2607.26364v2 2606.02415v3 2605.03483v1 2602.19168v1 2509.23349v2 2504.09617v1 2504.09316v1 |
| 02:26:51 | `au:Bayer AND all:chromatic` | 2 (got 2) | 2612.27462v1 math/0101076v1 |
| 02:26:55 | `au:Castellano AND all:chromatic` | 7 (got 7) | 2612.27462v1 2612.27397v1 2507.07232v1 2405.00669v4 2401.04420v1 2310.01635v1 2203.01650v2 |
| 02:26:59 | `au:Penaguiao AND cat:math.CO` | 12 (got 12) | 2611.37530v1 2609.29927v1 2309.10203v3 2308.14137v1 2303.13377v5 2212.08173v3 2210.15778v1 2010.06273v4 2003.12661v2 2001.09800v2 1910.02233v2 1803.08824v4 |
| 02:27:02 | `all:"chromatic symmetric" AND all:"claw-free"` | 12 (got 12) | 2612.27462v1 2607.26364v2 2607.21508v2 2511.20019v3 2409.00943v2 2301.02177v3 2210.03803v3 1812.03476v4 1808.03391v1 1709.03354v1 1707.04058v1 1703.05770v3 |
| 02:27:06 | `all:"chromatic symmetric" AND all:"stability"` | 1 (got 1) | 2210.03803v3 |
| 02:27:09 | `all:"unique sink" AND all:"acyclic orientations"` | 7 (got 7) | 2612.11330v1 2010.11236v2 1905.09111v2 1711.01622v2 1612.01320v1 math/0012204v2 math/9907078v1 |
| 02:27:14 | `all:"stable pairs" AND all:chromatic` | 1 (got 1) | 2203.12417v1 |
| 02:27:17 | `all:"nonnegative" AND all:"e-coefficients"` | 3 (got 3) | 2607.19110v2 2606.10176v2 math/9712230v2 |
| 02:27:21 | `abs:"formalization" AND abs:"chromatic symmetric"` | 1 (got 1) | 1802.05470v4 |
| 02:27:24 | `abs:"OpenAI" AND cat:math.CO AND submittedDate:[202611010000 TO 202612232359]` | 22 (got 22) | 2612.30807v1 2612.25448v1 2612.24047v1 2612.21395v2 2612.15693v1 2612.10117v1 2612.07294v2 2612.04558v1 2612.04427v1 2612.02906v2 2612.02321v1 2612.00720v6 2611.38822v1 2611.37436v1 2611.32872v1 2611.28392v1 2611.21516v1 2611.19809v1 2611.14131v1 2611.06917v1 2611.04297v1 2611.03515v2 |
| 02:28:12 | GitHub repo search `chromatic symmetric function` | 200 | 16 | LyLyTM/cqf-necessary-lab 2026-12-21 Exact census of necessary conditions for a symmetric chromatic quasisymmetric fu ; AIMath-Lab/unimodality-and-tree-conjectures 2026-12-15 Unimodality and tree conjectures for principal specializations of chromatic symm ; tnflas/papers 2026-12-13 Mathematical research and AI-assisted discovery by Shuyang Xu. Stanley tree conj ; lean4human/L4H-20261211-221349-8AA2-PointDeterminingTargetsSpanChromaticSymmetricFunctions 2026-12-11 Lean4Human publication xYIvGHs9YMaUzJB0CO_Qqg ; lean4human/L4H-20261211-032437-4C64-SchurLogConcavityOfWeightedBondChromaticSymmetricFunctions 2026-12-11 Lean4Human publication Sm-2tx_OtLmXNb3ycDjHgQ ; Muyunxiao214/stanley-tree-path-reconstruction 2026-12-01 Lean formalization of two path-reconstruction theorems for decorated trees from  ; ismaelelya/USRA-summer-2024-report 2026-11-29 USRA Summer 2024 report on chromatic symmetric functions and log concavity ; Horace-Maxwell/ai4math-results 2026-11-29 Lean 4 formalized research papers (all thirty-three, against frozen statements): ; Kyf-eng/diameter-six-chromatic-trees 2026-11-27 Reconstruction of diameter-six trees from the chromatic symmetric function: manu ; AnctyEnly453/tree-csf-research 2026-09-10 Research archive on chromatic symmetric functions of trees: partial results, int ; vibemathing/problem-um-opg-36880-does-the-chromatic-symmetric-function-8bcaccb6 2026-09-06 Vibe Mathing single-problem candidate research: Does the chromatic symmetric fun ; emshelburne/schur-positivity-of-complete-multipartite-graphs 2026-04-26 Schur-positivity classification for chromatic symmetric functions of complete mu ; t0tientqu0tient/H-CSFs-of-Graphs 2025-11-11 SageMath function to compute the H-chromatic symmetric function of a graph G for ; BITJames/csf 2024-09-17 methods of computing chromatic symmetric functions and relevant formulas ; VietaFan/CSFTreeConjecture 2019-04-16 Contains C++ code to verify the conjecture that the chromatic symmetric function ; mguaypaq/hess 2025-08-25 Code for working on conjectures related to chromatic symmetric functions and Hes |
| 02:28:20 | GitHub repo search `claw-free net-free` | 200 | 0 |  |
| 02:28:28 | GitHub repo search `e-positivity claw` | 200 | 0 |  |
| 02:28:35 | GitHub repo search `Foley Hoang Merkel` | 200 | 0 |  |
| 02:28:43 | GitHub repo search `proper circular arc e-positive` | 200 | 0 |  |
| 02:28:50 | GitHub repo search `stanley-stembridge` | 200 | 1 | aznikline/neggers-stanley-lean 2026-09-30 Kernel-checked formalization of Stembridge’s 17-element naturally labelled Negge |
| 02:28:58 | GitHub repo search `e-positive independence number` | 200 | 1 | AIMath-Lab/almost-all-fixed-independence-number-e-positive 2026-12-20 ChatGPT output: Almost all connected graphs with fixed independence number are e |
| 02:29:05 | GitHub repo search `claw-free counterexample` | 200 | 5 | Matthew-Eucaristo/line-graph-randic-two-ninths-bound 2026-12-16 Moved to math-problems/problems/line-graph-randic-two-ninths-bound. Simple bipar ; Suzukiritsu/optimal-pebbling-census 2026-12-15 Optimal pebbling on cubic graphs: no counterexample to ⌈n/2⌉ up to 20 vertices,  ; SimonRJ/stanley-22 2026-12-15 Stanley problem 22 · Lean 4 formalisation of two published counterexamples to Sc ; toandreyras/schur-positivity-counterexample 2026-08-09 Non-Line Graph Counterexamples to Claw-Free Schur Positivity (Stanley-Gasharov C ; infinityscroll/claw-free-schur-counterexample 2026-07-29 A 12-vertex counterexample to Stanley’s claw-free Schur-positivity conjecture |
| 02:29:13 | GitHub repo search `chromatic symmetric lean` | 200 | 4 | Muyunxiao214/stanley-tree-path-reconstruction 2026-12-01 Lean formalization of two path-reconstruction theorems for decorated trees from  ; Horace-Maxwell/ai4math-results 2026-11-29 Lean 4 formalized research papers (all thirty-three, against frozen statements): ; Kyf-eng/diameter-six-chromatic-trees 2026-11-27 Reconstruction of diameter-six trees from the chromatic symmetric function: manu ; AnctyEnly453/tree-csf-research 2026-09-10 Research archive on chromatic symmetric functions of trees: partial results, int |
| 02:29:21 | Zenodo `"chromatic symmetric function"` | 200 | 27 | 2026-12-18 Chromatic Symmetric Reconstruction of Trees with Three Mixed-Balance Maximum Centroid Bran ; 2026-12-16 All-Order Logarithmic Marker Separation in Chromatic Symmetric Tree Reconstruction ; 2026-12-16 Multiplicity and Degree Constraints in Chromatic Symmetric Tree Reconstruction ; 2026-12-15 Higher-Order Fringe Extraction and Compensation Rigidity in Chromatic Symmetric Tree Recon ; 2026-12-15 Logarithmic Fringe Extraction in Chromatic Symmetric Tree Reconstruction ; 2026-12-15 First-Order Compensation Rigidity in Chromatic Symmetric Tree Reconstruction ; 2026-12-15 Chromatic Symmetric Reconstruction at the Unique-Largest-Cut Boundary ; 2026-12-13 Reconstructing trees with thirteen or more largest branches at a centroid ; 2026-11-20 Negative elementary coefficients and fixed-template obstructions for three-legged spiders ; 2026-11-12 Chromatic Symmetric Reconstruction of Proper Trees with Leaf-Observed Repeated-Weight Core ; 2026-10-24 Congruence-Class Gram Reconstruction for Proper Trees: Multiple Repeated-Weight Classes Wi ; 2026-09-27 Vertex-exposure words distinguish all trees ; 2026-12-21 Two-cut data and chromatic symmetric reconstruction with unequal large branches ; 2026-12-21 Two-component statistics and tree reconstruction from an unweighted contraction sum ; 2026-12-21 Chromatic symmetric reconstruction from star cuts and tied largest branches ; 2026-12-19 Trees with four branch vertices are determined by their chromatic symmetric functions ; 2026-12-17 Reconstructing Five-Spine Caterpillars from the Fourth Principal Specialization ; 2026-12-14 Cyclotomic and 3-Adic Reconstruction of Caterpillars from Principal Specializations ; 2026-12-14 Quantitative Chromatic Reconstruction of Trees with Few Branching Vertices ; 2026-11-26 Two-site branch exchanges and a finite three-site search in Stanley's tree isomorphism que |
| 02:29:27 | Zenodo `"claw-free" AND "e-positive"` | 200 | 0 |  |
| 02:29:31 | Zenodo `"net-free" AND chromatic` | 200 | 0 |  |
| 02:29:37 | Zenodo `"e-positivity" AND graph` | 200 | 1 | 2026-12-05 Elementary positivity and edge monotonicity of weighted bond functions |
| 02:29:41 | Zenodo `"Foley" AND "Merkel" AND chromatic` | 200 | 0 |  |
| 02:29:46 | Zenodo `"claw-free" AND "independence number"` | 200 | 5 | 2026-11-14 The next matching level for triangle-free graphs with bounded degree and an exact Bougard- ; 2026-12-21 The independence number of claw-free graphs is definable in fixed-point logic with countin ; 2026-12-19 Hereditary simplicial claw-free graphs: enumeration and minimal obstructions ; 2026-12-19 Data and code archive for: Hereditary simplicial claw-free graphs: enumeration and minimal ; 2026-12-13 Strong edge coloring and strong cliques in claw-free graphs: unconditional bounds, exact l |
| 02:29:51 | Zenodo `"proper circular arc"` | 200 | 3 | 2024-11-27 Neutrosophic Circular-arc Graphs and Proper circular-arc  Graphs ; 2026-12-11 Structural Results on $q$-Proper Circular-Arc Graphs in Lean 4 ; 2026-11-27 A smooth inner-function quotient parametrizing any proper circular arc |
| 02:29:56 | Zenodo `"heaps of pieces"` | 200 | 0 |  |
| 02:32:50 | Zenodo `"Negative elementary coefficients and fixed-template"` | see report | |
| 02:32:55 | Zenodo `"Elementary positivity and edge monotonicity"` | see report | |
| 02:33:00 | Zenodo `"Structural Results on $q$-Proper"` | see report | |
| 02:33:05 | Zenodo `"Hereditary simplicial claw-free graphs"` | see report | |
| 02:33:10 | Zenodo `"stable set" AND "e-positive"` | see report | |
| 02:33:15 | Zenodo `"symmetric function" AND "claw-free"` | see report | |
| 02:34:40 | `all:"claw-free" AND all:"net-free"` | 5 (got 5) | 2612.27462v1 2612.17920v2 2006.09160v1 1808.03391v1 1501.05775v7 |
| 02:34:43 | `all:"net-free" AND cat:math.CO` | 10 (got 10) | 2612.27462v1 2612.17920v2 2612.04627v1 2603.05100v1 2503.15747v2 2010.14312v1 2006.09160v1 1809.08608v2 1808.03391v1 math/0607234v1 |
| 02:34:47 | `all:"chromatic symmetric" AND submittedDate:[202612150000 TO 202612232359]` | 1 (got 1) | 2612.27462v1 |
| 02:34:50 | `abs:"heaps" AND abs:"elementary symmetric"` | 0 (got 0) |  |
| 02:34:54 | `all:"pyramid" AND all:"acyclic orientation"` | 1 (got 1) | 1907.08864v1 |
| 02:34:58 | `all:"chromatic discriminant"` | 5 (got 5) | 2612.18387v1 2607.16540v2 1908.08198v2 1708.06382v1 1611.07272v1 |
| 02:35:01 | `abs:"circular" AND abs:"claw-free" AND cat:math.CO` | 5 (got 5) | 2409.02733v2 2202.04476v3 2101.06873v1 1803.03663v1 1801.02253v1 |
| 02:35:05 | `abs:"claw-free" AND abs:"homogeneous"` | 7 (got 7) | 2611.01068v1 2605.31453v2 2603.01967v3 2601.15243v1 1309.1547v1 1212.3036v1 1103.2601v1 |
| 02:35:08 | `all:"net" AND all:"claw" AND all:"induced cycle" AND all:"dominating"` | 0 (got 0) |  |
| 02:35:12 | `all:"averaging" AND all:"chromatic symmetric"` | 0 (got 0) |  |
| 02:35:15 | `all:"proper circular-arc" AND all:"net"` | 0 (got 0) |  |

