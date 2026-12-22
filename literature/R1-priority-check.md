# R1 priority check: Foley–Hoàng–Merkel conjecture

Referee pass 2026-12-22, 01:17–01:31 UTC. Read-only. "Opened" means the arXiv TeX/PDF was read at the cited place, not just its abstract. Page numbers are arXiv PDF pages.

## 1. Verdict

**Open, as far as this search can see.** No proof, counterexample or announcement of either was found. The latest explicit statement is Bayer–Castellano–Celano (arXiv:2612.27462v1, 16 Dec 2026), abstract, p.1: "It remains open whether graphs that are claw-free and net-free are e-positive (and hence Schur-positive), as conjectured by Foley--Hoàng--Merkel (2018)."

Limits: Google Scholar, Semantic Scholar, MathOverflow, the journal site and the named registries could not be queried (section 5). This is "no resolution found", not "none exists".

| Claim | Source, version | Date | Type | Opened? |
|---|---|---|---|---|
| Conjecture: G strongly e-positive iff (claw,net)-free | 1808.03391v1, Conj. 4.2 p.18 (4.3 is the "contains an induced claw or net" form) | 10 Aug 2018 | conjecture | yes |
| All (claw,net)-free graphs up to and including 9 vertices e-positive | same, p.18 (also p.2) | 2018 | computation, authors' own; no code seen | yes |
| Co-triangle-free (alpha<=2) graphs e-positive | same, Thm 2.3(4) p.8, citing Stanley | 2018 | known theorem | yes |
| Conjecture restated as open (Conj. 2.9 p.5; Schur version Conj. 2.10 p.5) | 2612.27462v1 | 16 Dec 2026 | status statement | yes |
| Coefficient of s_(l1,l2,1^k) nonnegative for all claw-free graphs | same, Thm 1.1 p.2 = Thm 6.19 p.28 | 16 Dec 2026 | proof, partial (Schur, not e) | statement only |
| All proper circular arc graphs e-positive | 2609.33124v3, Thm 21 p.15 | v1 27 Sep, v3 26 Oct 2026 | preprint proof plus author's Lean 4 | statement and short proof read; Lean not built |
| Claw-free does not imply Schur-positive (12 vertices) | 2607.26364v2 (Prajapati); 2607.21508v2 (Matherne–Morales); infinite families 2607.27166v2 | Jul–Aug 2026 | refutes a DIFFERENT conjecture; both 12-vertex graphs contain nets | yes |
| Connected claw-free graphs on <=11 vertices are Schur-positive | 2607.26364v2, Prop. 3 | Aug 2026 | author's computation; Schur, NOT e | yes |
| Stanley–Stembridge | Hikita 2410.12758v2; also an OpenAI preprint for Shareshian–Wachs (24 Sep 2026) | 2024 / 2026 | covers claw-free incomparability graphs only | abstract / listing only |
| For fixed r>=2, almost all connected graphs with alpha=r are e-positive | GitHub AIMath-Lab/almost-all-fixed-independence-number-e-positive | 20 Dec 2026 (UTC) | self-labelled unverified ChatGPT output; asymptotic, all graphs, not CN-free | first part read |

**Closest threats to priority.** (i) Vailaya settles the whole proper circular arc subclass. (ii) Bayer et al. are working on this exact conjecture and suggest dominating paths and doubly dominating cycles as next tools (p.29). (iii) The AIMath-Lab draft concerns fixed independence number, but proves nothing for every CN-free graph even if correct.

## 2. Exact statements

### (a) Vailaya, 2609.33124v3
Definition (Def. 3, p.4): "A *proper circular arc graph* is then the intersection graph of finitely many arcs of a circle, none of which contains another."

Lemma 6 (p.4): "Every proper circular arc graph is tr **G** for some **G** = (G,(n+1,…,n+k),(1,…,k)), where G is a NUIG on [n+k] whose first k and last k vertices form cliques."

