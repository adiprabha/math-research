# R3 — verified citations for the paper (citation check, fresh context)

Started 16:32 UTC, sources fetched 16:33–16:37 UTC, report written 16:39 UTC, 22 December 2026 (`date -u`).
Method: arXiv metadata through export.arxiv.org/api; PDFs of the stated versions from arxiv.org; the journal PDF of
Foley–Hoàng–Merkel from www.combinatorics.org; all read with `pdftotext`. Quotations were read in those files; line breaks
and pdftotext artefacts are normalised, mathematics is transcribed. "p." = page of the PDF. Downloads and the
small check script were temporary (scratchpad `lit4/`, `lit4check.py`).
Verdicts: VERIFIED / VERIFIED WITH CORRECTION / NOT VERIFIABLE HERE. "arXiv shows no journal reference" is a
statement about the arXiv record only, not that the paper is unpublished.
Items marked **[own remark]** are this checker's inference, not a statement of the source.

## A. Citations made in the manuscript

### A1. Vailaya — VERIFIED WITH CORRECTION (how Theorem 21 is cited)
Aarush Vailaya, *Proper circular arc graphs are $e$-positive*, arXiv:2609.33124. v1 27 Sep 2026, v2 22 Oct 2026,
**v3 26 Oct 2026** (submission history on the abs page). 23 pp. No journal reference. The local
`literature/src/2609.33124/*.tex` has the same SHA-256 as the tex in the v3 e-print (09957d23…).

- **Definition 3 (p. 4).** "A graph $G$ on $[n]$ is a *natural unit interval graph* (NUIG) if $\{i,j\}\in E(G)$ with $i<j$
  implies $\{i,k\},\{k,j\}\in E(G)$ for all $i<k<j$. […] A *proper circular arc graph* is then the intersection graph of
  finitely many arcs of a circle, none of which contains another."
  The text does **not** say whether arcs are closed or open, says nothing about arcs of length 0, about the whole circle
  as an arc, or about connectedness (none is required).
- **Lemma 6 (p. 4).** "Every proper circular arc graph is $\operatorname{tr}\mathbf G$ for some
  $\mathbf G=(G,(n+1,\dots,n+k),(1,\dots,k))$, where $G$ is a NUIG on $[n+k]$ whose first $k$ and last $k$ vertices form
  cliques." (The trace is defined in Definition 4, p. 4.)
- **Theorem 21 (p. 15).** "Let $\Gamma=\operatorname{tr}\mathbf G$ be a proper circular arc graph on $n$ vertices, where
  $\mathbf G=(G,(n+1,\dots,n+k),(1,\dots,k))$ as in Lemma 6. For any $N\in\mathbb N$,
  $X_\Gamma(x_1,\dots,x_N)=\operatorname{tr}M^{(N)}_{\mathbf G}$, which is $e$-positive. In particular, $\Gamma$ is
  $e$-positive."
- **Introduction (p. 2).** "…the tableau trace then proves that every proper circular arc graph is $e$-positive
  (Theorem 21), establishing the $q=1$ case of the conjecture of Ellzey and of Alexandersson and Panova."

**The referee is right.** The displayed Theorem 21 is about $\Gamma=\operatorname{tr}\mathbf G$; Lemma 6 removes the
hypothesis. The mathematical content used ("every PCA graph is $e$-positive") is what the paper claims, in its
introduction, its abstract/title, and in the formal statement. Only the attribution "Theorem 21: every PCA graph is
$e$-positive" is imprecise. Pages: Definition 3 and Lemma 6 are both on **p. 4** (Section 2 begins on p. 3).

Recommended wording: "Vailaya [arXiv:2609.33124v3, Lemma 6 and Theorem 21] proved that every proper circular arc graph is
$e$-positive: Theorem 21 proves it for a proper circular arc graph presented as a trace $\operatorname{tr}\mathbf G$, and
Lemma 6 shows that every proper circular arc graph has such a presentation."

**Definition match.** Closed arcs, $0\le\ell<1$ (so length 0 allowed, whole circle excluded) are fixed only in the formal
statement. `Challenge.lean`, docstring of `IsPCA`: "there are closed arcs `[s_v, s_v + ℓ_v]` of the circle `ℝ/ℤ`, with
`0 ≤ ℓ_v < 1`, none of which contains another, such that two distinct vertices are adjacent exactly when their arcs
intersect." The manuscript's Definition F:def:pca agrees with this. The manuscript already says so ("the definitions of the
formal statement"), which is correct; do not say that the *paper* defines PCA by closed arcs.
In `Challenge.lean` the theorem headed "**Theorem 21** (proper circular arc graphs are `e`-positive): for every proper
circular arc graph `G`…" (`pca_epositive`) has no trace hypothesis, and no connectedness hypothesis: the formal "Theorem 21"
is the combination Lemma 6 + Theorem 21 of the text.

**Lean (Section 1, p. 3).** "The change-of-basis theorem, $e$-positivity results, and tableau formulas in this paper have
been formalized in Lean 4 [ref], using mathlib [ref]. The source code, build instructions, and a correspondence between the
statements of the paper and the Lean theorems are available in the Lean formalization repository." (link:
github.com/goombamaui/ProperCircularArcGraphs). The repository itself could not be opened in this check (proxy 403), so the
commit id 9c0f9ab was not re-checked here.

**AI assistance (Section 9, Acknowledgments, p. 20).** "During the preparation of this manuscript, the author used Claude
Opus 5.0, Opus 5.5, and GPT-6-Sol for exploratory discussion, computationally checking conjectures, and improving prose.
All arguments presented above were independently verified by the author who assumes full responsibility for the mathematics
in the paper."

Foley–Hoàng–Merkel, claws and nets are not mentioned in v3 (text search: no hit for "claw", "net", "Foley").

