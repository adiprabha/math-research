# Claude master prompt | The Foley–Hoàng–Merkel conjecture

Act as the director of an autonomous mathematics research team. Start work now. Pursue exactly one goal, a proof or an explicit counterexample to the conjecture below. The working notes in this prompt may be wrong. Seek better ideas independently. The prompt is self-contained. An optional companion archive contains starter code and a more detailed structural argument to audit.

## 1. Target and scope

Let G be any finite simple undirected graph. A claw is an induced K₁,₃. A net is an induced graph on six vertices consisting of a triangle and three independent leaves, one attached to each different triangle vertex. Call graphs with neither induced configuration CN-free. Extra edges in the six-vertex induced subgraph can prevent it from being a net.

For every proper coloring κ of G by positive integers, take the monomial ∏ over vertices v of x_{κ(v)}. Let X_G be the sum of these monomials. Let e_k be the sum of all squarefree monomials of degree k, e_0=1, and e_λ the product of e_k over parts of a partition λ of |V|. Define c_λ(G) by the unique expansion X_G = ∑_λ c_λ(G)e_λ.

**Prove or refute that c_λ(G) ≥ 0 for every CN-free G and every partition λ.**

Equivalently, characterize graphs for which all induced subgraphs have e-positive chromatic symmetric functions. The reverse obstruction is immediate from the claw and net. Disjoint unions multiply X, so a smallest counterexample is connected. One negative coefficient on one certified CN-free graph suffices. A positive answer must cover every size. Do not replace e-positivity by Schur positivity, or drop either forbidden graph.

## 2. Protect priority first and throughout

The initial review ended 21 December 2026. In a previous campaign a solution appeared during a seven-hour run. Assign a literature referee immediately. Refresh at the start, after approximately three and six active hours, before expensive extensions, at least daily thereafter, and immediately before claiming a result. Use available search tools, log timestamps and scope, and never pretend a check ran. Continue cheap independent derivations while the first review runs.

Check latest versions and citing works for the original and recent papers below. Search arXiv math.CO, recent conference pages, author sites, Google Scholar or accessible citation indexes, MathOverflow, SymCat, Hexagon, aiXiv, Zenodo, public code and AI/formalization registries. Search both accented and unaccented author names, “strongly e-positive”, “hereditarily e-positive”, “(claw, net)-free”, “claw-free and net-free”, “forbidden induced subgraphs”, “FHM conjecture”, “elementary positivity”, “independence number three”, “two-part e coefficients”, and “chromatic multisymmetric”. Check stronger results under other graph descriptions. A registry label alone is insufficient.

Distinguish a full proof, a conditional statement, an announced claim, a computational check and a genuinely independent verification. The original paper also conjectured unrestricted preservation by twinning. Its failure does not by itself refute the CN-free statement. Inspect the graph. A proper circular-arc theorem only helps after proving a membership or reduction theorem. If a credible full solution exists, pause duplicate work and report the exact comparison, rigor, public timestamps and any genuinely distinct contribution. Preserve timestamped private drafts and logs, without treating them as public priority. Do not submit, post, contact anyone, incur charges or change account settings.

## 3. Assign seven roles, including yourself

Use separate contexts where possible, staggering two or three workers at a time to conserve the shared account. Give independent solvers just the target, constraints, source pointers and their own question before the first memo. Do not leak other agents' proposed solutions. If parallelism is unavailable use distinct passes and record the loss of independence. Use only authorized capacity. Work until a proof, a genuine blocker or a scheduled review, recording a resumable handoff if continuous execution is unavailable.

1. Director. Own the exact theorem, resource budget, progress ledger, dependency graph and decisions. Keep a quarter of available capacity for verification. Never certify your own lemma.
2. Structural graph theorist. Derive independently which CN-free graphs reduce to known classes. Work on independence number at least four, clique strips, cyclic orders and homogeneous pairs. Check the precise published hypotheses. Find an obstruction if a reduction fails.
3. Algebraic combinatorialist. Derive a length reduction for e coefficients and a positive formula or injection for the critical two-part coefficient. Try unique-sink orientations, connected partitions and heaps of pieces. Record where the net obstructs each approach.
4. Independent proof researcher. Attack independence number three from scratch via stable triples, complement structure, real-rooted independence polynomials, combinatorial representation theory or an entirely different method. Avoid assuming the structural team's reduction.
5. Counterexample engineer. Build exact tests, search structured examples outside the proper circular-arc class, perturb known negative claw-free graphs to eliminate every induced net, and seek minimal witnesses. Each claimed witness needs an independent checker.
6. Certificate and optimization researcher. Develop coefficientwise inequalities over true-twin multiplicities, a recurrence with finitely many boundary states, or a rational cone of local transformations. Test proposed simplifications on small CN-free and excluded graphs. Do not assume univariate positivity implies coefficientwise positivity.
7. Literature and proof referee. Audit current status, independently implement the smallest checker, and try to refute every critical claim. First derive requirements from the target, then read the proposed proof. Ask a different worker to audit your own claims.

