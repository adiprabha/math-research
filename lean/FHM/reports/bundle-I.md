# Bundle I: four-cycles

| Component | Theorem | File | Status |
|---|---|---|---|
| `C4Stable` | `FHM.c4Stable : C4Stable` | `FHM/B/C4Stable.lean` | proved, no hypothesis |
| `C4Sides` | `FHM.c4Sides (hS : C4Stable) : C4Sides` | `FHM/B/C4Sides.lean` | proved from `C4Stable` |
| `ForcedClosure` | `FHM.forcedClosure (hS : C4Sides) : ForcedClosure` | `FHM/B/ForcedClosure.lean` | proved from `C4Sides` |

The composition `forcedClosure (c4Sides c4Stable) : ForcedClosure` was compiled as well, so all three hold without
hypotheses. The files were compiled one at a time with `c.sh`, not with `lake build`. No `sorry`, `axiom`,
`native_decide`, `unsafe`; no gaps.

## `#print axioms`

```
'FHM.c4Stable' depends on axioms: [propext, Classical.choice, Quot.sound]
'FHM.c4Sides' depends on axioms: [propext, Classical.choice, Quot.sound]
'FHM.forcedClosure' depends on axioms: [propext, Classical.choice, Quot.sound]
'all3' depends on axioms: [propext, Classical.choice, Quot.sound]     (the composition, scratch file)
```

## Deviations from the manuscript

* B:lem:C4 Step 6: the three cases for `P ∩ C` are replaced by one count that includes vertices on the cycle. Each row
  is at least 2 and each column at most 2, so all are equal to 2; a cycle vertex in `P` would have column 0. Then `c₁` has two
  neighbours in `P`, each in `E₁` or `E₄`, and not both in `E₄` (Step 2).
* Step 4: the same count for three vertices.
* Step 7b: no connectedness argument for the index set `J`; from `x ∈ E₁`, `y ∈ E₂` every case takes at most three uses of (7a).
* Step 7c: instead of an edge between `Z₀` and `Z₁`, induction along a walk from `c₁` with the property "far implies adjacent to `x`".
* Step 7d is used only for the members of the stable set.
* B:lem:closure, (J2): connectedness of the incomparability graphs is replaced by the cut property used in Step 4 (every
  partition of `A`, or of `B`, into two non-empty parts is crossed by an incomparable pair).
* (J1): `x, z ∉ A ∪ B` is not recorded; the distinctness facts needed follow from adjacencies.
* Start of the closure: the edge between a far vertex and a side is obtained from connectedness, Step 1 and Step 3, not from type I.
* In the key fact, type I is used only as "`E₁, E₂` are not both non-empty", for the cycle and its rotation by three.

## Remarks on the manuscript

No step used here was found wrong or unclear. Stronger than needed: Step 6 for `|P| > 4`, connectedness in (J2).
Net-freeness and `α ≥ 4` enter `ForcedClosure` only through `C4Sides`.
Not formalized, because no component states it: the full (I)/(II) alternative of B:lem:C4 (`α(G) = 4`, `Z = ∅` in type II).
