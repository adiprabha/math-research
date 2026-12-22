# Referee packet for the claimed conditional resolution of the Foley–Hoàng–Merkel conjecture

Status of this document: DRAFT by the director, 2026-12-22. Nothing here has been announced, submitted or posted.
Part 1 is the statement-only packet (give a referee Part 1 alone first). Parts 2–5 are for after the blind pass.

## Part 1 — statements only

Definitions. Graphs are finite and simple. A claw is K_{1,3}. A net is a triangle with three pairwise non-adjacent
pendant vertices, one attached to each triangle vertex. G is CN-free if it has no induced claw and no induced net.
α(G) is the independence number. X_G = Σ_κ Π_v x_{κ(v)} over proper colourings κ: V → {1,2,…}; write
X_G = Σ_λ c_λ(G) e_λ in the elementary basis; G is e-positive if all c_λ(G) ≥ 0. A proper circular arc (PCA) graph is
the intersection graph of finitely many arcs of a circle, none of which properly contains another. Two disjoint
cliques A, B form a homogeneous pair if every vertex outside A ∪ B is complete or anticomplete to A and complete or
anticomplete to B; a crossing is a1, a2 ∈ A, b1, b2 ∈ B with a1b1, a2b2 edges and a1b2, a2b1 non-edges.

Theorem A. Every CN-free graph with α ≤ 3 is e-positive.

Theorem B1 (structure). Let G be connected and CN-free with α(G) ≥ 4. Then G is a proper circular arc graph if and
only if G has no homogeneous pair of cliques with a crossing, if and only if every induced 4-cycle of G is dominating.

Theorem B2 (averaging). Let (A,B) be a homogeneous pair of cliques in any graph G, |A| = p ≤ |B| = q. Then
X_G = Σ_k P(k) X_{G_k}, where G_k is G with the A–B edges replaced by: k fixed vertices of A complete to B and the
other p − k anticomplete to B, and P(k) is the probability that a uniform random injection A → B has exactly k
edges of G among its p pairs. (P ≥ 0, Σ P = 1.)

Theorem B3 (reduction). Let G be connected CN-free with a crossing homogeneous pair (A,B). Then X_G, and X of every
clique blow-up of G, is a convex
combination of X_H over CN-free graphs H that are clique blow-ups (vertices replaced by possibly empty cliques of
true twins) of an induced subgraph of G on fewer vertices than G.

External theorem V (Vailaya, arXiv:2609.33124v3, Theorem 21). Every proper circular arc graph is e-positive.

Main statement. If V holds, every CN-free graph is e-positive, i.e. the Foley–Hoàng–Merkel conjecture
(arXiv:1808.03391, Conjecture 4.2) holds; with the claw (c_{22} = −2) and the net (c_{33} = −6) this gives:
a graph has all induced subgraphs e-positive iff it is CN-free (their Conjecture 4.3).

Questions for the referee: (1) try to break each statement; (2) is the Main statement a correct consequence of
A, B1–B3, V (induction measure, disconnected graphs, blow-ups, graphs with α ≥ 4 whose reduction leaves α ≥ 4)?
(3) is any of A, B1–B3 already in the literature?

## Part 2 — where the proofs are (numbered)

