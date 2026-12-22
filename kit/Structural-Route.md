# A structural route to audit for Foley–Hoàng–Merkel

Prepared 21 December 2026. This is a proposed reduction, not a claim to have settled the conjecture or established priority. It would isolate a two-part coefficient inequality in graphs with independence number three. The main external dependency to check is the exact decomposition in §3. Preserve the target for all graphs until the reduction has been independently verified.

## 1. Choose an extremal graph carefully

Suppose a counterexample exists. Take the smallest possible number n of vertices and fix one partition λ with a negative elementary coefficient at that order. Over **all** n-vertex claw-free and net-free graphs, minimize that coefficient and among minimizers maximize edge count. Call the resulting graph G. It is connected by multiplicativity on components and minimality of n. Do not impose connectedness, independence number, or a particular presentation on the set of competitors. A modification may change any of these parameters.

A homogeneous pair consists here of two disjoint nonempty cliques U,V such that every exterior vertex is independently complete or anticomplete to each. A crossing in their adjacency board consists of two rows and two columns forming a permutation matrix. Equivalently, the rows have incomparable neighborhoods on V.

**Proposed exclusion.** No homogeneous pair of G has a crossing. Let |U|=u≤v=|V| by interchanging the sides. Let D be the board of cross nonedges. Choose a uniform injection from U to V, and let r count its hits on D. Replace D by r entire rows and u−r empty rows. Take any choice of the r rows because U is a clique and has uniform relations to each exterior vertex.

