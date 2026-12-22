# Adversarial audit of the Lean 4 statement of the Foley–Hoàng–Merkel conjecture

**The explicit proposition in `FinalStatement.lean`, lines 12–22, states the full conjecture.** I found no extra graph hypothesis or way to satisfy the coefficient condition with a spurious polynomial. The two qualifications concern weaker intermediate propositions in `Statement.lean` and missing definitions used in the alternative formulations.

## Scope and mathematical target

The conjecture asks whether every finite simple graph $G$ with no induced claw $K_{1,3}$ and no induced net has an e-positive chromatic symmetric function. A net consists of a triangle and three pairwise nonadjacent pendant vertices, one attached to each triangle vertex.

For $n$ vertices, the target is

$$
X_G=\sum_{\substack{\kappa:V\to\{1,2,\ldots\}\\
                    \kappa\text{ proper}}}
        \prod_{v\in V} x_{\kappa(v)}
    =\sum_{\lambda\vdash n}a_\lambda e_\lambda,
\qquad
e_\lambda=\prod_{r\in\lambda}e_r,
\qquad
a_\lambda\ge 0\quad\text{for every }\lambda.
$$

The audit concerns the meaning of the declarations in the two supplied files. It makes no claim about the validity of a proof of the conjecture. Line numbers are one-based, with blank lines counted. The appendix reproduces the explicit theorem and gives the source references.

| Check | Result |
|---|---|
| 1. `chromSym` | Correct for every finite number of variables, including zero |
| 2. `EPositive` | Equivalent to ordinary e-positivity, with a unique possible witness |
| 3. Claw and net | Exact edge sets |
| 4. `HasInduced` | Preserves and reflects adjacency |
| 5. Scope of the final theorem | Covers all finite simple graphs up to relabelling |
| 6. Vacuity | Consistent hypotheses and a genuinely restrictive conclusion |
| 7. Sanity theorems | Meaningful checks with limits described below |
| Imported `IsExpansion` | Its definition is absent from the attachments |

## 1. Does `chromSym` give the correct specialization?

**`Statement.lean`, lines 16–20. `FinalStatement.lean`, line 22.**

```lean
def chromSym {V : Type*} [Fintype V] [DecidableEq V] (N : ℕ) (G : SimpleGraph V) :
    MvPolynomial (Fin N) ℚ :=
  ∑ κ : V → Fin N, if ∀ u v, G.Adj u v → κ u ≠ κ v then ∏ v, X (κ v) else 0
```

The sum runs over every map from the vertices to the $N$ colours. The condition requires distinct colours on the endpoints of every edge. Each proper colouring contributes one monomial, and every improper colouring contributes zero. Different colourings giving the same monomial contribute with their correct multiplicities. There is no surjectivity condition.

`Fin N` labels colours from $0$ to $N-1$. Adding one to each index gives the textbook indexing. Setting all variables beyond $x_N$ to zero in the infinite-variable definition removes exactly the colourings that use a colour beyond $N$.

| Graph | Number of variables | Result |
|---|---:|---|
| Zero vertices | Any $N$, including zero | $1$ |
| Nonempty graph | $0$ | $0$ |
| Graph containing an edge | $1$ | $0$ |
| Edgeless graph on $n$ vertices | Any $N$ | $(x_1+\cdots+x_N)^n$ |

The first case uses the unique empty map and the empty product. The second uses the absence of maps from a nonempty type to `Fin 0`.

**Finding.** The definition is exactly the finite-variable specialization of $X_G$.

## 2. Could `EPositive` admit a false witness?

**`Statement.lean`, lines 22–26. `FinalStatement.lean`, lines 20–22.**

```lean
def EPositive {V : Type*} [Fintype V] [DecidableEq V] (G : SimpleGraph V) : Prop :=
  ∃ P : MvPolynomial ℕ ℚ, (∀ d, 0 ≤ P.coeff d) ∧
    ∀ N, aeval (fun j : ℕ => esymm (Fin N) ℚ (j + 1)) P = chromSym N G
```

