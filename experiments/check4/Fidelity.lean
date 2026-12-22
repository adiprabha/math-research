import Solution

/-! Independent tests of the definitions in comparator/Challenge.lean (copied verbatim in
Solution.lean; the comparator checks the identity).  Run from comparator/ with
`lake env lean Fidelity.lean`. -/

open MvPolynomial Finset
open Comparator (arcLift IsPCA chromSym)

namespace Check4

/-! ### 1. The manuscript's literal definition, with arcs as subsets of ℝ/ℤ -/

/-- `Arc(s,l)`: image in ℝ/ℤ of `[s, s+l]`. -/
def Arc (s l : ℝ) : Set (AddCircle (1 : ℝ)) :=
  (fun x : ℝ => (x : AddCircle (1 : ℝ))) '' Set.Icc s (s + l)

/-- `arcLift s l` is the full preimage of `Arc(s,l)`. -/
lemma mem_arcLift_iff (s l x : ℝ) : x ∈ arcLift s l ↔ (x : AddCircle (1 : ℝ)) ∈ Arc s l := by
  constructor
  · rintro ⟨m, h1, h2⟩
    refine ⟨x - m, ⟨by linarith, by linarith⟩, ?_⟩
    have : ((x - (x - m) : ℝ) : AddCircle (1 : ℝ)) = 0 :=
      (AddCircle.coe_eq_zero_iff (1 : ℝ)).2 ⟨m, by simp⟩
    rw [AddCircle.coe_sub, sub_eq_zero] at this
    exact this.symm
  · rintro ⟨y, ⟨h1, h2⟩, h⟩
    have h' : ((x - y : ℝ) : AddCircle (1 : ℝ)) = 0 := by
      rw [AddCircle.coe_sub, sub_eq_zero]; exact h.symm
    obtain ⟨m, hm⟩ := (AddCircle.coe_eq_zero_iff (1 : ℝ)).1 h'
    have hm' : (m : ℝ) = x - y := by simpa using hm
    exact ⟨m, by linarith, by linarith⟩

lemma subset_iff (s l s' l' : ℝ) : arcLift s l ⊆ arcLift s' l' ↔ Arc s l ⊆ Arc s' l' := by
  constructor
  · rintro h _ ⟨x, hx, rfl⟩
    exact (mem_arcLift_iff _ _ _).1 (h ⟨0, by simpa using hx.1, by simpa using hx.2⟩)
  · intro h x hx
    exact (mem_arcLift_iff _ _ _).2 (h ((mem_arcLift_iff _ _ _).1 hx))

lemma inter_iff (s l s' l' : ℝ) :
    (arcLift s l ∩ arcLift s' l').Nonempty ↔ (Arc s l ∩ Arc s' l').Nonempty := by
  constructor
  · rintro ⟨x, h, h'⟩
    exact ⟨x, (mem_arcLift_iff _ _ _).1 h, (mem_arcLift_iff _ _ _).1 h'⟩
  · rintro ⟨_, ⟨x, hx, rfl⟩, h'⟩
    exact ⟨x, ⟨0, by simpa using hx.1, by simpa using hx.2⟩, (mem_arcLift_iff _ _ _).2 h'⟩

/-- The manuscript's Definition of a proper circular arc graph, literally. -/
def ManuscriptPCA {V : Type*} (G : SimpleGraph V) : Prop :=
  ∃ s ℓ : V → ℝ, (∀ v, 0 ≤ ℓ v ∧ ℓ v < 1) ∧
    (∀ u v, u ≠ v → ¬Arc (s u) (ℓ u) ⊆ Arc (s v) (ℓ v)) ∧
    ∀ u v, G.Adj u v ↔ u ≠ v ∧ (Arc (s u) (ℓ u) ∩ Arc (s v) (ℓ v)).Nonempty

theorem manuscriptPCA_iff {V : Type*} (G : SimpleGraph V) : ManuscriptPCA G ↔ IsPCA G := by
  simp only [ManuscriptPCA, IsPCA, subset_iff, inter_iff]

/-! ### 2. Positive examples.  Arcs `[a v / q, (a v + p) / q]` with integers `a v`, `2p < q`. -/

