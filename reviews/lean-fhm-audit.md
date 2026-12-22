# Audit of the Lean theorem `FHM.fhm`

Date: 22 December 2026. Auditor: a separate agent with fresh context, which did not read `reviews/`, `LOG.md` or `STATE.md`.
Files and logs: `experiments/lean-full/audit/`. Work folder: `/tmp/claude-0/s/469761105518/scratchpad/h/audit-fhm/`.

## Verdict

**Loopholes found: none.** The statement is the intended one, nothing is assumed, and two kernels accept the proof.

Three points are not loopholes but should be known:

1. `lean/FHM/final/` has no committed `lake-manifest.json`. I ran `lake update` to create one; the direct revisions are pinned in `lakefile.toml`. The manifest I generated is saved as `final-lake-manifest.json`.
2. The manuscript states the main theorem *conditionally* on [EXT V]. The Lean theorem is *unconditional*, because Vailaya's theorem is itself proved in the third-party library.
3. The audit brief listed "the 3-sun's complement" among graphs that should be accepted. That complement **is** the net, so it is correctly rejected (`sun3_compl_rejected`). The 3-sun itself is accepted.

## What is machine-checked

`FHM.fhm`: for every finite type `V : Type` and every simple graph `G` on `V`, if there is no injective map from the claw into `G`
preserving adjacency and non-adjacency, and none from the net, then there is one polynomial `P` in `ℚ[y_0, y_1, …]` with all
coefficients ≥ 0 such that, for every `N ≥ 0`,
`P(e_1, e_2, …)(x_1..x_N) = ∑_{κ : V → {1..N} proper} ∏_v x_{κ(v)}`.

`AuditFHM.fhm_textbook` and `AuditFHM.fhm_manuscript` (derived here from `fhm`, checked by both kernels):

> For every finite simple graph G (vertex type in any universe) with no induced subgraph isomorphic to K_{1,3} and none
> isomorphic to the net, the expansion X_G = ∑_{λ ⊢ |V|} c_λ e_λ in formal power series in infinitely many variables exists, is
> unique, and every c_λ is ≥ 0.

Unfolded definitions (`fhm_unfolded` states these and is proved by `fhm` alone):

| Lean | Meaning | Manuscript |
|---|---|---|
| `claw` | `Fin 4`, edges 01, 02, 03 | F:def:clawnet; isomorphic to Mathlib's `completeBipartiteGraph (Fin 1) (Fin 3)` |
| `net` | `Fin 6`, edges 01, 12, 02, 03, 14, 25 | F:def:clawnet |
| `HasInduced H G` | injective `f` with `H.Adj i j ↔ G.Adj (f i) (f j)` | equivalent to `H ≃g G[S]` for some `S`, and to Mathlib's `IsIndContained` |
| `ClawFree`, `NetFree` | `¬HasInduced claw G`, `¬HasInduced net G` | same |
| `chromSym N G` | sum over proper `κ : V → Fin N` of `∏ X (κ v)` | F:def:X with `x_i = 0` for `i > N` |
| `EPositive G` | the polynomial `P` above | **equivalent** to F:def:epos (`epositive_iff`, both directions) |

The only difference in wording is that colours are numbered from 0, which is a relabelling.

I read `Bridge5.lean` critically and re-checked it. `XG` defines a coefficient as a `Nat.card`, which would silently be 0 for an
infinite set; `XG_finite` proves the set is always finite, so it is a true count.

### Tests of the definitions (`DefTests.lean`, `FinalStatement.lean`)

- Exact edge lists of claw and net (`claw_edges`, `net_edges`).
- Any four vertices spanning a claw make `ClawFree` false (`rejects`).
- Accepted: P4, C5, K4, P7, C8, the bull, the 3-sun, all edgeless graphs including the empty graph.
- P7, C8 and 4K1 have independence number ≥ 4, so the class goes beyond Theorem A.
- `EPositive` for a single vertex, proved directly.
- `claw_not_epositive` and `net_not_epositive` in `Sanity.lean` are real proofs (values −2 and −6 at points where all e_j are ≥ 0).
- `hyps_used`: dropping either hypothesis of `fhm` gives a provably false statement.

## Rebuild

Commands (environment in `env.sh`):

```
cd src/FHM; mkdir .lake; ln -s $B/build/.lake/packages .lake/packages
lake build                       # 8965 jobs, 5m05s, rc=0
lake env lean FHM/Audit.lean
cd final                         # .lake/packages: symlinks to the prebuilt packages, plus a fresh git clone of ProperCircularArc
MATHLIB_NO_CACHE_ON_UPDATE=1 lake update    # rc=0
lake build                       # 9003 jobs, 4m20s, rc=0
lake env lean Audit.lean
```

**`final/` builds as a Lake project.** Vailaya's library was recompiled from the fresh clone, not taken from the prebuilt copy.

Third-party sources: `git -C $B/build rev-parse HEAD` gives `9c0f9ab3b479150f811577d9d851c03d122e938f`; `status --porcelain` is empty;
`diff -rq` against a fresh clone at that commit shows no difference.

`#print axioms`: every one of these gives exactly `[propext, Classical.choice, Quot.sound]`:

- `FHM.fhm`, `FHM.pcaPositive`, `FHM.conditionalMain`, `FHM.theoremA`
- `FHM.averaging`, `pcaBlow`, `reductionClass`, `c4Stable`, `c4Sides`, `forcedClosure`, `c5Dom`, `linkingGraph`, `pathOrCycle`, `compareMixed`, `compareOut`, `between`, `classesToOrder`, `orderToPCA`
- `ProperCircularArc.pca_graph_epositive_infinite`, `FHM.chromSym_eq_lib`, `FHM.isPCA_to_lib`

## Independent checks

| Check | Result |
|---|---|
| nanoda on `FHM.fhm` and all dependencies | 31,931 declarations, no errors, 3m25s; the three axioms above only |
| nanoda on `fhm_textbook`, `fhm_manuscript`, `fhm_unfolded` and nine further theorems | 55,089 declarations, no errors, 3m19s; same three axioms |
| `leanchecker` | 77 modules (TheoremA, FHM, ProperCircularArc, FHMFinal), all rc=0 |

nanoda (source checkout f58f2f6) printed `FHM.fhm` and its definitions back in the form given above (`nanoda-fhm.log`). It was configured to
fail on any other axiom. Exports were made with lean4export 076e8e5.

## Escape hatches

Searched in all sources of both projects, `final/` and the third-party library.

- **None** of: `sorry`, `admit`, `axiom`, `native_decide`, `unsafe`, `implemented_by`, `extern`, `opaque`, `ofReduceBool`, `trustCompiler`, `csimp`, macros, syntax, elaborators, notation, `attribute` commands, kernel-check switches. Exception: three `sorry` in the third-party `comparator/Challenge.lean`, by design.
- That file is not imported: of the 10,820 modules loaded with `FHMFinal`, none has "Challenge" or "Comparator" in its name.
- `set_option` in our sources: only linters and `maxRecDepth`. The third-party library also uses `maxHeartbeats` and `backward.isDefEq.respectTransparency`. None affects the kernel.
- Instances: only decidability of `claw`/`net` adjacency and instances on the project's own auxiliary types. None on ℚ, `MvPolynomial` or `SimpleGraph`. The fully explicit form of `EPositive` uses the standard `Rat` and Mathlib instances (`thirdparty.log`).
- No shadowed Mathlib names, no `_root_` definitions, no invisible or look-alike characters.
- `Classical` enters the statement only to decide "κ is proper" inside an `if`; the value does not depend on the instance (`chromSym_inst`).
- **How the third-party theorem enters.** `pca_graph_epositive_infinite` has the single hypothesis `IsPCA G` and gives non-negative coefficients and the identity for all `N`. `chromSym_eq_lib` and `isPCA_to_lib` are full proofs that only repackage identical definitions. `PCAPositive` is a proved theorem, not an assumption.

## Negative controls

| Control | Outcome |
|---|---|
| (i) `sorry` as the proof of `between` | builds with a warning; `sorryAx` in the axioms of `between`, `conditionalMain`, `fhm`; nanoda stops: "unpermitted axiom sorryAx" |
| (i') wrong proof of `False` inserted with the kernel check off | `#print axioms` shows **nothing**; nanoda and `leanchecker` both reject it |
| (ii) net without the edge 25 | proof fails in `TheoremA/Tuples.lean:104`, exactly at the pair (2,5); the weakened statement is provably false (`weak_net_false`) |
| (ii') `HasInduced` without injectivity | proof fails in `TheoremA/Tuples.lean` (lines 64, 101) |
| (iii) false strengthenings | the statements without `ClawFree` or without `NetFree` are refuted in Lean (`hyps_used`) |

In (ii) I first had to restate `net_adj_iff` and remove `net_other`, two sanity lemmas about the net in `Statement.lean`, which failed earlier. In (ii')
the failure only shows that injectivity is used: that variant is a weaker theorem, not a false one. Control (i') shows that
`#print axioms` alone is not sufficient evidence; the second kernel is.

## What is trusted

- The nanoda kernel and Lean's kernel (either one suffices for the proofs), and lean4export. nanoda ran with its built-in natural-number and string acceleration on.
- The axioms `propext`, `Classical.choice`, `Quot.sound`.
- The Mathlib definitions in the statement: `SimpleGraph`, `fromRel`, `Iso`, `induce`, `IsIndContained`, `completeBipartiteGraph`, `MvPolynomial`, `aeval`, `esymm`, `AddMonoidAlgebra.coeff`, `Finsupp`, `Finset.sum`/`prod`, `MvPowerSeries`, `Nat.Partition`, `Nat.card`, `Fintype`, `ℚ`.
- The prebuilt Mathlib oleans, for *definitions* only, since nanoda re-checked every Mathlib proof used. I recompiled ten defining modules from source and all were byte-identical (`mathlib-recompile.log`). The source tree is clean at 5ed2965.
- The toolchain binaries (Lean 4.34.0, 293d5d0) and the earlier-built nanoda and lean4export binaries.
- For the *proof*, nothing in Vailaya's library is trusted: it was recompiled and re-checked by nanoda.

## Not checked

- Authenticity of the Lean, nanoda and lean4export binaries (downloads are blocked; I did not rebuild the last two).
- The remaining Mathlib oleans against their sources.
- That the working tree equals the git commit: I was told not to run git there. SHA-256 sums of what I built are in `sources.sha256`; the files were unchanged when I re-compared them during the audit.
- The informal proof, and whether the Lean proof follows it.
- Novelty: no literature search was made for a prior resolution.
