# Revision plan for *e-positivity for claw-free, net-free graphs*

**Manuscript reviewed** — `fhm-paper.pdf` dated 22 December 2026, 73 pages. Manuscript page numbers, theorem numbers and bracketed citations refer to the current PDF unless marked as proposed or attributed to an outside source. The companion one-page preview uses proposed numbering.

**Recommendation — revise before public release.** I found no fatal error in the arguments I checked. The most important work is to document human responsibility, make the formal proof reproducible and clarify the relationship between the written reduction and the final Lean theorem. The biggest visual improvement comes from letting the mathematics start on page 1.

## 1. What I would do first

| Priority | Location | Change | How to tell it is done |
|---|---|---|---|
| Before release | pp. 1, 3, 68–71 | Resolve the authorship, source of the initial notes and human review questions. | Both named authors have read and approved the actual version, can explain its claims and have stated their contributions accurately. |
| Before release | §§19–20 | Make the precise Lean version behind the claims independently checkable. | A reader can obtain the source, build it and reproduce each check the paper calls verified. |
| Correct the text | pp. 7, 11–12, 37–38, 41, 65, 69–71 | Repair the counting notation, graph descriptions and descriptions of tests. | The distinctions in §§3–4 below survive in the final PDF. |
| Restructure | pp. 1–18, 39–43, 59–71 | Remove the long contents list from the opening, consolidate theorem statements and move detailed audit material out of the proof. | Page 1 contains the result. By page 2 the reader knows why the proof splits at three. |
| Improve exposition | §§8, 9, 13–16 | Use diagrams for the steps that are hardest to reconstruct mentally. | Readers can see why insertion needs weights and why induction decreases the base graph. |

The paper is unusually explicit about its limitations. Keep that transparency. Use §§2–4 as the main revision checklist. Section 5 proposes shorter proofs, §6 supplies a worked example, and §7 lists the source and calculation checks.

## 2. Redesign the opening

### Why it feels oversized

The abstract is about 184 words. Below it, 20 bold section entries and three group headings occupy the lower portion of p. 1 and much of p. 2. The §6 entry breaks at “set-up”. The introduction begins halfway down p. 2, the first displayed results are on p. 3, the numbered statements recur on p. 15, and Part A starts midway through p. 18. The visual problem comes mostly from repetition and the heavy weight of the contents entries. The body is already close to 11 pt.

### Proposed first page

**Title** — *$e$-positivity for claw-free, net-free graphs*

The current title ends in “given that proper circular arc graphs are”. It makes the reader supply the missing predicate and can suggest the input theorem is still conjectural. Put the precise dependency in the abstract and theorem. Move the Lean subtitle into the abstract. Keep the authors on one line, with the date beneath in smaller type.

**Replacement abstract, 90 words**

> Foley, Hoàng and Merkel conjectured that the chromatic symmetric function of every claw-free, net-free graph is $e$-positive. For independence number at most three, we prove this by a weighted insertion on heaps. For independence number at least four, we show that each connected graph in the class is a proper circular arc graph or has a homogeneous pair of cliques whose union contains an induced four-cycle. An averaging identity for these pairs reduces the conjecture to Vailaya’s theorem on proper circular arc graphs. Our Lean 4 proof imports his formalization.

**Introduction**

> For a finite simple graph $G$, let $c_\lambda(G)$ denote the coefficient of $e_\lambda$ in the elementary expansion of Stanley’s chromatic symmetric function $X_G$ [34]. We call $G$ $e$-positive if all these coefficients are nonnegative.
>
> Figure 1 shows two graphs with a negative coefficient. The net is claw-free, so excluding the claw alone cannot suffice.

Insert a small drawing of each graph. Print $c_{(2,2)}=-2$ under the claw and $c_{(3,3)}=-6$ under the net. Link the caption to the computations in §§11.2–11.3.

