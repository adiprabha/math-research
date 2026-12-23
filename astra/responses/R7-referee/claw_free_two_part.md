# The coefficient of \(e_{(n-2,2)}\) for claw-free graphs

**An independent argument accompanying the referee check.** This note makes no claim of priority.

**Claim.** If \(G\) is a finite simple claw-free graph on \(n\ge4\) vertices, then
\[
[e_{(n-2,2)}]X_G\ge0.
\]
There is no condition on the independence number, and induced nets are allowed.

## Reduction to acyclic orientations

Write \(A(H)\) for the number of acyclic orientations of \(H\) with a unique sink, allowing the sink to be any vertex. We first show that for every graph of order \(n\ge4\),
\[
(1+\mathbf 1_{n=4})[e_{(n-2,2)}]X_G
=2\sum_{\{x,y\}\in E(G)} A(G-\{x,y\})-A(G). \tag{1}
\]

Use the substitution \(e_j\mapsto\sum_{S\text{ stable},\,|S|=j}z^S\) for **all** \(j\), working modulo \(z_v^2=0\). Write \(f^G\) for the image of a symmetric function \(f\). The dual Cauchy identity, followed by extracting the coefficient of \(z^{V(G)}\), gives
\([e_\lambda]X_G=[z^{V(G)}]m_\lambda^G\). Indeed, each colour chooses a stable set, and the vertex monomial forces each vertex to occur once. On a subset \(S\) of size \(j\), the same identity for \(m_{(j)}=p_j\) and Stanley's sink theorem give \([z^S]p_j^G=A(G[S])\). In particular a two-element subset contributes 2 if it is an edge and 0 otherwise. Now use
\[
p_{n-2}p_2-p_n=(1+\mathbf 1_{n=4})m_{(n-2,2)}.
\]
The factor 2 on the right when \(n=4\) accounts for the two orders of distinct indices. This proves (1).

## Counting marked orientations

The positive term in (1) counts records \((x,y,R)\) consisting of an **ordered** edge \(xy\) and a unique-sink acyclic orientation \(R\) of the graph remaining after deleting \(x,y\). We show that there are at least \(A(G)\) records.

For a unique-sink acyclic orientation \(O\) of \(G\), mark every vertex whose only incoming edge comes from a source. Let \(l(O)\) be the number of marks.

The records with \(\deg_G(y)>1\) are in bijection with pairs \((O,y)\) where \(y\) is marked. Given the record, orient \(x\to y\), direct all edges from these two vertices to the remainder, and keep \(R\). This is acyclic. Both added vertices have an outgoing edge, so the unique sink persists. Conversely, for a marked \(y\), its sole predecessor \(x\) is a source. The vertex \(y\) cannot be the sink. Otherwise all vertices would have to reach it through the source \(x\), impossible for \(n\ge4\). Deleting \(x,y\) preserves the outdegrees of all remaining vertices and recovers the record.

Reserve one of these records for each orientation that has at least one mark. For each orientation \(O\) with no marks, choose a source \(y\) in the orientation left after deleting all original sources. Break ties by any fixed vertex order. Such a vertex exists since the orientation has a unique sink and \(n\ge4\).

All incoming neighbours of \(y\) in \(O\) are sources. There is at least one since \(y\) was not originally a source. There are at most two since sources are independent and \(G\) is claw-free. There cannot be just one since \(O\) has no marks. Denote the two by \(a,b\). The vertex \(y\) is not the sink, since then every vertex would have to be among \(a,b,y\). Take an outgoing neighbour \(c\) of \(y\). At most one of \(a,b\) is pendant, since otherwise \(a,b,c\) are three independent neighbours of \(y\).

### Neither predecessor is pendant

Reverse \(a\to y\) and \(b\to y\). The result \(O'\) is acyclic because \(y\) is now a source. The vertices \(a,b\) each retain an outgoing edge, so the unique sink persists. Both are now marked with sole predecessor \(y\).

Given \(O'\) and \(y\), the two reversed edges are determined. Indeed, all the marked vertices having the same predecessor are pairwise nonadjacent, so at most two can have that predecessor. Hence the number of preimages of any fixed \(O'\) is at most \(\lfloor l(O')/2\rfloor\). Whenever there is a preimage, \(l(O')\ge2\) and
\[
\lfloor l(O')/2\rfloor\le l(O')-1.
\]
There are enough unreserved records for all these preimages.

### One predecessor is pendant

Say \(a\) is pendant. Use the record \((y,a,O|_{G-\{y,a\}})\). The restriction has a unique sink since only \(b\) can lose an outgoing edge among the remaining vertices, and it retains another. The record is outside the previous pool because its second vertex is pendant.

The vertex \(b\) is the unique source of the restriction adjacent to \(y\). A second such source would be independent of \(b\) and of the pendant \(a\), giving a claw at \(y\). Thus the record recovers \(b\), the two incoming edges at \(y\), and every other edge incident to \(y\), all of which point out. This proves injectivity in the pendant case.

The records cover all orientations counted by \(A(G)\), proving (1) has nonnegative right-hand side. If \(G\) is disconnected then \(A(G)=0\) and the conclusion also follows immediately. \(\square\)

## Background used in the reduction

- Richard P. Stanley, [Graph Colorings and Related Symmetric Functions: Ideas and Applications](https://math.mit.edu/~rstan/papers/taor.pdf), Proposition 2.1 and the proof of Corollary 2.2(b), for the graph substitution.
- Richard P. Stanley, [A Symmetric Function Generalization of the Chromatic Polynomial of a Graph](https://math.mit.edu/~rstan/pubs/pubfiles/100.pdf), Theorem 3.3, for the sink interpretation.