| # | Statement | Proof text | Ledger | Review (CLAUDE.md rule 2) |
|---|---|---|---|---|
| 1 | c_λ = [z^V] m_λ(r), three-letter alphabet for α ≤ 3; m_(a,b,c) = e_3^c m_(a−c,b−c) | memos/writeup/alpha3-proof.md §1 | inside L14 | reviews/L14.md, reviews/L12.md |
| 2 | heap / unique-sink identity (−tJ′/J) | alpha3-proof.md §2 | L11 | reviews/L14.md, L12.md |
| 3 | pair monoid: i_2 = s_1 s_3, i_3 ≤ s_3², no 4 commuting pairs | alpha3-proof.md §2 (Lemma 4) | L10 | reviews/L10.md, L14.md, L12.md |
| 4 | c_(b,b) ≥ 0 | alpha3-proof.md Prop 5 | L11 | as above |
| 5 | c_(b+d,b) ≥ 0, proof I (weighted insertion at the source end) | memos/indep/MEMO.md; alpha3-proof.md §3 | L14 | reviews/L14.md — no break |
| 6 | c_(b+d,b) ≥ 0, proof II (Hall-matching injection at the sink end) | memos/cert/MEMO.md §§2, 4 (+ errata) | L12 | reviews/L12.md — no break |
| 7 | Theorem A | 1–5 or 1–4, 6 | L14 / L12 | verified twice |
| 8 | Theorem B2 | memos/structural/MEMO.md §4 (Theorem 5) | L5 | reviews/L5.md — no break |
| 9 | Theorem B1 | memos/structural/MEMO.md §§1–3 | L7 | reviews/L7.md — no break |
| 10 | Theorem B3 and "V ⇒ α ≥ 4 case" | memos/structural/MEMO.md Cor. 6; lemmas/L8.md rev. 2 | L8 | reviews/L8.md — gap found in rev. 1, fixed; rev. 2 no break |
| 11 | Main statement | lemmas/L13.md (revision after review) | L13 | reviews/L13.md — no break |
| 12 | V | Vailaya's paper; author's Lean repo | external | literature/vailaya-audit/AUDIT.md (hand audit, no gap); Lean build here: final theorem compiles, standard axioms only (lean-build/README.md) |

## Part 3 — dependency table

Main ⟸ A (7) + [B1 (9) + B2 (8) + B3 (10)] + V (12) + multiplicativity of X over components.
A uses: α ≤ 3 everywhere; claw-freeness in item 3 (i_2 = s_1 s_3 and degree ≤ 2 on six-sets); net-freeness only in
item 3 (i_3 ≤ s_3²). A does not use B or V. B uses V only at PCA graphs; B does not use A except when a reduced graph
has α ≤ 3. No lemma with status `claimed` is used as a hypothesis except L13 itself (the assembly) and the external V.
Not used anywhere in the chain: L1–L4, L6(c), L9, L15, L16 (all `claimed`).

## Part 4 — novelty comparison (from priority re-check #2, 02:05–02:36 UTC 22 Dec 2026, literature/R2-priority-check.md, and Astra #7's web search to 21 Dec 2026)

Within the searched scope NO prior proof, conditional proof, counterexample, announcement or withdrawal was found for
(i) Theorem A, (ii) the full conjecture or its α ≥ 4 part, (iii) the reduction to proper circular arc graphs.
- Conjecture: Foley–Hoàng–Merkel, Electron. J. Combin. 26(3) P3.51 (arXiv:1808.03391), Conj. 4.2/4.3 (21–22 in the
  journal version). Stated open in Bayer–Castellano–Celano, arXiv:2612.27462v1 (16 Dec 2026).
- V: Vailaya, arXiv:2609.33124 (v3 26 Oct 2026); does not mention FHM; no paper found deriving FHM from it.
- Theorem A, special cases known: α ≤ 2 (Stanley; FHM Thm 2.3(4)); α = 3 unit interval graphs (Cho–Hong
  arXiv:1910.07308); α = 3 PCA (Vailaya); Li–Li–Wang–Yang arXiv:1912.09717; Hamel–Hoàng–Tuero arXiv:1709.03354.
  Hikita (arXiv:2410.12758) does not cover it (C7).
- B1 (structure): MUST be compared with and cite Hermelin–Mnich–van Leeuwen–Woeginger arXiv:1012.0012v3, Lemma 5.4
  ("a thickening of a circular interval trigraph is a proper circular-arc graph or contains a proper W-join") and
  Theorem 6.8; Oriolo–Pietropaoli–Stauffer arXiv:1104.2251; Nobili–Sassano arXiv:1501.05851; Brandstädt–Dragan, DAM
  129 (2003) 285–303 (doubly dominating cycles — FULL TEXT NOT READ by us; needed before calling the C4 criterion
  new); Chudnovsky–Seymour, Claw-free graphs III. The three-way equivalence itself was not found.
