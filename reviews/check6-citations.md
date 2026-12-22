# Check 6: external citations of manuscript/fhm-proof.tex

Scope: every external result, definition, conjecture, attribution and unproved "standard" fact in the 2182-line version of
`fhm-proof.tex` dated 22 December 2026. The correctness of the proof of Vailaya's Theorem 21 was out of scope.
Line numbers refer to that file. Sources were opened on 2026-12-22.

## Summary table

| # | item | source located? | exact statement quoted? | hypotheses met at each use? | verdict |
|---|---|---|---|---|---|
| 1 | [EXT V] Vailaya, Theorem 21 (statement) | yes: arXiv:2609.33124v3, TeX and PDF | yes | yes | OK (two optional clarifications) |
| 2 | [EXT V] bibliographic data | yes: arXiv listing | yes | n/a | OK |
| 3 | Definition of proper circular arc graph (l.128-142) against the preprint | yes: Definition 3 | yes | yes, including empty graph, twins, disconnected graphs | OK |
| 4 | Remark on the Lean statement (l.144-154) | yes: GitHub repository, commit 9c0f9ab | yes | yes, via Lemma `F:lem:bridge` | OK-with-correction (no repository, commit, file or theorem name given) |
| 5 | FHM conjecture: number and wording (l.66-67) | arXiv v1 yes; journal text not reachable | yes (arXiv v1) | see details | OK-with-correction |
| 6 | FHM bibliographic data (l.66-67) | arXiv listing and DOI redirect | yes | n/a | **WRONG** first author's initial; the rest OK |
| 7 | [EXT Sym] fundamental theorem of symmetric functions (l.77-86) | Macdonald not reachable; same theorem found in arXiv:1505.06940v1, Cor. 1.23 | not Macdonald's text; Dyckerhoff's quoted | yes, everywhere | statement OK (proved below); the number "(2.4)" is UNVERIFIABLE here |
| 8 | [EXT Sym] marking and list of uses (l.82-85) | n/a | n/a | n/a | OK-with-correction (untagged and unlisted uses) |
| 9 | "No other external theorem is used" (l.88) | n/a | n/a | n/a | OK-with-correction: one quoted formula in Example `B:ex:net` (l.2131-2132) |
| 10 | Power-sum expansion of X_G, "recall that" (l.2131) | Stanley 1995 not reachable; arXiv:math/9907076v1 proves it and names it Stanley's Theorem 2.5 | via secondary source | yes | OK-with-correction (uncited; not used in the proof) |
| 11 | Heaps attribution: Cartier-Foata, Viennot (l.544) | secondary: arXiv:1904.01262, Thm 2.4 | yes | not used | OK (no bibliographic entry) |
| 12 | Unique-sink attribution: Greene-Zaslavsky (l.544) | secondary: arXiv:math/9907078, Thm 1.2 = [GZ, Theorem 7.3] | yes | not used | OK (no bibliographic entry) |

No error was found that affects a step of the proof.

## Details

### 1-3. Vailaya, Theorem 21 and the definition

Stated: abstract (l.42-43), l.51, l.60, l.72-76. Used: l.1331 (hypothesis of Theorem B), **l.2060** (Case 1 of the proof of
Theorem B, the only real application), l.2170 (hypothesis of the main theorem), l.2177 (through Theorem B). Lines 2175 and
2177 state where it is and is not used. All uses in the body carry the tag.

Theorem 21 of v3, verbatim (number confirmed in the arXiv PDF):

> Let Γ = tr **G** be a proper circular arc graph on n vertices, where **G** = (G, (n+1, …, n+k), (1, …, k)) as in Lemma 6. For
> any N ∈ ℕ, X_Γ(x_1,…,x_N) = tr M_**G**^(N), which is e-positive. In particular, Γ is e-positive.

Lemma 6: "Every proper circular arc graph is tr **G** for some **G** = (G,(n+1,…,n+k),(1,…,k)), where G is a NUIG on [n+k] whose
first k and last k vertices form cliques." So the manuscript's "every proper circular arc graph is e-positive" is Theorem 21
together with Lemma 6. The introduction of v3 also says "every proper circular arc graph is e-positive (Theorem 21)".
Optional: write "Theorem 21 (with Lemma 6)".

