# Check 5: audit of the Lean proof of Theorem A (lean/TheoremA)

Date: 2026-12-22, 05:53–06:12 UTC. Auditor: fresh agent; did not write the development and did not read `reviews/` or
LOG-listed reports. It did see the last lines of LOG.md and part of STATE.md (CLAUDE.md rule 1) and grepped a few lines
of `lean/TheoremA/REPORT.md`; nothing below relies on them. Files: `experiments/check5/`.

**Result: no mismatch and no loophole found.** The proof was rebuilt from source, re-checked by the independent kernel
nanoda, and the gap between `EPositive` and the manuscript's Definition F:def:epos, which the development leaves to a
paper proof (Lemma F:lem:bridge), was closed in Lean here (`Bridge5.lean`, `Check5.theoremA_manuscript`).

## 1. Statement fidelity

| Manuscript | Lean | Same? | Remark |
|---|---|---|---|
| Graph: finite set V, possibly empty; edges = 2-element subsets | `V : Type`, `[Fintype V]`, `SimpleGraph V` (symmetric, irreflexive relation) | yes | Empty V included (`empty_ok`, `epos_empty`, `chrom_empty`: X = 1). No connectivity assumption in either. |
| – | `V : Type` (universe 0) | no restriction | `epositive_of_alpha_le_three` is universe-polymorphic; `any_universe` states it for any `Finite V`. |
| – | `[Fintype V] [DecidableEq V]` | no restriction | Both classes are subsingletons and exist classically; `chromSym_inst`: value independent of instances. |
| Claw: c joined to x,y,z | `claw` on `Fin 4`, `fromRel` of (0,1),(0,2),(0,3) | yes | `fromRel r` is `a ≠ b ∧ (r a b ∨ r b a)`. `claw_edges`: the adjacent ordered pairs are exactly these 3 edges, both ways. |
| Net: triangle abc, pendants a',b',c' | `net` on `Fin 6`, edges 01,12,02,03,14,25 | yes | `net_edges`: exactly these 6 edges. |
| Induced subgraph isomorphic to H | `HasInduced`: injective f with H.Adj i j ↔ G.Adj (f i)(f j) | yes | `hasInduced_iff`: iff some S ⊆ V has H ≅ G[S]; also iff Mathlib's `IsIndContained`. |
| α(G) ≤ 3, largest stable set | `AlphaLeThree`: no injective f : Fin 4 → V with no adjacencies | yes | `alpha_iff_indepNum`: iff Mathlib's `G.indepNum ≤ 3`. The clause includes i = j, harmless by irreflexivity. |
| X_G, power series in x_1, x_2, … over proper κ : V → {1,2,…} | `chromSym N G`: polynomial in N variables, sum over κ : V → Fin N, zero term if improper | yes, truncated | `kill_XG`: setting x_i = 0 for i ≥ N in the full series gives `chromSym N`. The family over all N determines X_G (`ext_kill`). |
| e_k | `MvPolynomial.esymm (Fin N) ℚ k` | yes, truncated | `kill_e`. It is 0 for k > N. |
| e-positive: X_G = Σ_λ c_λ e_λ, λ ⊢ n, unique c_λ, all c_λ ≥ 0 | `EPositive`: one P ∈ ℚ[y_0,y_1,…] with coefficients ≥ 0, P(e_1,e_2,…) = `chromSym N G` for every N | different wording; implies the manuscript's | `bridge`, see below. |
| Hypotheses and conclusion of Theorem A | `FHM.TheoremA` | yes | Three hypotheses, no others. `Tests.lean` also checks `theoremA` against the hand-unfolded statement. |

Instances in the statement (`explicit.out`): ℚ carries `Rat.commSemiring`, `Rat.instLE`; `MvPolynomial` carries Mathlib's
standard structure. No project instance occurs in the printed definitions of `EPositive`, `chromSym`, `AlphaLeThree`.
(One arbitrary choice, `Classical.propDecidable`, decides "κ is proper"; `Decidable` is a subsingleton, so it has no effect.)

### From `EPositive` to the manuscript's e-positivity

Paper proof. Give y_j weight j+1. The value of y^d at y_j = e_{j+1}(x_1..x_N) is homogeneous of degree wt(d), and X_G is
homogeneous of degree n = |V|, so the weight-n part of P gives the same identity, for every N. Weight-n exponent vectors
d correspond bijectively to partitions λ of n (d_j = number of parts j+1), with value e_λ. Hence, with
c_λ := coeff_{d(λ)} P ≥ 0, X_G(x_1..x_N) = Σ c_λ e_λ(x_1..x_N) for all N, and so in infinitely many variables, since a
monomial involves finitely many variables. The c_λ are unique because e_1..e_n are algebraically independent in n variables.
So the manuscript's c_λ(G) are these numbers and are ≥ 0.