theorem isPCA_of_int {V : Type*} (G : SimpleGraph V) (a : V → ℤ) (p q : ℤ) (hp : 0 ≤ p)
    (hq : 2 * p < q) (ha : ∀ v, 0 ≤ a v ∧ a v < q) (hinj : ∀ u v, u ≠ v → a u ≠ a v)
    (hadj : ∀ u v, G.Adj u v ↔ u ≠ v ∧ ∃ k ∈ ({-1, 0, 1} : Finset ℤ),
      a v + k * q ≤ a u + p ∧ a u ≤ a v + p + k * q) : IsPCA G := by
  have hq0 : (0 : ℝ) < q := by exact_mod_cast (by omega : (0 : ℤ) < q)
  have hqz : 0 < q := by omega
  refine ⟨fun v => a v / q, fun _ => p / q, fun v => ⟨by positivity, ?_⟩, ?_, ?_⟩
  · rw [div_lt_one hq0]; exact_mod_cast (by omega : p < q)
  · intro u v huv h
    have key : ∀ x k : ℤ, (a v / q : ℝ) + k ≤ x / q → (x / q : ℝ) ≤ a v / q + p / q + k →
        a v + k * q ≤ x ∧ x ≤ a v + p + k * q := by
      intro x k h1 h2
      have e1 : ((a v : ℝ) + k * q) / q ≤ x / q := by rw [add_div, mul_div_cancel_right₀ _ hq0.ne']; exact h1
      have e2 : (x : ℝ) / q ≤ (a v + p + k * q) / q := by
        rw [add_div, add_div, mul_div_cancel_right₀ _ hq0.ne']; exact h2
      rw [div_le_div_iff_of_pos_right hq0] at e1 e2
      exact ⟨by exact_mod_cast e1, by exact_mod_cast e2⟩
    obtain ⟨k, h1, h2⟩ := h (show (a u / q : ℝ) ∈ _ from ⟨0, by simp, by
      have : (0 : ℝ) ≤ p / q := by positivity
      push_cast; linarith⟩)
    obtain ⟨k', h3, h4⟩ := h (show ((a u + p : ℤ) / q : ℝ) ∈ _ from ⟨0, by
      have : (0 : ℝ) ≤ p / q := by positivity
      push_cast; rw [add_div]; linarith, by push_cast; rw [add_div]; linarith⟩)
    obtain ⟨h1, h2⟩ := key _ _ h1 h2
    obtain ⟨h3, h4⟩ := key _ _ h3 h4
    have hu := ha u; have hv := ha v; have hne := hinj u v huv
    rcases lt_trichotomy k' k with hk | rfl | hk
    · nlinarith [mul_le_mul_of_nonneg_right (show k' + 1 ≤ k by omega) hqz.le]
    · have e : a u = a v + k' * q := by linarith
      rcases lt_trichotomy k' 0 with h0 | rfl | h0
      · nlinarith [mul_le_mul_of_nonneg_right (show k' + 1 ≤ 0 by omega) hqz.le]
      · exact hne (by simpa using e)
      · nlinarith [mul_le_mul_of_nonneg_right (show 1 ≤ k' by omega) hqz.le]
    · nlinarith [mul_le_mul_of_nonneg_right (show k + 1 ≤ k' by omega) hqz.le]
  · intro u v
    rw [hadj]
    refine and_congr_right fun _ => ?_
    have hu := ha u; have hv := ha v
    constructor
    · rintro ⟨k, -, h1, h2⟩
      -- common point: max of the two left ends
      refine ⟨max (a u / q : ℝ) (a v / q + k), ⟨0, by simp, ?_⟩, ⟨k, le_max_right _ _, ?_⟩⟩
      · have : (0 : ℝ) ≤ p / q := by positivity
        have e : ((a v : ℝ) + k * q) / q ≤ (a u + p) / q :=
          div_le_div_of_nonneg_right (by exact_mod_cast h1) hq0.le
        rw [add_div, add_div, mul_div_cancel_right₀ _ hq0.ne'] at e
        exact max_le (by push_cast; linarith) (by push_cast; linarith)
      · have : (0 : ℝ) ≤ p / q := by positivity
        have e : (a u : ℝ) / q ≤ (a v + p + k * q) / q :=
          div_le_div_of_nonneg_right (by exact_mod_cast h2) hq0.le
        rw [add_div, add_div, mul_div_cancel_right₀ _ hq0.ne'] at e
        exact max_le (by linarith) (by linarith)
    · rintro ⟨x, ⟨m, h1, h2⟩, ⟨m', h3, h4⟩⟩
      have e1 : ((a v : ℝ) + (m' - m : ℤ) * q) / q ≤ (a u + p) / q := by
        rw [add_div, add_div, mul_div_cancel_right₀ _ hq0.ne']; push_cast; linarith
      have e2 : (a u : ℝ) / q ≤ (a v + p + (m' - m : ℤ) * q) / q := by
        rw [add_div, add_div, mul_div_cancel_right₀ _ hq0.ne']; push_cast; linarith
      rw [div_le_div_iff_of_pos_right hq0] at e1 e2
      have e1 : a v + (m' - m) * q ≤ a u + p := by exact_mod_cast e1
      have e2 : a u ≤ a v + p + (m' - m) * q := by exact_mod_cast e2
      refine ⟨m' - m, ?_, e1, e2⟩
      have b1 : m' - m < 2 := by
        by_contra hc
        nlinarith [mul_le_mul_of_nonneg_right (show 2 ≤ m' - m by omega) hqz.le]
      have b2 : -2 < m' - m := by
        by_contra hc
        nlinarith [mul_le_mul_of_nonneg_right (show m' - m ≤ -2 by omega) hqz.le]
      simp only [Finset.mem_insert, Finset.mem_singleton]; omega

def ofFin {n : ℕ} (E : Finset (Fin n × Fin n)) : SimpleGraph (Fin n) where
  Adj u v := u ≠ v ∧ ((u, v) ∈ E ∨ (v, u) ∈ E)
  symm := ⟨fun _ _ h => ⟨h.1.symm, h.2.symm⟩⟩
  loopless := ⟨fun _ h => h.1 rfl⟩
instance {n : ℕ} (E : Finset (Fin n × Fin n)) : DecidableRel (ofFin E).Adj :=
  fun u v => inferInstanceAs (Decidable (u ≠ v ∧ ((u, v) ∈ E ∨ (v, u) ∈ E)))

/-- the graph with no vertices -/
theorem pca_empty (G : SimpleGraph (Fin 0)) : IsPCA G :=
  ⟨fun _ => 0, fun _ => 0, fun v => v.elim0, fun v => v.elim0, fun v => v.elim0⟩
/-- `K_1` -/
theorem pca_K1 : IsPCA (⊤ : SimpleGraph (Fin 1)) :=
  isPCA_of_int _ ![0] 0 1 (by decide) (by decide) (by decide) (by decide) (by decide)
/-- two isolated vertices -/
theorem pca_E2 : IsPCA (⊥ : SimpleGraph (Fin 2)) :=
  isPCA_of_int _ ![0, 1] 0 2 (by decide) (by decide) (by decide) (by decide) (by decide)
/-- `K_2` (twins) -/
theorem pca_K2 : IsPCA (⊤ : SimpleGraph (Fin 2)) :=
  isPCA_of_int _ ![0, 1] 1 4 (by decide) (by decide) (by decide) (by decide) (by decide)
/-- `K_3` (three mutual twins) -/
theorem pca_K3 : IsPCA (⊤ : SimpleGraph (Fin 3)) :=
  isPCA_of_int _ ![0, 1, 2] 2 6 (by decide) (by decide) (by decide) (by decide) (by decide)
/-- `K_2 ⊔ K_1` (disconnected, with twins) -/
theorem pca_K2K1 : IsPCA (ofFin {((0 : Fin 3), (1 : Fin 3))}) :=
  isPCA_of_int _ ![0, 1, 5] 1 10 (by decide) (by decide) (by decide) (by decide) (by decide)
/-- `C_4` -/
theorem pca_C4 : IsPCA (ofFin {((0 : Fin 4), (1 : Fin 4)), (1, 2), (2, 3), (3, 0)}) :=
  isPCA_of_int _ ![0, 1, 2, 3] 1 4 (by decide) (by decide) (by decide) (by decide) (by decide)
/-- `C_5` -/
theorem pca_C5 : IsPCA (ofFin {((0 : Fin 5), (1 : Fin 5)), (1, 2), (2, 3), (3, 4), (4, 0)}) :=
  isPCA_of_int _ ![0, 1, 2, 3, 4] 1 5 (by decide) (by decide) (by decide) (by decide) (by decide)
/-- `C_4` with one vertex doubled (true twins `0, 4` in a non-complete graph) -/
theorem pca_C4twin : IsPCA (ofFin {((0 : Fin 5), (1 : Fin 5)), (1, 2), (2, 3), (3, 0),
    (4, 0), (4, 1), (4, 3)}) :=
  isPCA_of_int _ ![0, 10, 20, 30, 1] 11 40 (by decide) (by decide) (by decide) (by decide)
    (by decide)

/-! ### 3. Negative example: the claw `K_{1,3}` -/

/-- An arc that meets `[s,s+l]` and is not contained in it contains `s` or `s+l` (mod 1). -/
lemma end_mem {s l s' l' : ℝ} (hm : (arcLift s l ∩ arcLift s' l').Nonempty)
    (hn : ¬arcLift s' l' ⊆ arcLift s l) : s ∈ arcLift s' l' ∨ s + l ∈ arcLift s' l' := by
  by_contra hc
  push Not at hc
  obtain ⟨x, ⟨m, h1, h2⟩, ⟨m', h3, h4⟩⟩ := hm
  have a1 : s + m < s' + m' := by
    by_contra hlt
    exact hc.1 ⟨m' - m, by push_cast; linarith, by push_cast; linarith⟩
  have a2 : s' + l' + m' < s + l + m := by
    by_contra hlt
    exact hc.2 ⟨m' - m, by push_cast; linarith, by push_cast; linarith⟩
  refine hn ?_
  rintro y ⟨k, h5, h6⟩
  exact ⟨k + m - m', by push_cast; linarith, by push_cast; linarith⟩

theorem claw_not_pca {V : Type*} (G : SimpleGraph V) (c x y z : V) (hx : G.Adj c x)
    (hy : G.Adj c y) (hz : G.Adj c z) (xy : x ≠ y) (yz : y ≠ z) (xz : x ≠ z)
    (nxy : ¬G.Adj x y) (nyz : ¬G.Adj y z) (nxz : ¬G.Adj x z) : ¬IsPCA G := by
  rintro ⟨s, l, -, hp, hadj⟩
  have e : ∀ w, G.Adj c w → s c ∈ arcLift (s w) (l w) ∨ s c + l c ∈ arcLift (s w) (l w) :=
    fun w hw => end_mem ((hadj c w).1 hw).2 (hp w c ((hadj c w).1 hw).1.symm)
  have d : ∀ u v, u ≠ v → ¬G.Adj u v → ∀ t, t ∈ arcLift (s u) (l u) → t ∉ arcLift (s v) (l v) :=
    fun u v huv hn t h1 h2 => hn ((hadj u v).2 ⟨huv, t, h1, h2⟩)
  have := d x y xy nxy; have := d y z yz nyz; have := d x z xz nxz
  rcases e x hx with h1 | h1 <;> rcases e y hy with h2 | h2 <;> rcases e z hz with h3 | h3 <;>
    simp_all

theorem claw_not_pca' : ¬IsPCA (ofFin {((0 : Fin 4), (1 : Fin 4)), (0, 2), (0, 3)}) :=
  claw_not_pca _ 0 1 2 3 (by decide) (by decide) (by decide) (by decide) (by decide) (by decide)
    (by decide) (by decide) (by decide)

/-! ### 4. Applying the theorem to degenerate graphs type-checks -/
example (G : SimpleGraph (Fin 0)) := Comparator.pca_epositive G (pca_empty G)
example (G : SimpleGraph (Fin 0)) (N : ℕ) : chromSym N G = 1 := by
  simp [chromSym]
example := Comparator.pca_epositive _ pca_K2K1
/-- the theorem with the manuscript's definition of the graph class -/
theorem pca_epositive_manuscript {V : Type*} [Fintype V] [DecidableEq V] (G : SimpleGraph V)
    (hG : ManuscriptPCA G) :
    ∃ P : MvPolynomial ℕ ℚ, (∀ d, 0 ≤ P.coeff d) ∧
      ∀ N, aeval (fun j : ℕ => esymm (Fin N) ℚ (j + 1)) P = chromSym N G :=
  Comparator.pca_epositive G ((manuscriptPCA_iff G).1 hG)

end Check4

#print axioms Comparator.pca_epositive
#print axioms Check4.pca_epositive_manuscript
#print axioms Check4.manuscriptPCA_iff
#print axioms Check4.claw_not_pca'
#print axioms Check4.pca_C5
