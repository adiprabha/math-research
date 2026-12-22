# Formalization of Part B: plan

Target: `FHM.ConditionalMain` (Theorem A is `FHM.theoremA`, already proved in `../TheoremA`), then
`FHM.fhm` from the external theorem on proper circular arc graphs. No `sorry`, no axioms, no `native_decide`.

## State after stage 1

| File | Content | Status |
|---|---|---|
| `FHM/B/Defs.lean` | all definitions | done |
| `FHM/B/Components.lean` | 14 closed statements `def X : Prop` | statements only, NOT proved |
| `FHM/B/Basics.lean` | `ClawFree.elim`, `NetFree.elim`, `IsC4.rot/refl`, `Far4.rot/refl`, `TV/TW` uniqueness, `add_one_ne … add_three_ne`, reflection of arrangements | proved |
| `FHM/B/Reduction.lean` | `EPositive.of_sum`, `EPositive.of_split`, `chromSym_mul`, `blow_id`, `blow_induce`, `HomPair.blow`, `split_blow`, `card_redSet_lt` | proved |
| `FHM/B/Structure.lean` | traces and arrangement (`arrangement_exists`), class function (`classModel_of_arrangement`), `isPCA_of_domC4`, from components | proved |
| `FHM/B/Assembly.lean` | `pca_or_crossing`, `theoremB`, `epositive_of_connected`, `conditionalMain_of_components` | proved |
| `final/FHMFinal.lean` | `pcaPositive : PCAPositive` from the third-party library; `fhm_of_conditionalMain` | proved |

"Proved" = compiles; axioms are at most `propext, Classical.choice, Quot.sound`.

## Components

One file per component. Import `FHM.B.Components` and `FHM.B.Basics`; do not edit `Defs`, `Components`, `Basics`,
`Assembly`. If a statement looks false, STOP and report a counterexample; do not change it.
Every statement begins `∀ (V : Type) [Fintype V] (G : SimpleGraph V)` or similar; `Components.lean` has the exact text.
Difficulty: 1 (short) to 5 (long).

| # | Name, file | Statement in words | Manuscript | Diff. |
|---|---|---|---|---|
| 1 | `Averaging`, `Averaging.lean` | for a homogeneous pair `A, B` with `#A ≤ #B` there are weights `w s ≥ 0`, `s ⊆ A`, sum 1, independent of `N`, with `chromSym N J = ∑ w s • chromSym N (splitPair J A B s)` | B:thm:avg | 3 |
| 2 | `PCABlow`, `PCABlow.lean` | `IsPCA G → IsPCA (blow G π)` for every map `π : W → V` | B:lem:pca-sub, B:lem:pca-blow | 3 |
| 3 | `ReductionClass`, `ReductionClass.lean` | `G.induce (redSet A B a₁ a₂ b₁)` is again in `Cls` | B:lem:reduction (b)(c)(d) | 2 |
| 4 | `C4Stable`, `C4Stable.lean` | claw-free; stable 4-set, no member far from the induced `C₄` ⇒ a member in each `Eᵢ` | B:lem:C4 Steps 1, 6 | 2–3 |
| 5 | `C4Sides`, `C4Sides.lean` (`theorem c4Sides (h : C4Stable) : C4Sides`) | non-dominating induced `C₄` ⇒ `E₁`, `E₂` not both non-empty (all `i` by rotation) | B:lem:C4 Steps 1–4, 7 | 3–4 |
| 6 | `ForcedClosure`, `ForcedClosure.lean` (`theorem forcedClosure (h : C4Sides) : ForcedClosure`) | non-dominating induced `C₄` ⇒ crossing homogeneous pair of cliques | B:lem:closure; B:lem:C4 Steps 1, 3 | 4 |
| 7 | `C5Dom`, `C5Dom.lean` | connected, claw-free, net-free ⇒ induced `C₅`s dominate | B:lem:tools (T2) | 2 |
| 8 | `LinkingGraph`, `LinkingGraph.lean` | linking graph on a maximum stable set is connected, degrees ≤ 2 | B:lem:linking | 3–4 |
| 9 | `PathOrCycle`, `PathOrCycle.lean` | connected, ≥ 3 vertices, degrees ≤ 2 ⇒ bijection from `ZMod n` with adjacent ⇒ consecutive | B:lem:linking, last sentence | 3 |
| 10 | `CompareMixed`, `CompareMixed.lean` | no `w⁺ ∈ N⁺(v)`, `w⁻ ∈ N⁻(v)` both missed by a classmate `u` | B:lem:compare Step 1 | 3 |
| 11 | `CompareOut`, `CompareOut.lean` | `N⁺` of classmates are nested | B:lem:compare Step 2 | 3 |
| 12 | `Between`, `Between.lean` | an edge skipping a class is adjacent to everything in that class | B:lem:interval Step 3 | 2 |
| 13 | `ClassesToOrder`, `ClassesToOrder.lean` | `ClassModel G M c → HasCyclicOrder G` | "The cyclic order", B:lem:edges, B:lem:interval Steps 1, 2 | 4 |
| 14 | `OrderToPCA`, `OrderToPCA.lean` | `HasCyclicOrder G → IsPCA G` | proof of B:prop:arc, Steps 1–5 | 4 |

