import Mathlib

/-!
# Theorem A: definitions and statements

`chromSym`, `arcLift`, `IsPCA` are copied verbatim from the comparator challenge file of the
external project `ProperCircularArc`; `EPositive` is the conclusion of `Comparator.pca_epositive`.
-/

noncomputable section

open Finset MvPolynomial

namespace FHM

open Classical in
/-- The chromatic symmetric function `X_G(x_1, …, x_N)`. -/
def chromSym {V : Type*} [Fintype V] [DecidableEq V] (N : ℕ) (G : SimpleGraph V) :
    MvPolynomial (Fin N) ℚ :=
  ∑ κ : V → Fin N, if ∀ u v, G.Adj u v → κ u ≠ κ v then ∏ v, X (κ v) else 0

/-- `e`-positivity: one polynomial `P` with nonnegative coefficients in formal variables
`y_j = e_{j+1}` such that `X_G(x_1, …, x_N) = P(e_1, e_2, …)` for every `N`. -/
def EPositive {V : Type*} [Fintype V] [DecidableEq V] (G : SimpleGraph V) : Prop :=
  ∃ P : MvPolynomial ℕ ℚ, (∀ d, 0 ≤ P.coeff d) ∧
    ∀ N, aeval (fun j : ℕ => esymm (Fin N) ℚ (j + 1)) P = chromSym N G

/-- The preimage in `ℝ` of the closed arc `[s, s + ℓ]` of the circle `ℝ/ℤ`. -/
def arcLift (s ℓ : ℝ) : Set ℝ := {x | ∃ m : ℤ, s + m ≤ x ∧ x ≤ s + ℓ + m}

/-- Proper circular arc graphs (verbatim from the challenge file). -/
def IsPCA {V : Type*} (G : SimpleGraph V) : Prop :=
  ∃ s ℓ : V → ℝ, (∀ v, 0 ≤ ℓ v ∧ ℓ v < 1) ∧
    (∀ u v, u ≠ v → ¬arcLift (s u) (ℓ u) ⊆ arcLift (s v) (ℓ v)) ∧
    ∀ u v, G.Adj u v ↔ u ≠ v ∧ (arcLift (s u) (ℓ u) ∩ arcLift (s v) (ℓ v)).Nonempty

/-- The claw `K_{1,3}`, centre `0`. -/
def claw : SimpleGraph (Fin 4) :=
  SimpleGraph.fromRel fun i j => (i, j) ∈ [((0 : Fin 4), (1 : Fin 4)), (0, 2), (0, 3)]

/-- The net: triangle `0 1 2` with pendant vertices `3, 4, 5` at `0, 1, 2`. -/
def net : SimpleGraph (Fin 6) :=
  SimpleGraph.fromRel fun i j =>
    (i, j) ∈ [((0 : Fin 6), (1 : Fin 6)), (1, 2), (0, 2), (0, 3), (1, 4), (2, 5)]

instance : DecidableRel claw.Adj := fun i j => by unfold claw; infer_instance
instance : DecidableRel net.Adj := fun i j => by unfold net; infer_instance

/-- `G` contains an induced copy of `H`: an injective map preserving adjacency and
non-adjacency. -/
def HasInduced {W V : Type*} (H : SimpleGraph W) (G : SimpleGraph V) : Prop :=
  ∃ f : W → V, Function.Injective f ∧ ∀ i j, H.Adj i j ↔ G.Adj (f i) (f j)

def ClawFree {V : Type*} (G : SimpleGraph V) : Prop := ¬HasInduced claw G
def NetFree {V : Type*} (G : SimpleGraph V) : Prop := ¬HasInduced net G

/-- `α(G) ≤ 3`: there are no four distinct pairwise non-adjacent vertices. -/
def AlphaLeThree {V : Type*} (G : SimpleGraph V) : Prop :=
  ¬∃ f : Fin 4 → V, Function.Injective f ∧ ∀ i j, ¬G.Adj (f i) (f j)

/-- **Theorem A** (statement). -/
def TheoremA : Prop :=
  ∀ (V : Type) [Fintype V] [DecidableEq V] (G : SimpleGraph V),
    ClawFree G → NetFree G → AlphaLeThree G → EPositive G

