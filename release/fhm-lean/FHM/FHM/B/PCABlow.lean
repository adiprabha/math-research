import FHM.B.Components

/-!
# Component `PCABlow` (Lemmas B:lem:pca-sub, B:lem:pca-blow)

All copies are inserted at once.  With an injective `r : W → [0,1]` and a small `δ > 0` the vertex
`w` gets the arc `[s - δ + δ r(w), s + ℓ + δ + δ r(w)]`, where `s, ℓ` belong to `π w`: the arc of
`π w`, thickened by `δ` and then shifted by `δ r(w)`.
-/

noncomputable section

open Filter Topology

namespace FHM

namespace Blow

/-- Disjoint arcs have positive distance.  (`ℓ = 0` gives the distance of a point from an arc.) -/
theorem sep {s ℓ t k : ℝ} (hℓ : 0 ≤ ℓ) (hk : 0 ≤ k)
    (h : ∀ z, z ∈ arcLift s ℓ → z ∉ arcLift t k) :
    ∃ ε > 0, ∀ x ∈ arcLift s ℓ, ∀ y ∈ arcLift t k, ε ≤ |x - y| := by
  have h1 := Int.floor_le (s - t)
  have h2 := Int.lt_floor_add_one (s - t)
  set m := ⌊s - t⌋
  have a1 : t + k + m < s := by
    by_contra hc
    exact h s ⟨0, by simp, by simpa using hℓ⟩ ⟨m, by linarith, by linarith⟩
  have a2 : s + ℓ < t + m + 1 := by
    by_contra hc
    exact h (t + m + 1) ⟨0, by push_cast; linarith, by push_cast; linarith⟩
      ⟨m + 1, by push_cast; linarith, by push_cast; linarith⟩
  refine ⟨min (s - (t + k + m)) (t + m + 1 - (s + ℓ)), lt_min (by linarith) (by linarith), ?_⟩
  rintro x ⟨i, hx1, hx2⟩ y ⟨j, hy1, hy2⟩
  rcases le_or_gt (j - i) m with hj | hj
  · have : (j : ℝ) - i ≤ m := by exact_mod_cast hj
    exact (min_le_left _ _).trans (le_trans (by linarith) (le_abs_self _))
  · have : (m : ℝ) + 1 ≤ j - i := by exact_mod_cast hj
    exact (min_le_right _ _).trans (le_trans (by linarith) (neg_le_abs _))

/-- A slightly shifted arc is not contained in the original one. -/
theorem shift_not_subset {a b L δ : ℝ} (hab : a ≠ b) (hd : |a - b| ≤ δ) (hL : 0 ≤ L)
    (hLδ : L + δ < 1) : ¬arcLift a L ⊆ arcLift b L := by
  intro h
  have hd := abs_le.1 hd
  rcases lt_or_gt_of_ne hab with hlt | hlt
  · obtain ⟨k, h1, h2⟩ := h (show a ∈ arcLift a L from ⟨0, by simp, by simpa using hL⟩)
    rcases le_or_gt 0 k with hk | hk
    · have : (0 : ℝ) ≤ k := by exact_mod_cast hk
      linarith
    · have : (k : ℝ) + 1 ≤ 0 := by exact_mod_cast hk
      linarith
  · obtain ⟨k, h1, h2⟩ := h (show a + L ∈ arcLift a L from ⟨0, by simpa using hL, by simp⟩)
    rcases le_or_gt k 0 with hk | hk
    · have : (k : ℝ) ≤ 0 := by exact_mod_cast hk
      linarith
    · have : (1 : ℝ) ≤ k := by exact_mod_cast hk
      linarith

theorem shift_meet {a b L δ : ℝ} (hd : |a - b| ≤ δ) (hL : δ ≤ L) :
    (arcLift a L ∩ arcLift b L).Nonempty := by
  have hd := abs_le.1 hd
  refine ⟨max a b, ⟨0, ?_, ?_⟩, ⟨0, ?_, ?_⟩⟩ <;> rcases max_cases a b with ⟨e, h⟩ | ⟨e, h⟩ <;>
    rw [e] <;> push_cast <;> linarith