Everything else in Part B used by the main theorem is already proved in `Reduction`, `Structure`, `Assembly`.
Not needed and not formalized: (a) ⇒ (c) ⇒ (b) of the structure theorem, and the examples.

### Dependencies

All 14 are independent of each other's proofs; 5 uses the statement of 4 and 6 the statement of 5, as hypotheses.
So all can be attacked at once. Suggested bundles for four agents:
* I: 4, 5, 6 (four-cycles).
* II: 7, 10, 11, 12, 8 (claw/net case analysis on traces).
* III: 13, 14 (cyclic order and arcs, the longest pieces); 9.
* IV: 1, 2, 3.

At the end create `FHM/Main.lean` with `theorem conditionalMain : ConditionalMain := conditionalMain_of_components …`,
argument order: `averaging pcaBlow reductionClass c4Stable c4Sides forcedClosure c5Dom linkingGraph pathOrCycle
compareMixed compareOut between classesToOrder orderToPCA`. Then `fhm := fhm_of_conditionalMain conditionalMain` in `final/`.

### Suggested approaches

1. **Averaging.** Do not count matchings. Proof that replaces Steps 1–4: let `q = #B`, fix an injection `φ₀ : A → B` (`#A ≤ #B`).
   Claim: `q! • X_J = ∑_{τ ∈ Perm B} X_{split J A B (bad τ)}`, `bad τ = {a ∈ A | ¬J.Adj a (τ (φ₀ a))}`.
   Call `κ : W → Fin N` *good* if it is proper on all edges of `J` other than those between `A` and `B` (this uses only pairs
   that `splitPair` does not change). Extend `τ` by the identity to `τ̂ : Perm W`. Left side: `q! X_J = ∑_τ ∑_κ [κ∘τ̂⁻¹ proper for J] x^κ`
   (reindex `κ`; the monomial is invariant). `κ∘τ̂⁻¹` is good iff `κ` is (`B` is a clique, and no outside vertex is mixed on `B`). For good
   `κ` the summand says: for all `a ∈ A, b ∈ B` with `κ a = κ b`, `¬J.Adj a (τ b)`. The right summand says: for all such
   `a, b`, `¬J.Adj a (τ (φ₀ a))`. `κ` is injective on the cliques `A` and `B`, so `a ↦ b` is an injection on a subset
   `A₀ ⊆ A`; choose `σ ∈ Perm B` with `σ (φ₀ a) = b` for `a ∈ A₀` (extend the partial bijection, e.g. `Equiv.extendSubtype`)
   and substitute `τ ↦ τ ∘ σ⁻¹`. So for fixed `κ` both sums over `τ` agree. Finally group by `bad τ`: `w s = #{τ | bad τ = s}/q!`.
   Checked numerically on 60 random pairs. If `A = ∅` then `split = J`; no special case is needed.
2. **PCABlow.** No induction over twins. Put all copies in at once with one parameter: take an injective `r : W → [0,1]` and
   `δ > 0`, and let `s' w = s (π w) - δ + δ * r w`, `ℓ' w = ℓ (π w) + 2δ`. Then `I_{πw} ⊆ I'_w ⊆ (I_{πw} thickened by 2δ)`.
   Finitely many conditions: `ℓ v + 3δ < 1`; for `u ≠ v` some `x ∈ I_u` at distance `> 2δ` from `I_v`; for disjoint
   `I_u, I_v` distance `> 4δ`. Copies of the same `v` have equal length and are shifted by `0 < d ≤ δ`, with
   `d ≤ ℓ'` and `d + ℓ' < 1`: they meet, and neither contains the other. `arcLift` is a closed, 1-periodic subset of `ℝ`; for disjointness use compactness of `Icc`.
   Vertices outside the range of `π` play no role (so B:lem:pca-sub is included).