Theorem 21 (p.15): "Let Γ = tr **G** be a proper circular arc graph on n vertices, where **G** = (G,(n+1,…,n+k),(1,…,k)) as in Lemma 6. For any N∈ℕ, X_Γ(x_1,…,x_N) = tr M_**G**^(N), which is e-positive. In particular, Γ is e-positive."

- This is the standard class. There is no added hypothesis that arcs miss part of the circle. K_n and C_n (n>=4) are proper circular arc graphs by the standard definition (my remark, not the paper's). Complements are not included in general.
- No conditional input is stated. The only outside theorem invoked for a consequence is Guay-Paquet's reduction, used for Stanley–Stembridge and not for Thm 21.
- Lean: github.com/goombamaui/ProperCircularArcGraphs, HEAD 9c0f9ab (26 Oct 2026). `pca_epositive` takes an arbitrary finite graph with `IsPCA G`. A text search found `sorry` only in `comparator/Challenge.lean`, which states theorems without proofs by design. The README says only standard axioms are used. **I did not build it.** The formalization is the author's; no third-party verification or erratum was found.
- The TeX source has no occurrence of "claw" or "Foley": the paper says nothing about FHM.

### (b) Nobili–Sassano, 1501.05851v2
- **Lemma 4.1** (p.7, cited from Brandstädt–Dragan 2003): "Let G(V,E) be a {claw, net}-free graph and let H ⊂ V be a set of nodes inducing an S_3^-. Then every node in V∖H is adjacent to two nodes in H." S_3^-: nodes a..f, edges ad, ae, be, bf, cd, cf, de, df.
- **Lemma 4.2** (p.7): "Let G(V,E) be a connected {claw, net}-free graph with α(G) ≥ 4. Then each node in G is regular." Regular = neighbourhood partitions into two cliques, so G is quasi-line.
- **Theorem 4.1** (p.8): "Let G(V,E) be a {claw, net}-free graph with α(G) ≥ 4 and S a canonical stable set in G. Then each node s∈S defines at most two wings."
- **Def. 4.1** (p.8): maximal clique Q is bisimplicial if N(Q) is partitioned into two cliques K_1, K_2; strongly bisimplicial if K_1 is null to K_2; dominating if "each edge uv∈E with u∈K_1 and v∈K_2 satisfies N[{u,v}] ⊇ V∖Q".
- **Def. 4.2** (p.9): a pair of cliques (X,Y) is semi-homogeneous "if for all u∈V∖(X∪Y), u is either universal to X or universal to Y or null to X∪Y".
- **Def. 4.3** (p.9): disjoint cliques (A,B) are square-semi-homogeneous "if for any induced square C contained in A∪B the sets C∩A and C∩B define a semi-homogeneous pair of cliques in G".
- **Def. 4.4** (p.11): a connected graph is a clique-strip "if there exists a partition {H_0,…,H_p} of V in cliques (not necessarily maximal) with the property that H_i is adjacent to H_j only if |i-j|=1".
- **Lemma 4.3** (p.11): "Let G(V,E) be a connected {claw, net}-free graph, Q a dominating bisimplicial clique in G. Then the set P = V∖N[Q] is a clique."
- **Lemma 4.4** (p.11): "Let G(V,E) be a connected {claw, net}-free graph with α(G) ≥ 4 and assume that G contains a bisimplicial clique Q whose neighborhood is partitioned into the cliques X and Y and which is either dominating or strongly bisimplicial. Then G−X (G−Y) is the union of at most two disjoint clique-strips defined by clique families which can be constructed in O(|E|) time. Moreover, any pair of consecutive cliques (K_i,K_{i+1}) in one of the clique-strips is square-semi-homogeneous in G."
- **Theorem 4.3** (p.15): "Let G(V,E) be a connected {claw, net}-free graph and let S={s_1,…,s_t} be a canonical stable set of G (t ≥ 4). Then G contains a clique X such that G−X is the union of at most two clique-strips. Moreover, any pair of consecutive cliques K_i,K_{i+1} in one of the clique-strips is square-semi-homogeneous. The clique X and the clique families defining the clique-strips can be found in O(|E|) time."
- Claims inside the proof of Thm 4.3:
  - (iii) For i in {2,…,t-1}, Q a maximal clique in N[s_i] containing s_i and either W(s_{i-1},s_i)∩N(s_i) or W(s_i,s_{i+1})∩N(s_i): "Then Q is a bisimplicial clique which is either dominating or strongly bisimplicial."
  - (iii.1), under "X is not null to Y", with x∈X, y∈Y adjacent: "The stable set S contains exactly four nodes and there exists a square C=(x,y,y',x') with N(y')∩S={s_{i-1},s_i}, N(x')∩S={s_i,s_{i+1}}, N(x)∩S={s_{i+1},s_{i+2}} and N(y)∩S={s_{i-1},s_{i+2}} (sums taken modulo 4)."
  - (iii.2) "The square C dominates V (N[C]=V)."
  - (iii.3) "Each node z∈V which is non-adjacent to both x and y belongs to Q."
  - (iii.4) "X and Y are cliques."
  - (iv), with C_{s_2}, C̄_{s_2} (resp. C_{s_3}, C̄_{s_3}) maximal cliques covering N[s_2] (resp. N[s_3]), A=C_{s_2}∩W(s_1,s_2), Ā=C̄_{s_2}∩W(s_1,s_2), B=C_{s_3}∩W(s_3,s_4), B̄=C̄_{s_3}∩W(s_3,s_4): "If A, Ā, B, B̄ are all non-empty then W(s_2,s_3)∩N(s_2) is a clique."

**Traps.** (1) The theorem describes G−X, not a cyclic clique partition of G. (2) Square-semi-homogeneous is weaker than homogeneous; the paper says examples that are the former but not semi-homogeneous "can be easily constructed". (3) The introduction (p.2) assumes "throughout the paper that our graphs have no twins". The twin deletion is justified there for weighted stable sets, NOT for X_G, so check each proof for hidden use before applying it to graphs with twins. (4) In Lemma 4.4 case (a), α(G)=4.

**Other structure theorems**
- Brandstädt–Dragan, Discrete Appl. Math. 129 (2003) 285–303. Seen only through search-engine extracts: "We prove that every (claw, net)-free graph contains an induced doubly dominating cycle or a dominating pair"; extracts attribute to its Lemma 2.1 that every hole of a CN-free graph doubly dominates it. Exact hypotheses NOT checked.
- Hermelin et al. Thm 6.8 (simplified), as quoted in 1803.03663 (label `thm:orig-claw-decomposition`): G connected, claw-free, α(G)>3, no twins and no proper W-joins implies G is a thickening of an XX-trigraph, or a proper circular-arc graph, or admits a strip-structure with listed strip types. The no-W-join hypothesis is essential.
- Chudnovsky–Seymour survey 3.1, search extract only: claw-free, α>=4, no 1-join, no homogeneous pair of cliques implies circular interval graph or a composition of linear interval, XX- and antihat strips.
- 1104.2251 states that circular interval graphs are equivalent to proper circular arc graphs, and defines fuzzy circular interval graphs (arbitrary adjacency between the two end cliques of an interval).
- **I found no published theorem saying "connected CN-free with α>=4 implies fuzzy circular interval".** If the team needs it, it must be proved. Nor did I find e-positivity of fuzzy circular interval graphs; Vailaya covers the non-fuzzy ones.
- Bayer et al. p.29 assert without proof or citation that a claw-free, net-free graph "without a doubly dominating cycle is automatically an incomparability graph of a (3+1)-free poset". Do not rely on it unproved.

### (c) Modular and averaging relations
**Guay-Paquet, 1306.2400v1**
- Prop. 3.1 (p.5), for part listings of (3+1)-free posets, e_1=xy and e_2=yz edges of the bicoloured graph G sharing y: "csf(P)+csf(P_12)=csf(P_1)+csf(P_2)", with P_1, P_2, P_12 obtained by removing e_1, e_2, both.
- Prop. 4.1 (p.7), with V_r^s the span of bicoloured graphs b_12(G) having r down and s up vertices, modulo the modular relation, U_k = v_2^{s-k} v_1^r v_2^k, D_k = v_1^k v_2^s v_1^{r-k}: "(i) The probability functionals are a basis for space of linear functionals on V_r^s. (ii) If r≥s, then the udu vectors are a dual basis for the probability functionals, in the sense that F_j(U_k)=1 is j=k and 0 otherwise. (iii) If r≤s, then the dud vectors are a dual basis […same]. (iv) Every vector of the form b_12(G) in V_r^s is a convex combination of udu vectors or dud vectors."
- F_k(b_12(G)) is the probability that G and a uniformly random matching with min{r,s} edges of the complete bicoloured graph share exactly k edges.
- **Edge convention:** bicoloured edges are poset RELATIONS, i.e. NON-edges of the incomparability graph.

**Crew–Haithcock–Reynes–Spirkl, 2209.14176v1.** arXiv numbering is one higher than the kit's "Cor. 17 / Cor. 25"; presumably the kit uses other numbering, so match by content.
- Cor. 18 (p.13): "Let L=c_1H_1+⋯+c_mH_m ∈ Γ_k be a linear combination of k-vertex-labelled graphs such that L∈Ker(X_k), and let π=π_{Γ_2}∘⋯∘π_{Γ_k}. Then π(L)∈Ker(X)."
- Def. 25 (p.16): V_1⊔…⊔V_k⊔W is homogeneous if every w∈W is complete or anticomplete to each V_i.
- Cor. 26 (p.16): "Let L=∑c_iH_i ∈ Ker(X_k) be a linear combination of graphs with common vertex set V_1⊔⋯⊔V_k, and let H* be a (k+1)-vertex-labelled graph with vertex set V(H_i)⊔V_{k+1} such that V_1⊔⋯⊔V_k is a homogeneous collection in H*. Then Lift(L;H*) is an element of Ker(X_{k+1})."
- These need a genuinely homogeneous pair in the ambient graph. Their Lemma 28 supplies one around each induced C_4 for (3+1)-free posets only. The authors say "it is not the case that each C_4 in a claw-free graph necessarily extends to a homogeneous pair of cliques, but it may be true upon adding a much smaller number of forbidden induced subgraphs" (Further Directions): stated as a possibility, not a result.

### (d) alpha=3 and length bounds
- Sagan–Tom 2407.06155v1, Alpha-Omega Lemma, for ANY graph: c_λ≠0 implies α(G) ≥ ℓ(λ) and ω(G) ≤ λ_1. So for α=3 only partitions with at most three parts matter.
- Cho–Hong 1910.07308: e-positivity when α=3, for natural unit interval graphs only.
- Two-part coefficients: Sagan–Tom credit Abreu–Nigro (Cor. 1.10) and Rok–Szenes (Thm 4.1), again for natural unit interval graphs.
- Crew–Zhang 2210.03803v3: Conjecture 29 would give a combinatorial formula for sums of c_λ with prescribed λ'_1 and λ'_2; Cor. 31 applies it to claw-free graphs, conditionally. They compute the net: X = 6e_321 − 6e_33 + 6e_411 + 12e_42 + 18e_51 + 12e_6.
- **No theorem found** giving e-positivity, or two-part positivity, for all claw-free or CN-free graphs with α=3.

### (e) Largest verified order
**n ≤ 9**, by Foley–Hoàng–Merkel. No larger published CN-free e-positivity check was found. Do not cite the n<=11 (Prajapati) check: it is Schur-positivity.

## 3. Explicit graphs
Recomputed with `src/check_quoted_graphs.py` (brute force, 0-based labels). Claw, net and α data below are mine; the X_G coefficients are the papers' and were not recomputed.

- **Prajapati G**, graph6 ``K?`CRAWWUXIM``, n=12, m=22, α=4, 0 claws, **12 induced nets** (e.g. triangle 0,8,10 with leaves 6,3,1). [s_3333]X=−64.
  Edges: 0-4 0-6 0-8 0-10 1-5 1-7 1-9 1-10 1-11 2-7 2-9 3-8 3-11 4-6 4-8 4-10 5-10 7-9 7-11 8-10 8-11 9-11
- **Prajapati G'**, graph6 ``K?`CR@`bAbRB``, n=12, m=21, α=5, 0 claws, **8 induced nets** (e.g. triangle 0,9,11 with leaves 6,5,3). [s_3333]X=−40.
  Edges: 0-4 0-6 0-9 0-11 1-5 1-7 1-8 1-10 2-7 2-8 3-10 3-11 4-6 4-9 4-11 5-9 7-8 7-10 8-10 9-11 10-11
- Neither is net-free, so neither bears on FHM. By Prajapati's census these are the only two failures among connected claw-free graphs on at most 12 vertices. Granting it, connected CN-free graphs up to 12 vertices are all Schur-positive.
- **Wang–Zhang–Zhao families** (2607.27166v2): the first contains G' (their G_2) as an induced subgraph. The second contains Q (13 vertices, 27 edges), which is Prajapati's G (their G_1) plus a true twin. Both families therefore contain nets; I also confirmed this for Q by direct check (0 claws, nets present). Neither bears on FHM.
- **toandreyras/schur-positivity-counterexample** (GitHub, Aug 2026, "Non-Line Graph Counterexamples to Claw-Free Schur Positivity"): cloned 01:31:27; it holds only a licence and a 125-byte README, no graphs. A net-free example would refute FHM; none is given there.
- **Twinned tadpole T^<4,1>_{v4}** (2010.14312), n=6, m=9, α=3: 0-1 1-2 2-3 0-3 3-4 0-5 2-5 4-5 3-5 (0..3 = v1..v4, 4 = v5, 5 = v4'). [e_33]=−6. **Contains 2 claws**, 0 nets.
- **Twinned fork F_w^(1)** (same paper), n=6, m=8, α=3: 0-1 1-2 2-3 2-4 1-5 3-5 4-5 2-5. Not Schur-positive. **Contains 2 claws**, 0 nets.
- So the twinning counterexamples do not touch CN-free graphs. The authors say the twinning conjecture "might be valid for (claw, net)-free graphs" (last section); that is not proved.

## 4. Search log
Shell times come from `date -u` or the script. WebSearch calls were not individually stamped; they ran between about 01:18 and 01:30.

**arXiv** (e-print, PDF, abs pages, API)
- 01:17:57–01:18:27: nine e-prints downloaded, all HTTP 200. 01:18:27: metadata for ten ids.
- 01:18:48–01:20:21, API, newest first, max 60. Totals: "chromatic symmetric" 180; "strongly e-positive" FAIL 429; "hereditarily e-positive" 0; "claw, net" 7; "net-free" 19; claw-free+e-positive 9; claw-free+e-positivity 9; claw-free+symmetric function 14; forbidden induced subgraphs+e-positive 0; Foley+Merkel+chromatic 4; elementary positivity+claw 0; chromatic multisymmetric 0; quasi-line+positive 1; fuzzy circular interval 3; circular arc+symmetric function 4; independence number+chromatic symmetric 2; concave-round 3; triangle-free+chromatic symmetric 1; Stanley-Stembridge 35; Shareshian-Wachs FAIL 429; e-positive 83; Schur-positive+claw 7.
- 01:22:18–01:24:03, API, max 25: "strongly e-positive" 2 (retry); Shareshian-Wachs 31 (retry); claw-free+net-free 5; "claw,net" 7; CN-free 0; chromatic symmetric with claw-free 12, net 5, independence number 2, stability number 1, homogeneous 4, twin 5, line graphs 4, counterexample 10; elementary basis+claw-free 0; au:Hoang_C+chromatic symmetric 0; au:Foley+claw 5; au:Merkel_O 0; au:Vailaya 4; e-positive+almost all 0; circular interval graphs 7; proper circular-arc+claw 3; chromatic quasisymmetric+claw FAIL 429 (not retried); dominating pair+claw 0.
- 01:27:41: math.CO "new" (143 titles, 21 Dec listing) and "pastweek" (573 titles, 15–21 Dec), scanned by title keyword. Only 2612.27462 bears on FHM.
- 01:27:51–01:28:17, API with date windows: claw-free math.CO since Oct 26; net-free 2026 5; elementary symmetric+graph since Nov 2; chromatic+positivity since Oct 38; quasi-line since Sep 1; chromatic quasisymmetric since Sep 7; claw+net+structure 3. No resolution.

**Zenodo API** (01:20:38 and 01:25:14): "chromatic symmetric function" 27 (newest 25 titles seen); "claw, net" chromatic 3154, "net-free" "claw-free" 45, "e-positive" claw net 68857, "chromatic symmetric" "claw-free" 73 (loose matches, newest 25 titles each); fielded AND queries claw-free/e-positive, Merkel/e-positive, net-free/e-positive, net-free/chromatic symmetric, chromatic symmetric/circular arc: 0 each. No resolution.

**GitHub** repository search (01:20:38, 01:27–01:28): chromatic symmetric function 16; claw net free e-positive 0; e-positivity 1060 (newest 30); claw-free schur 3; claw-net-free 0; foley hoang merkel 0; chromatic symmetric e-positive 0; claw-free 117 (newest 20); stanley-stembridge 1; e-positive graph 5; chromatic symmetric claw 1; claw+net+graphs+positivity 0; FHM conjecture 0.
- Direct API and web access to individual repositories returned 403. Public clones then went through the session's supported read-only route.
- openai/math at 25d68c0 (19 Dec 2026): 787 entries under preprints/, names scanned by keyword. Only the chromatic quasisymmetric preprint is relevant. Contents not searched.
- Also cloned: AIMath-Lab draft, infinityscroll counterexample repo, goombamaui Lean repo, SimonRJ/stanley-22. A text search of the infinityscroll and stanley-22 repos for net-free/Foley/Merkel found nothing.

**WebSearch** (about 18 queries): FHM and (claw,net)-free proof 2026; claw-free and net-free counterexample or proof 2026; openai math release; MathOverflow 513515; CN-free structure; strongly/hereditarily e-positive; independence number 3; verification to 10–12 vertices; AI/Lean/GitHub/Zenodo; FPSAC 2026/2027; fuzzy circular/quasi-line/concave-round; SymCat/Hexagon/aiXiv; Brandstädt–Dragan (twice); symmetricfunctions.com; unaccented author names; forbidden induced subgraphs. None surfaced a resolution. Two restricted to mathoverflow.net failed with a 400 (domain not accessible).

**Blocked hosts.** Shell proxy 403 (01:21:57): mathoverflow.net, api.stackexchange.com, api.semanticscholar.org, api.openalex.org, www.combinatorics.org, scholar.google.com, aixiv.science, api.crossref.org, inspirehep.net, www.symcat.org, ui.adsabs.harvard.edu, math.mit.edu. WebFetch (not resolvable from this session): www.cs.kent.edu, web.math.princeton.edu.

## 5. Not checked
1. Citing-works lists (Google Scholar, Semantic Scholar, OpenAlex, ADS). A resolution whose abstract uses none of the searched words could be missed.
2. MathOverflow, including question 513515, where an FHM remark is plausible.
3. aiXiv, Hexagon, SymCat: not queried directly. Personal pages and FPSAC programmes: only through web search.
4. EJC journal version of FHM (P3.51): the kit's Conjectures 21–22 and Theorem 4(4) are unconfirmed. 2010.14312 cites the journal's Conjecture 23 for twinning, which is consistent.
5. Full text of Brandstädt–Dragan, Chudnovsky–Seymour and Hermelin et al.; Hempel–Kratsch and Faenza–Oriolo–Stauffer were not opened.
6. Correctness of Vailaya's proof and its Lean build; the AIMath-Lab argument; FHM's n<=9 computation.
7. Whether arXiv submissions after the 21 Dec listing change anything.

Next refresh should start with items 1 and 2 if those hosts can be enabled, then repeat the arXiv "chromatic symmetric", "net-free" and "claw-free" queries.