theorem subset_thick {s ℓ δ r : ℝ} (hδ : 0 ≤ δ) (h0 : 0 ≤ r) (h1 : r ≤ 1) :
    arcLift s ℓ ⊆ arcLift (s - δ + δ * r) (ℓ + 2 * δ) := by
  rintro x ⟨m, a, b⟩
  have := mul_nonneg hδ h0
  have := mul_le_of_le_one_right hδ h1
  exact ⟨m, by linarith, by linarith⟩

theorem thick_near {s ℓ δ r : ℝ} (hℓ : 0 ≤ ℓ) (hδ : 0 ≤ δ) (h0 : 0 ≤ r) (h1 : r ≤ 1) {x : ℝ}
    (hx : x ∈ arcLift (s - δ + δ * r) (ℓ + 2 * δ)) : ∃ y ∈ arcLift s ℓ, |x - y| ≤ 2 * δ := by
  obtain ⟨m, a, b⟩ := hx
  have := mul_nonneg hδ h0
  have := mul_le_of_le_one_right hδ h1
  rcases le_or_gt x (s + m) with c | c
  · exact ⟨s + m, ⟨m, le_rfl, by linarith⟩, abs_le.2 ⟨by linarith, by linarith⟩⟩
  rcases le_or_gt x (s + ℓ + m) with d | d
  · exact ⟨x, ⟨m, c.le, d⟩, by simpa using hδ⟩
  · exact ⟨s + ℓ + m, ⟨m, by linarith, le_rfl⟩, abs_le.2 ⟨by linarith, by linarith⟩⟩

/-- One `δ` for finitely many conditions. -/
theorem small {c ε : ℝ} (hε : 0 < ε) : ∀ᶠ δ in 𝓝[>] (0 : ℝ), c * δ < ε := by
  have : Tendsto (fun δ : ℝ => c * δ) (𝓝[>] 0) (𝓝 (c * 0)) :=
    (tendsto_id.const_mul c).mono_left nhdsWithin_le_nhds
  rw [mul_zero] at this
  exact this.eventually_lt_const hε

end Blow

