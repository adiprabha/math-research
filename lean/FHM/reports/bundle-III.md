# Bundle III: OrderToPCA, ClassesToOrder, PathOrCycle

All three components are proved, unconditionally, with the exact statements of `FHM/B/Components.lean`.
No `sorry`, `axiom`, `native_decide`, `unsafe`, `implemented_by`. No other file was edited.

| Component | File | Theorem | Status |
|---|---|---|---|
| `OrderToPCA` | `FHM/B/OrderToPCA.lean` | `FHM.orderToPCA : OrderToPCA` | proved |
| `ClassesToOrder` | `FHM/B/ClassesToOrder.lean` | `FHM.classesToOrder : ClassesToOrder` | proved |
| `PathOrCycle` | `FHM/B/PathOrCycle.lean` | `FHM.pathOrCycle : PathOrCycle` | proved |

`#print axioms` (last line of each file):
```
'FHM.orderToPCA' depends on axioms: [propext, Classical.choice, Quot.sound]
'FHM.classesToOrder' depends on axioms: [propext, Classical.choice, Quot.sound]
'FHM.pathOrCycle' depends on axioms: [propext, Classical.choice, Quot.sound]
```
Compiled one file at a time with `c.sh`; no `lake build` was run.

## Numerical test before proving (Python, exact fractions; no violation)

* `OrderToPCA`: 3,000 random cyclic orders, n = 1 to 9 (n = 1, 2 included), generated from a random reach function.
* `ClassesToOrder`: 4,000 random class models, 1 to 9 vertices, M = 8, 9, 10, empty classes allowed. The order built in the
  proof was checked against all clauses of `HasCyclicOrder`, and the resulting arcs against `IsPCA`.
* `PathOrCycle`: all connected labelled graphs with degrees at most 2 on 3 to 6 vertices (4, 15, 72, 420 graphs).

The script was a scratch file and is not in the repo.

## Deviations from the manuscript

* `OrderToPCA`, Step 2: `ε_i = (i - R(i) + n)/(n+1)` instead of `(i - f(i))/(n+1)`. It is again n-periodic, in `(0,1)`, and
  increasing where `R` is constant, and `g(i) = (n R(i) + i + n)/(n+1)` is visibly strictly increasing. `f` is not needed.
* `OrderToPCA`, Step 4: no connectedness of intervals. If the arc of `u` is contained in that of `w`, the left end `j` of `u` lies in some
  `[i, g(i)]` of `w` with `i < j`; then `g(i) < g(j)`, and a point of `[j, g(j)]` just after `g(i)` and before `i + n` is in no interval of `w`.
* `ClassesToOrder`: a class is sorted by `#N⁺ - #N⁻`, ties broken by an arbitrary numbering. By totality of `⪯` in a class (the field
  `compare`) this gives a list in which `u` before `v` implies `u ⪯ v`. Transitivity of `⪯` is not used.
* `ClassesToOrder`: Lemma B:lem:interval, Step 3 is the field `between` of `ClassModel`, so it is not proved here (it is component `Between`).
* `PathOrCycle`: the manuscript only says "so it is a path or a cycle". The proof takes a path with the maximum number of vertices.

## Remarks on the manuscript

No wrong step found in the paragraph "The cyclic order", B:lem:edges, B:lem:interval Steps 1 and 2, or Steps 1 to 5 of B:prop:arc.
Of `8 ≤ M` the proof uses only `M > 2` (for `j < i + n`); this agrees with the manuscript's remark that `m ≥ 2` is enough there.
