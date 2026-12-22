# Problem

**Foley–Hoàng–Merkel conjecture.**

For a finite simple graph $G$, the chromatic symmetric function is
$$X_G = \sum_{\kappa} \prod_{v \in V(G)} x_{\kappa(v)},$$
summed over proper colorings $\kappa : V(G) \to \mathbb{Z}_{>0}$.

$G$ is **$e$-positive** if, writing $X_G = \sum_{\lambda \vdash |V(G)|} c_\lambda e_\lambda$ in the elementary symmetric basis, every $c_\lambda \ge 0$.

The **claw** is $K_{1,3}$. The **net** is a triangle with one pendant leaf attached to each of its three vertices.

**Conjecture.** Every graph with no induced claw and no induced net is $e$-positive.

**Goal.** Prove or disprove.

## Done means
- A complete proof, with every lemma independently reviewed per CLAUDE.md, or
- An explicit claw-free, net-free graph with a negative $e$-coefficient, verified by exact computation.

## Priority warning
Check for prior resolution before starting and before announcing any result.
