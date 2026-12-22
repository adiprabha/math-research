import FHM.B.Components

/-!
# Component `Averaging` (Theorem B:thm:avg)

Instead of counting matchings we average over permutations of `B`.  Fix an injection `φ : A → B`.
For a permutation `τ` of `B` let `bad τ = {a ∈ A | a ≁ τ (φ a)}`.  Then
`(#B)! • X_J = ∑ τ, X_{splitPair J A B (bad τ)}`.
-/

set_option linter.unusedSectionVars false

noncomputable section

open Finset MvPolynomial

namespace FHM

namespace Avg

section
variable {W : Type*} [Fintype W] [DecidableEq W] {J : SimpleGraph W} {A B : Finset W}

/-- `κ` is proper on all edges of `J` that are not between `A` and `B`. -/
def Good (J : SimpleGraph W) (A B : Finset W) {N : ℕ} (κ : W → Fin N) : Prop :=
  ∀ u v, J.Adj u v → ¬(u ∈ A ∧ v ∈ B) → ¬(v ∈ A ∧ u ∈ B) → κ u ≠ κ v

/-- Extension by the identity. -/
abbrev extB (τ : Equiv.Perm {x // x ∈ B}) : Equiv.Perm W := Equiv.Perm.ofSubtype τ

theorem extB_mem (τ : Equiv.Perm {x // x ∈ B}) {b : W} (hb : b ∈ B) : extB τ b = τ ⟨b, hb⟩ :=
  Equiv.Perm.ofSubtype_apply_of_mem τ hb

theorem extB_not_mem (τ : Equiv.Perm {x // x ∈ B}) {b : W} (hb : b ∉ B) : extB τ b = b :=
  Equiv.Perm.ofSubtype_apply_of_not_mem τ hb

theorem extB_in (τ : Equiv.Perm {x // x ∈ B}) {b : W} (hb : b ∈ B) : extB τ b ∈ B := by
  rw [extB_mem τ hb]; exact (τ _).2

theorem Good.comp (h : HomPair J A B) {N : ℕ} {κ : W → Fin N} (g : Good J A B κ)
    (τ : Equiv.Perm {x // x ∈ B}) : Good J A B (fun x => κ (extB τ x)) := by
  have nA : ∀ b ∈ B, b ∉ A := fun b hb ha => h.disj b ha hb
  intro u v huv h1 h2
  by_cases hu : u ∈ B <;> by_cases hv : v ∈ B
  · exact g _ _ (h.cliqueB _ (extB_in τ hu) _ (extB_in τ hv) ((extB τ).injective.ne huv.ne))
      (fun k => nA _ (extB_in τ hu) k.1) (fun k => nA _ (extB_in τ hv) k.1)
  · have hvA : v ∉ A := fun k => h2 ⟨k, hu⟩
    have := h.homB v hvA hv u hu _ (extB_in τ hu) huv.symm
    simp only [extB_not_mem τ hv]
    exact g _ _ this.symm (fun k => hv k.2) (fun k => hvA k.1)
  · have huA : u ∉ A := fun k => h1 ⟨k, hv⟩
    have := h.homB u huA hu v hv _ (extB_in τ hv) huv
    simp only [extB_not_mem τ hu]
    exact g _ _ this (fun k => huA k.1) (fun k => hu k.2)
  · simp only [extB_not_mem τ hu, extB_not_mem τ hv]
    exact g _ _ huv h1 h2

theorem proper_iff {N : ℕ} (κ : W → Fin N) :
    (∀ u v, J.Adj u v → κ u ≠ κ v) ↔
      Good J A B κ ∧ ∀ a ∈ A, ∀ b ∈ B, κ a = κ b → ¬J.Adj a b := by
  constructor
  · exact fun h => ⟨fun u v k _ _ => h u v k, fun a _ b _ e k => h a b k e⟩
  · rintro ⟨g, h⟩ u v huv e
    by_cases h1 : u ∈ A ∧ v ∈ B
    · exact h u h1.1 v h1.2 e huv
    by_cases h2 : v ∈ A ∧ u ∈ B
    · exact h v h2.1 u h2.2 e.symm huv.symm
    exact g u v huv h1 h2 e

/-- Properness for `J` after permuting `B`. -/
theorem proper_comp_iff (h : HomPair J A B) {N : ℕ} (κ : W → Fin N)
    (τ : Equiv.Perm {x // x ∈ B}) :
    (∀ u v, J.Adj u v → κ (extB τ⁻¹ u) ≠ κ (extB τ⁻¹ v)) ↔
      Good J A B κ ∧ ∀ (a : {x // x ∈ A}) (b : {x // x ∈ B}), κ a = κ b → ¬J.Adj a (τ b) := by
  rw [proper_iff (A := A) (B := B) (J := J) (fun x => κ (extB τ⁻¹ x))]
  refine and_congr ⟨fun g => ?_, fun g => g.comp h τ⁻¹⟩ ⟨fun k a b e => ?_, fun k a ha b hb e => ?_⟩
  · have := g.comp h τ
    simpa [extB, map_inv] using this
  · refine k a a.2 (τ b) (τ b).2 ?_
    rw [extB_not_mem _ (h.disj _ a.2), extB_mem _ (τ b).2]
    simpa using e
  · replace e : κ (extB τ⁻¹ a) = κ (extB τ⁻¹ b) := e
    rw [extB_not_mem _ (h.disj _ ha), extB_mem _ hb] at e
    simpa using k ⟨a, ha⟩ _ e

/-- Properness for the split graph. -/
theorem split_proper_iff (h : HomPair J A B) {N : ℕ} (κ : W → Fin N) (s : Finset W) :
    (∀ u v, (splitPair J A B s).Adj u v → κ u ≠ κ v) ↔
      Good J A B κ ∧ ∀ (a : {x // x ∈ A}) (b : {x // x ∈ B}), κ a = κ b → (a : W) ∈ s := by
  constructor
  · refine fun k => ⟨fun u v huv h1 h2 => k u v ⟨huv.ne, Or.inr (Or.inr ⟨h1, h2, huv⟩)⟩, ?_⟩
    intro a b e
    by_contra hs
    exact k a b ⟨fun e' => h.disj _ a.2 (e' ▸ b.2), Or.inl ⟨a.2, b.2, hs⟩⟩ e
  · rintro ⟨g, k⟩ u v ⟨-, ⟨h1, h2, h3⟩ | ⟨h1, h2, h3⟩ | ⟨h1, h2, h3⟩⟩ e
    · exact h3 (k ⟨u, h1⟩ ⟨v, h2⟩ e)
    · exact h3 (k ⟨v, h1⟩ ⟨u, h2⟩ e.symm)
    · exact g u v h3 h1 h2 e

open Classical in
/-- The vertices of `A` made anticomplete to `B`. -/
def bad (J : SimpleGraph W) (φ : {x // x ∈ A} ↪ {x // x ∈ B}) (τ : Equiv.Perm {x // x ∈ B}) :
    Finset W :=
  (univ.filter fun a : {x // x ∈ A} => ¬J.Adj a (τ (φ a))).map (Function.Embedding.subtype _)

theorem mem_bad {φ : {x // x ∈ A} ↪ {x // x ∈ B}} {τ : Equiv.Perm {x // x ∈ B}}
    (a : {x // x ∈ A}) : (a : W) ∈ bad J φ τ ↔ ¬J.Adj a (τ (φ a)) := by
  simp [bad]

theorem bad_subset (φ : {x // x ∈ A} ↪ {x // x ∈ B}) (τ : Equiv.Perm {x // x ∈ B}) :
    bad J φ τ ⊆ A := by
  intro x hx
  simp only [bad, mem_map] at hx
  obtain ⟨a, -, rfl⟩ := hx
  exact a.2

/-- A permutation `σ` of `B` with `σ (φ a) = b` whenever `κ a = κ b`. -/
theorem exists_match (h : HomPair J A B) {N : ℕ} {κ : W → Fin N} (g : Good J A B κ)
    (φ : {x // x ∈ A} ↪ {x // x ∈ B}) :
    ∃ σ : Equiv.Perm {x // x ∈ B}, ∀ (a : {x // x ∈ A}) (b : {x // x ∈ B}), κ a = κ b →
      σ (φ a) = b := by
  classical
  have nA : ∀ b ∈ B, b ∉ A := fun b hb ha => h.disj b ha hb
  have injA : ∀ a a' : {x // x ∈ A}, κ a = κ a' → a = a' := fun a a' e => by
    by_contra hne
    exact g _ _ (h.cliqueA _ a.2 _ a'.2 fun e => hne (Subtype.ext e)) (fun k => nA _ k.2 a'.2)
      (fun k => nA _ k.2 a.2) e
  have injB : ∀ a a' : {x // x ∈ B}, κ a = κ a' → a = a' := fun a a' e => by
    by_contra hne
    exact g _ _ (h.cliqueB _ a.2 _ a'.2 fun e => hne (Subtype.ext e)) (fun k => nA _ a.2 k.1)
      (fun k => nA _ a'.2 k.1) e
  let s : Finset {x // x ∈ B} := univ.filter fun x => ∃ a b : W, ∃ (ha : a ∈ A), b ∈ B ∧
    φ ⟨a, ha⟩ = x ∧ κ a = κ b
  have hs : ∀ x : {x // x ∈ B}, ∃ b : W, x ∈ s → b ∈ B ∧ ∃ a, ∃ ha : a ∈ A, φ ⟨a, ha⟩ = x ∧ κ a = κ b := by
    intro x
    by_cases hx : x ∈ s
    · obtain ⟨a, b, ha, hb, e1, e2⟩ := (mem_filter.1 hx).2
      exact ⟨b, fun _ => ⟨hb, a, ha, e1, e2⟩⟩
    · exact ⟨x, fun k => absurd k hx⟩
  choose f hf using hs
  obtain ⟨σ, hσ⟩ := Finset.exists_equiv_extend_of_card_eq (α := {x // x ∈ B}) (t := B)
    (Fintype.card_coe B) (s := s) (f := f)
    (by
      intro y hy
      obtain ⟨x, hx, rfl⟩ := mem_image.1 hy
      exact (hf x hx).1)
    (by
      intro x hx y hy e
      obtain ⟨-, a, ha, e1, e2⟩ := hf x hx
      obtain ⟨-, a', ha', e1', e2'⟩ := hf y hy
      rw [← e1, ← e1', injA ⟨a, ha⟩ ⟨a', ha'⟩ (by rw [e2, e2', e])])
  refine ⟨σ, fun a b e => ?_⟩
  have hx : φ a ∈ s := mem_filter.2 ⟨mem_univ _, a, b, a.2, b.2, rfl, e⟩
  obtain ⟨hb, a', ha', e1, e2⟩ := hf _ hx
  have : (⟨a', ha'⟩ : {x // x ∈ A}) = a := φ.injective e1
  refine injB _ _ ?_
  rw [hσ _ hx, ← e2, ← e, ← this]

open Classical in
/-- For a fixed colouring the two sides count equally many permutations. -/
theorem count_eq (h : HomPair J A B) (φ : {x // x ∈ A} ↪ {x // x ∈ B}) {N : ℕ} (κ : W → Fin N)
    (m : MvPolynomial (Fin N) ℚ) :
    (∑ τ : Equiv.Perm {x // x ∈ B},
      if ∀ u v, J.Adj u v → κ (extB τ⁻¹ u) ≠ κ (extB τ⁻¹ v) then m else 0) =
    ∑ τ : Equiv.Perm {x // x ∈ B},
      if ∀ u v, (splitPair J A B (bad J φ τ)).Adj u v → κ u ≠ κ v then m else 0 := by
  by_cases g : Good J A B κ
  · obtain ⟨σ, hσ⟩ := exists_match h g φ
    refine Fintype.sum_equiv (Equiv.mulRight σ) _ _ fun τ => ?_
    refine if_congr ?_ rfl rfl
    rw [proper_comp_iff h, split_proper_iff h]
    refine and_congr_right fun _ => forall_congr' fun a => forall_congr' fun b =>
      forall_congr' fun e => ?_
    rw [mem_bad, Equiv.coe_mulRight, Equiv.Perm.mul_apply, hσ a b e]
  · refine Finset.sum_congr rfl fun τ _ => ?_
    rw [ite_eq_right fun k => g ((proper_comp_iff h κ τ).1 k).1,
      ite_eq_right fun k => g ((split_proper_iff h κ _).1 k).1]

/-- `(#B)! • X_J = ∑ τ, X_{split (bad τ)}`. -/
theorem sum_perm (h : HomPair J A B) (φ : {x // x ∈ A} ↪ {x // x ∈ B}) (N : ℕ) :
    ∑ τ : Equiv.Perm {x // x ∈ B}, chromSym N (splitPair J A B (bad J φ τ)) =
      ∑ _τ : Equiv.Perm {x // x ∈ B}, chromSym N J := by
  classical
  unfold chromSym
  rw [Finset.sum_comm]
  symm
  calc _ = ∑ τ : Equiv.Perm {x // x ∈ B}, ∑ κ : W → Fin N,
        if ∀ u v, J.Adj u v → κ (extB τ⁻¹ u) ≠ κ (extB τ⁻¹ v)
          then ∏ v, (X (κ v) : MvPolynomial (Fin N) ℚ) else 0 := by
        refine Finset.sum_congr rfl fun τ _ => ?_
        refine Fintype.sum_equiv ((extB τ⁻¹).arrowCongr (Equiv.refl _)) _ _ fun κ => ?_
        have e : ∀ x, ((extB τ⁻¹).arrowCongr (Equiv.refl (Fin N))) κ (extB τ⁻¹ x) = κ x := by
          intro x
          show κ ((extB τ⁻¹).symm (extB τ⁻¹ x)) = κ x
          rw [Equiv.symm_apply_apply]
        refine if_congr (by simp only [e]) ?_ rfl
        exact (Finset.prod_congr rfl fun x _ => by rw [e]).trans
          (Equiv.prod_comp (extB τ⁻¹) fun v =>
            (X (((extB τ⁻¹).arrowCongr (Equiv.refl (Fin N))) κ v) : MvPolynomial (Fin N) ℚ))
    _ = _ := by
        rw [Finset.sum_comm]
        exact Finset.sum_congr rfl fun κ _ => count_eq h φ κ _

end

end Avg

open Avg in
theorem averaging : Averaging := by
  classical
  intro W _ _ J A B h hc
  obtain ⟨φ⟩ : Nonempty ({x // x ∈ A} ↪ {x // x ∈ B}) :=
    Function.Embedding.nonempty_of_card_le (by simpa using hc)
  set c : ℚ := (Fintype.card (Equiv.Perm {x // x ∈ B}) : ℚ)⁻¹ with hcdef
  have c0 : (Fintype.card (Equiv.Perm {x // x ∈ B}) : ℚ) ≠ 0 :=
    Nat.cast_ne_zero.2 Fintype.card_ne_zero
  have mem : ∀ τ, bad J φ τ ∈ A.powerset := fun τ => mem_powerset.2 (bad_subset φ τ)
  refine ⟨fun s => ∑ τ, if bad J φ τ = s then c else 0, fun s => ?_, ?_, fun N => ?_⟩
  · exact Finset.sum_nonneg fun τ _ => by split_ifs <;> positivity
  · rw [Finset.sum_comm]
    simp only [Finset.sum_ite_eq, mem, ite_true]
    rw [Finset.sum_const, card_univ, nsmul_eq_mul, hcdef, mul_inv_cancel₀ c0]
  · simp only [Finset.sum_smul, ite_smul, zero_smul]
    rw [Finset.sum_comm]
    simp only [Finset.sum_ite_eq, mem, ite_true]
    rw [← Finset.smul_sum, sum_perm h φ N, Finset.sum_const, card_univ,
      ← Nat.cast_smul_eq_nsmul ℚ, smul_smul, hcdef, inv_mul_cancel₀ c0, one_smul]

end FHM

#print axioms FHM.averaging