### A2. Foley–Hoàng–Merkel — VERIFIED; journal numbering now known
Angèle M. Foley, Chính T. Hoàng, Owen D. Merkel, *Classes of graphs with $e$-positive chromatic symmetric function*,
Electron. J. Combin. **26**(3) (2019), #P3.51, doi:10.37236/8211 (journal page metadata). "Submitted: Sep 28, 2018;
Accepted: Aug 7, 2019; Published: Sep 13, 2019". Preprint arXiv:1808.03391v1, 10 Aug 2018 (only version).

| arXiv v1 | journal | text (identical in both) |
|---|---|---|
| Conjecture 4.2 | **Conjecture 21** (p. 17) | "A graph is strongly $e$-positive if and only if it is (claw, net)-free." |
| Conjecture 4.3 | **Conjecture 22** (p. 17) | "If $G$ is not $e$-positive, then $G$ contains an induced claw or an induced net." |
| Theorem 2.3, item 4 | **Theorem 4, item 4** (p. 7) | "co-triangle-free" (list "known to be $e$-positive") |

- Conjecture 22 is introduced by "The contrapositive of part of this conjecture is:". "Strongly $e$-positive": "a graph
  whose induced subgraphs are all $e$-positive" (abstract).
- Computer check, after Conjecture 21: "All (claw, net)-free graphs up to and including 9 vertices were verified by computer
  to be $e$-positive. This provides strong evidence in support of the conjecture." Same sentence in the preprint.
- Co-triangle-free = $\alpha\le2$. The journal attributes it to "[18, p514]" = Stanley, *Enumerative Combinatorics, Vol. 2*,
  **not** to the 1995 paper. The 1995 paper is cited for the special case of two cliques: Lemma 3 "([19], Corollary 3.6)".
- The net (p. 2): "The net (see Figure 2) is significant as this is the example originally given by Stanley [19] of a
  claw-free, non-$e$-positive, graph".
- Also p. 2: "To our knowledge, this paper is the first exploration of the (claw, net)-free $e$-positivity question."

### A3. Macdonald, Chapter I, (2.4) — book NOT VERIFIABLE HERE; item number confirmed indirectly
Kravitz, arXiv:2606.10176v2, p. 1: "It is well known (see, e.g., [7, Equation (2.4)]) that the $e_\lambda$'s, for $\lambda$
ranging over the partitions of size $n$, form a $\mathbb Q$-basis for the homogeneous symmetric functions of degree $n$."
His [7] is "I. G. Macdonald, Symmetric Functions and Hall Polynomials. Oxford University Press, 1979", i.e. the **first**
edition; that the number is unchanged in the 2nd edition was not confirmed. This supports the basis statement; no accessible
source seen here states the *algebraic independence in $k$ variables* with a Macdonald item number.
The fact without a number: FHM (journal, Section 2) "It is well-known that certain sets of symmetric functions act as bases…
One such set is the set of elementary symmetric functions", referring to Macdonald and Stanley EC2.
Data of the 2nd edition from reference lists (Hikita [90], Cho–Hong [10]): Oxford Mathematical Monographs, The Clarendon
Press, Oxford University Press, New York, second edition, 1995, with contributions by A. Zelevinsky.

### A4. Stanley 1995 — original NOT VERIFIABLE HERE; the statements are quoted consistently
R. P. Stanley, *A symmetric function generalization of the chromatic polynomial of a graph*, Adv. Math. **111** (1995),
no. 1, 166–194 (same data in at least ten reference lists read, e.g. Vailaya, Hikita, Hwang, Bernardi–Nadeau, FHM).
- **Theorem 2.5** (power sums): Kravitz v2 p. 2, "Stanley [11, Theorem 2.5] showed that
  $X(G)=\sum_{S\subseteq E}(-1)^{|S|}p_{\lambda(S)}$"; and Dahlberg–Foley–van Willigenburg, arXiv:1703.05770v3, Lemma 2.3
  "[31, Theorem 2.5]", same formula. Two independent confirmations.