Lean proof (`Bridge5.lean`, no sorry). `XG G` is the power series over ℕ-indexed variables whose x^d-coefficient is the number
of proper κ : V → ℕ with Π x_κ(v) = x^d; `eInf k`, `eLam λ` are e_k, e_λ there; `IsExpansion G c` is X_G = Σ_{λ⊢n} c_λ e_λ.
- `bridge`: `EPositive G` → (∃! c, IsExpansion G c) ∧ every such c is ≥ 0.
- `theoremA_manuscript`: the same conclusion from: no S with claw ≅ G[S]; no S with net ≅ G[S]; every independent finite set has ≤ 3 elements.

Facts used outside Lean: **none** beyond reading these definitions and the renaming of variables x_1,x_2,… to x_0,x_1,….
In particular [EXT Sym] is not assumed: uniqueness uses Mathlib's `MvPolynomial.esymmAlgHom_injective`, and existence of the
expansion is obtained from P.
The converse (manuscript ⇒ `EPositive`) is not needed for Theorem A. It is true (take P = Σ c_λ y^{d(λ)}; compare
`expansion_iff`, `ev_expo`) but was not stated in Lean as one theorem.

### Vacuity

- Hypotheses satisfiable: `K3_ok` (development); P_3, C_5, 2K_1, the empty graph (`Tests.lean`).
- Hypotheses restrictive: `edgeless4_not` (4K_1 fails `AlphaLeThree`); the claw is not `ClawFree`, the net is not `NetFree`.
- `EPositive` not trivially false: `epos_K1` with P = y_0 and `epos_empty` with P = 1, both without using `theoremA`.
- `EPositive` not trivially true: `claw_not_epositive`, `net_not_epositive` are really proved (three standard axioms). They
  evaluate X_G at (i,−i), resp. the cube roots of unity, where all e_k are ≥ 0 rationals, and get −2, resp. −6.
- `claw_other`, `net_other`: claw and net satisfy the other two hypotheses. So neither "claw-free" nor "net-free" can be
  dropped. The development does not show that α ≤ 3 is needed, and does not claim it in these theorems.
- `chromSym`: N = 2 gives 2x_0x_1 for an edge (`chrom_edge`), (x_0+x_1)^2 for two isolated vertices (`chrom_2K1`).

## 2. Escape hatches

Searched all 19 .lean files (18 modules and Audit.lean) for: sorry, admit, axiom, native_decide, unsafe, implemented_by, extern,
opaque, ofReduceBool, trustCompiler, csimp, notation, infix/prefix, macro, syntax, elab, run_cmd, initialize, attribute,
deriving, partial, local/scoped, instance, set_option, universe, non-ASCII look-alikes.

- None of the dangerous words occurs, except "axioms" in Audit.lean and "no compiler trust" in a comment. No notation, macro, attribute or `@[…]`.
- `set_option`: only `linter.unusedSectionVars`, `linter.deprecated`, `linter.unusedSimpArgs` (warnings) and `maxRecDepth`
  (elaborator limit). No `debug.skipKernelTC`.
- `instance`: decidability of `claw.Adj`, `net.Adj`; `Fintype`/`DecidableEq` for the project types `Pr G`, `Tr G`;
  `CommRing`/`Algebra ℚ` on the project type `BB V N`. None is on a Mathlib type; none can enter the statement, which is in
  Statement.lean; that file imports only Mathlib and declares its two instances after `chromSym` and `EPositive`.
- No declaration name is defined twice. `FHM.TheoremA`, `EPositive`, … are defined once, in Statement.lean. `theoremA` is a
  term of type `FHM.TheoremA`, and nanoda prints the unfolded definitions from the compiled export. No odd Unicode.
- `decide +kernel`: the elaborator does not evaluate the `Decidable` instance itself; it hands the kernel the proof
  `of_decide_eq_true (rfl : decide p = true)` and the kernel evaluates. This is ordinary definitional reduction and adds no
  axiom (`chk8_true` "does not depend on any axioms"). It is not `native_decide`. nanoda, a different kernel, repeats the evaluation.
- `gen/gen_finite.py` need not be trusted: its output is only Lean source, which is checked.

## 3. Rebuild and second kernel