3. **ReductionClass.** Claw/net: `ClawFree.induce`, `NetFree.induce` (Reduction.lean). Connected: map walks by
   `θ` (`A ↦ a₁`, `B ↦ b₁`, identity elsewhere), using `Relation.ReflTransGen` or `Reachable` induction; `a₂ ∼ a₁`. Independence: from
   an injective stable `f : Fin 4 → V`; at most one value in `A`, at most one in `B`; replace `a ↦ a₂` if some value is in `B`, else `a₁`; `b ↦ b₁`.
4. **C4Stable.** Per `k` the four bits `Adj (f k) cᵢ`. From claw-freeness: (i) for each `i`, no three `f k` are adjacent to `cᵢ`; (ii) a vertex off the cycle
   with a neighbour on it has two consecutive ones. If `f k = cᵢ` its bits are known. Then a finite check over `Fin 4 → (Bool^4)`; either by hand as in Step 6 or `decide +kernel` on a pruned statement.
5. **C4Sides.** (7a) for one pair of neighbouring sides, then rotate/reflect. Avoid the set `J`: from `x ∈ E₁, y ∈ E₂` and (7a), a `z` with
   a neighbour in any `Eᵢ` is adjacent to all of `E₁ ∪ E₂` (one or two applications), then to all `E_j`. (7c) by connectedness of `G`: the set `C ∪ D ∪ E ∪ Z₁` is closed under adjacency.
   (7e): all four members of the stable set in `C ∪ D` or `Z`, contradiction by Step 4; otherwise `C4Stable` gives `e₁, e₂, e₃` and the claw `(z; e₁, e₂, e₃)`.
6. **ForcedClosure.** Start: `G` connected and `Far4 z` give an edge `z ∼ x`, `Far4 z`, `¬Far4 x`; `x` is off the cycle, and by claw-freeness its
   neighbours on the cycle are one side; rotate. Replace (J2) by the cut property that is actually used: *for every `P ⊆ B` with `P` and `B \ P` non-empty there are incomparable
   `b₁ ∈ P`, `b₂ ∈ B \ P`* (and the same for `A`). It is preserved when `u`, incomparable to some old vertex, is added. State "incomparable" with witnesses:
   `∃ a₁ a₂ ∈ A, a₁∼b₁, a₂∼b₂, a₁≁b₂, a₂≁b₁`. Take a pair with maximal `#A + #B` satisfying the invariants, or induct on `card V - #A - #B`.
7. **C5Dom.** If some vertex has no neighbour on the cycle, connectedness gives `z' ∼ y` with `z'` far and `y` not far. Then 2⁵ patterns of `y`: each gives a claw or a net.
8. **LinkingGraph.** First: every `v` has one or two members of `S` in `N[v]`; disjoint traces of adjacent vertices are singletons (similar code is in `arrangement_exists`). Then Steps 1–6.
   State a lemma for the six vertices `p_j, q_j` with the final four-way case split; the "two" and "one" cases need all three choices, so prove them for one labelling and permute.
9. **PathOrCycle.** For example: take a path of maximum length in `L`; by degree ≤ 2 and maximality no vertex off the path is adjacent to it, so it is spanning; inner vertices have only their path
   neighbours, the ends can only be joined to each other. Number the path by `ZMod n`.
10. **CompareMixed**, 11. **CompareOut**, 12. **Between.** Unfold `Ahead`; `TV`/`TW` decide `Near _ (s j)` for every `j`. Obtain `s i, s (i+1), …` distinct from `add_one_ne`, `add_two_ne`, `add_three_ne` and `Arrangement.inj`.
   In 10 and 11, `u` and `v` have the same trace and are adjacent (`clique`). Contradictions: `claw.elim`, `net.elim`, `avoid` (a `C₄` through some `s i`), `dom4`/`dom5` with a far `s j`.
   In 10, `w⁺ ∼ w⁻` with class distance 3 or 4 has to be excluded by `link` and `trace` (this is where `4 ≤ m` enters).
13. **ClassesToOrder.** `n = card V`. Order `V` lexicographically by (`(c v).val`, `#N⁺(v) - #N⁻(v)`, an arbitrary numbering); in one class `u ⪯ v`
    implies key(u) ≤ key(v), and by totality key(u) ≤ key(v) implies `u ⪯ v` (equal keys force `N⁺`, `N⁻` equal). Take `e : Fin n ≃ V` monotone; `v i = e (i mod n)`,
    `γ i = (c (v i)).val + M * (i / n)`, `T i j := i < j ∧ γ j - γ i ≤ 2 ∧ G.Adj (v i) (v j)`. Isolate the lemma: `γ` monotone, `γ (i+n) = γ i + M`, `(γ i : ZMod M) = c (v i)`, and `i < j`, `γ i = γ j` ⇒ `Below`.
