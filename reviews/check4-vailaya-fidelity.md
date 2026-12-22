# Check 4: statement fidelity and second-kernel check of Vailaya, Theorem 21

Checker: fresh context; no earlier review, audit or verdict was read. Date: 2026-12-22.
Objects compared:
- paper: arXiv:2609.33124v3 (26 Oct 2026), LaTeX source from arxiv.org/e-print (identical to `paper/ProperCircularArcGraphs.tex` in the Lean repository);
- Lean: github.com/goombamaui/ProperCircularArcGraphs, commit 9c0f9ab3b479150f811577d9d851c03d122e938f, Mathlib 5ed29652, Lean 4.34.0;
- manuscript: `manuscript/fhm-proof.tex`, Definitions of graph, X_G, e-positive, PCA; the remark on the formal statement and Lemma `F:lem:bridge`; use of [V] in Part B.

**Result: no mismatch found that affects the manuscript's use. One bridging argument is needed (one polynomial P in the e's, to c_lambda >= 0); the manuscript contains it, it is correct, and its finite-variable core is machine-checked here. The full pinned comparator run (sandbox, nanoda kernel, Lean kernel) completed with exit code 0.**

This check is about what the theorem *says* and whether the kernels accept its proof. The mathematical argument of the paper was not refereed.

## Lean statement and unfolded definitions

Printed by `#check` / `#print` (`experiments/check4/print-definitions.out`), and independently printed back by nanoda from the exported proof (`nanoda-direct.log`):

```lean
theorem Comparator.pca_epositive.{u} {V : Type u} [Fintype V] [DecidableEq V] (G : SimpleGraph V)
    (hG : IsPCA G) :
    ∃ P : MvPolynomial ℕ ℚ, (∀ d : ℕ →₀ ℕ, 0 ≤ P.coeff d) ∧
      ∀ N : ℕ, aeval (fun j : ℕ => esymm (Fin N) ℚ (j + 1)) P = chromSym N G
```

Order of quantifiers: `P` is chosen before `N`, so one P serves every N, including N = 0. The only hypothesis is `IsPCA G`.

Project definitions:

```lean
def chromSym {V} [Fintype V] [DecidableEq V] (N : ℕ) (G : SimpleGraph V) : MvPolynomial (Fin N) ℚ :=
  ∑ κ : V → Fin N, if ∀ u v, G.Adj u v → κ u ≠ κ v then ∏ v, X (κ v) else 0
def arcLift (s ℓ : ℝ) : Set ℝ := {x | ∃ m : ℤ, s + m ≤ x ∧ x ≤ s + ℓ + m}
def IsPCA {V} (G : SimpleGraph V) : Prop :=
  ∃ s ℓ : V → ℝ, (∀ v, 0 ≤ ℓ v ∧ ℓ v < 1) ∧
    (∀ u v, u ≠ v → ¬arcLift (s u) (ℓ u) ⊆ arcLift (s v) (ℓ v)) ∧
    ∀ u v, G.Adj u v ↔ u ≠ v ∧ (arcLift (s u) (ℓ u) ∩ arcLift (s v) (ℓ v)).Nonempty
```

Mathlib definitions reached:
- `SimpleGraph V`: a relation `Adj` on V, symmetric and irreflexive.
- `MvPolynomial σ R` = `AddMonoidAlgebra R (σ →₀ ℕ)`, a structure whose only field is `coeff : (σ →₀ ℕ) →₀ R`. So `P.coeff d` is the coefficient of the monomial with exponent vector d, P has finitely many terms, and `∀ d, 0 ≤ P.coeff d` covers *every* coefficient of P.
- `X i` = monomial with exponent 1 at i and coefficient 1.
- `esymm σ R k` = `∑ t ∈ powersetCard k univ, ∏ i ∈ t, X i`, the sum over k-element subsets; it is 0 for k > |σ|.
- `aeval f P` = `P.coeff.sum fun d a => (algebraMap a) * ∏ i, f i ^ d i`, i.e. substitution y_i := f i. Here y_j := e_{j+1}(x_1,...,x_N); y_0 is e_1, so there is no variable for e_0.
- `Set.Nonempty s` = `∃ x, x ∈ s`; `⊆`, `∩`, `≤` on ℝ are the standard ones.