- **Net:** attributed to this paper by FHM (journal p. 2, quoted in A2) and Bayer–Castellano–Celano (p. 1: "the net is the
  smallest non-$e$-positive but still claw-free graph, as shown in Stanley's original paper [16]"). Neither gives a page or
  figure number; give none.
- **Claw:** Kravitz p. 2, "the claw $K_{1,3}$ is the smallest non-$e$-positive graph" (no location in Stanley);
  explicit expansion $e_{(2,1^2)}-2e_{(2,2)}+5e_{(3,1)}+4e_{(4)}$ in arXiv:1703.05770v3, Example 2.4. (Hamel–Hoàng–Tuero
  p. 2 prints "$e_4$" for "$4e_4$": do not copy theirs.)
- The poset conjecture is Stanley 1995, Conjecture 5.1 and Stanley–Stembridge, Conjecture 5.5 (so cited by Vailaya and by
  Dahlberg–Foley–van Willigenburg).

## B. Items of PACKET Part 4

### B1. Bayer–Castellano–Celano — VERIFIED
Margaret Bayer, Beth Anne Castellano, Kyle Celano, *Some positive Schur coefficients of claw-free graphs*,
arXiv:2612.27462v1, 16 Dec 2026. Abstract: "It remains open whether graphs that are claw-free and net-free are $e$-positive
(and hence Schur-positive), as conjectured by Foley–Hoàng–Merkel (2018)." They cite it as "[8, Conjecture 4.2]" and
restate it as Conjecture 2.9 (p. 5). They prove that the coefficient of $s_\lambda$, $\lambda=(\lambda_1,\lambda_2,1,\dots,1)$, is
nonnegative for claw-free graphs. Worth citing: p. 1 reports that the Schur-positivity conjecture for *all* claw-free graphs
was refuted in 2026 (Matherne–Morales; Prajapati; Wang–Zhang–Zhao), Theorem 2.11 — so net-freeness, or another condition, is
needed. (Those three papers were not opened in this check.)

### B2. Cho–Hong — VERIFIED
Soojin Cho, Jaehyun Hong, *Positivity of chromatic symmetric functions associated with Hessenberg functions of bounce
number 3*, arXiv:1910.07308v2, 25 Apr 2022 (v1 16 Oct 2019). Abstract: "We give a proof of the Stanley-Stembridge conjecture
on chromatic symmetric functions for the class of all unit interval graphs with independence number 3." Theorem 1.8 (p. 3).

### B3. Li–Yang — VERIFIED WITH CORRECTION (authors)
arXiv:1912.09717v1, 20 Dec 2019: *The $e$-positivity of two families of (claw, $2K_2$)-free graphs*, by **Grace M. X. Li and
Arthur L. B. Yang** — two authors, not "Li–Li–Wang–Yang". Theorem 2.5 (p. 7): generalized pyramid graphs $GP(r,s,t)$ are
$e$-positive; Theorem 3.6 (p. 11): "If $G$ is a $2K_2$-free unit interval graph, then $X_G$ is $e$-positive."
Generalized pyramids have $\alpha=3$ (three pairwise non-adjacent vertices and three cliques) **[own remark]**; the second
result is not stated with a condition on $\alpha$.

### B4. Hamel–Hoàng–Tuero — VERIFIED WITH CORRECTION (what it covers)
Angèle M. Hamel, Chính T. Hoàng, Jake E. Tuero, *Chromatic symmetric functions and H-free graphs*, arXiv:1709.03354v1,
11 Sep 2017. Theorem 3.2: "(claw, paw)-free" and Theorem 3.3: "(claw, co-paw)-free" graphs are $e$-positive (p. 6).
Theorems 4.4, 4.5: some (claw, co-diamond, $F$)-free classes. These are **not** results on $\alpha\le3$: they are subclasses of the
FHM class defined by a second forbidden four-vertex graph. Cite them as "known subclasses of the conjecture", not as special
cases of Theorem A.

### B5. Hikita — VERIFIED; the C7 remark is correct
Tatsuyuki Hikita, *A proof of the Stanley–Stembridge conjecture*, arXiv:2410.12758v2, 25 Dec 2025 (v1 16 Oct 2024). No
journal reference on arXiv. Corollary 1.8 (p. 5): "The Stanley–Stembridge conjecture is true." It covers incomparability
graphs of (3+1)-free posets, using Guay-Paquet's reduction.
Checked by computer here: $C_7$ has $\alpha=3$, is claw-free and net-free, and is **not** an incomparability graph (its complement has no
transitive orientation). The complement of $C_7$ is also claw-free, net-free and not an incomparability graph, but it has $\alpha=2$ and is
covered by the co-triangle-free case. So "Hikita's theorem does not contain Theorem A, e.g. $C_7$" is accurate. Note that $C_7$ itself
was long known to be $e$-positive (FHM Theorem 4(2), cycles): it shows non-containment of the theorem, not a new graph.

### B6. Hermelin–Mnich–van Leeuwen–Woeginger — VERIFIED
Danny Hermelin, Matthias Mnich, Erik Jan van Leeuwen, Gerhard J. Woeginger, *Domination when the stars are out*,
arXiv:1012.0012v3 (14 Jan 2019; v1 30 Nov 2010). Title footnote: "An extended abstract of this paper appeared in the proceedings of
ICALP 2011, LNCS vol. 6755, Springer, Berlin, 2011, pp. 462–473." No journal reference on arXiv.
- **Definition 2.6 (p. 7).** "A homogeneous pair of cliques $(A,B)$ is a W-join if $A$ is neither strongly complete nor strongly
  anticomplete to $B$, and $A$ or $B$ has size at least 2. A W-join is proper if no member of $A$ is strongly complete or strongly
  anticomplete to $B$ and no member of $B$ is strongly complete or strongly anticomplete to $A$." (For graphs, "strongly" is void.)
- **Lemma 5.4 (p. 31).** "Let graph $G$ be a thickening of a circular interval trigraph. Then $G$ is a proper circular-arc graph or
  $G$ contains a proper W-join."
- **Theorem 6.8 (p. 45).** "Let $G$ be a connected claw-free graph with $\alpha(G)>3$ such that $G$ does not admit twins or proper
  W-joins. Then • $G$ is a thickening of a member of $\mathcal S_2$ (i.e. $G$ is a thickening of an XX-trigraph), • $G$ is a proper
  circular-arc graph, or • $G$ admits a strip-structure such that for each strip $(J,Z)$ …" (list of strip types follows).
- Their PCA definition (2.14) says "no arc of the set properly contains another. Note that this definition allows arcs to be the
  same." This differs in wording from the manuscript's (no arc contains another at all).

**Comparison with "crossing homogeneous pair of cliques" (B:def:hom). [own remark]** The two notions are equivalent for existence:
a graph has a homogeneous pair of cliques with a crossing iff it has a proper W-join.
(⇐) A proper pair contains an induced $C_4$ with two vertices in each clique (Oriolo–Pietropaoli–Stauffer Lemma 2.8, there credited
to Chudnovsky–Seymour); that is a crossing. (⇒) Delete from $A$ a vertex complete or anticomplete to $B$, or symmetrically from $B$:
the pair stays homogeneous (the deleted vertex is complete to the rest of its own clique), and the four crossing vertices are
never deleted, being mixed on the other side at every stage. At the end the pair is proper. Confirmed by brute force on all 1,088 labelled
graphs with 4 or 5 vertices and 3,000 random graphs with 6–7 vertices: no discrepancy.
A crossing pair itself need not be a proper W-join; a W-join without crossing need not contain a proper one.

**Consequence for B:thm:structure.** (a)⇔(b) reads: *for a connected claw-free, net-free $G$ with $\alpha\ge4$, $G$ is PCA iff it has no
proper W-join.* Lemma 5.4 gives (b)⇒(a) **for thickenings of circular interval trigraphs** (= fuzzy circular interval graphs).
So (b)⇒(a) would follow from Lemma 5.4 plus "every connected claw-free, net-free graph with $\alpha\ge4$ is fuzzy circular
interval"; that statement was not found in the sources read here. Theorem 6.8 gives, in the twin-free case, a list with more outcomes than
PCA; to deduce (b)⇒(a) one must exclude them with net-freeness. Safe wording: "closely related to, and in part anticipated by"; do not call (b)⇒(a) new
without this comparison.

### B7. Oriolo–Pietropaoli–Stauffer — VERIFIED
Gianpaolo Oriolo, Ugo Pietropaoli, Gautier Stauffer, *On the recognition of fuzzy circular interval graphs*, arXiv:1104.2251v1,
12 Apr 2011. No journal reference on arXiv.
- Lemma 2.7 (p. 4): "Let $G=(V,\Phi,\mathcal I)$ be a fuzzy circular (resp. linear) interval graph. If $G$ has no proper and homogeneous
  pairs of cliques, then $G$ is a circular (resp. linear) interval graph." (Section 2: circular interval graphs "are also called
  proper circular arc graphs".) Earlier than, and essentially the same as, Lemma 5.4 of B6.
- Theorem 4.3 (p. 9): replacing a proper homogeneous pair by a fixed four-vertex gadget ($x_1x_2,y_1y_2,x_1y_1$; Definition 4.1)
  preserves being fuzzy circular interval, in both directions.
  This is a precedent for the *reduction* of a homogeneous pair to a small one (B:lem:reduction uses three vertices, as an induced
  subgraph, with multiplicities), so cite it there also.

### B8. Nobili–Sassano — VERIFIED (arXiv version only)
Paolo Nobili, Antonio Sassano, *An $O(n\sqrt m)$ algorithm for the weighted stable set problem in {claw, net}-free graphs with
$\alpha(G)\ge4$*, arXiv:1501.05851v2, 23 Oct 2015 (v1 23 Jan 2015). No journal reference on arXiv; the *Discrete Optimization* data in the outside
priority search was not checked at the publisher here.
- Abstract: "a connected {claw, net}-free graph $G(V,E)$ with $\alpha(G)\ge4$ is the union of a strongly bisimplicial clique $Q$ and at most
  two clique-strips."
- Lemma 4.2 (p. 7): "Let $G(V,E)$ be a connected {claw, net}-free graph with $\alpha(G)\ge4$. Then each node in $G$ is regular" (its
  neighbourhood is covered by two cliques, i.e. $G$ is quasi-line).
- Theorem 4.3 (p. 15): "…let $S=\{s_1,\dots,s_t\}$ be a canonical stable set of $G$ ($t\ge4$). Then $G$ contains a clique $X$ such that $G-X$ is
  the union of at most two clique-strips. Moreover, any pair of consecutive cliques $K_i,K_{i+1}$ in one of the clique-strips is
  square-semi-homogeneous. …"
- Same class and same threshold $\alpha\ge4$ as Theorem B; but no statement on proper circular arc graphs (the word "circular" occurs only in the title of their reference [4]), and
  "semi-homogeneous" (Def. 4.2: every outside vertex is universal to $X$ or universal to $Y$ or null to $X\cup Y$) is weaker than
  homogeneous. Nothing about chromatic symmetric functions.
- Their reference [4] is Brandstädt–Dragan, Discrete Applied Mathematics 129 (2003) 285–303 (they print the issue as "(23)", i.e. 2–3).

### B9. Chudnovsky–Seymour, Claw-free graphs III — bibliographic data only; paper NOT VERIFIABLE HERE
Two independent reference lists agree: M. Chudnovsky, P. Seymour, *Claw-free graphs. III. Circular interval graphs*, J. Combin.
Theory Ser. B **98** (2008), 812–834 (Hermelin et al. [12], who add no. 4; Oriolo et al. [3]). Cite only for "circular interval
graphs / thickenings were introduced by Chudnovsky and Seymour" (Oriolo et al., abstract and Section 2), no theorem number.

### B10. Guay-Paquet — VERIFIED
Mathieu Guay-Paquet, *A modular relation for the chromatic symmetric functions of (3+1)-free posets*, arXiv:1306.2400v1, 11 Jun 2013.
- Proposition 3.1 (modular law, p. 5): for a part listing $Ab_{i,i+1}(G)B$, $G$ a bicoloured graph with edges $e_1=xy$, $e_2=yz$:
  "$\mathrm{CSF}(P)+\mathrm{CSF}(P_{12})=\mathrm{CSF}(P_1)+\mathrm{CSF}(P_2)$".
- p. 6, the functionals $F_k$: "Let $M$ be a random matching with $\min\{r,s\}$ edges from the complete bicoloured graph on the same vertex
  set, taken uniformly at random out of all $\max\{r,s\}!/|r-s|!$ such matchings. Then, $F_k(b_{12}(G))$ is the probability that $G$ and $M$
  have exactly $k$ edges in common."
- Proposition 4.1 (dual bases, p. 7): (ii), (iii) the "udu"/"dud" vectors $U_k=v_2^{s-k}v_1^rv_2^k$ ($r\ge s$), $D_k=v_1^kv_2^sv_1^{r-k}$
  ($r\le s$) are dual to the $F_k$; "(iv) Every vector of the form $b_{12}(G)$ in $V_{rs}$ is a convex combination of udu vectors or dud
  vectors."
- Theorem 5.1 (p. 7): "If every (3+1)- and (2+2)-free poset is $e$-positive, then every (3+1)-free poset is $e$-positive."

### B11. Crew–Haithcock–Reynes–Spirkl — VERIFIED WITH CORRECTION (they do prove a C4 lemma, for posets)
Logan Crew, Evan Haithcock, Josephine Reynes, Sophie Spirkl, *Homogeneous sets in graphs and a chromatic multisymmetric function*,
arXiv:2209.14176v1, 28 Sep 2022.
- Corollary 26 (p. 16): "Let $L=\sum c_iH_i\in\mathrm{Ker}(X_k)$ be a linear combination of graphs with common vertex set
  $V_1\sqcup\dots\sqcup V_k$, and let $H^*$ be a $(k+1)$-vertex-labelled graph with vertex set $V(H_i)\sqcup V_{k+1}$ such that
  $V_1\sqcup\dots\sqcup V_k$ is a homogeneous collection in $H^*$. Then $\mathrm{Lift}(L;H^*)$ is an element of $\mathrm{Ker}(X_{k+1})$."
- Lemma 28 (p. 17), **with proof**: in the incomparability graph of a (3+1)-free poset every induced $C_4$ extends to a homogeneous pair of cliques.
  Their conditions (c),(d) ("square-connected homogeneous pair of cliques", which they trace to work on claw-free perfect graphs) are the
  same condition as (J2) in the manuscript's proof of B:lem:closure (connectivity of the graph of incomparable pairs) **[own remark]**, and the maximality
  argument is the analogue of the manuscript's enlargement. Cite this.
- Section 6 (p. 21): "First, it seems plausible that the proof above in Lemma 28 (that each $C_4$ in the incomparability graph of a (3+1)-free
  poset can be extended to homogeneous pair of cliques) can work in a larger class of graphs, thus giving more examples of $e$-positive
  graphs when combined with Guay-Paquet's argument in [17]. For instance, it is not the case that each $C_4$ in a claw-free graph necessarily
  extends to a homogeneous pair of cliques, but it may be true upon adding a much smaller number of forbidden induced subgraphs than are
  necessary for the large class of all incomparability graphs."
  This is the strategy of Part B, stated as a suggestion in 2022: it must be credited. Part B carries it out for {claw, net}, $\alpha\ge4$, connected, for
  *non-dominating* $C_4$.