open Blow in
theorem pcaBlow : PCABlow := by
  intro V W _ _ G π ⟨s, ℓ, hℓ, hsub, hadj⟩
  have ev1 : ∀ᶠ δ in 𝓝[>] (0 : ℝ), ∀ v, 3 * δ < 1 - ℓ v :=
    eventually_all.2 fun v => small (by linarith [(hℓ v).2])
  have ev2 : ∀ᶠ δ in 𝓝[>] (0 : ℝ), ∀ u v, u ≠ v →
      ∃ x ∈ arcLift (s u) (ℓ u), ∀ y ∈ arcLift (s v) (ℓ v), 2 * δ < |x - y| := by
    refine eventually_all.2 fun u => eventually_all.2 fun v => ?_
    by_cases huv : u = v
    · exact Eventually.of_forall fun _ h => absurd huv h
    obtain ⟨x, hx, hx'⟩ := Set.not_subset.1 (hsub u v huv)
    have mem0 : x ∈ arcLift x 0 := ⟨0, by simp, by simp⟩
    obtain ⟨ε, hε, hs⟩ := sep (s := x) (ℓ := 0) (t := s v) (k := ℓ v) le_rfl (hℓ v).1 (by
      rintro z ⟨i, a, b⟩ ⟨j, c, d⟩
      exact hx' ⟨j - i, by push_cast; linarith, by push_cast; linarith⟩)
    filter_upwards [small (c := 2) hε] with δ hδ _
    exact ⟨x, hx, fun y hy => hδ.trans_le (hs x mem0 y hy)⟩
  have ev3 : ∀ᶠ δ in 𝓝[>] (0 : ℝ), ∀ u v,
      ¬(arcLift (s u) (ℓ u) ∩ arcLift (s v) (ℓ v)).Nonempty →
      ∀ x ∈ arcLift (s u) (ℓ u), ∀ y ∈ arcLift (s v) (ℓ v), 4 * δ < |x - y| := by
    refine eventually_all.2 fun u => eventually_all.2 fun v => ?_
    by_cases huv : (arcLift (s u) (ℓ u) ∩ arcLift (s v) (ℓ v)).Nonempty
    · exact Eventually.of_forall fun _ h => absurd huv h
    obtain ⟨ε, hε, hs⟩ := sep (hℓ u).1 (hℓ v).1 fun z hz hz' => huv ⟨z, hz, hz'⟩
    filter_upwards [small (c := 4) hε] with δ hδ _ x hx y hy
    exact hδ.trans_le (hs x hx y hy)
  obtain ⟨δ, ⟨⟨h1, h2⟩, h3⟩, hδ⟩ := (((ev1.and ev2).and ev3).and self_mem_nhdsWithin).exists
  replace hδ : 0 < δ := hδ
  -- an injective function to `[0,1]`
  obtain ⟨r, r0, r1, rinj⟩ : ∃ r : W → ℝ, (∀ w, 0 ≤ r w) ∧ (∀ w, r w ≤ 1) ∧
      ∀ w w', w ≠ w' → r w ≠ r w' := by
    let e := Fintype.equivFin W
    refine ⟨fun w => ((e w).val : ℝ) / Fintype.card W, fun w => by positivity, fun w => ?_, ?_⟩
    · exact div_le_one_of_le₀ (by exact_mod_cast (e w).2.le) (by positivity)
    · intro w w' hne he
      have : Nonempty W := ⟨w⟩
      have hc : (Fintype.card W : ℝ) ≠ 0 := Nat.cast_ne_zero.2 Fintype.card_ne_zero
      have := (div_left_inj' hc).1 he
      exact hne (e.injective (Fin.ext (by exact_mod_cast this)))
  -- two copies of the same vertex
  have close : ∀ w w', π w = π w' →
      |(s (π w) - δ + δ * r w) - (s (π w') - δ + δ * r w')| ≤ δ := by
    intro w w' e
    have := mul_nonneg hδ.le (r0 w)
    have := mul_nonneg hδ.le (r0 w')
    have := mul_le_of_le_one_right hδ.le (r1 w)
    have := mul_le_of_le_one_right hδ.le (r1 w')
    rw [e]
    exact abs_le.2 ⟨by linarith, by linarith⟩
  refine ⟨fun w => s (π w) - δ + δ * r w, fun w => ℓ (π w) + 2 * δ, fun w => ?_, ?_, ?_⟩
  · have := h1 (π w)
    have := (hℓ (π w)).1
    constructor <;> linarith
  · intro w w' hne
    by_cases e : π w = π w'
    · have h := close w w' e
      have hh := h1 (π w')
      have hl := (hℓ (π w')).1
      dsimp only
      rw [e] at h ⊢
      refine shift_not_subset ?_ h (by linarith) (by linarith)
      intro k
      exact rinj w w' hne (mul_left_cancel₀ hδ.ne' (add_left_cancel k))
    · intro hs
      obtain ⟨x, hx, hx'⟩ := h2 _ _ e
      obtain ⟨y, hy, hxy⟩ := thick_near (hℓ _).1 hδ.le (r0 w') (r1 w')
        (hs (subset_thick hδ.le (r0 w) (r1 w) hx))
      exact absurd (hx' y hy) hxy.not_gt
  · intro w w'
    refine and_congr_right fun hne => ?_
    by_cases e : π w = π w'
    · refine iff_of_true (Or.inl e) ?_
      have h := close w w' e
      have hl := (hℓ (π w')).1
      dsimp only
      rw [e] at h ⊢
      exact shift_meet h (by linarith)
    · rw [hadj, or_iff_right e, and_iff_right e]
      constructor
      · rintro ⟨x, hx, hx'⟩
        exact ⟨x, subset_thick hδ.le (r0 w) (r1 w) hx, subset_thick hδ.le (r0 w') (r1 w') hx'⟩
      · rintro ⟨x, hx, hx'⟩
        by_contra hdis
        obtain ⟨y, hy, hxy⟩ := thick_near (hℓ _).1 hδ.le (r0 w) (r1 w) hx
        obtain ⟨y', hy', hxy'⟩ := thick_near (hℓ _).1 hδ.le (r0 w') (r1 w') hx'
        have := h3 _ _ hdis y hy y' hy'
        have t : |y - y'| ≤ |x - y| + |x - y'| := by
          have := abs_sub_le y x y'
          rwa [abs_sub_comm y x] at this
        linarith

end FHM

#print axioms FHM.pcaBlow