`Solution.lean` repeats the definition block of `Challenge.lean` word for word (`diff` of everything from `namespace Comparator` to the first section heading after the definitions: no difference), and the comparator confirms this constant by constant. `#print axioms Comparator.pca_epositive`: `[propext, Classical.choice, Quot.sound]`.

## Three-way comparison table (paper / Lean / manuscript)

| Item | Paper | Lean | Manuscript | Verdict |
|---|---|---|---|---|
| Theorem | Thm 21 (counted in the source: 21st numbered environment, label `thm:pca`): Γ = tr **G** a PCA graph on n vertices; X_Γ(x_1..x_N) = tr M^(N) for all N in ℕ, "which is e-positive. In particular, Γ is e-positive" | e-positivity part only, for every G with `IsPCA G`. The trace formula and the reduction to tr **G** (Lemma 6) are inside the proof, not hypotheses | "every PCA graph is e-positive" | match |
| Vertex set | finite, implicitly labelled 1..n | any finite type, any universe; `DecidableEq` is only data and always exists classically | any finite set | match (a finite set is a finite type; no transport to `Fin n` needed) |
| Empty graph | not discussed | covered: `Fintype V` allows V empty; then IsPCA is vacuous and `chromSym N G = 1` (both proved) | covered, stated to be PCA, X_G = 1 | match |
| Disconnected graphs | allowed | no connectivity hypothesis; K_2 ⊔ K_1 proved PCA | used | match |
| Twins / complete graphs | allowed | K_2, K_3 and C_4 with a doubled vertex proved PCA | used (blow-ups) | match |
| Arcs | "finitely many arcs of a circle"; closedness, length bound and degenerate arcs not specified | preimage in ℝ of the closed arc [s, s+ℓ] mod 1, 0 ≤ ℓ < 1 | image of [s, s+ℓ] in ℝ/ℤ, 0 ≤ ℓ < 1 | Lean = manuscript: match (equivalence `manuscriptPCA_iff` proved in Lean with arcs in `AddCircle 1`). Paper's wording is looser, see note 1 |
| Non-containment | "none of which contains another" | for all ordered pairs u ≠ v: A_u ⊄ A_v (so both directions, and equal arcs are excluded) | identical, condition (i) | match |
| Adjacency | intersection graph | Adj u v iff u ≠ v and arcs meet | identical, condition (ii) | match |
| X_G | formal sum over κ: V → [N], N in ℕ ∪ {∞}; for finite N set x_c = 0 for c > N | the polynomial for each finite N, over ℚ | power series in x_1, x_2, ... | match after a one-line argument (B0 below) |
| e-positive | not formally defined; the introduction says "nonnegative coefficients in the elementary symmetric function basis" | ∃ one P ∈ ℚ[y_0,y_1,...] with all coefficients ≥ 0 and X_G(x_1..x_N) = P(e_1,e_2,...) for all N | c_λ ≥ 0 for all λ ⊢ \|V\| in X_G = Σ c_λ e_λ | match after the bridging argument (B1-B3 below) |
| Homogeneity of P | not applicable | not stated | not assumed | no gap: not needed (B2); it is in fact automatic (note 2) |
| Coefficient ring | ℚ | ℚ | ℚ | match (integrality of c_λ is neither claimed by Lean nor used) |
| Side conditions (n ≥ 1, k ≤ n, vertex order, N ≥ n) | k, vertex order and N appear in the formula | none in `pca_epositive` (they occur only in `pca_formula`, which the manuscript does not use) | none | match |

Note 1. Under the paper's literal words an arc could be open, half-open or the whole circle. The class in Lean and in the manuscript is contained in that class (closed arcs of length < 1 are arcs). The only literal doubt is ℓ = 0, a single point, which a reader might not call an arc; Lean covers it explicitly. So the Lean statement is the safer reference, and it is exactly the manuscript's class.

Note 2. For N larger than every index occurring in P, e_1,...,e_N are algebraically independent, so P is the unique polynomial with this property; since X_G is homogeneous of degree |V|, P is weighted homogeneous (deg y_j = j+1). Terms of wrong degree or with j+1 > |V| cannot occur.

### Bridging argument from the Lean statement to the manuscript's V

Let n = |V| and let P be given by the Lean theorem.