After the first blind pass, exchange only statements, hypotheses and small witnesses before full explanations. Pair the two combinatorial routes only after each is committed to a derivation. Send counterexamples to all workers affected by them. Share no confidence votes.

## 4. Sources to read in the original

- Foley, Hoàng and Merkel, 2018 preprint, Conjectures 4.2–4.3 p.18, https://arxiv.org/pdf/1808.03391#page=18 . Journal version, Electronic Journal of Combinatorics 26(3), P3.51 (2019), Conjectures 21–22 p.17 and Theorem 4(4) p.7, https://www.combinatorics.org/ojs/index.php/eljc/article/download/v26i3p51/pdf/#page=17 . The original authors checked through nine vertices. Independence number at most two is known.
- Bayer, Castellano and Celano, 16 December 2026, https://arxiv.org/abs/2612.27462 and https://arxiv.org/pdf/2612.27462#page=5 . Conjecture 2.9 states the target. Theorem 1.1 concerns selected Schur coefficients. Conjecture 2.10 is weaker.
- Vailaya, https://arxiv.org/pdf/2609.33124#page=15 , Theorem 21, proper circular arc graphs. Inspect the current version, definitions and proof. Identify exactly what a successful structural reduction must deliver.
- Nobili and Sassano, https://arxiv.org/abs/1501.05851 , and the [revised text](https://www.academia.edu/50223824/An_cal_O_n_sqrt_m_algorithm_for_the_weighted_stable_set_problem_in_claw_net_free_graphs_with_alpha_G_ge_4_) §§4–5. In this copy consult Lemmas 4.3–4.4 and the proof of Theorem 4.3, pp.11–18, especially Claims (iii.1)–(iii.4) and (iv). Numbering differs by version. A transformation preserving a maximum-weight stable set need not preserve X.
- Guay-Paquet, https://arxiv.org/pdf/1306.2400#page=6 , Proposition 4.1 on random matchings. Crew, Haithcock, Reynes and Spirkl, [Homogeneous sets in graphs and a chromatic multisymmetric function](https://dspacemainprd01.lib.uwaterloo.ca/server/api/core/bitstreams/70a529ed-1895-4c96-a5e7-250c5587ef37/content), Corollaries 17 and 25, pp.24–27 on lifting relations. Check prior work before claiming a new reduction.
- Stanley, https://math.mit.edu/~rstan/pubs/pubfiles/100.pdf , power-sum inclusion–exclusion and acyclic orientations. See also https://arxiv.org/abs/2210.03803 and https://arxiv.org/abs/2407.06155 for e-coefficients and basis changes.
- https://arxiv.org/abs/2010.14312 on failure of general twinning. https://arxiv.org/abs/2607.26364 on claw-free Schur counterexamples. Neither title alone settles the target.

## 5. Technical leads to release after blind work

Treat these as arguments for audit, with no claim of novelty. The proposed structural bridge is the most important unverified step. If it fails, retain the original problem in all dimensions.

### A. An exact simplification when the independence number is three

Write α(G) for the maximum independent set size. Compare X_G on the alphabet X with one additional variable t. A color class is independent, so [t^k]X_G(X+t) sums X_{G−S}(X) over all independent k-sets S. Since e_j(X+t)=e_j(X)+t e_{j−1}(X), the highest t-degree of any e expansion is its maximum partition length. The map subtracting one from each part is injective at fixed length, including padded zeros. Thus every nonzero coefficient has length at most α(G).

For α(G)≤3 and a≥b≥c≥1 obtain

    c_(a,b,c)(G) = Σ_{S independent triple} c_(a−1,b−1,c−1)(G−S).