> A graph is *strongly $e$-positive* if every induced subgraph is $e$-positive. Foley, Hoàng and Merkel [10] conjectured that these graphs are precisely those with no induced claw or net. We prove the following reduction.
>
> **Theorem 1.1 (Reduction).** If every proper circular arc graph is $e$-positive, then every finite simple graph with no induced claw and no induced net is $e$-positive.
>
> Vailaya’s preprint [38, Lemma 6 and Theorem 21] supplies the hypothesis. Every induced subgraph of a claw-free, net-free graph is again claw-free and net-free. Applying Theorem 1.1 to each of them proves the conjecture.

The negative coefficients in Figure 1 give the converse for strong $e$-positivity. A graph containing one of these induced subgraphs can still be $e$-positive itself. Avoid an “if and only if” claim about ordinary $e$-positivity.

**First-page disclosure for the present record**

> AI systems produced the written proofs, our Lean code and the reviews. The project records show no human check of the written proofs or the Lean development.

Keep this visible. Update it only to reflect review actually performed. In the body, distinguish the project’s own code from Vailaya’s imported proof and Mathlib. A shortened disclosure cannot substitute for the work in §4 below.

### Page 2 and the rest of the introduction

1. Give the proper-colouring definition of $X_G$ and the expansion $X_G=\sum_{\lambda\vdash n}c_\lambda(G)e_\lambda$ together. Define $\alpha(G)$ and proper circular arc (PCA) graphs before using the abbreviations.
2. State Theorem A once. Make clear it needs neither connectedness nor Vailaya’s theorem. State Theorem B with the blow-up conclusion from Theorem 12.4 and explain the case $\mu\equiv1$ in one sentence.
3. Give the proof strategy in one paragraph. A colour class has at most three vertices in Part A. Part B reduces the base graph while keeping the total size of its blow-up fixed. Multiplicativity joins the two arguments. Mention Example 17.3 here because it explains the threshold.
4. End with four linked lines directing readers to Part A, Part B, the formalization and the appendices. Keep detailed PDF bookmarks. If a full printed list is desired, put it after the introduction on one page, with regular-weight section entries, bold part headings and short titles.
5. Aim to start the first technical argument around pp. 6–8. Treat this as a design target. Preserve enough space for the definitions, attributions and worked examples.

### Typesetting changes

- **Keep the type legible.** An 11 pt article with a text width around 145 mm on A4 and roughly 14–15 pt between baselines is a good starting point. The preview uses a Charter-style serif face. The current mathematical typeface can also work. Use a matching text and math family, modest heading sizes and consistent vertical space.
- **Use a clear hierarchy.** The large Part B heading appears near the bottom of p. 42 above a second long heading. Begin both parts on fresh pages, with a short title and a sentence explaining the goal. Avoid nearly empty divider pages.
- **Shorten headings.** Use “The square-zero ring” (§6), “Blow-ups and homogeneous pairs” (§12), “Averaging over a homogeneous pair” (§13), “Constructing the arc model” (§15) and “Structure and reduction” (§16). These eliminate the split word “Theorem” on pp. 42 and 56. Rename §6.2 “Coefficient extraction” if §6 adopts the first title.
- **Improve navigation.** Add short running heads after the opening, use a single theorem counter within sections, make links unobtrusive, and populate the PDF author metadata. The inspected PDF has title metadata but no author field. Use a bibliography style with clickable DOI and arXiv links.
- **Protect page breaks.** Keep §3.4 with its table (pp. 14–15), §13 with its setting (pp. 44–45), and each table header with several data rows. Give tables meaningful captions, repeat headers on continuation pages and increase the row spacing in the comparison on pp. 66–67.
- **Remove the empty “Acknowledgements” heading on p. 71** unless there are real acknowledgements to add. Add a corresponding-author address and accurate affiliations if applicable and appropriate for the venue.

### LaTeX starting point

Adapt this to the existing document class. The PDF alone does not show which packages the source already loads. Omit the early call to `\tableofcontents`. The following keeps section bookmarks active and supplies PDF metadata.