- **B0 (truncation).** Setting x_i = 0 for i > N in the power series X_G leaves exactly the colourings with values in {1..N}, so it gives `chromSym N G`. The same substitution sends e_k to e_k(x_1..x_N).
- **B1 (existence and uniqueness of c_λ).** By the fundamental theorem of symmetric functions, X_G = Σ_{λ⊢n} c_λ e_λ with unique rational c_λ. This is the manuscript's definition, not part of the Lean statement.
- **B2 (take N = n).** Put N = n. In Σ_λ c_λ e_λ(x_1..x_n) all parts are ≤ n. In P(e_1(x_1..x_n), e_2, ...) every variable y_j with j+1 > n is replaced by e_{j+1}(x_1..x_n) = 0. Let Q ∈ ℚ[y_0..y_{n-1}] be P with those variables set to 0. Every coefficient of Q is a coefficient of P, hence ≥ 0. So Q(e_1..e_n) = X_G(x_1..x_n) = Σ_λ c_λ e_λ(x_1..x_n).
- **B3 (algebraic independence).** e_1,...,e_n in n variables are algebraically independent, so Q = Σ_λ c_λ y^{m(λ)}, with m(λ)_j the multiplicity of j+1 in λ; λ ↦ m(λ) is injective. Hence c_λ is the coefficient of y^{m(λ)} in Q, so c_λ ≥ 0. ∎

No homogeneity assumption on P is needed, because Q is determined by its image. If a P with wrong-degree terms were allowed, B3 would show their coefficients vanish. Taking N < n would *not* suffice (the e_λ with a part > N vanish), but "for all N" supplies N = n. For n = 0: Q is a constant, c_∅ = 1.

The step B2-B3 is machine-checked: `experiments/check4/Bridge.lean`, theorem `Check4.coeffs_nonneg`: for G with `IsPCA G`, any n and any c : Partition n → ℚ with chromSym n G = Σ_λ c_λ ∏_{j∈λ} esymm (Fin n) ℚ j, all c_λ ≥ 0. Its axioms are the three standard ones and nanoda accepts it. B0 and B1 are not formalised; B1 is the manuscript's [Sym].

The manuscript's own Lemma `F:lem:bridge` uses a slightly different route (degree-n part of P, N larger than n and than every index in P). I checked it line by line: it is correct.

**Cases not covered: none found.** Finite graphs only on all three sides.

## Concrete tests

All in `experiments/check4/Fidelity.lean`, proved for the literal `Comparator.IsPCA`:
- holds: graph on 0 vertices, K_1, two isolated vertices, K_2, K_3 (three mutual twins), K_2 ⊔ K_1, C_4, C_5, C_4 with one vertex doubled;
- fails: any graph containing an induced claw (`claw_not_pca`, instance K_{1,3}). Reason: if an arc J meets I = [s, s+ℓ] and J ⊄ I, then J contains s or s+ℓ (mod 1). With I the centre's arc, two of the three leaf arcs contain the same end point, so they meet and those leaves would be adjacent;
- so the definition neither excludes twins nor admits every graph;
- `manuscriptPCA_iff`: the manuscript's definition with arcs as subsets of ℝ/ℤ is equivalent to `IsPCA`;
- `pca_epositive_manuscript`: the theorem restated with the manuscript's graph class.

`small_e_expansions.py` (independent brute force of the `chromSym` formula): K_3 = 6e_3, C_4 = 2e_22+12e_4, C_5 = 10e_32+20e_5, C_4 with a twin = 4e_32+6e_41+50e_5, and so on; for each graph one expansion is valid for every N = 0..n+2. The claw gives e_211 − 2e_22 + 5e_31 + 4e_4, not e-positive, consistent with it not being PCA.

## Second kernel / comparator: what ran, what did not

