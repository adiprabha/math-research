# Bundle IV: Averaging, PCABlow, ReductionClass

All three components are proved, exactly as stated in `FHM/B/Components.lean`, without extra hypotheses.

| Component | Theorem | File | Status |
|---|---|---|---|
| `Averaging` | `FHM.averaging` | `FHM/B/Averaging.lean` | proved |
| `PCABlow` | `FHM.pcaBlow` | `FHM/B/PCABlow.lean` | proved |
| `ReductionClass` | `FHM.reductionClass` | `FHM/B/ReductionClass.lean` | proved |

```
'FHM.averaging' depends on axioms: [propext, Classical.choice, Quot.sound]
'FHM.pcaBlow' depends on axioms: [propext, Classical.choice, Quot.sound]
'FHM.reductionClass' depends on axioms: [propext, Classical.choice, Quot.sound]
```

The three files import together with `FHM.B.Assembly` without name clashes, and `conditionalMain_of_components`
accepts the three theorems as its first three arguments. `ReductionClass.lean` also imports `Reduction.lean`
(for `ClawFree.induce`, `NetFree.induce`).

## Deviations from the manuscript

* **Averaging.** Matchings are not counted. For a fixed injection `φ : A → B` and `bad τ = {a ∈ A | a ≁ τ (φ a)}` the file
  proves `∑_{τ ∈ Perm B} X_{split (bad τ)} = (#B)! X_J` (`sum_perm`); the weight of `s ⊆ A` is the share of `τ` with `bad τ = s`.
  `τ ∘ φ` is a uniformly random injection `A → B`, so these weights, grouped by `#s`, are the `w_k` of the manuscript.
  This proves the theorem by a different route; Steps 1-3 of the manuscript proof are not themselves formalized.
* **PCABlow.** No induction over twins: all copies are placed at once, `w ↦ [s - δ + δ r(w), s + ℓ + δ + δ r(w)]` with
  `r : W → [0,1]` injective. It is still thicken-then-shift. Compactness is replaced by an explicit distance (`sep`).
  Deleted vertices (outside the range of `π`) need no separate argument.
* **ReductionClass.** In part (c) the vertex in `A` is always replaced by `a₂` and the one in `B` by `b₁`, which removes the
  four-way case distinction. Only "α ≥ 4 is inherited" is proved, not `α(G') = α(G)`. Part (d) follows Step 5.

## Checks

Before the proof, the exact statement of `Averaging` (literal `splitPair`, these weights) was tested in Python on 600 random
pairs, `#A ≤ #B ≤ 3`, at most 6 vertices, including `A = ∅`, `B = ∅`, `#A = #B` and the empty graph, with `N ≤ 4`
(`N ≤ 3` above 5 vertices): no violation. `PCABlow` and `ReductionClass` were not tested numerically in this bundle.

## Manuscript

No error, gap or unclear step was found in B:thm:avg, B:lem:pca-sub, B:lem:pca-blow, or B:lem:reduction (b)-(d).