For each coloring of the exterior and fixed eligible color sets on U,V, let k be their overlap. The number of compatible assignments on U,V is k!(u−k)!(v−k)! times the number of k-matchings of D. Indeed the shared colors must use a matching of nonedges. Every fixed k-matching has probability 1/(v)_k of being in the injection, where (v)_k is the falling factorial. The replacement board has binom(r,k)(v)_k matchings of size k. Thus the average of the new chromatic symmetric functions is X_G. Compare [Guay-Paquet, Prop. 4.1](https://arxiv.org/pdf/1306.2400#page=6) and [Crew et al., Corollaries 17 and 25 and pp.24–27](https://dspacemainprd01.lib.uwaterloo.ca/server/api/core/bitstreams/70a529ed-1895-4c96-a5e7-250c5587ef37/content).

A crossing guarantees a mixed column of D. Restrict to that one vertex of V, one vertex of U for each required status in that column, and the whole exterior. Rebuild both sides with true twins, cloning representatives within each status. The new graphs remain claw-free and net-free since neither forbidden graph has true twins. This is a hereditary-class argument only. Arbitrary twinning does not preserve e-positivity.

The expected number of missing cross edges after replacement is v E r = |D|. Swapping the images of the two witness rows on the crossing changes r, and either partial assignment extends to an injection. Thus some positive-probability outcome has more edges. Every positive-probability outcome must still attain the minimum coefficient by the average identity. Contradiction.

## 2. Extract a homogeneous pair from a crossing

Consider disjoint cliques U,V without assuming homogeneity. Join two rows of the U:V board if their neighborhoods in V are incomparable. If a crossing exists, let R be a nonsingleton connected component of that incomparability graph. Let C consist of columns mixed on R. Every row outside R is uniformly above all of R or below all of R in the inclusion order. It is comparable to every member, and the direction cannot switch across an incomparable edge. Hence it sees either all of C or none. Every column outside C is uniform on R by construction.

The columns of C are connected by incomparability of their restrictions to R. For an edge xy of the row graph, all columns distinguishing x,y belong to one component, since the two nonempty opposite differences are completely joined under incomparability. For consecutive edges xy,yz, the distinguishing sets intersect or they do not. In the latter case choose b seen by y but not x and d seen by y but not z. Then z sees b and x sees d, giving column incomparability. Every mixed column distinguishes along some path in R. This proves connectivity.

If no exterior vertex meets both U and V, a vertex distinguishing incomparable rows x,y, say adjacent to x only, makes a claw at x with leaves that vertex, y and a column seen by x but not y. The same holds for columns. Thus all exterior vertices are uniform on R and C, giving the forbidden homogeneous pair of §1. In particular every such interface is nested. For use below, the proof only requires that a distinguishing exterior vertex cannot also hit the chosen witness on the opposite side.

## 3. Exact dependency to extract from the graph literature

Read [Nobili–Sassano](https://arxiv.org/abs/1501.05851), especially the [revised text, pp.11–18](https://www.academia.edu/50223824/An_cal_O_n_sqrt_m_algorithm_for_the_weighted_stable_set_problem_in_claw_net_free_graphs_with_alpha_G_ge_4_). See Lemmas 4.3–4.4, Theorem 4.3 proof, Claims (iii), (iii.1)–(iii.4), (iv). Numbering and the stated algorithm differ by version. The following is the precise interface to rederive for a connected CN-free graph with α≥4. Check the canonical stable set hypotheses, starting from a maximum stable set maximizing the sum of degrees if appropriate. Cite the argument inside the proof, not just the abstract or theorem headline.

Seek a nonempty clique Q with its exterior neighborhood partitioned into nonempty cliques X,Y, in one of two cases.

- **Separated.** X and Y are anticomplete. In G−Q, the component containing X has all its distance layers from X cliques, and likewise for Y. The two components may coincide. This is the layering argument within Lemma 4.4. A component avoiding both X and Y would violate connectedness.
- **Crossed.** There is an X:Y edge. Put P = V(G) minus the closed neighborhood of Q. Then P is a clique, and for every X:Y edge xy no q in Q sees both ends and every p in P sees at least one end. Audit the all-edges quantifier in Claim (iii), including the exclusion of a triangle with Q. If p sees x but misses y, choose q in Q seeing x. Then y,p,q are independent neighbors of x, a contradiction. Thus both ends of every cross edge are complete to P.

If any of this extraction fails, flag the missing statement. The next arguments are conditional on this interface. The weaker fact that removal of one clique leaves at most two strips is insufficient by itself. Nor can one use arbitrary semi-homogeneous substitutions from a stable-set algorithm as color-preserving operations.

## 4. A common form for the two cases

A path or cycle of cliques here means a partition with edges allowed only within blocks and between consecutive blocks. For a cycle use at least four blocks. Allow one exceptional extra interface A:C across three consecutive blocks A,B,C. Every A:C edge has both endpoints complete to B. In a four-cycle with remaining block D, no A:C edge has a common neighbor in D. There is no other exceptional interface.

The crossed case has order Q,X,P,Y around the cycle, with A=X, B=P, C=Y. Here α≥4 and the four-clique cover force P nonempty. If separated and the two components differ, order the X layers in reverse, then Q, then the Y layers forwards. This is a path.

Suppose separated and the components coincide. Let Xᵢ and Yᵢ denote their distance layers in G−Q, starting with X₀=X, Y₀=Y. Let t=dist(X,Y)≥2. Since Y is a clique it lies in Xₜ∪Xₜ₊₁. Pick y in Y∩Xₜ and its last two predecessors x in Xₜ₋₁ and p in Xₜ₋₂ along a shortest path. Then x∈Y₁ and p∈Y₂. If z in Xₜ₊₁ lies outside Y, it cannot see Y since then it would lie in Y₁ but miss x. Its predecessor in Xₜ sees y because Xₜ is a clique, and lies outside Y since it sees z. Thus z is in Y₂ but misses p, impossible. All of Xₜ₊₁ lies in Y, and a further layer is impossible since a first vertex there would lie in Y₁ but miss x.

Order Q, X₀, …, Xₜ₋₁, B=Xₜ minus Y, C=Y around a circle, omitting empty B. For B nonempty the only skip is from A=Xₜ₋₁ to C. An endpoint in A touching C is in Y₁ and sees all B since B lies in Y₁. Its endpoint in C lies in Xₜ and sees B. The cycle has at least five blocks when the skip is present.

## 5. Nested interfaces force a circular order

Ordinary interfaces outside the exceptional triangle use §2. The only additional possible triangle among blocks would use D in the four-block case, and it is forbidden. Check the three special interfaces in either row direction.

- On A:B a row of A with a C neighbor is complete to B and cannot belong to an incomparable pair of A rows. If two B rows are incomparable, a vertex of C that hits a witness in A must see all of B and so cannot distinguish them. This also handles B:C after reversal.
- On A:C all rows of either side participating in a crossing have a skip neighbor and are complete to B. Thus B cannot distinguish such rows. A fourth-block vertex seeing a row and its witness would form a forbidden triangle. There are no other common exterior contacts.

Hence the homogeneous-pair contradiction applies if any board crosses. Every board is nested. Within an ordinary clique order vertices by decreasing preceding neighborhood and increasing following neighborhood. Simultaneous strict gains in both directions would give a claw on the smaller peer and the two difference witnesses, since the witnesses are nonadjacent. For B this still works because any two such witnesses in A,C miss the smaller peer in B and hence cannot form a skip edge. For D in a four-cycle use the absence of a common D neighbor of a skip edge.

In A sort by decreasing previous neighborhood, increasing B neighborhood and increasing C neighborhood. The latter two preferences are compatible since any C contact makes the B neighborhood full. Simultaneous strict gains in the previous and C neighborhoods give a claw, since a common previous neighbor on a skip edge is impossible. Reverse this argument for C. End blocks of a path use the available side only.

Each edge spans an interval of the order inducing a clique in at least one direction. For a skip edge use the arc through B. Later A vertices and earlier C vertices have the necessary cross adjacencies by nesting, and all of them see B. For an ordinary edge the earlier block contributes a suffix and the later block a prefix. All within-block edges are immediate.

To construct proper arcs, repeat the circular order periodically, giving each vertex index i a starting point i. Let rᵢ be the last index up to i+n−1 such that the interval from i through rᵢ is a clique. The sequence rᵢ is nondecreasing. Put the right endpoint strictly between rᵢ and rᵢ+1, breaking ties in increasing order periodically. Both endpoints advance in order. On the circle no arc contains another, and two meet precisely if one start lies in the other's arc. A linear clique order uses the analogous construction without wrapping. Apply [Vailaya, Theorem 21, p.15](https://arxiv.org/pdf/2609.33124#page=15) after verifying the exact proper circular arc convention. This would contradict a negative e coefficient.

**Scope.** Even if this argument passes, the extremal selection in §1 was over every CN-free graph of a given order. Some replacements can lower α. The resulting claim is that a smallest counterexample can be selected with α=3, using known positivity for α≤2. To claim an independent theorem for all connected graphs with α≥4 one would need a further closure argument, for instance preserving the clique template and optimizing on that template with no restriction on α.

## 6. What is left after the reduction

Write c_λ for the coefficient in X_G. For α≤3 compare the coefficient of a new color t cubed as in the master prompt. Every c_(a,b,c) with three positive parts reduces to smaller induced graphs. Thus in a smallest counterexample a two-part coefficient is negative.

For nonempty H let T(H) be the absolute linear coefficient in its chromatic polynomial and ρ(H)=T(H)/(|V(H)|−1)!. Disconnected H has T=0. For n=a+b and S a uniform a-subset, the remaining question has a probability-style normalization

    (1 + [a=b]) c_(a,b)(G) / n!
       = E[ρ(G[S]) ρ(G[V minus S])] − ρ(G).

To check the identity, expand X by spanning edge subsets using inclusion–exclusion. For p_n the two-part coefficient is (−1)^(n−2)n/(1+[a=b]). In p_a p_b it is (−1)^(n−2)ab. All other component types contribute zero. The alternating sum on connected spanning subgraphs is (−1)^(n−1)T(G). For two components the sum factors over the two induced graphs, dividing by two if equal sizes were double-counted. These signs give precisely the formula above.

Try to allocate unique-source orientations of G injectively to pairs of unique-source orientations of induced sides of the requested sizes. One way to view an ordered pair is to direct every cut edge into the b-side. Its unique source within that side reaches exactly that side. This suggests marked orientations and source-to-sink flips. A preliminary warning comes from the graph on 0,…,5 with edges 02,03,05,12,13,14,23. At b=2 the four source-flip classes have six unique-source orientations each, but the corresponding pair counts are 12,12,4,4. Verify this example before use. A separate inequality for each class appears too strong even though the global coefficient is 8.

The open work is the inequality for every CN-free graph with α=3, and the rigorous completion or replacement of the structural argument. No novelty or unconditional resolution is claimed here.

## 7. A possible strengthening to verify separately

To remove the dependence on other independence numbers, freeze any partition into the path or cycle template of §4, including the location of the possible skip. Optimize the chosen coefficient over all CN-free realizations of that template, allowing both disconnected graphs and changes in α. A crossing in one of the boards gives precisely the local homogeneous pair R,C of §2 as extended in §5. Every row and column participating in that smaller pair has both a present and a missing contact within the pair. Only that rectangle changes in the averaging argument.

- On A:B no A vertex in that rectangle has a skip neighbor because it is missing a B contact. The skip condition is preserved. Reverse for B:C.
- On A:C every participating vertex had a skip edge already and is therefore complete to B. Adding an edge there cannot create an A:C:D triangle in the four-block case. The supposed exterior D vertex would see the whole rectangle by homogeneity, hence an old edge.
- Changing A:D or C:D in a four-block cycle likewise cannot create a forbidden triangle. The opposite external vertex would already have formed one on an old edge. All other interfaces are unrestricted except for the CN condition, preserved in §1.

Thus the template appears closed under all the required averages. If verified, the extremal graph in this template has nested boards and admits the circular order. This could establish a stand-alone partial theorem for all connected CN-free graphs of independence number at least four, conditional on the graph structure and proper-arc inputs. It is a proposed derivation for independent review. It says nothing by itself about the independence-three bottleneck.