Definition 3 of v3: "A *proper circular arc graph* is then the intersection graph of finitely many arcs of a circle, none of which
contains another." Comparison with Definition `F:def:pca`:

| point | preprint (paper text) | Lean statement | manuscript | effect |
|---|---|---|---|---|
| arcs | "arcs of a circle", open/closed not said | closed, length 0 ≤ ℓ < 1 | closed, 0 ≤ ℓ < 1 | every manuscript arc is an arc in the preprint's sense |
| length-0 arcs | not discussed | allowed | allowed; Part B can produce them (l(v)=0 when R(i)=i and ε_i=0) | harmless: Step 2 of Lemma `B:lem:pca-blow` thickens any representation to one with positive lengths |
| whole circle | not discussed | excluded | excluded | manuscript class is not larger, which is the safe direction |
| containment | "none … contains another" | u ≠ v implies not contained | the same | equal arcs for distinct vertices are forbidden in all three |
| twins | need two distinct arcs | the same | the twin's arc is a shifted copy (Lemma `B:lem:pca-blow`, Step 3) | met |
| disconnected graphs | no connectedness assumed | none assumed | none assumed; blow-ups may be disconnected (l.2060) | met |
| empty graph | "finitely many"; zero not discussed | vacuously true for an empty type | explicitly included | if the paper is read as n ≥ 1, X = 1 = e_∅ is e-positive directly |
| isomorphism | intersection graph, up to isomorphism | labelled vertex type | labelled | X_G is isomorphism invariant |

X_G is Definition 2 of the preprint: "X_G(x) = Σ_{κ proper} Π_{v∈V(G)} x_{κ(v)}", with [N] or ℕ as colours. This is the manuscript's
Definition `F:def:X`. The preprint has no numbered definition of e-positivity. Its introduction speaks of "nonnegative
coefficients in the elementary symmetric function basis", and the proof of Theorem 21 works over ℚ with nonnegative
coefficients. That agrees with Definition `F:def:epos`.

arXiv listing: author Aarush Vailaya; title "Proper circular arc graphs are $e$-positive"; v1 27 Sep 2026, v2 22 Oct 2026,
**v3 Mon, 26 Oct 2026 15:45:04 UTC**. As cited. v3 was the latest version on the listing.

### 4. The Lean remark (l.144-154)

The preprint says its "change-of-basis theorem, e-positivity results, and tableau formulas … have been formalized in Lean 4" and links
https://github.com/goombamaui/ProperCircularArcGraphs. At commit `9c0f9ab` (26 Oct 2026, "Manuscript v3 …") the repository's TeX file is
byte-identical to the arXiv v3 source. `comparator/Challenge.lean`, under the heading "Theorem 21":

```lean
theorem pca_epositive {V : Type*} [Fintype V] [DecidableEq V] (G : SimpleGraph V) (hG : IsPCA G) :
    ∃ P : MvPolynomial ℕ ℚ, (∀ d, 0 ≤ P.coeff d) ∧
      ∀ N, aeval (fun j : ℕ => esymm (Fin N) ℚ (j + 1)) P = chromSym N G
```

`IsPCA` asks for s, ℓ : V → ℝ with 0 ≤ ℓ v < 1, no containment for u ≠ v, and `G.Adj u v ↔ u ≠ v ∧ (…∩…).Nonempty`, using the
preimages in ℝ of the arcs. Containment and intersection of arcs in ℝ/ℤ are equivalent to the same statements for full preimages,
so this is Definition `F:def:pca`. The remark is accurate, including "P does not depend on N".

Correction: the remark should give the repository, commit, file and theorem name. The choice matters. The library theorem
`pca_graph_epositive` (Arcs.lean) is weaker in form, because its P depends on N; the single P is in the Challenge file and in
`pca_graph_epositive_infinite` (Infinite.lean). I read the Lean statements and did not build the project.

### 5-6. Foley, Hoàng, Merkel

arXiv:1808.03391v1 is the only arXiv version (10 Aug 2018). Section 4, checked in the PDF:

> **Definition 4.1.** A graph G is strongly e-positive if for all induced subgraphs H of G, H is e-positive.
> **Conjecture 4.2.** A graph is strongly e-positive if and only if it is (claw, net)-free.
> "The contrapositive of part of this conjecture is:" **Conjecture 4.3.** If G is not e-positive, then G contains an induced claw or an
> induced net.