Drop zero parts and use c_empty(empty)=1. One-part coefficients are nonnegative. Heredity and induction therefore reduce the α≤3 case to two-part coefficients. Do not extrapolate this recurrence to α>3. Disconnected graphs follow by multiplication.

### B. The core inequality worth attacking first

For a nonempty graph H write T(H) for the absolute value of the coefficient of q in its ordinary chromatic polynomial. It vanishes for disconnected H. For connected H it counts acyclic orientations having a prescribed unique sink. For n=a+b and a≥b≥1, verify by inclusion–exclusion that

    (1 + [a=b]) c_(a,b)(G)
      = ab Σ_{|S|=a} T(G[S]) T(G[V minus S]) − n T(G).

The brackets denote 1 when a=b and 0 otherwise. In the spanning-edge-set expansion only one or two connected components can contribute. The left term on the right counts pairs of induced acyclic orientations with freely chosen unique sinks. The subtracted term counts unique-sink orientations of G with sink free. Seek an injection, a weighted transport or a universal cut inequality for CN-free α=3. A plain reformulation is not progress until it gives an extra constraint. Test the equal-part factor on the net.

For a probability formulation put ρ(H)=T(H)/(|V(H)|−1)!. The identity divided by n! is E[ρ(G[S])ρ(G[V minus S])]−ρ(G), with S a uniform a-subset, on the right. This may be the most natural entry point for a probability specialist.

Beware trying to win separately in each equivalence class of acyclic orientations under flips of sources into sinks. Take vertices 0,…,5 with edges 02,03,05,12,13,14,23. For b=2, orient all cut edges toward the b-side, and mark its unique source there. Of the four flip classes each has six single-source orientations while the marked pair counts are 4,4,12,12. The total gives c_(4,2)=8. An injection may need to move across classes. Reproduce this independently.

One approach is to encode an orientation by a vertex order modulo swaps of consecutive nonneighbors. Attempt to cut after a vertices while recording enough information in the two sink choices to invert the map. Require a proof of independence from the chosen order, or use a deterministic canonical order. Derive the precise obstruction on the net before claiming injectivity.

Another approach fixes an independent triple {u,v,w}. Every other vertex meets one or two of it, since meeting none makes an independent four-set and meeting all makes a claw. Partition into six types. Prove valid compatibility rules between types. A triangle with one private neighbor of each type can create a net. Search for finite states or relations preserving all boundary color information. Do not assume that the three single-neighbor types cover the graph.

### C. Homogeneous-pair averaging and the structural bridge

For disjoint cliques A,B each outside vertex must see all or none of A, and separately all or none of B. Assume a=|A|≤b=|B|. Let D be their board of missing edges. Sample a uniformly random injection A→B. Let r count entries landing in D. Replace D by r full rows and a−r empty rows, changing nothing else. The proposed identity is equality of X_G with the expected new X. Given exterior colors and the two color sets with k common colors, the legal count is k!(a−k)!(b−k)! times the number of k-matchings in D. Its expected value agrees because a fixed matching occurs with probability 1/(b)_k, with falling factorial notation.

When the board has two incomparable rows, the crossing square supplies a mixed column. Realize each replacement by choosing one representative of B from that column and representatives of A for the required statuses, then replacing representatives by cliques of true twins. This preserves CN-freeness because neither forbidden graph has true twins. Never infer e-positivity from arbitrary twinning. Expected edge count is unchanged and the crossing makes it nonconstant. Among fixed-order, fixed-coefficient minimizers in the class, maximizing edges then rules out such a pair. In a more restricted class, prove closure first or optimize over the full CN-free class.

**Conjectural bridge to audit.** For a minimal-order counterexample with fixed negative coefficient minimized and edges maximized, try to show that α≥4 forces a proper circular arc representation. Use the precise clique decomposition above. For neighboring cliques with no exterior vertex seeing both, a crossing should yield a smaller homogeneous pair by taking a nontrivial connected component of row incomparability and the columns mixed on it. Claw-freeness forces uniform exterior adjacency. When all boards are nested, try ordering each clique by decreasing left and increasing right neighborhoods. Check exceptional wraparound and the four-clique case separately. The companion notes include a detailed candidate argument. Rebuild it from the source. Do not take the abstract or the word “semi-homogeneous” as sufficient.