```latex
% For a standard article. Retain any equivalent settings already present.
\usepackage{microtype}
\usepackage{needspace}
\usepackage{tikz}
\usepackage[hidelinks]{hyperref}
\hypersetup{
  pdftitle={e-positivity for claw-free, net-free graphs},
  pdfauthor={Adithya Prabha and Yash Pattekar},
  bookmarksnumbered=true,
  bookmarksdepth=2
}
\title{$e$-positivity for claw-free, net-free graphs}
\author{Adithya Prabha \and Yash Pattekar}
% In the body, before a heading that should stay with its opening lines
% \Needspace{7\baselineskip}
```

A compact vector figure for the introduction can be made directly in LaTeX. The figure should follow the first mention of the two graphs. Keep the same orientation in both drawings so the extra triangle is apparent.

```latex
\begin{figure}[ht]
\centering
\begin{tikzpicture}[x=1cm,y=1cm,line width=.65pt,
                    dot/.style={circle,fill,inner sep=1.65pt}]
  \node[dot] (o) at (0,0) {};
  \foreach \a in {90,210,330}
    \draw (o) -- (\a:1.1) node[dot] {};
  \node at (0,-1.08) {Claw \quad $c_{(2,2)}=-2$};
  \begin{scope}[xshift=5.6cm]
    \foreach \a in {90,210,330}
      \draw (\a:.49) node[dot] {} -- (\a:1.1) node[dot] {};
    \draw (90:.49) -- (210:.49) -- (330:.49) -- cycle;
    \node at (0,-1.08) {Net \quad $c_{(3,3)}=-6$};
  \end{scope}
\end{tikzpicture}
\caption{The two forbidden induced subgraphs and a negative coefficient for each.}
\label{fig:claw-net}
\end{figure}
```

The preview is a separately typeset design study. The snippets above have not been compiled against the paper’s LaTeX source.

## 3. Corrections and clarifications in the mathematics

I would make the edits in this section even if the layout stayed unchanged. None of them produced a counterexample to the main result.

### Restore the sink weight in the overview on pp. 11–12

On p. 11, $E$ and $K$ are symmetric polynomials. On p. 12, they have become numerical counts, and the overview temporarily drops the weight of the lowest piece. The unqualified path sum at the end of the overview can then be mistaken for the weighted sum in Theorem 9.16. The proof on p. 39 already has the right expression.

Keep $E,K$ for the polynomials in Lemma 6.7. Put their definitions on a separate display line after $m_{(b+d,b)}=E-K$. Then write

$$
E_G=[z^V]\phi(E),\qquad K_G=[z^V]\phi(K),\qquad
c_{(b+d,b)}(G)=E_G-K_G.
$$

> Each path preserves the sink weight $\omega(\sigma)$ of its start. The outgoing and incoming bounds therefore give

$$
K_G\ \le\ \sum_\sigma\omega(\sigma)
\sum_{\pi\ \mathrm{from}\ \sigma}\mathrm{wt}(\sigma,\pi)
\ \le\ E_G.
$$

The factor $c=3$ when $b=d$ belongs in the start count $K_G=c\sum_\sigma\omega(\sigma)$ and in the outgoing lower bound. In Example 3.1 write $E_G=8$ and $K_G=1$. The answer $7$ is correct.

### Other local edits