| Check | Ran? | Result |
|---|---|---|
| Comparator, repository's own `config.json` (3 theorems, nanoda enabled), inside the real `landrun` sandbox | yes | exit code 0, `Your solution is okay!` |
| – statements and all definitions of Challenge and Solution identical, constant by constant | yes (inside the above) | passed |
| – axioms within {propext, Quot.sound, Classical.choice} | yes (inside the above) | passed |
| – nanoda kernel on the full export | yes (inside the above) | `Nanoda kernel accepts the solution` |
| – Lean kernel replay of the same export | yes (inside the above) | `Lean default kernel accepts the solution` |
| nanoda run directly on `lean4export Solution -- Comparator.pca_epositive` (148,822,558 bytes) | yes | `Checked 25169 declarations with no errors`, exit 0; it prints exactly the three axioms and the statement above |
| nanoda on my Fidelity.lean / Bridge.lean theorems | yes | 25475 / 25780 declarations, no errors, exit 0 |
| Negative control: Challenge with `ℓ v ≤ 1` for `ℓ v < 1` | yes | rejected: `Const does not match ... 'Comparator.IsPCA'`, exit 1 |
| Negative control: Classical.choice not permitted | yes | rejected: `Illegal axiom detected`, exit 1 |
| Negative control: nanoda on the `sorry` version | yes | rejected: `unpermitted axiom "sorryAx"`, exit 1 |
| Negative control: nanoda with the last theorem's proof term replaced by another one | yes | rejected: `assertion failed: self.def_eq(u, v)`, exit 101 |
| `verify.sh` itself, unmodified | **no** | it downloads Lean from releases.lean-lang.org, which is blocked here. Its steps were done by hand with the same pins |

Last lines of the comparator run (`experiments/check4/comparator-run.log`, 05:00:52 to 05:06:48 UTC):
```
Running nanoda kernel on solution
Nanoda kernel accepts the solution
Running Lean default kernel on solution.
Lean default kernel accepts the solution
Your solution is okay!
comparator exit code: 0
```

Versions, all as pinned in `versions.env`: comparator 1b82ba006811f7e25d53858252372e4d85fd3921; lean4export 076e8e57707e813375e8f9da8bf989799ace9680; nanoda_lib f58f2f6d535e189a40fcb02ede8eb95f97a92d37, built with Rust 1.96.0 (SHA-256 matches the pin); landrun v0.1.14 (SHA-256 matches); Lean 4.34.0: the github release archive has the pinned SHA-256 caaa9835..., and its unpacked content is identical to the toolchain used for the build. The comparator binary is built with its own pinned toolchain Lean 4.32.0-rc1 (from the github release), so the "Lean default kernel" in its message is the 4.32.0-rc1 kernel; the original compilation used the 4.34.0 kernel.

Differences from `verify.sh`: tools live in a private directory instead of `~/.local`; `lake exe cache get` was not rerun, the existing build tree was copied. This does not weaken the result: the kernels re-check the exported terms of every declaration the theorems depend on, Mathlib included, and do not trust the prebuilt files. Sandbox: Landlock ABI 7 is available, and a write outside the allowed paths was seen to be denied under the comparator's `--best-effort` flag.

A first comparator attempt was stopped and discarded because the copy of the build tree had not finished when the build started. The reported run is from a fresh copy that was compared (`diff -rq`) with the original before building.

## Reproduction commands

```
bash experiments/check4/setup_tools.sh      # fetch and build the pinned tools, copy the project
bash experiments/check4/run_comparator.sh   # comparator + landrun + nanoda + Lean kernel, about 6 min
bash experiments/check4/tests.sh            # Fidelity.lean, Bridge.lean, each followed by nanoda
python3 experiments/check4/small_e_expansions.py
# direct nanoda run (after env.sh, from $C/proj/comparator):
lake env lean4export Solution -- Comparator.pca_epositive > $C/pca.export
bash experiments/check4/nanoda_config.sh $C/pca.export '"Comparator.pca_epositive"' > $C/n1.json
$C/dl/nanoda_lib/target/release/nanoda_bin $C/n1.json
```
Paths are set in `experiments/check4/env.sh` and point to the session scratchpad; change `C` and `VB` elsewhere. `VB` must hold the built repository and the Lean 4.34.0 toolchain. `setup_tools.sh` collects the commands I ran one by one; it was syntax-checked but not rerun as a single script.
Negative-control logs: `comparator-negative-controls.log`, `nanoda-bad.log`.

## Open points

1. The manuscript should keep citing the *Lean form* of the definitions next to "Theorem 21", as it does: the paper itself does not say whether arcs are closed, whether points count as arcs, or formally define e-positive.
2. B0 (truncation to N variables) and B1 (the fundamental theorem in infinitely many variables) are ordinary mathematics, not machine-checked here.
3. What remains trusted: the meaning of the Mathlib definitions listed above, lean4export and the comparator, and the kernels. nanoda and Lean share the same type theory and both use built-in natural-number and string arithmetic; the source of these tools was not audited.
4. The paper is a preprint (v3, 26 Oct 2026); its written proof was not checked here. The manuscript's dependence is on the formal statement.