/-- The external theorem on proper circular arc graphs, as a proposition. -/
def PCAPositive : Prop :=
  ∀ (V : Type) [Fintype V] [DecidableEq V] (G : SimpleGraph V), IsPCA G → EPositive G

/-- The conditional main theorem (statement only). -/
def ConditionalMain : Prop :=
  PCAPositive → ∀ (V : Type) [Fintype V] [DecidableEq V] (G : SimpleGraph V),
    ClawFree G → NetFree G → EPositive G

/-! ## Sanity checks -/

theorem claw_not_clawFree : ¬ClawFree claw := fun h =>
  h ⟨id, Function.injective_id, fun _ _ => Iff.rfl⟩

theorem net_not_netFree : ¬NetFree net := fun h =>
  h ⟨id, Function.injective_id, fun _ _ => Iff.rfl⟩

theorem claw_adj_iff : ∀ i j, claw.Adj i j ↔ (i ≠ j ∧ (i = 0 ∨ j = 0)) := by decide

theorem net_adj_iff : ∀ i j, net.Adj i j ↔
    (i ≠ j ∧ ((i.val < 3 ∧ j.val < 3) ∨ i.val + 3 = j.val ∨ j.val + 3 = i.val)) := by decide

/-- The complete graph on three vertices satisfies all three hypotheses. -/
theorem K3_ok : ClawFree (⊤ : SimpleGraph (Fin 3)) ∧ NetFree (⊤ : SimpleGraph (Fin 3)) ∧
    AlphaLeThree (⊤ : SimpleGraph (Fin 3)) := by
  refine ⟨?_, ?_, ?_⟩
  · rintro ⟨f, hf, -⟩; have := Fintype.card_le_of_injective f hf; simp at this
  · rintro ⟨f, hf, -⟩; have := Fintype.card_le_of_injective f hf; simp at this
  · rintro ⟨f, hf, -⟩; have := Fintype.card_le_of_injective f hf; simp at this

/-- The claw is net-free and has `α ≤ 3`: claw-freeness is not implied by the others. -/
theorem claw_other : NetFree claw ∧ AlphaLeThree claw := by
  constructor
  · rintro ⟨f, hf, -⟩; have := Fintype.card_le_of_injective f hf; simp at this
  · rintro ⟨f, hf, h⟩
    have hs : Function.Surjective f := Finite.injective_iff_surjective.mp hf
    obtain ⟨a, ha⟩ := hs 0
    obtain ⟨b, hb⟩ := hs 1
    have := h a b
    rw [ha, hb] at this
    exact this (by decide)

/-- The net is claw-free and has `α ≤ 3`: net-freeness is not implied by the others. -/
theorem net_other : ClawFree net ∧ AlphaLeThree net := by
  constructor
  · rintro ⟨f, hf, h⟩
    have key : ∀ a b c d : Fin 6, ¬(net.Adj a b ∧ net.Adj a c ∧ net.Adj a d ∧
        b ≠ c ∧ b ≠ d ∧ c ≠ d ∧ ¬net.Adj b c ∧ ¬net.Adj b d ∧ ¬net.Adj c d) := by
      decide +kernel
    exact key (f 0) (f 1) (f 2) (f 3) ⟨(h 0 1).1 (by decide), (h 0 2).1 (by decide),
      (h 0 3).1 (by decide), hf.ne (by decide), hf.ne (by decide), hf.ne (by decide),
      fun x => absurd ((h 1 2).2 x) (by decide), fun x => absurd ((h 1 3).2 x) (by decide),
      fun x => absurd ((h 2 3).2 x) (by decide)⟩
  · rintro ⟨f, hf, h⟩
    have key : ∀ a b c d : Fin 6, ¬(a ≠ b ∧ a ≠ c ∧ a ≠ d ∧
        b ≠ c ∧ b ≠ d ∧ c ≠ d ∧ ¬net.Adj a b ∧ ¬net.Adj a c ∧ ¬net.Adj a d ∧
        ¬net.Adj b c ∧ ¬net.Adj b d ∧ ¬net.Adj c d) := by
      decide +kernel
    exact key (f 0) (f 1) (f 2) (f 3) ⟨hf.ne (by decide), hf.ne (by decide), hf.ne (by decide),
      hf.ne (by decide), hf.ne (by decide), hf.ne (by decide), h _ _, h _ _, h _ _, h _ _,
      h _ _, h _ _⟩

end FHM