Working folder P = /tmp/claude-0/s/469761105518/scratchpad/h/leanA-audit. Sources copied (sha256 in `sources.sha256`; unchanged at the end).

    . experiments/check5/env.sh            # toolchain paths as given in the task
    cd $P/proj; lake build                 # rc 0, 8943 jobs, 3 min 0 s; no sorry warning (build-summary.log)
    lake env lean TheoremA/Audit.lean      # audit.log
    lean4export TheoremA.Main -- FHM.theoremA FHM.epositive_of_alpha_le_three FHM.TheoremA > A.export    # 142,938,782 bytes
    bash nanoda_config.sh A.export '"FHM.theoremA",…' > A.json; nanoda_bin A.json                        # nanoda-A.log
    leanchecker TheoremA.<module>          # each of the 18 modules, with LEAN_PATH from `lake env`

| Check | Result |
|---|---|
| `#print axioms` for all 14 audited theorems | propext, Classical.choice, Quot.sound only |
| nanoda on `theoremA`, `epositive_of_alpha_le_three` | exit 0, **"Checked 20501 declarations with no errors"** (2 min 53 s), including every Mathlib declaration used |
| Axioms in that export | propext, Quot.sound, Classical.choice; any other is a hard error |
| nanoda on `Check5.theoremA_manuscript`, `Check5.bridge` | exit 0, **"Checked 22068 declarations with no errors"**, same three axioms |
| leanchecker | rc 0 for all 18 modules (Lean's own kernel; imported Mathlib not replayed) |
| `Tests.lean`, `Bridge5.lean` | rc 0, no sorry, standard axioms (`tests.log`) |

Statement printed by nanoda:

    theorem FHM.theoremA : FHM.TheoremA := _
    def FHM.TheoremA : Sort 0 := forall (V : Type 0) [Fintype V] [DecidableEq V] (G : SimpleGraph V),
      FHM.ClawFree G → FHM.NetFree G → FHM.AlphaLeThree G → FHM.EPositive G

(instance binder names shortened; all definitions printed in `nanoda-A.log`).

### Negative controls (`negative-controls.log`)

1. `chk8_true := sorry`: the build succeeds with a warning; the audit shows `sorryAx` for `theoremA` and for the results depending
   on `chk8_true`, and not for the independent ones; nanoda exits 1, `export file declares unpermitted axiom "sorryAx"`.
2. `AlphaLeThree` with `Fin 5`: the build fails, first in the sanity theorem `claw_other` in Statement.lean, which is not part of the proof.
   Repeated with `claw_other` and `net_other` removed (2b): the proof itself fails, in Tuples.lean (`HK_of`, `card_le_three`). These
   are type errors, so this shows that the proof is tied to the definition; it says nothing about whether the α ≤ 4 version is true.

## 4. What is trusted

- The kernels: Lean 4.34.0's and nanoda (lib 0.4.10-beta, commit f58f2f6), which agree. nanoda ran with its built-in Nat and String acceleration.
- lean4export 3.1.0 for faithful export, and nanoda's printer for the displayed statement.
- The axioms propext, Classical.choice, Quot.sound, and consistency of Lean's type theory.
- That these Mathlib definitions mean what they say (their proofs are re-checked by nanoda, their meaning is not):
  `SimpleGraph`, `fromRel`, `Fintype`, `Finset.sum/prod/univ/powersetCard`, `MvPolynomial` (`X`, `coeff`, `aeval`, `esymm`), `ℚ` and
  its order, `Function.Injective`; for the manuscript form also `MvPowerSeries`, `Finsupp`, `Nat.Partition`, `Nat.card`,
  `SimpleGraph.induce`, `Iso`, `IsIndepSet`.
- Not trusted: the prebuilt Mathlib .olean files as proofs (nanoda re-checks everything used), tactics, `gen/`, comments.

## 5. Loopholes

None found. Scope remarks, not defects:
- `theoremA` is stated with `EPositive`; the manuscript wording is obtained only with Lemma F:lem:bridge, or now with `Bridge5.lean`.
- The development does not prove Theorem B or the conjecture. `ConditionalMain` is only a statement, and `conditionalMain_of_alpha_ge_four`
  assumes the case α ≥ 4 as a hypothesis. Quoting it as a proof of the conjecture would be wrong.
- A machine-checked Theorem A does not certify the manuscript's own text: intermediate lemmas were not compared.

## 6. Not checked

- Correspondence between the intermediate Lean lemmas and the manuscript's lemmas; the manuscript's proof of Part A.
- `lean/TheoremA/bridge/Bridge.lean` was read, not compiled. The claims in `lean/TheoremA/REPORT.md` were not audited.
- `Sanity.lean` and `Tests.lean` were checked by Lean only (Sanity.lean also by leanchecker), not exported to nanoda.
- Mathlib was not rebuilt from source; only the commit id of the package checkout was compared with the manifest (5ed2965).
- nanoda and lean4export were reused as built for check 4 (hashes: nanoda_bin b75b6a63…, lean4export cbf95bb1…), not rebuilt.