| Location | Issue | Recommended edit |
|---|---|---|
| p. 7, §2.4 | “The two vertices found in Lemma 14.1” is ambiguous. Type II supplies four vertices in a stable set. | Pick $e_1\in E_1$ and $e_2\in E_2$ from the **same** stable transversal. Their attachments to consecutive sides give $S_3^-$ with the cycle, as in [3, Fig. 2]. |
| p. 11, commuting pairs | The arrow relation can hold in both directions. The overview jumps directly to a tournament. | Say “For each unordered pair of commuting pairs, choose one of the available directions.” This matches Lemma 8.9. |
| p. 14, arc model | A vertex can lack a forward neighbour. | Say the unperturbed right endpoint is its own position in that case, as in the definition of $R(i)$ on p. 55. |
| pp. 24–25, Def. 7.4 | “Connected” means exactly one sink here. A connected graph can support an orientation with two sinks. | Use “one-sink heap” or explicitly flag this convention at the first use, including in the overview. |
| pp. 37–38, Lemmas 9.13–9.14 | Lemma 9.13 starts with a complete path. The backward recurrence applies to an arbitrary valid prefix before completion is known. Lemma 9.14 already points to Step 1, which proves what is needed. | State the prefix claim explicitly. “After any valid prefix of length $i\le m$, $s_i$ is good. If $i\ge1$, both heaps are nonempty and $s_i$ has a peelable pair.” Reserve the target and sink-weight claims for $i=m$. |
| p. 41, §11.3(1) | The first complement contains all three $y_i$. | Write “Each complement contains at least two of the $y_i$, so none is a triple.” |
| pp. 54–55, Lemma 15.7, Step 3 | $t$ is used for an integer index and a vertex. | Set $w=v_t$ and reserve $t$ for the index throughout (3a) and (3b). |
| p. 65, negative controls | “The statement so weakened” misdescribes the modified net. | Replace it with “the modified statement”. The net and the six-vertex graph obtained by deleting edge $25$ are nonisomorphic and claw-free. Neither contains the other as an induced subgraph. Forbidding one or the other gives incomparable hypotheses. The net itself refutes the modified conclusion. |
| p. 70, version history | A walk can repeat a vertex. | Say “Two consecutive vertices may have the same image. Collapse each consecutive run of equal images to one term.” The actual proof on p. 57 handles this correctly. |
| p. 71, item 3 | “Steps with three peelable pairs” conflates the state before an insertion and the state it produces. | Distinguish $k(u)=3$ after a move from $p=3$ before the next move. The sharp sizes are 13 and 16 respectively for valid insertion paths. See §6 below. |

## 4. Authorship, formal verification and reproducibility

### Before release

- [ ] **Explain both names on the title page.** Page 68 describes one unnamed human owner. Record what Adithya Prabha and Yash Pattekar each contributed, which arguments and definitions each reviewed, and who takes responsibility for the final version. Verify those facts with both people before asserting them. The PDF does not establish individual roles.
- [ ] **Trace the starting archive.** Pages 9 and 68 say it already supplied the strategy for Part B, parts of the reduction in Part A and references. Identify and credit its source if possible. If the source remains unresolved, describe exactly what was supplied and narrow the originality claim accordingly. Distinguish the supplied plan from the proof written for Theorem 16.1.
- [ ] **Arrange a human reading of the final version.** Prioritize the five cases in Lemma 8.6, Lemma 9.9 Step 7, the reversal in Lemma 9.15, Lemma 15.5 Step 2, and Lemma 16.2(d)–(e). Check the final wording against the definitions in §19.1. A separate human reader familiar with graph theory or symmetric functions would be particularly helpful.
- [ ] **Release a version that readers can check.** Page 71 explicitly says the repository is private. Prepare a clean public archive or repository snapshot at an immutable revision, after checking what may be shared. Include the three Lake projects, manifests, generated proof files, generator, bridge and audit modules, exact commands and expected outputs. A README should start with a clean checkout and finish with the theorem statement and axiom list. Private conversations and raw project logs need not be published.
- [ ] **Test the release itself.** Run the instructions in a fresh environment, record the revision, tool versions, approximate memory needs and results, and link the version in the paper. If the release is unavailable, say so plainly and distinguish author-reported checks from independently reproducible ones.

### Keep the Lean claim precise

The distinction in §§19.1 and 19.4 is important. Present it near the opening, then give the details once.

| Claim | What the manuscript reports |
|---|---|
| Written main theorem, 4.1 and 18.2 | A reduction assuming PCA $e$-positivity. Vailaya supplies the input. |
| `FHM.conditionalMain` | The formal reduction, independent of the third-party PCA proof. |
| `FHM.fhm` | The final statement has no PCA premise. Its proof imports Vailaya’s formal theorem. |
| `Check5.bridge` and `AuditFHM.epositive_iff` | The connection between the finite-variable encoding and the ordinary elementary expansion. Keep the order $\exists P\,\forall N$ explicit. |
| Individual written arguments | Several differ from Lean. For example, §19.4 reports only (b)⇒(a) of Theorem 16.1 in Lean. The full three-way equivalence still needs review as written. |