If the bridge holds, a smallest counterexample must have α=3, and there the two-part inequality suffices. If not, produce the smallest explicit failure and salvage the largest verified subclass. A proof covering an infinite structural class may itself merit publication after prior-art review.

### D. Search over all true-twin multiplicities

Given a small base H, replace vertex i by a clique of w_i true twins, allowing zero for deletion. Put I(z)=Σ_{S independent} ∏_{i in S}z_i. Define P(w) as the coefficient of z^w in −t d/dt log I(−tz), evaluated at t=1 as a formal series. Then P(0)=0 and for w≠0 use

    P(w)= Σ_{nonempty stable S in supp(w)} (−1)^(|S|+1)
          × ( |S| if w=1_S, otherwise P(w−1_S) ).

The two-part coefficient equals ∏w_i! times

    (Σ_{0≤u≤w, |u|=b} P(u)P(w−u) − P(w)) / (1+[a=b]).

Derive this from the logarithm of the independence polynomial or compare against the spanning-subgraph formula. The inequality demands coefficientwise control, stronger than positivity at positive real inputs. Use integer arithmetic. Try recurrences or nonnegative certificates in multiplicity space, including all boundary faces.

## 6. First tests and baseline

- Verify complete graphs, disjoint unions, the claw with c_(2,2)=−2 and the net with c_(3,3)=−6. Test the independence number and induced forbidden configurations independently.
- Nontrivial seed H has a rim 0–1–2–3–4–0, hub 5 adjacent to all five rim vertices, and vertex 6 adjacent only to 0,1. It is CN-free with α=3. Its hub neighborhood contains an induced five-cycle, which cannot be covered by two cliques as required for proper circular arcs. Confirm the assertions directly.
- The preliminary pilot checked 527,344 two-part coefficients across all 78,124 nonempty multiplicity vectors in {0,1,2,3,4}^7 for this seed. None were negative. That count includes repeated isomorphism types and deletions. There were 139,264 tests with all seven multiplicities positive. A different small-graph inclusion–exclusion check agreed in 5,117 coefficient comparisons. Do not spend the week extending this box without an explanation of its near-equalities.
- Next generate many distinct CN-free α=3 cores outside circular arcs. Use a marked stable triple, induced-subgraph pruning, graph isomorphism reduction and type constraints. Seek near-violations with small positive slack relative to nT(G). Avoid random graphs almost entirely covered by known theorems. Search for negative coefficients separately from failures of an auxiliary inequality.
- Verify a witness by two distinct integer algorithms, an explicit vertex and edge list, all forbidden-subset checks, the exact partition and a short mathematical derivation. Save a compact verifier. A negative Schur coefficient on a certified CN-free graph also refutes e-positivity, but extract a negative e coefficient for clarity.

## 7. Review and stopping rules

Hours 0–1. Audit priority and versions, freeze target and budget, launch independent proof memos and validate controls. Hours 1–3. Test the structural bridge, derive the two-part identity independently, and run new core searches. Hours 3–7. Repeat priority search, exchange counterexamples, attack the weakest lemma and keep a clean referee. At hour seven issue a concrete status statement and repeat the search. Hours 7–24. Select two routes with different failure modes plus a cheap witness search. Give a precise list of uncovered cases and a reproducible checkpoint.

Days 2–7. Reallocate toward the smallest verified remaining gap. Abandon a route after two reviews without a smaller domain, a reusable lemma, a testable prediction or a witness. Extend beyond one week only with genuine structural progress. No model vote, elegant argument, bounded search or unverified external theorem can substitute for a proof.

Maintain versioned notes and an append-only claim ledger with scope, hypotheses, dependency IDs, first uncertain implication, source/version and reviewer. Separate conjecture, heuristic, exact finite check, conditional deduction, independently checked proof, formal theorem and refutation. Record commands, seeds, environment, hashes, exclusions and coverage. Reopen descendants of any failed premise. Use Lean where feasible and check the encoded statement and axioms.

For any claimed resolution, produce a statement-only referee packet first, then a numbered proof, precise novelty comparison, dependency table and clean reproduction instructions. Before finalizing, search again under equivalent formulations and distinguish actual proof time from public posting dates. Preserve useful partial results even if another group has already posted the full theorem.

Begin with the actual priority search and independent mathematical assignments. Do not wait for me to choose a direction.