The introduction also says of (claw, net)-free graphs: "We conjecture these graphs are e-positive."

* The conjecture is about claw-free **and** net-free graphs, uses induced subgraphs, and assumes no connectedness. This matches the
  hypotheses of Theorem `F:thm:main`.
* The main theorem's conclusion is, word for word, the contrapositive of Conjecture **4.3**. Conjecture 4.2 is a biconditional about
  *strong* e-positivity, so "The conjecture is Conjecture 4.2" is not exact. The two are equivalent, by an argument the manuscript
  omits: (⇐) the class is closed under induced subgraphs, so "every member is e-positive" gives strong e-positivity; (⇒) the claw and the
  net are not e-positive. The numbers needed are already in Section `A:sec:hyp`: c_(2,2)(claw) = −2 and c_(3,3)(net) = −6.
  arXiv:2010.14312 also describes the two forms as equivalent.
* Numbering: the manuscript puts "Conjecture 4.2" next to the *journal* reference, but 4.2 is the number in the *arXiv preprint*. The
  journal version appears to number its statements consecutively: arXiv:2010.14312 cites the journal version for "[2, Conjecture 23]",
  the twinning conjecture, which has no numbered counterpart in arXiv v1. So the journal version differs from arXiv v1 and very
  probably has no "4.2". The journal number of this conjecture could not be checked, because combinatorics.org is blocked.
* First author: the arXiv listing and title page give **Angèle M. Foley**. The manuscript's "J.~Foley" (l.66) is **wrong**. The other
  authors are Chính T. Hoàng and Owen D. Merkel.
* Journal data: doi.org/10.37236/8211 redirects to `…/eljc/article/view/v26i3p51`, which confirms volume 26, issue 3, P3.51. The reference
  list of arXiv:2010.14312 gives "Electron. J. Combin. 26 (2019), #P3.51".

Suggested text: "The conjecture is due to A. M. Foley, C. T. Hoàng and O. D. Merkel, *Classes of graphs with e-positive chromatic symmetric
function*, Electron. J. Combin. 26(3) (2019), P3.51, doi:10.37236/8211. In the preprint arXiv:1808.03391v1 it is Conjecture 4.3; the
equivalent Conjecture 4.2 says that a graph has all induced subgraphs e-positive if and only if it is claw-free and net-free. (The class is closed
under induced subgraphs, and the claw and the net are not e-positive, Section A:sec:hyp.)"

### 7-8. [EXT Sym], Macdonald I (2.4)

The book could not be opened. From memory, not from a source seen here, (2.4) reads "Λ = Z[e_1, e_2, …] and the e_r are algebraically independent
over Z", followed by the remark for finitely many variables. That agrees with the citation, but the number is unconfirmed.
Reachable equivalent: T. Dyckerhoff, *Higher categorical aspects of Hall algebras*, arXiv:1505.06940v1, **Corollary 1.23**: "The set {e_λ} forms a
Z-basis of Λ. In particular, the set {e_1, e_2, …} is algebraically independent and generates Λ as a ring so that Λ = Z[e_1, e_2, …] …
known as the fundamental theorem on symmetric functions."

Independent proof of exactly what the manuscript states, over ℚ:

1. *k variables.* In lexicographic order the leading monomial of e_1^{a_1}⋯e_k^{a_k} is x_1^{a_1+…+a_k} x_2^{a_2+…+a_k}⋯x_k^{a_k}, with coefficient 1.
   Different exponent vectors give different leading monomials, so e_1,…,e_k are algebraically independent. The leading exponent
   (b_1,…,b_k) of a symmetric polynomial f is weakly decreasing, so subtracting the matching multiple of e_1^{b_1−b_2}⋯e_k^{b_k} lowers it. This stops
   within a fixed degree, so the e_i generate. (It is the manuscript's proof of Lemma `A:lem:roots` with 3 replaced by k.)
2. *Infinitely many variables.* For N ≥ n, setting x_i = 0 for i > N maps the degree-n symmetric functions injectively to symmetric
   polynomials in N variables: each m_λ with |λ| = n maps to a non-zero m_λ, and these have disjoint supports. By (1), the e_λ with
   |λ| = n restrict to a basis of the image space. So they are a basis of the degree-n symmetric functions.

Including this half page would remove the dependency on an unreachable book.

Uses, and whether they satisfy the hypotheses:

| line | use | variables | tagged? | listed at l.82-85? | hypotheses |
|---|---|---|---|---|---|
| 126 | existence and uniqueness of c_λ(G) | infinite, ℚ | yes | yes | X_G has integer coefficients, is symmetric, homogeneous of degree n: met |
| 177-178 | independence of e_λ(x_1..x_N), \|λ\| = n | N ≥ n | yes | yes | all parts ≤ n ≤ N: met |
| 358-361 | linear independence of the e_λ | infinite | **no** | yes | met |
| 1501-1502 | c_λ is a well defined linear functional (Theorem `B:thm:avg`) | infinite | **no** | **no** | met |
| 2122 | "e_1 and e_2 remain algebraically independent" (Example `B:ex:claw`) | 2 variables | **no** | **no** | met |
| 2131 | homomorphism from Sym to ℚ[e_3,e_4] with prescribed values (Example `B:ex:net`) | infinite | **no** | **no** | needs independence and generation: met |

Lemma `A:lem:roots` proves the three-variable case, as claimed. The last two rows concern illustrative examples only.

### 9-10. Example `B:ex:net` (l.2131-2132)

"recall that by inclusion-exclusion … X_G = Σ_{F⊆E} (−1)^{|F|} Π_K p_{|K|}" is a theorem of Stanley (*A symmetric function generalization of the chromatic
polynomial of a graph*, Adv. Math. 111 (1995) 166-194, Theorem 2.5), and there is no citation. The original could not be opened. Gebhard and Sagan,
arXiv:math/9907076v1, prove Y_G = Σ_{S⊆E(G)} (−1)^{|S|} p_{π(S)} and add: "By letting the x_i commute, we get Stanley's Theorem 2.5 [12] as a
corollary." Direct proof: expand Π_{uv∈E}(1 − [κ(u)=κ(v)]) and sum over all maps κ; the term of F is the sum over κ constant on the
components of (V,F), which is Π_K p_{|K|}.

The second fact, Σ_{k≥1} (−1)^{k−1} p_k t^k/k = log Σ_{k≥0} e_k t^k, is the logarithm of Π_i (1 + x_i t). It is also uncited, and elementary.

All coefficients quoted in the examples were recomputed exactly, with new code that counts colourings by class sizes and inverts the e-to-m matrix:
c_(2,2)(claw) = −2; c_(3,3)(net) = −6; c_(2,2,1)(K_{1,4}) = −3; c_(4,3)(net with one extended leaf) = −2. All agree with the text. The graph H of Example
`B:ex:alpha` is e-positive, consistent with l.2152. As a check of the code, the X_G in the preprint's worked example
(16e_1e_5 + 20e_2e_4 + 12e_3² + 84e_6) was reproduced.

### 11-12. Attribution remark (l.544)

* Bernardi and Nadeau, arXiv:1904.01262, Theorem 2.4 (attributed to Viennot): H(x) = 1/T(−x) and P(x) = −ln T(−x), where H, T, P are the generating functions of
  heaps, trivial heaps and pyramids. They say the theory "takes its root in the work of Cartier and Foata, and has been popularized by Viennot".
  The multilinear parts are Lemmas `A:lem:inverse` and `A:lem:log`.
* Gebhard and Sagan, arXiv:math/9907078, Theorem 1.2, credited to Greene-Zaslavsky, Theorem 7.3: for every vertex v_0, |A(G,v_0)| = |a_1|, where a_1 is the linear coefficient
  of the chromatic polynomial. Hence the count does not depend on v_0, as in Lemma `A:lem:log`.

The attribution is accurate, and Section `A:sec:heaps` does prove what it uses. The names have no references; adding them would help a reader. The originals were
not opened.

## Unmarked dependencies

None is a gap. "Acceptable" means elementary enough for the intended reader without a citation.

| line(s) | fact | check | recommendation |
|---|---|---|---|
| 358 | a symmetric function is determined by its specialisations to x_1..x_N for all N | each monomial involves finitely many variables, so its coefficient is visible for large N; the coefficients found in Step 3 do not depend on N | acceptable |
| 304 | φ(log F) = log φ(F) | reason given in the text | acceptable |
| 478 | ∂(log J) = ∂J/J | differentiate −Σ(1−J)^k/k termwise: ∂J·Σ_{k≥1}(1−J)^{k−1} = ∂J/J; finitely many terms in each degree | acceptable; one clause would help |
| 562, 921 | −log Π(1−r_i t) = Σ p_d t^d/d | needs **log(FG) = log F + log G** for power series with constant term 1, which is never stated. Proof: d/dt of both sides agree by the previous row, and both constant terms are 0 (characteristic 0) | should be stated in one sentence |
| 472, 492-494 | Σ_{S⊆σ} (−1)^{\|S\|} = 0 for σ ≠ ∅ | (1−1)^{\|σ\|} | acceptable |
| 426 | a finite acyclic orientation has a sink | proved in the text | fine |
| 1126-1142 | conditional probabilities multiply; disjoint events sum to at most 1 | finite probability | acceptable |
| 1258 | p_3 = ε_1³ − 3ε_1ε_2 + 3ε_3 | checked symbolically | acceptable (example only) |
| 671, 1797 | a finite graph with degrees 1 or 2 is a union of paths and cycles; a connected graph with degrees ≤ 2 is a path or a cycle | standard: take a longest path | acceptable |
| 1365-1396 | disjoint compact sets have positive distance; a point off a closed set has positive distance from it | arcs are images of compact intervals | acceptable |
| proof of Prop. `B:prop:arc`, Steps 3-4 | a connected subset of a locally finite disjoint union of closed intervals lies in one of them | the gaps have positive length | acceptable |
| 2118 | a connected set meeting I and its complement contains a boundary point of I | general topology; the boundary of a proper closed arc is its end points | acceptable |
| proof of Thm. `B:thm:structure`, Step 3 | ℝ → ℝ/ℤ is injective on an open unit interval; an arc missing x lifts into (x̃, x̃+1) | connectedness | acceptable |
| 2131-2132 | power-sum expansion; Σ(−1)^{k−1}p_k t^k/k = log E(t) | see items 9-10 | cite Stanley 1995, Theorem 2.5, or add the one-line proof |

L.88 "No other external theorem is used" holds for the proofs of Theorems A, B and the main theorem. As written it also covers the examples, where row 2131-2132 is
an exception. The claim that no forbidden-subgraph characterisation of proper circular arc graphs is used is correct: Proposition `B:prop:arc` builds the arcs.

## Corrections recommended

1. L.66: "J. Foley" should be "A. M. Foley"; use "C. T. Hoàng", "O. D. Merkel".
2. L.66: cite Conjecture 4.3 (and the equivalent 4.2) of arXiv:1808.03391v1, do not attach that number to the journal version, and add the
   one-sentence equivalence.
3. L.82-85: tag or list the Part B uses of [EXT Sym] (Theorem `B:thm:avg`, Examples `B:ex:claw`, `B:ex:net`), tag l.359-361, or include the short proof above.
4. L.88 and l.2131: cite Stanley 1995, Theorem 2.5, or restrict the sentence at l.88 to the proofs.
5. L.144: give repository, commit `9c0f9ab`, file `comparator/Challenge.lean`, theorem `pca_epositive`.
6. L.304 or l.562: state log(FG) = log F + log G.
7. Optional: references for the attributions at l.544; "Theorem 21 (with Lemma 6)" at l.72.

## What could not be checked

* Macdonald's book: neither the wording nor the number (2.4).
* The journal text of Foley-Hoàng-Merkel (combinatorics.org blocked): the number and exact wording of the conjecture there. The year 2019 comes from a secondary reference list.
* The originals of Stanley 1995, Cartier-Foata 1969, Viennot and Greene-Zaslavsky; each was checked through an arXiv paper that quotes it.
* The Lean project was read, not compiled. The proof of Theorem 21 was not assessed.

## Reproduction

```
curl -sL https://arxiv.org/e-print/2609.33124v3 ; curl -sL https://arxiv.org/pdf/2609.33124v3 ; curl -sL https://arxiv.org/abs/2609.33124
curl -sL https://arxiv.org/pdf/1808.03391v1 | pdftotext -layout - - | grep -n "Conjecture 4"
curl -sIL https://doi.org/10.37236/8211 | grep -i location
git clone https://github.com/goombamaui/ProperCircularArcGraphs   # commit 9c0f9ab
```
The coefficient check was a scratch script (exact arithmetic) and is not stored in the repository.