14. **OrderToPCA.** Exactly Steps 1–5: `R i` = largest `j ≤ i + n` with `j = i ∨ T i j`; `g i = R i + (i - f i)/(n+1)`. Any `g : ℤ → ℝ` with `R i ≤ g i < R i + 1`, `g` strictly increasing,
    `g (i+n) = g i + n` will do. Then `arcLift (i/n) ((g i - i)/n)` is the union of `[i + kn, g (i + kn)]/n`.

## Deviations from the manuscript, and why they suffice

* **Blow-ups along a map.** `blow G π` with `π : W → V` replaces `G^(μ)`; `μ v = #π⁻¹{v}` (multiplicity 0 = not in the range). Every blow-up is of this form, and `blow G id = G`. The vertex type `W` stays
  fixed in the whole induction and only `π` changes, so no graph isomorphisms are needed: `split_blow` is an equality of graphs on `W`. `W` may be empty.
* **Averaging over subsets.** The weights sit on subsets `s ⊆ A` instead of sizes `k`. The component gives sum 1, which the assembly does not use.
* **The pair is swapped** (`HomPair.symm`, `Crossing.symm`) instead of defining `G''`.
* **`α`** is always `¬AlphaLeThree`, from the statement of Theorem A. `α(G') = α(G)` is replaced by "`α ≥ 4` is inherited", which is all the induction uses. Connectedness is `SimpleGraph.Connected` (includes non-empty).
* **C4 lemma split**: only the parts that are used are stated. "Type I ⇒ `Z` is joined to some `Eᵢ`" follows from connectedness and claw-freeness alone and belongs to component 6. `|P| > 4` is not needed: apply the statement to 4-subsets.
* **`Far4`, `Side`, `DomC4`, `DomC5`** carry no "`v` off the cycle" clause; this is automatic for `Side` and `Far4` on an induced cycle, and cycle vertices have neighbours on the cycle.
* **Linking graph**: "`s, t` both in `N[v]`" replaces `W_{st} ≠ ∅`; for claw-free `G` these are equivalent.
* **Numbering** by `s : ZMod m → V`; `TV s i`, `TW s i` are the classes `V_i`, `W_{i,i+1}`; `K_c` is `c v = 2i` or `2i + 1` in `ZMod (2m)` (manuscript: `2i-1`, `2i`), only a shift.
* **`Arrangement`** also records `DomC4`, (T1), (T2), so components 10–12 need no connectedness or maximality. (T1) is stated for the first corner; rotate for the others.
* **Step 3 of B:lem:compare** is derived from Step 2 by `Arrangement.refl` (done).
* **Cyclic order**: `HasCyclicOrder` packages `v`, `→` and B:lem:edges, B:lem:interval; `ClassModel` packages B:eq:dist, B:lem:compare and Step 3 of B:lem:interval.
* **Main theorem**: Theorem A is applied to all graphs with `α ≤ 3`; the others are split at one component (`EPositive.of_split`), by induction on the number of vertices.

## Building

```
cd lean/FHM && lake exe cache get && lake build      # conditional part; TheoremA is a path dependency
cd lean/FHM/final && lake update && lake build       # needs network for the third-party library
```
Fast single-file loop on this machine: `/tmp/claude-0/s/469761105518/scratchpad/h/leanB/c.sh FHM/B/Averaging` (writes the `.olean` to
`…/leanB/out`, about 5–10 s for the present files). To avoid clashes keep file names as in the table. Run one Lean process per agent.

## Numerical test of the statements

Literal Python translations, on 15,558 random connected claw-free net-free graphs with `α ≥ 4`, 7–11 vertices (perturbed proper circular arc
graphs): no violation. Number of instances: Between 58,563; CompareMixed and CompareOut 385,842 each; LinkingGraph 50,627; PathOrCycle 49,416;
C4Sides 2,856; C5Dom 356; ForcedClosure and ReductionClass 299 each; C4Stable only 32. Averaging: 60 random pairs, at most 6 vertices, 4 colours.
NOT tested: PCABlow, ClassesToOrder, OrderToPCA. This tests the wording of the statements; it proves nothing.