On p. 3 replace “contains no unproved assumption” with the specific axiom report and its scope. A concise form is “For the checked revision, `#print axioms FHM.fhm` reports only `propext`, `Classical.choice` and `Quot.sound`.” Supply the revision. Preserve the distinction between kernel acceptance, correct translation of definitions and correctness of each prose argument.

### Resolve the reporting ambiguities on pp. 65–70

- **Replay counts.** Page 65 reports 77 modules replayed locally. Page 66 reports 76 in CI after excluding three import-only files. Those figures may have different denominators. List the module sets, exclusions and revisions side by side. Do not silently change a number.
- **Independent checker.** List the root declarations for the 31,931- and 55,089-declaration exports, the checker and exporter versions, their options, and which later bridge or test statements were checked by Lean alone. State whether any external libraries were used as compiled artifacts. Retain the facts about the failed controls in supplementary material.
- **Coverage.** Replace “Exhaustively computed” with “Computational checks”. Report scope separately for each claim. Give the graph-generation method, treatment of isomorphism, exact bounds, omitted directions, sampling rule and link to scripts. Name the supporting lemma used to generate the 14- and 15-vertex lists and include its proof.
- **Scope of reviews.** The paper distinguishes versions 1, 2 and 3 on p. 70. Date the actual manuscript revision that was read, and say which checks were rerun after the final edits. Keep the AI disclosure, starting-material credits and relevant limitations in the paper. Move timestamps, agent counts, calibration trials and the development diary to a separate record.

A compact table for §20 could begin as follows. These are the manuscript’s reported bounds.

| Test | Reported coverage | Qualification to print alongside it |
|---|---|---|
| Theorem A and weighted insertion | Up to 10 and 9 vertices, respectively | Keep the two bounds separate. |
| Part B structure | Through 15 vertices in the stated class | At 15, one cyclic starting point, an omitted implication and a generation lemma requiring review. Name the omitted implication. |
| Blow-up closure, Lemma 16.2(e), recursion | Samples | State sample sizes and method. |
| Averaging identity | All graphs through 7 vertices, partial at 8 | Identify which 8-vertex cases. |
| Connected graphs in the class with $\alpha\ge3$ | Through 14 vertices according to logs | The second method covered every 300th graph at 14. The program was unreviewed and the report unfinished. |

## 5. How to shorten the paper without losing the proof

| Current material | Revision |
|---|---|
| §§1, 3, 4 and 5, pp. 2–18 | Merge the results and conventions. Keep one statement and one proof location for each theorem. Replace restatements in §§6, 12 and 18 with “Proof of Theorem …” where the statements really agree. Preserve the extra generality of 12.4. |
| §2, pp. 4–10 | Retain the conjecture, closest earlier results, precise credits and what is new. Move the longer structural comparisons to the start of Part B or an appendix. Remove the long quotation about another author’s AI use on p. 6. Move the search diary to the provenance note. |
| §§3.2–3.5, pp. 10–15 | Keep the two worked examples, using them where their machinery is introduced. Reduce the overview to the two ideas and the decreasing induction parameter. Put the dependency table with the detailed hypothesis tables. |
| §§6–17, especially pp. 18, 33, 39–41, 43, 52–56 and 59–60 | Remove the repeated bracketed hypothesis strings from ordinary prose. Retain direct explanations such as “otherwise these four vertices induce a claw”. Keep full dependency tables in an appendix or generate an annotated proof version. Preserve all actual hypotheses in statements and section conventions. |
| §§16–18, pp. 56–62 | Put the component argument of §18 immediately after the proof of Theorem B. Follow it with sharpness examples from §§11 and 17, grouped by what fails. Distinguish a false conclusion from a method that stops working. |
| §§19–20, pp. 63–71 | Keep the formal theorem, definitions a reader must inspect, source link, proof differences and contributions. Move long build details and process history to the verification supplement. |

### Optional reformulation of Part B

The existing induction on p. 58 proves a useful statement before the positivity input ever enters. Consider making it a named proposition.