- B2 (averaging): present as an application/extension of Guay-Paquet arXiv:1306.2400 (Props 3.1, 4.1) and
  Crew–Haithcock–Reynes–Spirkl arXiv:2209.14176 (Cor. 26), who raise the C4-to-homogeneous-pair idea without proof.
- Technique of A: Stanley's G-homomorphism (formal roots; Stanley 1998 Prop 2.1, Cor 2.2(b)); heaps (Viennot 1986;
  Greene–Zaslavsky 1983; Gebhard–Sagan math/9907078; Bernardi–Nadeau arXiv:1904.01262); heaps for e-coefficients with
  VERTICES as pieces: Hwang arXiv:2208.09857v2 (main precedent); pair generators with square-zero variables:
  Josuat-Vergès arXiv:1203.3157. Not found anywhere: non-edges as pieces with commutation by a stable triple, the
  P6/C6 degree-3 correction pieces, weighted insertion / Hall-matching insertion.
- By-products: c_(n−1,1) ≥ 0 is KNOWN (Kravitz arXiv:2606.10176, all hooks) — do not claim. The two-part formula is
  a direct consequence of Stanley's homomorphism (Rok–Szenes arXiv:2305.00963 §4.1; Paunov arXiv:1702.05787) — do not
  claim. c_(n−2,2) ≥ 0 for all claw-free graphs: not found (known for (3+1)-free posets: Rok–Szenes Thm 1.20); it
  partially answers a question in Kravitz §1.2.
- Independent outside drafts with the same architecture (Astra, 21–22 Dec 2026): lemmas/L300–L308. These are the
  owner's own collaborator runs, not prior literature.
NOT searchable from this environment (proxy): MathOverflow, Google Scholar, Semantic Scholar, OpenAlex, citing-works
lists, combinatorics.org; arXiv titles Nov–Dec 2026 were keyword-filtered, not read one by one. A human with library
access should read Brandstädt–Dragan 2003 and run citing-works lists for 1808.03391, 2606.10176, 2609.33124.

## Part 5 — reproduction

Environment: Python 3.13, gcc/g++, nauty (`nauty-geng`), pynauty 2.8.8.1, NetworkX 3.7; 4 cores, 15 GB.
- Controls and exact expansions: `python3 experiments/csf_baseline.py` (claw, net, K_n, seed graph).
- Theorem A: `reviews/code_L14/` (referee's literal insertion on all 707 CN-free α = 3 classes n ≤ 8 and 63 at n = 9);
  `reviews/code_L12/` (referee's injections, all n ≤ 8 and all 2,362 α = 3 graphs at n = 9; all λ for n ≤ 9);
  `memos/algebraic/` (all CN-free α ≤ 3 graphs n ≤ 12).
- Theorem B1/B2/B3: `reviews/code_L7_L8/` (all connected CN-free graphs n ≤ 11, 10,226 with α ≥ 4; averaging exact on
  184 instances); `memos/structural/verify.cpp` (n ≤ 13).
- Whole statement, exhaustive: `memos/astra/R1-full/FHM-checks1.zip`, `verify13/run.sh` — all 24,638,648 connected
  CN-free graphs n ≤ 13 (director's run: memos/astra/R1-full/verify13.director.out, 02:18 UTC 22 Dec 2026).
  n = 14, α ≥ 3 only: `memos/astra/R5-counterexample/FHM-verification.zip` (author's run; not reproduced here).
- V: literature/vailaya-audit/mine/ (all 14,394 PCA classes n ≤ 10); Lean build log: see LOG.md.
No bounded search above is part of any proof.