### B12. The averaging identity (B:thm:avg) against prior work — KNOWN in substance
Manuscript: for a homogeneous pair of cliques $(A,B)$, $p=|A|\le q=|B|$, in an arbitrary graph, $X_G=\sum_k w_kX_{G_k}$, with $w_k$ the probability
that a uniform random injection $A\to B$ hits exactly $k$ non-adjacent pairs, and $G_k$ having $k$ vertices of $A$ anticomplete to $B$, the others
complete.
1. **Guay-Paquet, Props. 3.1 + 4.1** is the same identity for incomparability graphs of (3+1)-free posets: edges of his bicoloured graph are
   *comparabilities*, i.e. non-edges between the cliques; $F_k$ is exactly $w_k$; $D_k$ is exactly $G_k$; for $|A|>|B|$, $U_k$ is Remark B:rem:swap.
2. **Crew et al., Section 5.3, steps 2–3 (p. 19)** remove the poset: "Let $|V_1|=m$ and $|V_2|=n$, and suppose without loss of generality that
   $m\le n$ […] $X_{G|_{V_1\sqcup V_2}}$ may be written as a convex combination of the chromatic symmetric functions of the $G_k$, such that the
   coefficient of $X_{G_k}$ […] is equal to the probability that a randomly chosen map $L:\{1,\dots,m\}\to\{1,\dots,n\}$ will satisfy that exactly $k$ of the
   pairs $v_jw_{L(j)}$ are edges of $H$ [17, Sections 4-5]. It is not hard to verify that the same argument holds entirely analogously in the
   2-vertex-labelled setting"; then "We lift the above to a convex combination of 3-vertex-labelled graphs and apply Corollary 26 and Corollary 18 to
   find that the analogous relation holds for the overall graph $G$." Their $G$ is there an incomparability graph, but steps 2–3 use only that
   $V_1,V_2$ is a homogeneous pair of cliques.
   Slip in their text: "map" must be "injection" (Guay-Paquet's matching). For $C_4$ with $m=n=2$ all maps would give an $e_{(3,1)}$ term from the paw, whereas
   $X_{C_4}=\tfrac12X_{2K_2}+\tfrac12X_{K_4}=2e_{(2,2)}+12e_{(4)}$ (injections).
**Verdict:** B:thm:avg is a *generalization* of Guay-Paquet's published statement (arbitrary graphs instead of (3+1)-free posets) and the *same statement* as what
Crew et al. obtain in steps 2–3 of Section 5.3 (they do not state it as a numbered theorem for general graphs). Cor. 26 is itself more general (any relation, any
number of homogeneous sets). What the manuscript adds is an explicit statement and a direct self-contained proof (matching numbers). Do not claim it as new. "an application/extension of"
in the PACKET should become: "The identity is due in substance to Guay-Paquet; the extension to homogeneous pairs of cliques in arbitrary graphs is
contained in Crew–Haithcock–Reynes–Spirkl, Section 5.3. We include a direct proof."

### B13. Stanley 1998 — original NOT VERIFIABLE HERE; content of the G-homomorphism verified through quotations
R. P. Stanley, *Graph colorings and related symmetric functions: ideas and applications: a description of results, interesting
applications, & notable open problems*, Discrete Math. **193** (1998), 267–286 (same in Bernardi–Nadeau [12], Hwang, Hikita [110], Bayer et al. [17], FHM [20]).
The definition of $e_i^G$ and of the homomorphism, and "$X_{G^\alpha}$ is $e$-positive for every $\alpha$ iff $m_\lambda^G\in\mathbb N[V(G)]$ for every
$\lambda$", are quoted as Stanley's in Paunov, arXiv:1702.05787v1, Section 2, Theorem 2.3, and in Rok–Szenes, arXiv:2305.00963v1, Section 2, Theorem 2.2 — both citing
"p. 6" of a 1995 MIT preprint of this paper.
The item numbers **"Prop. 2.1" and "Cor. 2.2(b)" were not seen in any source**: cite without item numbers, or through Rok–Szenes Theorem 2.2.

### B14. Viennot 1986 — NOT VERIFIABLE HERE (book chapter); data and use confirmed second-hand
G. X. Viennot, *Heaps of pieces. I. Basic definitions and combinatorial lemmas*, Lecture Notes in Math. **1234**, Springer, 1986, pp. 321–350 (Josuat-Vergès [26];
Hwang [Vie86]). Bernardi–Nadeau cite a *different printing*: Ann. New York Acad. Sci. 576 (1989), 542–570. "Viennot 1986" is the LNM one.
Use: "The notion of heap was introduced by Viennot [26] as a geometric interpretation of elements in the Cartier-Foata monoid" (Josuat-Vergès p. 7).
Its main identities are restated in Bernardi–Nadeau, Theorem 2.4.

### B15. Greene–Zaslavsky 1983 — NOT VERIFIABLE HERE; statement confirmed second-hand
C. Greene, T. Zaslavsky, *On the interpretation of Whitney numbers through arrangements of hyperplanes, zonotopes, non-Radon partitions, and
orientations of graphs*, Trans. Amer. Math. Soc. **280** (1983), no. 1, 97–126 (Bernardi–Nadeau [7], Kravitz [4]; Josuat-Vergès prints 1982 — use 1983).
Theorem 7.3 (acyclic orientations with a unique sink at a given vertex, linear coefficient of $\chi_G$): cited as "[5, Theorem 7.3]" by Gebhard–Sagan, Theorem 1.2.
This is a theorem on acyclic orientations, not on heaps: PACKET's list "heaps (…)" should be reworded.

### B16. Gebhard–Sagan — VERIFIED WITH CORRECTION (not about heaps)
David D. Gebhard, Bruce E. Sagan, *Sinks in acyclic orientations of graphs*, arXiv:math/9907078v1, 12 Jul 1999; journal reference on arXiv:
J. Combin. Theory (B) **80** (2000), 130–146. "We give three new proofs of this result using pure induction, noncommutative symmetric functions, and an
algorithmic bijection." The word "heap" does not occur. Cite for sinks / Greene–Zaslavsky.

### B17. Bernardi–Nadeau — VERIFIED
Olivier Bernardi, Philippe Nadeau, *Combinatorial reciprocity for the chromatic polynomial and the chromatic symmetric function*, arXiv:1904.01262v3,
5 Feb 2020. "The proofs use heap theory in the spirit of a 1999 paper of Gessel." Theorem 1.1; Theorem 5.6 (refinement for $\omega(X_G)$). Pieces are vertices of $G$.

### B18. Hwang — VERIFIED
Byung-Hak Hwang, *Chromatic quasisymmetric functions and noncommutative $P$-symmetric functions*, arXiv:2208.09857v2, 19 Apr 2024. Abstract: "For a natural unit
interval order $P$, we describe proper colorings of the incomparability graph of $P$ in the language of heaps. We also introduce a combinatorial operation, called a
local flip, on the heaps." Blocks are indexed by elements of $P$ (= vertices): PACKET's description is right. Scope: natural unit interval orders only.
$e$-coefficients: Section 4.4, "a combinatorial description of coefficients of $e_\lambda(x)$ […] where $\lambda$ is of two-column shape or hook shape". Refined conjecture: 3.10.

### B19. Josuat-Vergès — VERIFIED
Matthieu Josuat-Vergès, *Cumulants of the q-semicircular law, Tutte polynomials, and heaps*, arXiv:1203.3157v1, 14 Mar 2012; on arXiv: Can. J. Math. **65** (2013),
863–878, doi:10.4153/CJM-2012-042-9. Section 5, p. 8: "we are led to introduce a set of commuting variables $(a_i)_{i\ge1}$ such that $a_i^2=0$, and
consider the specialization $x_{ij}\mapsto a_ia_j$". The generators $x_{ij}$ commute when the segments do not cross (or share an end). PACKET's description is right.

### B20. Kravitz — VERIFIED (cite v2)
Noah Kravitz, *$e$-positive partitions for chromatic symmetric functions*, arXiv:2606.10176v2, 26 Jul 2026 (v1 8 Jun 2026).
- Theorem 1.1 (p. 1): "The $e$-positive partitions are precisely the hook partitions." An $e$-positive partition is $\lambda$ with $c_\lambda(G)\ge0$ for every graph $G$;
  $(n-1,1)$ is a hook, so $c_{(n-1,1)}\ge0$ for all graphs is known. Combinatorial formula: Corollary 2.8 (Section 2.4 is new in v2).
- Section 1.2 (p. 2), the question: "One could also ask which partitions appear in the sets $\mathcal N(G)$ when $G$ ranges over a restricted class of graphs. A natural starting
  point, at least from a historical perspective, would be the class of claw-free (or claw-contractible-free) graphs." Here $\mathcal N(G)=\{\lambda:c_\lambda(G)<0\}$. So a proof of $c_{(n-2,2)}\ge0$ for
  claw-free graphs does say something about this question; "partially answers" is fair.

### B21. Rok–Szenes — VERIFIED; better source for the $(n-2,2)$ statement found
Alexandre Rok, Andras Szenes, *Eschers and Stanley's chromatic e-positivity conjecture in length-2*, arXiv:2305.00963v1, 1 May 2023.
- Theorem 1.20 (p. 4): "Let $X_{inc(P)}=\sum c_\lambda e_\lambda$ be a chromatic symmetric function of the (3+1)-free poset $P$, and $k\in\mathbb N$. Then $c_{n-k,1^k}$,
  $c_{n-2,2}$, $c_{n-3,2,1}$ and $c_{2^k,1^{n-2k}}$ are non-negative integers." It is recalled there from earlier work ("see [7]" = arXiv:1702.05787).
  arXiv:1702.05787v1 does **not** contain it; it is **Theorem 1.21 of A. Paunov, A. Szenes, *A new approach to $e$-positivity for Stanley's chromatic functions*,
  arXiv:1702.05791v1 (19 Feb 2017)**. Cite that. (Also superseded for (3+1)-free posets by Hikita.)
- Section 4.1 (p. 7): "we will use the formula $m_{nk}=p_n\cdot p_k-p_{n+k}$ in $\Lambda$. Applying Stanley's homomorphism, this implies that $m^U_{nk}=\#P^U_n\cdot\#P^U_k-\#P^U_{n+k}$" ($n>k$). PACKET is right not to claim the
  two-part formula.

### B22. Paunov — VERIFIED
Alexander Paunov, *Planar graphs and Stanley's chromatic functions*, arXiv:1702.05787v1, 19 Feb 2017. Section 2: the $G$-homomorphism, formulas (1), (2), Theorem 2.3, Remark 2.4
($c_\lambda^\alpha=[v^\alpha]m_\lambda^G$). It has no explicit two-part formula; for that cite Rok–Szenes.

### B23. Brandstädt–Dragan 2003 — not checked here
Outside this assignment (handled separately). Seen only: the reference in Nobili–Sassano [4], which matches the PACKET's volume, year and pages.

## BibTeX-style list — verified entries only
Group 1: data read on the arXiv record, the paper itself, or the journal page.

```
@article{FHM19, author={Foley, Ang\`ele M. and Ho\`ang, Ch\'inh T. and Merkel, Owen D.},
  title={Classes of graphs with $e$-positive chromatic symmetric function}, journal={Electron. J. Combin.},
  volume={26}, number={3}, year={2019}, note={\#P3.51; arXiv:1808.03391}, doi={10.37236/8211}}
@misc{Vailaya26, author={Vailaya, Aarush}, title={Proper circular arc graphs are $e$-positive},
  year={2026}, note={arXiv:2609.33124v3, 26 October 2026}}
@misc{BCC26, author={Bayer, Margaret and Castellano, Beth Anne and Celano, Kyle},
  title={Some positive {S}chur coefficients of claw-free graphs}, year={2026}, note={arXiv:2612.27462v1, 16 December 2026}}
@misc{ChoHong22, author={Cho, Soojin and Hong, Jaehyun}, title={Positivity of chromatic symmetric functions associated with
  {H}essenberg functions of bounce number 3}, year={2022}, note={arXiv:1910.07308v2}}
@misc{LiYang19, author={Li, Grace M. X. and Yang, Arthur L. B.}, title={The $e$-positivity of two families of
  (claw, $2K_2$)-free graphs}, year={2019}, note={arXiv:1912.09717v1}}
@misc{HHT17, author={Hamel, Ang\`ele M. and Ho\`ang, Ch\'inh T. and Tuero, Jake E.},
  title={Chromatic symmetric functions and {H}-free graphs}, year={2017}, note={arXiv:1709.03354v1}}
@misc{Hikita25, author={Hikita, Tatsuyuki}, title={A proof of the {S}tanley--{S}tembridge conjecture}, year={2025},
  note={arXiv:2410.12758v2 (v1 October 2024)}}
@misc{HMLW19, author={Hermelin, Danny and Mnich, Matthias and van Leeuwen, Erik Jan and Woeginger, Gerhard J.},
  title={Domination when the stars are out}, year={2019}, note={arXiv:1012.0012v3; extended abstract in ICALP 2011,
  LNCS 6755, Springer, pp. 462--473}}
@misc{OPS11, author={Oriolo, Gianpaolo and Pietropaoli, Ugo and Stauffer, Gautier},
  title={On the recognition of fuzzy circular interval graphs}, year={2011}, note={arXiv:1104.2251v1}}
@misc{NS15, author={Nobili, Paolo and Sassano, Antonio}, title={An {$O(n\sqrt m)$} algorithm for the weighted stable set
  problem in \{claw, net\}-free graphs with $\alpha(G)\ge4$}, year={2015}, note={arXiv:1501.05851v2}}
@misc{GP13, author={Guay-Paquet, Mathieu}, title={A modular relation for the chromatic symmetric functions of
  (3+1)-free posets}, year={2013}, note={arXiv:1306.2400v1}}
@misc{CHRS22, author={Crew, Logan and Haithcock, Evan and Reynes, Josephine and Spirkl, Sophie},
  title={Homogeneous sets in graphs and a chromatic multisymmetric function}, year={2022}, note={arXiv:2209.14176v1}}
@article{GS00, author={Gebhard, David D. and Sagan, Bruce E.}, title={Sinks in acyclic orientations of graphs},
  journal={J. Combin. Theory Ser. B}, volume={80}, year={2000}, pages={130--146}, note={arXiv:math/9907078}}
@misc{BN20, author={Bernardi, Olivier and Nadeau, Philippe}, title={Combinatorial reciprocity for the chromatic polynomial
  and the chromatic symmetric function}, year={2020}, note={arXiv:1904.01262v3}}
@misc{Hwang24, author={Hwang, Byung-Hak}, title={Chromatic quasisymmetric functions and noncommutative
  {$P$}-symmetric functions}, year={2024}, note={arXiv:2208.09857v2}}
@article{JV13, author={Josuat-Verg\`es, Matthieu}, title={Cumulants of the q-semicircular law, {T}utte polynomials, and heaps},
  journal={Canad. J. Math.}, volume={65}, year={2013}, pages={863--878}, doi={10.4153/CJM-2012-042-9}, note={arXiv:1203.3157}}
@misc{Kravitz26, author={Kravitz, Noah}, title={$e$-positive partitions for chromatic symmetric functions}, year={2026},
  note={arXiv:2606.10176v2, 26 July 2026}}
@misc{RS23, author={Rok, Alexandre and Szenes, Andras}, title={Eschers and {S}tanley's chromatic e-positivity conjecture
  in length-2}, year={2023}, note={arXiv:2305.00963v1}}
@misc{Paunov17, author={Paunov, Alexander}, title={Planar graphs and {S}tanley's chromatic functions}, year={2017},
  note={arXiv:1702.05787v1}}
@misc{PS17, author={Paunov, Alexander and Szenes, Andr\'as}, title={A new approach to $e$-positivity for {S}tanley's
  chromatic functions}, year={2017}, note={arXiv:1702.05791v1}}
@misc{DFvW20, author={Dahlberg, Samantha and Foley, Angele and van Willigenburg, Stephanie}, title={Resolving {S}tanley's
  $e$-positivity of claw-contractible-free graphs}, year={2020}, note={arXiv:1703.05770v3, ``final version to appear in J. Eur. Math. Soc.''}}
```

Group 2: **bibliographic data confirmed only from two or more reference lists; the works were not seen.** Usable as background references; do not attach unseen item numbers.

```
@article{Stanley95, author={Stanley, Richard P.}, title={A symmetric function generalization of the chromatic polynomial
  of a graph}, journal={Adv. Math.}, volume={111}, number={1}, year={1995}, pages={166--194}}   % Theorem 2.5 confirmed by two quotations
@article{Stanley98, author={Stanley, Richard P.}, title={Graph colorings and related symmetric functions: ideas and
  applications}, journal={Discrete Math.}, volume={193}, number={1-3}, year={1998}, pages={267--286}}
@article{StanleyStembridge93, author={Stanley, Richard P. and Stembridge, John R.}, title={On immanants of {J}acobi--{T}rudi
  matrices and permutations with restricted position}, journal={J. Combin. Theory Ser. A}, volume={62}, number={2}, year={1993}, pages={261--279}}
@article{GZ83, author={Greene, Curtis and Zaslavsky, Thomas}, title={On the interpretation of {W}hitney numbers through
  arrangements of hyperplanes, zonotopes, non-{R}adon partitions, and orientations of graphs},
  journal={Trans. Amer. Math. Soc.}, volume={280}, number={1}, year={1983}, pages={97--126}}
@incollection{Viennot86, author={Viennot, G\'erard Xavier}, title={Heaps of pieces. {I}. {B}asic definitions and combinatorial
  lemmas}, series={Lecture Notes in Math.}, volume={1234}, publisher={Springer}, year={1986}, pages={321--350}}
@article{CS08III, author={Chudnovsky, Maria and Seymour, Paul}, title={Claw-free graphs. {III}. {C}ircular interval graphs},
  journal={J. Combin. Theory Ser. B}, volume={98}, year={2008}, pages={812--834}}
@book{Macdonald95, author={Macdonald, I. G.}, title={Symmetric functions and {H}all polynomials}, edition={2nd},
  publisher={Oxford University Press}, year={1995}}
```

## Corrections needed

In the manuscript (`manuscript/front.tex`, the abstract, "External results used", Remark F:rem:formal):
1. **Vailaya.** Replace "Theorem 21: every proper circular arc graph is $e$-positive" by "Lemma 6 and Theorem 21" with the wording in A1 (abstract: "The hypothesis is the statement of
   Theorem 21 of …" also needs it). In the Remark, "Its statement of Theorem 21" is right for the Lean file, whose theorem has no trace hypothesis; say that explicitly.
2. **FHM numbering.** Replace "The numbering of the journal version was not available to us and may differ" by: Conjectures 21 and 22 of the journal version (p. 17) = Conjectures 4.2 and 4.3 of
   arXiv:1808.03391v1; wording identical. Add doi:10.37236/8211.
3. **Macdonald (2.4).** The number is confirmed only for the basis statement and only through a citation of the 1st edition. Safe: "see Chapter I, Section 2", or keep (2.4) after a human checks the 2nd edition.
4. Part B, averaging identity: credit Guay-Paquet (Props. 3.1, 4.1) and Crew et al. (Section 5.3, Cor. 26); Part B, forced closure: credit Crew et al. Lemma 28 and Section 6. These references are absent from the manuscript.

In PACKET Part 4:
5. "Li–Li–Wang–Yang arXiv:1912.09717" → **Li–Yang** (Grace M. X. Li, Arthur L. B. Yang).
6. Hamel–Hoàng–Tuero is not a special case of Theorem A: (claw, paw)-free and (claw, co-paw)-free, any $\alpha$. Likewise the $2K_2$-free unit interval part of Li–Yang.
7. "$\alpha\le2$ (Stanley; FHM Thm 2.3(4))": journal number Theorem 4(4); the source there is Stanley, *Enumerative Combinatorics 2*, p. 514.
8. B2 "application/extension of Guay-Paquet and Crew et al. (Cor. 26)": say that the identity is theirs in substance (B12). "who raise the C4-to-homogeneous-pair idea without proof":
   they **prove** it for (3+1)-free posets (Lemma 28) and *suggest* the extension to claw-free graphs with few further forbidden subgraphs (Section 6).
9. B1: state that "crossing homogeneous pair" is equivalent, for existence, to "proper W-join" (B6), and add Oriolo–Pietropaoli–Stauffer Lemma 2.7 and Theorem 4.3.
10. "heaps (Viennot 1986; Greene–Zaslavsky 1983; Gebhard–Sagan; Bernardi–Nadeau)": only Viennot and Bernardi–Nadeau are about heaps.
11. Stanley 1998 "Prop 2.1, Cor 2.2(b)": numbers unconfirmed; drop them.
12. $c_{(n-2,2)}$ for (3+1)-free posets: primary source Paunov–Szenes arXiv:1702.05791v1, Theorem 1.21 (recalled as Rok–Szenes Theorem 1.20).
13. "Paunov arXiv:1702.05787" for the two-part formula: it contains only the homomorphism; the formula is in Rok–Szenes §4.1.
14. "NOT searchable: combinatorics.org" is out of date: www.combinatorics.org is now reachable and the journal version was read.

## Not verifiable here
- Macdonald's book; Stanley 1995; Stanley 1998; Stanley EC2; Viennot 1986; Greene–Zaslavsky 1983; Chudnovsky–Seymour III: originals not seen (publisher sites/crossref blocked, no arXiv version found in the
  records consulted). Known only through the quotations named above.
- Item numbers: Stanley 1998 Prop. 2.1 / Cor. 2.2(b); Macdonald 2nd ed. (2.4); page of the net or claw in Stanley 1995.
- Journal versions of the arXiv-only entries in Group 1 (arXiv lists none for them; publisher data not checked). In particular the journal data of Nobili–Sassano,
  Hermelin et al., Bernardi–Nadeau, Cho–Hong and Li–Yang were not checked; do not add such data from memory.
- Vailaya's GitHub repository and the commit id.
- Whether some paper proves that connected claw-free, net-free graphs with $\alpha\ge4$ are fuzzy circular interval (B6): not searched here.