> **Reduction to proper circular arc graphs.** Let $G$ be connected, claw-free and net-free, with $\alpha(G)\ge4$. For every nonnegative integer multiplicity vector $\mu$, the chromatic symmetric function of $G^{(\mu)}$ is a finite convex combination, with rational weights, of chromatic symmetric functions of proper circular arc graphs on $\sum_v\mu(v)$ vertices.

**Proof from the manuscript.** Induct on the number of base vertices, for all multiplicities simultaneously. If $G$ is PCA, Lemma 12.6 supplies a one-term combination. Otherwise Theorem 16.1 gives a crossing homogeneous pair. Apply Lemma 16.2 using the smaller side **after** blowing up. The resulting base has fewer vertices and retains all four hypotheses. Apply induction to each term and multiply the weights. They remain nonnegative rationals and sum to one. Remark 16.3 preserves the total number of vertices.

Now Theorem 12.4 follows from Vailaya by linearity. This separates the structural contribution from the external positivity theorem. If adopted, record this strengthened intermediate statement as a derivation in the paper unless its precise Lean counterpart has also been checked.

### Two diagrams for the proof

- **Example 3.2, pp. 7 and 13.** The same eight-vertex graph is introduced as $F$ and then $G$. Introduce it once. Draw $G_0,G,G_2$ side by side with identical vertex positions and only the cross edges changing. Put $32,48,64$ underneath as the values of $c_{(4,4)}$. In $G-b_2$ the multiplicities on $(a_1,a_2,b_1)$ are $(2,0,2)$ for $G_0$ and $(0,2,2)$ for $G_2$, with the other multiplicities one. This makes $X_G=(X_{G_0}+X_{G_2})/2$ and the smaller base visible together.
- **Lemma 15.5, Step 2, p. 53.** Draw the two exclusive neighbours $w,w'$ of $v,u$. Use three panels for the resulting induced $C_4$, induced $C_5$ and net, respectively. In the first two, label the stable vertex missing the cycle, $s_{i+3}$ or $s_{i+2}$. In the last, identify the triangle $s_{i+1},u,w'$ and its private leaves $w,s_i,s_{i+2}$. Retain the written checks of distinctness and nonadjacency.

### Three optional proof simplifications

