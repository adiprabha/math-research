# Bundle II: C5Dom, LinkingGraph, CompareMixed, CompareOut, Between

All five components are proved, with no extra hypothesis. Lean 4.34.0, Mathlib 5ed2965. No `sorry`, `axiom`, `native_decide`,
`unsafe` or `implemented_by` in the files. Nothing stalled, and no statement was changed.

| Component | File | Theorem | Status |
|---|---|---|---|
| `Between` | `FHM/B/Between.lean` | `FHM.between` | proved |
| `CompareMixed` | `FHM/B/CompareMixed.lean` | `FHM.compareMixed` | proved |
| `CompareOut` | `FHM/B/CompareOut.lean` | `FHM.compareOut` | proved |
| `C5Dom` | `FHM/B/C5Dom.lean` | `FHM.c5Dom` | proved |
| `LinkingGraph` | `FHM/B/LinkingGraph.lean` | `FHM.linkingGraph` | proved |

One extra helper file: `FHM/B/TraceTools.lean` (imported by the first three). `LinkingGraph` imports `C5Dom` for
`exists_cut_edge`. Compile order: `TraceTools`, `Between`, `CompareMixed`, `CompareOut`, `C5Dom`, `LinkingGraph`.

## `#print axioms`

```
'FHM.c5Dom' depends on axioms: [propext, Classical.choice, Quot.sound]
'FHM.linkingGraph' depends on axioms: [propext, Classical.choice, Quot.sound]
'FHM.compareMixed' depends on axioms: [propext, Classical.choice, Quot.sound]
'FHM.compareOut' depends on axioms: [propext, Classical.choice, Quot.sound]
'FHM.between' depends on axioms: [propext, Classical.choice, Quot.sound]
```

Each theorem was also checked against its `def` with `example : FHM.X := FHM.x`, in a file that imports these files together with
every other `.olean` in the shared output folder at that time (06:30), so there was no name clash with those.

## Deviations from the manuscript's argument

* `C5Dom`: instead of a shortest path, an edge that leaves the set of vertices without neighbour in `H`. Otherwise the same.
* `LinkingGraph` Step 1: direct instead of by contradiction from a splitting `S = S' ∪ S''`. For fixed `s`, the set of vertices whose
  trace contains a member of `S` reachable from `s` in `L` is closed under adjacency, so it is all of `V`.
* `LinkingGraph` Step 3: the second kind is not restricted to the case `W_{st} = ∅` (not needed).
* `LinkingGraph` Step 4: "the `p_j` are distinct" is read off from `p_k ≁ q_j`, `p_j ∼ q_j`, not proved separately by traces.
* `CompareMixed`: the case `d + d' > 2` is excluded by the trace lemma (`tw_meet`, `tv_link`) case by case, not by arithmetic mod `2m`.
* `Between`, `CompareOut`: as in the manuscript.

## Remarks on the manuscript

No wrong step was found in the parts formalized here (T2, B:lem:linking, B:lem:compare Steps 1, 2, B:lem:interval Step 3).
Places where less is needed than is cited:
* B:lem:linking: `|S| ≥ 4` is used only for `S ≠ ∅` in the two statements proved here; `m ≥ 3` enters only in the path-or-cycle sentence.
* B:lem:compare Step 2, case `w ∼ w'`: only "every induced `C₄` is dominating" is used, not the full (T1).
* B:lem:interval Step 3 (3a): only the half of (T1) saying that an induced `C₄` avoids `S` is used.
* `m ≥ 4` (rather than `m ≥ 3`) is needed for `s_{i+3} ≠ s_i`: in Step 1 to exclude class distances 3 and 4, and in Step 2 for the
  vertex `s_{i+3}` far from the `C₄`. This agrees with the manuscript's tags.
