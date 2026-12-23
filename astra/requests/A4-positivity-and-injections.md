# A4 — An injection for the two-part coefficient

**Setting.** All graphs are finite, simple and undirected. A proper colouring of G = (V,E) is a map κ: V → {1,2,3,…} with κ(u) ≠ κ(v) for every edge uv. Stanley's chromatic symmetric function is X_G = Σ_κ Π_{v∈V} x_{κ(v)}, summed over all proper colourings; it is a homogeneous symmetric function of degree |V| in x_1, x_2, …. Let e_0 = 1, e_k = Σ_{i_1<…<i_k} x_{i_1}⋯x_{i_k}, and e_λ = e_{λ_1}e_{λ_2}⋯ for a partition λ. Write X_G = Σ_{λ ⊢ |V|} c_λ(G) e_λ (the expansion is unique). G is *e-positive* if every c_λ(G) ≥ 0. A *claw* is an induced K_{1,3}. A *net* is an induced subgraph on six vertices a, b, c, a′, b′, c′ whose edges are exactly ab, bc, ca, aa′, bb′, cc′. G is *CN-free* if it has no induced claw and no induced net. α(G) is the independence number; "stable" means independent.

**Conjecture (Foley–Hoàng–Merkel, arXiv:1808.03391, Conjecture 4.2).** Every CN-free graph is e-positive.

**Published facts (status 22 December 2026).** X_claw = e_{211} − 2e_{22} + 5e_{31} + 4e_4 and X_net = 6e_{321} − 6e_{33} + 6e_{411} + 12e_{42} + 18e_{51} + 12e_6, so neither hypothesis can be dropped. X of a disjoint union is the product. The conjecture holds when α(G) ≤ 2 (Stanley), for unit interval graphs (Hikita, arXiv:2410.12758) and for proper circular arc graphs, i.e. intersection graphs of arcs of a circle with no arc containing another (Vailaya, arXiv:2609.33124). It was checked by computer for all graphs with at most 9 vertices. c_λ(G) ≠ 0 implies ℓ(λ) ≤ α(G) (Sagan–Tom, arXiv:2407.06155). arXiv:2612.27462 (16 December 2026) states that the conjecture is still open.

**Rules for your answer.** Give numbered statements with all hypotheses and complete proofs. Label each statement PROVED, CHECKED (say exactly what was checked) or CONJECTURE. Say exactly where claw-freeness and where net-freeness is used: the statement is false without either, so an argument that never uses one of them is wrong. Test every intermediate claim on the claw and on the net. If you find the conjecture already resolved in the literature, give the exact reference. If you cannot finish, state the first step you cannot prove.

**Notation.** For a nonempty graph H let T(H) be the number of acyclic orientations of H with a unique sink at a fixed vertex (0 if H is disconnected; it does not depend on the vertex and equals the absolute value of the linear coefficient of the chromatic polynomial), and U(H) = |V(H)|·T(H), the number of acyclic orientations of H with exactly one sink.

**Reduction claimed by our team (unreviewed; check it or take it as the problem).** For every graph G on n vertices and a ≥ b ≥ 1 with a + b = n,

  (1 + [a=b])·c_(a,b)(G) = Σ_{S ⊆ V, |S|=a} U(G[S])·U(G[V∖S]) − U(G),

and for CN-free graphs with α(G) ≤ 3 the conjecture is equivalent to c_(a,b)(G) ≥ 0 for all a, b. So the target is the inequality

  (★)  U(G) ≤ Σ_{|S|=a} U(G[S])·U(G[V∖S])  for every CN-free G with α(G) = 3 and every 1 ≤ b = n − a ≤ n − 1.

Equivalent forms. (i) Pairs on the right are the pairs (O, t) with O an acyclic orientation of G and t a vertex whose set R of vertices reachable from t has size b, such that O restricted to V∖R has a unique source — when all cut edges are directed into R. (ii) In heap language: with P(w) the number of pyramids (heaps of pieces with a unique maximal piece) with w_i pieces over vertex i and L_d the degree-d part of Σ_w P(w) z^w, the inequality for all true-twin blow-ups of G reads L_a·L_b − L_{a+b} ≥ 0 coefficientwise.

**Known.** (★) holds for every graph when b = 1 (delete a source that is not the sink; the map is injective because the deleted vertex is recorded). It fails for the claw at (2,2) (right side 0, left side 4) and for the net at (3,3) (right side 0, left side 12): there are no splits into two connected parts of those sizes. For unit interval graphs it is a theorem of Szenes–Rok (arXiv:2305.00963, "Eschers"). One cannot win separately inside each class of acyclic orientations under source-to-sink flips: for the graph on 0..5 with edges 02 03 05 12 13 14 23 and b = 2 the four flip classes each contain 6 unique-source orientations while the marked-pair counts are 4, 4, 12, 12.

**Task.** Construct an injection, a sign-reversing involution, or a weighted transport proving (★) for CN-free graphs with α = 3 (or for all CN-free graphs). Ideas to try: cut a canonical cyclic word (toric acyclic orientation) at two places; use a dominating induced cycle of length 5, 6 or 7 or a Hamiltonian path (connected CN-free graphs are traceable) to choose S; generalise Eschers from unit interval orders to a circular or graph-theoretic setting; induct on b using vertex deletions. For each attempt derive exactly what goes wrong on the net, and prove injectivity or exhibit the smallest collision (explicit graph and orientations).