**Lemma 8.6, pp. 28–30.** Let $U,U'$ be the degree-two vertices on the two sides of $H$. By (8.2), every extra splitting corresponds to a nonedge between $U$ and $U'$. Thus $[z^A]s_3^2=2(1+|U||U'|-e_H(U,U'))$, where $e_H(U,U')$ counts edges between the sets. A commuting kind-I perfect matching needs an additional edge for each of the three unordered pairs of matching edges. These extra edges are distinct, so only $C_6$ qualifies, with both perfect matchings. For kind II, deleting the chosen cross edge’s endpoints must leave a degree-two vertex by Step 5(ii). This gives the following shorter table.

| $H$ | $[z^A]s_3^2$ | Kind I | Kind II | Failed choices in kind II | $[z^A]i_3$ |
|---|---:|---:|---:|---|---:|
| $3K_2$ | 2 | 0 | 0 | All three edges | 0 |
| $P_4+K_2$ | 2 | 0 | 1 | The three path edges | 1 |
| $P_3+P_3$ | 4 | 0 | 4 | None | 4 |
| $P_6$ | 4 | 0 | 4 | The middle edge | 4 |
| $C_6$ | 8 | 2 | 6 | None | 8 |

Keep one worked case. For $P_6$ deleting the middle edge’s endpoints leaves two isolated edges. Every other choice leaves a path with at least three vertices. The complete witness list on p. 30 can move to the appendix.

**Proposition 15.1, p. 55.** Use the formula already attributed to Lean on p. 67. Put $g(i)=R(i)+(i+n-R(i))/(n+1)$. By (R1), $1\le i+n-R(i)\le n$, so $R(i)<g(i)<R(i)+1$ and $g(i+n)=g(i)+n$. By (R3),

$$
g(i+1)-g(i)=\frac{n(R(i+1)-R(i))+1}{n+1}>0.
$$

This removes the auxiliary minimum $f$ and both tie cases. Steps 3–5 still apply. Update the comparison table in §19.4 accordingly.

**Example 17.3, pp. 61–62.** Replace the coordinate argument for $H$ with the following.

> By (17.1), every arc corresponding to a neighbour of $h$ contains an endpoint of $I_h$. Arcs containing a fixed endpoint form a clique. Thus two cliques cover $N(h)$. But $H[N(h)]$ is a five-cycle, and two cliques in a five-cycle cover at most four vertices. This is a contradiction.

## 6. A checked example for the least-tested insertion case

This is an optional addition to §9 and a concrete correction to the ambiguity on p. 71. Example 3.1 is a good first calculation, but every path there has weight one. The example below shows why the weights matter.

**Why there are two thresholds.** In a good state with three peelable pairs, Lemma 9.7 gives three distinct sources in each heap. Each heap has exactly one sink, and with multiple sources none can also be the sink. Indeed an isolated source-sink would force an additional sink in the remaining nonempty acyclic graph. Hence the pair heap uses at least four pieces and eight vertices. The vertex heap needs at least five vertices. With just four, its three independent sources would each have to point directly to the fourth vertex, forming an induced claw. The supports are disjoint. Thus the state needs at least $8+5=13$ vertices. An additional insertion needs a fresh stable triple, bringing the lower bound to 16.

**A 13-vertex witness.** Use cyclic labels $0,\ldots,10$ and replace labels 3 and 9 by two copies each, denoted $3_a,3_b,9_a,9_b$. Distinct vertices are adjacent exactly when their labels have cyclic distance at most two, including distance zero for copies. This is a clique blow-up of the square of the 11-cycle. A stable triple exists and four stable labels would require circumference at least 12. The graph is claw-free and net-free, as checked by direct enumeration. For a geometric check, take arcs of length $2/11$ starting at the eleven equally spaced labels. Apply Lemma 12.6 to the copies. The argument with (17.1) in Example 17.1 excludes a claw, and Example 17.2 excludes a net.

Set $b=4,d=5$. Start with an empty pair heap and the singleton vertex heap on $5$. Each row gives the pair and vertex produced by splitting their union.

| Move | Pair put on $M$ | Vertex put on $D$ | Peelable pairs after the move | Step weight |
|---|---|---|---:|---:|
| 1 | $\{2,10\}$ | $7$ | 1 | $1$ |
| 2 | $\{0,8\}$ | $3_a$ | 1 | $1$ |
| 3 | $\{3_b,9_a\}$ | $6$ | 2 | $1/2$ |
| 4 | $\{1,4\}$ | $9_b$ | 3 | $1/3$ |

The last three pairs commute with each other. Their pairwise unions contain the stable triples $\{0,3_b,8\}$, $\{1,4,8\}$ and $\{1,4,9_a\}$, respectively. Each fails to commute with $\{2,10\}$ because its union with that pair contains two disjoint graph edges. Their three vertex partners are pairwise nonadjacent and each touches $5$ or $7$. Consequently all six orders of the last three moves give the same target, with the same sequence $1,1,2,3$ of peelable counts. Each path has weight $1/6$. Together they give incoming weight one. Here “path” means an insertion path in Definition 9.12.

**A 16-vertex witness.** Add a copy each of labels $2,7,10$, giving $2',7',10'$. Keep the same adjacency rule and the same base. Now $b=5,d=6$. Perform the four moves above. The disjoint triple $\{2',7',10'\}$ is still available, so Lemma 9.9 Step 7 starts with $p=3$. Choosing $u=2',7',10'$ respectively gives $k(u)=3,1,1$. All three choices are valid.

I checked both graphs for induced claws, nets and stable four-sets, the validity of the insertions, all six orders and the three possible final choices. These finite examples illustrate the general inequality. I did not formalize them in Lean.

## 7. Source checks and final pass

### References to improve

