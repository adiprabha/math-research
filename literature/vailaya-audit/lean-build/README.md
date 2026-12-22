# Lean build of Vailaya's formalization (director, 2026-12-22 02:23–02:27 UTC)

Repository github.com/goombamaui/ProperCircularArcGraphs, commit 9c0f9ab3b479150f811577d9d851c03d122e938f.
Lean 4.34.0 (tarball from GitHub, sha256 = repository pin); Mathlib 5ed2965256430c3649e86755f9576b54eca72435.
Driver: drive.sh. Owner allowed cache.mathlib.org at 02:21 UTC.

RESULT (formal theorem, with the caveats below):
- `lake exe cache get` rc 0 (8908 prebuilt Mathlib files); `lake build ProperCircularArc` rc 0 (1887 jobs).
- Repo's Verification.lean: 67 `#print axioms` lines, every one `[propext, Classical.choice, Quot.sound]`; no sorryAx.
- comparator/Solution.lean + our appended `#print axioms Comparator.pca_epositive`:
  'Comparator.pca_epositive' depends on axioms: [propext, Classical.choice, Quot.sound]
  statement: ∀ {V} [Fintype V] [DecidableEq V] (G : SimpleGraph V), IsPCA G →
    ∃ P : MvPolynomial ℕ ℚ, (∀ d, 0 ≤ P.coeff d) ∧ ∀ N, aeval (fun j => esymm (Fin N) ℚ (j+1)) P = chromSym N G
- Definitions read by the director in comparator/Challenge.lean (byte-identical to the paper's ancillary file):
  chromSym = Σ over proper colourings V → Fin N of Π x_{κ(v)}; IsPCA = closed arcs [s_v, s_v + ℓ_v] on ℝ/ℤ,
  0 ≤ ℓ_v < 1, no arc contained in another (u ≠ v), adjacency ⟺ distinct and arcs meet.
  This is the standard notion (referee of L13, item 11: our arc model in memos/structural §3.4′ satisfies it literally).

CAVEATS (what was NOT done):
- Mathlib was not compiled here; its prebuilt .olean files from cache.mathlib.org are trusted.
- The repository's comparator run (independent `nanoda` kernel, constant-by-constant comparison of Challenge vs
  Solution) was NOT run: it downloads further tools. We compared the two files' definitions by reading/diff only.
- `leanchecker` replay attempted, did not find the oleans (path issue); not pursued.
- The project's own modules WERE elaborated and kernel-checked here by Lean 4.34.0 during `lake build`.