The quantifier order is decisive. A **single polynomial** $P$ must work for **every** $N$. Mathlib's `MvPolynomial` has finite support, and each monomial involves only finitely many variables. The exponent vector `d : ℕ →₀ ℕ` records their multiplicities. The condition on `P.coeff d` ranges over every such vector. The map `aeval` substitutes $y_j\mapsto e_{j+1}$, and `esymm` is the sum of squarefree monomials of the indicated degree. See [references 1–3](#references).

### Proof that the witness must be the true expansion

Let $n$ be the number of vertices. Write the genuine elementary expansion, without assuming positivity, as

$$
X_G=\sum_{\lambda\vdash n}a_\lambda e_\lambda.
$$

Encode it by the finite formal polynomial

$$
Q(y_0,y_1,\ldots)=
\sum_{\lambda\vdash n}a_\lambda\prod_{r\in\lambda}y_{r-1}.
$$

Suppose $P$ satisfies the evaluation identities in the Lean definition. Choose $N\ge n$ sufficiently large that $j+1\le N$ for every $y_j$ occurring in $P$. This is possible because $P$ is finite. The same bound covers every variable in $Q$. Specializing to this $N$ gives

$$
P(e_1,\ldots,e_N)=Q(e_1,\ldots,e_N).
$$

The first $N$ elementary symmetric polynomials in $N$ variables are algebraically independent. The substitution is therefore injective on the ring containing both $P$ and $Q$. See [reference 4](#references).

There is also a direct check of injectivity. Under lexicographic order with $x_1>\cdots>x_N$, the leading monomial of $e_r$ is $x_1\cdots x_r$. The product $\prod_{r=1}^N e_r^{m_r}$ has leading exponents

$$
b_i=\sum_{r=i}^N m_r.
$$

These recover the multiplicities by $m_i=b_i-b_{i+1}$, setting $b_{N+1}=0$. Distinct products thus have distinct leading monomials. In a nonzero finite linear combination, the largest of those leading monomials cannot cancel.

It follows that **$P=Q$**, even without assuming positivity. Conversely, if all $a_\lambda$ are nonnegative, $Q$ is a valid witness at every $N$. The evaluation identities and the sign condition together are equivalent to ordinary e-positivity.

### Attempted loopholes

| Attempt | Why it fails |
|---|---|
| Choose a different witness for each $N$ | The existential quantifier for $P$ precedes the universal quantifier for $N$. |
| Hide terms using $e_{N+1}=0$ | This works at a fixed $N$. Increasing $N$ eventually reveals all variables in the witness. |
| Exploit relations among elementary generators | With sufficiently many variables, substitution on the relevant generators is injective. |
| Introduce infinitely many extra variables | Each particular multivariate polynomial uses only finitely many variables. |
| Conceal negative integer coefficients using rational coefficients | Uniqueness forces the same coefficients over $\mathbb Q$. |
| Choose $P=0$ for a graph with vertices | When $N\ge n$, an injective colouring exists, so the specialization is nonzero. |
| Exploit the graph with zero vertices | Its unique witness is $1$, corresponding to the empty partition. |
| Add a spurious constant term | At $N=0$ all positive-degree elementary generators vanish, so the identity fixes the constant term. |

For an edgeless graph on $n$ vertices the unique witness is $y_0^n$, including the case $n=0$. A small number of colours can make the chromatic symmetric polynomial vanish, but this cannot make the identity hold for every $N$.

### Inhomogeneous witnesses

Ordinary inhomogeneity is legitimate. For the three-vertex path,

$$
X_{P_3}=e_1e_2+3e_3,
\qquad P=y_0y_1+3y_2.
$$

The two monomials have ordinary degrees two and one. Both have weighted degree three when $\operatorname{wt}(y_j)=j+1$. In general, $P=Q$ forces every nonzero monomial to have weighted degree $n$. An ordinary homogeneity condition would incorrectly exclude this example.

**Finding.** No separate homogeneity, integrality or uniqueness condition is needed.

## 3. Are the claw and net defined exactly?

**`Statement.lean`, lines 37–47. `FinalStatement.lean`, lines 13–19.**

Mathlib's `SimpleGraph.fromRel_adj` gives

$$
\operatorname{Adj}(i,j)\iff i\ne j\land(R(i,j)\lor R(j,i)).
$$

It adds reverse orientations and discards loops. It adds no other edges. See [reference 5](#references).

| Pattern | Unordered edges | Degree sequence |
|---|---|---|
| Claw | $01,02,03$ | $(3,1,1,1)$ |
| Net | $01,12,02,03,14,25$ | $(3,3,3,1,1,1)$ |

Here $ij$ denotes the unordered pair of vertices $i,j$.

| Vertex | Claw neighbours | Net neighbours |
|---:|---|---|
| 0 | 1, 2, 3 | 1, 2, 3 |
| 1 | 0 | 0, 2, 4 |
| 2 | 0 | 0, 1, 5 |
| 3 | 0 | 0 |
| 4 | — | 1 |
| 5 | — | 2 |

The claw has one centre and three mutually nonadjacent leaves. The net has a triangle on vertices $0,1,2$. The three leaves $3,4,5$ have distinct parents and no edges to one another.

I extracted the edge lists from both files, compared both orientations in the unfolded theorem with the original lists, and checked all 16 ordered claw pairs and 36 ordered net pairs against the adjacency formulas on lines 83–86 of `Statement.lean`, including diagonal pairs.

**Finding.** The lists match exactly. Every ordered pair passed.

## 4. Does `HasInduced` require induced containment?

**`Statement.lean`, lines 49–55. `FinalStatement.lean`, lines 13–19 and 95–97.**

```lean
def HasInduced {W V : Type*} (H : SimpleGraph W) (G : SimpleGraph V) : Prop :=
  ∃ f : W → V, Function.Injective f ∧ ∀ i j, H.Adj i j ↔ G.Adj (f i) (f j)

def ClawFree {V : Type*} (G : SimpleGraph V) : Prop := ¬HasInduced claw G
def NetFree {V : Type*} (G : SimpleGraph V) : Prop := ¬HasInduced net G
```

Injectivity prevents identifying different pattern vertices. The forward direction of `↔` preserves every edge. The reverse direction rules out extra edges between image vertices. The quantifier covers every pair, so the map is an isomorphism onto the subgraph induced by its image.

Conversely, any isomorphism onto $G[S]$ gives such an injection by composing with the inclusion of $S$ into $V$. Edges to vertices outside $S$ are irrelevant.

For a distinguishing example, $K_4$ contains a claw as an ordinary subgraph. Its three candidate leaves are adjacent to one another, so the induced test correctly rejects that embedding and accepts $K_4$ as claw-free.

Mathlib's `IsIndContained` used in `fhm_textbook` is equivalent to the existence of an isomorphism onto a vertex-induced subgraph. See [reference 6](#references).

**Finding.** The definition expresses exactly induced containment.

## 5. Does the final theorem cover all finite simple graphs?

The two files contain several distinct propositions. Only one of them spells out both the graph conditions and the entire polynomial conclusion directly.

| Declaration | File and lines | Scope |
|---|---|---|
| `TheoremA` | `Statement.lean` 62–64 | Requires $\alpha(G)\le 3$ |
| `PCAPositive` | `Statement.lean` 67–68 | Applies to proper circular-arc graphs |
| `ConditionalMain` | `Statement.lean` 71–73 | Assumes `PCAPositive` |
| `fhm_unfolded` | `FinalStatement.lean` 12–22 | Full unconditional conjecture |
| `fhm_textbook` | `FinalStatement.lean` 75–78 | Arbitrary vertex universe, imported `IsExpansion` |
| `fhm_manuscript` | `FinalStatement.lean` 95–98 | Arbitrary vertex universe, imported `IsExpansion` |

### Confirmed scope differences

**`Statement.lean`, line 64.** The conclusion in `TheoremA` requires `AlphaLeThree G`. Lines 58–59 forbid four distinct pairwise nonadjacent vertices. Including diagonal pairs in that test is harmless because a simple graph has no loops. The edgeless graph on four vertices satisfies the two forbidden-subgraph conditions yet violates this extra condition. The seven-vertex path and eight-vertex cycle also lie outside this restricted statement.

**`Statement.lean`, line 72.** The premise `PCAPositive →` makes `ConditionalMain` conditional. This implication alone could hold vacuously if `PCAPositive` were false. The arc definitions on lines 28–35 appear in that separate proposition. They impose no restriction on `fhm_unfolded`.

**`FinalStatement.lean`, lines 12–22.** The explicit proposition has exactly two graph premises. It forbids the induced claw and the induced net. It has no independence-number bound, circular-arc condition or additional theorem assumption.

### Universes and typeclasses

**`FinalStatement.lean`, line 12.**

```lean
∀ (V : Type) [Fintype V] [DecidableEq V] (G : SimpleGraph V),
```

`Type` means `Type 0`. The declaration does not literally quantify over a vertex type in every higher universe. This affects which types can be supplied directly as arguments. It excludes no finite graph up to isomorphism, because `Fintype.equivFin` gives a bijection between any finite vertex type and `Fin n` for its cardinality $n$. See [references 7–8](#references).

Relabelling along this bijection preserves induced containment and transports proper colourings bijectively, preserving each monomial. The same polynomial witness therefore works for either labelling. The file addresses the transport explicitly.

- **Lines 55–71** state invariance of `chromSym` under graph isomorphism.
- **Lines 75–78** use `Type*` in the textbook formulation.
- **Lines 80–92** transport the graph to `Fin n`, pull back forbidden copies and transfer the polynomial identities.
- **Lines 95–98** use `Type*` in the manuscript formulation.

`[Fintype V]` supplies a complete finite enumeration of the vertices. `[DecidableEq V]` supplies equality decisions, which are available classically. There is no requirement for an algorithm deciding adjacency. No nonemptiness, connectedness or other structural assumption appears. The two arbitrary-universe statements require only `[Fintype V]` in their headers.

**Finding.** The explicit final theorem covers every finite simple graph up to relabelling.

## 6. Could the theorem hold vacuously?

The hypotheses are jointly satisfiable. I checked induced embeddings and independent sets in the following examples. Here $\alpha$ is the maximum size of an independent set.

| Graph | Claw-free | Net-free | $\alpha$ |
|---|---|---|---:|
| $K_3$ | Yes | Yes | 1 |
| Claw | No | Yes | 3 |
| Net | Yes | No | 3 |
| $P_7$ | Yes | Yes | 4 |
| $C_8$ | Yes | Yes | 4 |

The last two examples also confirm that the graph class extends beyond the independence bound in `TheoremA`.

The conclusion is genuinely restrictive. The following calculations independently test both forbidden graphs and the assertion in `FinalStatement.lean`, lines 104–108.

### The claw in two variables

The centre has one colour and all three leaves must have the other. Thus

$$
\begin{aligned}
X_{\mathrm{claw}}(x,y)
&=xy^3+x^3y\\
&=xy\big((x+y)^2-2xy\big)\\
&=e_1^2e_2-2e_2^2.
\end{aligned}
$$

Therefore $[e_{(2,2)}]X_{\mathrm{claw}}=-2$. The claw is net-free and violates e-positivity.

### The net in three variables

The triangle has six possible colourings. Each pendant vertex can use either colour other than its parent's colour. Hence

$$
\begin{aligned}
X_{\mathrm{net}}(x,y,z)
&=6xyz(x+y)(y+z)(z+x)\\
&=6e_3(e_1e_2-e_3)\\
&=6e_1e_2e_3-6e_3^2.
\end{aligned}
$$

Therefore $[e_{(3,3)}]X_{\mathrm{net}}=-6$. The net is claw-free and violates e-positivity.

These are exact coefficients of the full symmetric functions. Under specialization to $N$ variables, any product involving $e_r$ for $r>N$ vanishes. The products in the surviving generators are linearly independent, so the two displayed negative coefficients cannot be altered by omitted terms.

**Finding.** The hypotheses are consistent. Dropping either exclusion gives a false universal assertion.

## 7. What do the sanity theorems test?

### `Statement.lean`

| Lines | Declaration | Assessment |
|---|---|---|
| 77–78 | `claw_not_clawFree` | Checks self-containment by the identity map. Any pattern passes this test. |
| 80–81 | `net_not_netFree` | Checks the same property for the net. |
| 83 | `claw_adj_iff` | Characterizes all ordered pairs and checks the exact claw shape. |
| 85–86 | `net_adj_iff` | Characterizes every triangle and pendant adjacency. The use of `.val` makes the additions ordinary natural-number additions. |
| 89–94 | `K3_ok` | Valid consistency witness for the three hypotheses of `TheoremA`. Cardinality alone suffices for all three checks. |
| 97–106 | `claw_other` | The claw is net-free and has independence number at most three. Together with lines 77–78 this establishes independence of the claw exclusion from the other hypotheses. |
| 109–126 | `net_other` | The net is claw-free and has independence number at most three. Together with lines 80–81 this establishes independence of the net exclusion. |

The self-containment tests would survive an incorrect edge list. The full adjacency characterizations supply the missing shape checks. The examples on lines 97–126 concern independence of the hypotheses. The negative coefficients in section 6 separately establish that the exclusions are necessary for the positivity conclusion.

### `FinalStatement.lean`

| Lines | Declaration | Assessment |
|---|---|---|
| 24–37 | `XG_finite` | Valid finiteness claim for the displayed set of colourings with fixed exponent vector. |
| 39–53 | `epositive_iff` | States an equivalence with existence of a nonnegative expansion. The imported predicate remains uninspected. |
| 55–71 | `chromSym_iso` | Correct invariance under vertex relabelling. |
| 104–108 | `hyps_used` | Tests both universal assertions obtained by dropping one exclusion. Section 6 independently confirms both counterexamples. |
| 110–120 | `weak_net_false` | Correct for the intended six-vertex graph with one pendant edge deleted. The constructor `mk` is imported. |
| 122 | `C8_epos` | Direct application of `fhm` using `C8_ok`. Supplies no independent coefficient calculation. |
| 123 | `P7_epos` | Direct application of `fhm` using `P7_ok`, with the same limitation. |
| 125–138 | Inspection commands | Request types, axiom lists and definitions. Their outputs are absent. Line 133 requests the axioms of `C8_epos`. There is no corresponding request for `P7_epos`. |

### What `XG_finite` establishes

For a fixed exponent vector $d$, every colour used by a colouring contributing to $d$ lies in the finite support of $d$. The colouring is therefore determined by a map from the finite vertex set to that finite support. This proves that the displayed fibre is finite, including when the support is empty. Natural-number colours can be indexed starting at one by shifting each label by one. The theorem alone does not identify the omitted definition of `XG`.

### What the edge-deletion test establishes

On lines 110–120, the list given to `mk 6` deletes the edge $2$–$5$ and keeps vertex $5$. That leaves an isolated vertex. An injection from six vertices into the six-vertex net is surjective. The genuine net has no isolated vertex, so it cannot contain the modified graph as an induced subgraph. The net itself refutes the modified assertion.

Removing vertex $5$ altogether would give a different five-vertex pattern that the net does contain. The two six-vertex forbidden-pattern conditions are incomparable under induced containment, since neither six-vertex graph contains the other as an induced subgraph. The test concerns a specific edge-list change.

### Independent checks of the standard cycle and path

I independently computed the expansions of the conventional $C_8$ and $P_7$ using edge-subset inclusion–exclusion and Newton's identities. The test enumerated all $256$ subsets of the cycle's eight edges and all $64$ subsets of the path's six edges.

| Graph | Nonzero elementary coefficients | Negative coefficients |
|---|---:|---:|
| $C_8$ | 7 | 0 |
| $P_7$ | 8 | 0 |

For reproducibility, the complete nonzero coefficients are listed below. Each row gives the coefficient of the product indexed by the indicated partition. All omitted coefficients of the appropriate degree are zero.

| Partition of 8 | $C_8$ | Partition of 7 | $P_7$ |
|---|---:|---|---:|
| $(8)$ | 56 | $(7)$ | 7 |
| $(6,2)$ | 40 | $(6,1)$ | 5 |
| $(5,3)$ | 64 | $(5,2)$ | 13 |
| $(4,4)$ | 36 | $(4,3)$ | 17 |
| $(4,2,2)$ | 24 | $(4,2,1)$ | 6 |
| $(3,3,2)$ | 32 | $(3,3,1)$ | 4 |
| $(2,2,2,2)$ | 2 | $(3,2,2)$ | 11 |
| — | — | $(2,2,2,1)$ | 1 |

For each edge subset $A$, force the endpoints of each edge in $A$ to share a colour. Each connected component $C$ of $(V,A)$ then contributes a power sum $p_{\#C}$. Inclusion–exclusion gives

$$
X_G=\sum_{A\subseteq E}(-1)^{\#A}\prod_{C\in\operatorname{Comp}(V,A)}p_{\#C}.
$$

Expand each power sum by

$$
p_k=\sum_{i=1}^{k-1}(-1)^{i-1}e_i p_{k-i}+(-1)^{k-1}k e_k.
$$

The imported graph definitions are unavailable, so these checks apply to the conventional path and cycle. I could not confirm the exact graphs denoted by the Lean names `C8` and `P7`.

## 8. Remaining verification gap

**`FinalStatement.lean`, lines 1–4.**

```lean
import FHMFinal
import TheoremA.Sanity
import Bridge5
import DefTests
```

The definitions supplied by these imports are absent from the two attachments. The main limitation concerns `IsExpansion`, used on lines 41, 78 and 98. I could not independently inspect whether its index type ranges over exactly the required partitions, whether it constructs the correct elementary products, or whether it uses the intended infinite-variable chromatic symmetric function.

Lines 40–41 assert equivalence between `EPositive G` and the existence of a nonnegative expansion under that predicate. Lines 78 and 98 additionally assert a unique expansion and nonnegativity of every expansion. The existence requirement prevents the universal positivity clause from passing merely because there are no expansions. These clauses still depend on what `IsExpansion` means.

The assignment `:= fhm` at line 22 identifies the term used for the displayed theorem. The source declaration and printed type of the imported `FHM.fhm` are unavailable. The explicit proposition on lines 12–22 can nevertheless be assessed directly. It spells out the graph exclusions, colouring sum, coefficient signs and substitutions without using `IsExpansion`.

## Appendix A. Exact explicit theorem

The following is the complete declaration in `FinalStatement.lean`, lines 12–22, inside the `AuditFHM` namespace. The preceding line 10 opens `Classical` locally.

```lean
theorem fhm_unfolded : ∀ (V : Type) [Fintype V] [DecidableEq V] (G : SimpleGraph V),
    (¬∃ f : Fin 4 → V, Function.Injective f ∧ ∀ i j,
      (i ≠ j ∧ ((i, j) ∈ [((0 : Fin 4), (1 : Fin 4)), (0, 2), (0, 3)] ∨
        (j, i) ∈ [((0 : Fin 4), (1 : Fin 4)), (0, 2), (0, 3)])) ↔ G.Adj (f i) (f j)) →
    (¬∃ f : Fin 6 → V, Function.Injective f ∧ ∀ i j,
      (i ≠ j ∧ ((i, j) ∈ [((0 : Fin 6), (1 : Fin 6)), (1, 2), (0, 2), (0, 3), (1, 4), (2, 5)] ∨
        (j, i) ∈ [((0 : Fin 6), (1 : Fin 6)), (1, 2), (0, 2), (0, 3), (1, 4), (2, 5)])) ↔
          G.Adj (f i) (f j)) →
    ∃ P : MvPolynomial ℕ ℚ, (∀ d : ℕ →₀ ℕ, 0 ≤ P.coeff d) ∧ ∀ N : ℕ,
      MvPolynomial.aeval (fun j : ℕ => MvPolynomial.esymm (Fin N) ℚ (j + 1)) P =
        ∑ κ : V → Fin N, if ∀ u v, G.Adj u v → κ u ≠ κ v then ∏ v, MvPolynomial.X (κ v) else 0 := fhm
```

## Appendix B. Files reviewed

These SHA-256 digests identify the exact copies used for the line references.

| File | Lines | SHA-256 |
|---|---:|---|
| `Statement.lean` | 128 | `209bee660ad083022fc6cd57efc673cab3f4bb09a811a5eb4508e864765dbf56` |
| `FinalStatement.lean` | 138 | `b5b4f75a8f1e712b80142d55d170718af794141506d7b1d7db8d965c86d59b91` |

## References

The following public Lean and Mathlib documentation supports the library semantics used in this audit. The attachments do not specify a pinned Mathlib revision.

1. [Mathlib, multivariate polynomials](https://leanprover-community.github.io/mathlib4_docs/Mathlib/Algebra/MvPolynomial/Basic.html#MvPolynomial) — finitely supported polynomial and monomial representations.
2. [Mathlib, elementary symmetric polynomials](https://leanprover-community.github.io/mathlib4_docs/Mathlib/RingTheory/MvPolynomial/Symmetric/Defs.html#MvPolynomial.esymm) — squarefree monomial sum defining `esymm`.
3. [Mathlib, polynomial evaluation](https://leanprover-community.github.io/mathlib4_docs/Mathlib/Algebra/MvPolynomial/Eval.html#MvPolynomial.aeval_X) — substitution on generators by `aeval`.
4. [Mathlib, fundamental theorem of symmetric polynomials](https://leanprover-community.github.io/mathlib4_docs/Mathlib/RingTheory/MvPolynomial/Symmetric/FundamentalTheorem.html#MvPolynomial.esymmAlgHom_fin_injective) — injectivity and free generation by elementary symmetric polynomials.
5. [Mathlib, simple graph definitions](https://leanprover-community.github.io/mathlib4_docs/Mathlib/Combinatorics/SimpleGraph/Basic.html#SimpleGraph.fromRel_adj) — the exact adjacency rule for `fromRel` and the definition of `completeBipartiteGraph`.
6. [Mathlib, induced graph containment](https://leanprover-community.github.io/mathlib4_docs/Mathlib/Combinatorics/SimpleGraph/Copy.html#SimpleGraph.IsIndContained) — graph embeddings and equivalence with isomorphism onto an induced subgraph.
7. [Lean language reference, universes](https://lean-lang.org/doc/reference/latest/The-Type-System/Universes/) — meaning of `Type` and `Type 0`.
8. [Mathlib, finite types and equivalences with `Fin`](https://leanprover-community.github.io/mathlib4_docs/Mathlib/Data/Fintype/EquivFin.html#Fintype.equivFin) — the equivalence used for relabelling.

## Final assessment

Establishing the proposition displayed in `FinalStatement.lean`, lines 12–22, would establish the Foley–Hoàng–Merkel conjecture as stated. The restricted and conditional propositions in `Statement.lean`, lines 64 and 72, do not impose restrictions on that declaration. The missing imports limit independent verification of the alternative coefficient formulations. I found no discrepancy in the explicit proposition itself.

**Verdict: faithful with caveats.**