- **[10], pp. 2, 5, 16.** The [Foley–Hoàng–Merkel preprint](https://arxiv.org/pdf/1808.03391#page=18) has Conjectures 4.2 and 4.3. Give the [journal citation](https://doi.org/10.37236/8211) and the version-number correspondence once. Paraphrase the positive formulation thereafter.
- **[38], pp. 1, 3, 6, 16.** I checked [Vailaya v3](https://arxiv.org/pdf/2609.33124v3), Definition 3 and Lemma 6 on p. 4 and Theorem 21 on p. 15. The two statements together support the cited implication. Keep both locators at the first precise use, outside the abstract. This checks the stated result, without independently refereeing the external proof.
- **[3], p. 7.** Compare [Brandstädt and Dragan, Fig. 2 and Lemma 2.2](https://www.cs.kent.edu/~dragan/LinCircStr.pdf#page=5) when specifying the consecutive sides.
- **[7] and [14], pp. 8, 13, 45.** Retain the credit for the averaging method. [Guay-Paquet, Proposition 4.1](https://arxiv.org/pdf/1306.2400#page=7) gives the matching probabilities and convex combination. [Crew, Haithcock, Reynes and Spirkl, §5.3 and §6](https://arxiv.org/pdf/2209.14176#page=16) give the lifting principle, the poset case and the suggestion of extending the approach. Explain specifically what Lemmas 14.2 and 16.2 add here.
- **[34], pp. 4, 16, 61, 71.** [Stanley’s original article](https://math.mit.edu/~rstan/pubs/pubfiles/100.pdf) is available. Check Theorem 2.5 directly for the edge-subset formula and §5, Fig. 5 for the claw-free example with coefficient $-6$. After the authors have inspected the original, replace the corresponding secondhand attribution and update the list of unread works.
- **[17] and [18], p. 72.** Vailaya’s bibliography on p. 21 gives journal references for [Hikita](https://doi.org/10.1090/jams/1090) and [Hwang](https://doi.org/10.1090/tran/9096). Check the journal versions before changing item numbers. Retain the versions actually used for locators.
- **[1], pp. 5–6.** The [16 December preprint](https://arxiv.org/abs/2612.27462) does describe the conjecture as open. It records what those authors knew then. Keep the novelty claim qualified and date the final literature check.

### What I independently reproduced

I used the edge-subset expansion of $X_G$ and Newton’s identities with exact integer arithmetic. I also enumerated stable triples and perfect matchings for the five six-vertex cases.

| Check | Result |
|---|---|
| Example 3.1, p. 12 | $X_{P_5}=e_{(2,2,1)}+7e_{(3,2)}+3e_{(4,1)}+5e_{(5)}$. |
| Example 3.2, p. 13 | The entire identity $2X_G=X_{G_0}+X_{G_2}$ holds. The $(4,4)$ coefficients are $48,32,64$ for $G,G_0,G_2$, respectively. |
| Lemma 8.6, pp. 28–30 | Both rows agree in all five cases. |
| §§11.2–11.3, pp. 41–42 | The claw gives $-2$ at $(2,2)$ and the net gives $-6$ at $(3,3)$. |
| Examples 17.1–17.2, pp. 60–61 | The star gives $-3$ at $(2,2,1)$ and the extended net gives $-2$ at $(4,3)$. |

**Review limits.** I reviewed the text and rendered layout, examined the proof structure and checked selected arguments and primary references. I did not independently certify every deduction, rebuild the Lean projects, inspect the pinned third-party source, rerun the large graph census, verify each historical claim or establish priority. The review is based on the supplied manuscript. Its account of project checks is evidence reported by the authors.

### Last checks after reflow

- [ ] Search for stale theorem numbers, obsolete dependency tags and inconsistent use of “formalisation” and “formalization”. Retain source spellings in titles and code.
- [ ] Check every figure against its edge list, every table against its source, and every contents entry, bookmark, reference and link against the rebuilt PDF.
- [ ] Inspect the opening at normal reading size and as two facing pages. Check long equations, theorem headings, table continuations, code and bibliography for clipping or awkward breaks.
- [ ] Confirm that the disclosure, author contributions, source revision and scope of verification all describe the same final version.
