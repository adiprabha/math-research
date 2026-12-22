import FHM.B.Components
import FHM.B.Basics

/-!
# Component `OrderToPCA` (proof of Proposition B:prop:arc, Steps 1–5)

A cyclic order with interval adjacency yields a proper circular arc representation.  The right end
of the arc of `i` is `g i = R i + (i - R i + n) / (n + 1)`; this replaces `R i + (i - f i)/(n + 1)`
of the manuscript and has the same properties, without the auxiliary function `f`.
-/

noncomputable section

namespace FHM

/-- Membership in an arc whose data are scaled by `n`. -/
theorem mem_arcLift_scaled {n : ℕ} (hn : 0 < n) (a b x : ℝ) :
    x / n ∈ arcLift (a / n) ((b - a) / n) ↔ ∃ k : ℤ, a + k * n ≤ x ∧ x ≤ b + k * n := by
  have hn' : (0 : ℝ) < n := by exact_mod_cast hn
  have h1 : ∀ k : ℤ, a / n + k = (a + k * n) / n := fun k => by field_simp
  have h2 : ∀ k : ℤ, a / n + (b - a) / n + k = (b + k * n) / n := fun k => by field_simp; ring
  simp only [arcLift, Set.mem_ofPred_eq, h1, h2, div_le_div_iff_of_pos_right hn']

/-- Step 1: the reach function. -/
theorem exists_reach {n : ℕ} (hn : 0 < n) (T : ℤ → ℤ → Prop)
    (hT1 : ∀ i j, T i j → i < j ∧ j < i + n)
    (hT2 : ∀ i j, T i j ↔ T (i + n) (j + n))
    (hT3 : ∀ i t j, i < t → t < j → T i j → T i t ∧ T t j) :
    ∃ R : ℤ → ℤ, (∀ i, i ≤ R i ∧ R i < i + n) ∧ (∀ i, R (i + n) = R i + n) ∧
      (∀ i j, i < j → (T i j ↔ j ≤ R i)) ∧ ∀ i, R i ≤ R (i + 1) := by
  have key : ∀ i, ∃ r : ℤ, (r = i ∨ T i r) ∧ ∀ z, (z = i ∨ T i z) → z ≤ r := fun i =>
    Int.exists_greatest_of_bdd ⟨i + n, fun z hz => by
      rcases hz with h | h
      · omega
      · exact (hT1 _ _ h).2.le⟩ ⟨i, Or.inl rfl⟩
  choose R hR hmax using key
  have hle : ∀ i, i ≤ R i := fun i => hmax i i (Or.inl rfl)
  refine ⟨R, fun i => ⟨hle i, ?_⟩, fun i => ?_, fun i j hij => ⟨fun h => hmax i j (Or.inr h), ?_⟩,
    fun i => ?_⟩
  · rcases hR i with h | h
    · omega
    · exact (hT1 _ _ h).2
  · apply le_antisymm
    · have : R (i + n) - n ≤ R i := by
        apply hmax
        rcases hR (i + n) with h | h
        · left; omega
        · right
          rw [hT2]
          simpa using h
      omega
    · apply hmax
      rcases hR i with h | h
      · left; omega
      · right; exact (hT2 _ _).1 h
  · intro hj
    rcases hR i with h | h
    · omega
    · rcases hj.lt_or_eq with h' | h'
      · exact (hT3 i j (R i) hij h' h).1
      · rw [h']; exact h
  · rcases lt_or_ge (i + 1) (R i) with h | h
    · rcases hR i with h' | h'
      · omega
      · exact hmax _ _ (Or.inr (hT3 i (i + 1) (R i) (by omega) h h').2)
    · exact h.trans (hle _)

/-- Step 2: strictly increasing right ends. -/
theorem exists_right_ends {n : ℕ} (R : ℤ → ℤ)
    (h1 : ∀ i, i ≤ R i ∧ R i < i + n) (h2 : ∀ i, R (i + n) = R i + n)
    (h3 : ∀ i, R i ≤ R (i + 1)) :
    ∃ g : ℤ → ℝ, (∀ i, (R i : ℝ) ≤ g i ∧ g i < R i + 1) ∧ StrictMono g ∧
      ∀ i (k : ℤ), g (i + k * n) = g i + k * n := by
  have hn : (0 : ℝ) < n + 1 := by positivity
  have hR : ∀ i (k : ℤ), R (i + k * n) = R i + k * n := by
    intro i k
    induction k using Int.induction_on with
    | zero => simp
    | succ k ih => rw [show i + (k + 1 : ℤ) * n = i + k * n + n by ring, h2, ih]; ring
    | pred k ih =>
      have := h2 (i + (-k - 1 : ℤ) * n)
      rw [show i + (-k - 1 : ℤ) * n + n = i + -k * n by ring, ih] at this
      linarith
  refine ⟨fun i => R i + ((i - R i + n : ℤ) : ℝ) / (n + 1), fun i => ⟨?_, ?_⟩, ?_, fun i k => ?_⟩
  · have : (0 : ℝ) ≤ ((i - R i + n : ℤ) : ℝ) := by exact_mod_cast (by linarith [(h1 i).2])
    have := div_nonneg this hn.le
    linarith
  · have h : ((i - R i + n : ℤ) : ℝ) < n + 1 := by
      have : i - R i + n < (n : ℤ) + 1 := by linarith [(h1 i).1]
      exact_mod_cast this
    have := (div_lt_one hn).2 h
    linarith
  · refine strictMono_int_of_lt_succ fun i => ?_
    have h : (R i : ℝ) ≤ R (i + 1) := by exact_mod_cast h3 i
    have e : ∀ j : ℤ, (R j : ℝ) + ((j - R j + n : ℤ) : ℝ) / (n + 1) =
        (n * R j + j + n) / (n + 1) := fun j => by
      push_cast; field_simp; ring
    rw [e, e, div_lt_div_iff_of_pos_right hn]
    have : (n : ℝ) * R i ≤ n * R (i + 1) := mul_le_mul_of_nonneg_left h (by positivity)
    push_cast
    linarith
  · beta_reduce
    rw [hR, show i + k * n - (R i + k * n) + (n : ℤ) = i - R i + n by ring]
    push_cast
    ring

/-- Component `OrderToPCA`. -/
theorem orderToPCA : OrderToPCA := by
  intro V _ G ⟨n, v, T, hn, hv, hsurj, hT1, hT2, hT3, hadj⟩
  obtain ⟨R, r1, r2, r3, r4⟩ := exists_reach hn T hT1 hT2 hT3
  obtain ⟨g, g1, g2, g3⟩ := exists_right_ends R r1 r2 r4
  have hn' : (0 : ℝ) < n := by exact_mod_cast hn
  obtain ⟨p, hp⟩ := hsurj.hasRightInverse
  -- lower and upper bounds for `g`
  have glo : ∀ i : ℤ, (i : ℝ) ≤ g i := fun i =>
    le_trans (by exact_mod_cast (r1 i).1) (g1 i).1
  have ghi : ∀ i : ℤ, g i < i + n := fun i =>
    lt_of_lt_of_le (g1 i).2 (by exact_mod_cast (r1 i).2)
  -- `v` along a residue class
  have hvk : ∀ i (k : ℤ), v (i + k * n) = v i := fun i k =>
    ((hv _ _).2 ⟨-k, by ring⟩)
  -- (B:eq:lift)
  have mem : ∀ (x : ℝ) (w : V), x / n ∈ arcLift ((p w : ℝ) / n) ((g (p w) - p w) / n) ↔
      ∃ i : ℤ, v i = w ∧ (i : ℝ) ≤ x ∧ x ≤ g i := by
    intro x w
    rw [mem_arcLift_scaled hn]
    constructor
    · rintro ⟨k, h1, h2⟩
      refine ⟨p w + k * n, by rw [hvk, hp], by push_cast; exact h1, by rw [g3]; exact h2⟩
    · rintro ⟨i, h0, h1, h2⟩
      obtain ⟨k, hk⟩ := (hv (p w) i).1 (by rw [hp, h0])
      have hi : i = p w + k * n := by linarith
      subst hi
      refine ⟨k, by push_cast at h1; exact h1, by rw [g3] at h2; exact h2⟩
  -- Step 5, one direction: meeting intervals
  have meet : ∀ i j : ℤ, i < j → ((j : ℝ) ≤ g i ↔ T i j) := by
    intro i j hij
    rw [r3 i j hij]
    constructor
    · intro h
      have : (j : ℝ) < R i + 1 := h.trans_lt (g1 i).2
      have : j < R i + 1 := by exact_mod_cast this
      omega
    · intro h
      exact le_trans (by exact_mod_cast h) (g1 i).1
  refine ⟨fun w => (p w : ℝ) / n, fun w => (g (p w) - p w) / n, fun w => ⟨?_, ?_⟩, ?_, ?_⟩
  · exact div_nonneg (by linarith [glo (p w)]) hn'.le
  · rw [div_lt_one hn']; linarith [ghi (p w)]
  · -- Step 4: no arc contains another
    intro u w huw hsub
    obtain ⟨i, hi, i1, i2⟩ := (mem (p u) w).1
      (hsub ((mem _ u).2 ⟨p u, hp u, le_rfl, glo _⟩))
    have hlt : i < p u := by
      rcases lt_trichotomy i (p u) with h | h | h
      · exact h
      · exact absurd (by rw [← hi, h, hp]) huw
      · exact absurd (by exact_mod_cast i1 : i ≤ p u) (not_le.2 h)
    have hg := g2 hlt
    -- a point of the arc of `u` just after the arc of `w`
    obtain ⟨y, y1, y2⟩ := exists_between (lt_min hg (ghi i))
    obtain ⟨j, hj, j1, j2⟩ := (mem y w).1
      (hsub ((mem _ u).2 ⟨p u, hp u, (i2.trans y1.le), (y2.trans_le (min_le_left _ _)).le⟩))
    have y3 := y2.trans_le (min_le_right _ _)
    obtain ⟨k, hk⟩ := (hv i j).1 (by rw [hi, hj])
    have hij : i < j := g2.lt_iff_lt.1 (y1.trans_le j2)
    have hji : j < i + n := by exact_mod_cast j1.trans_lt y3
    have k1 : 0 < (n : ℤ) * k := by omega
    have k2 : (n : ℤ) * k < n * 1 := by omega
    have hnz : (0 : ℤ) < n := by exact_mod_cast hn
    have := pos_of_mul_pos_right k1 hnz.le
    have := lt_of_mul_lt_mul_left k2 hnz.le
    omega
  · -- Step 5: adjacency
    intro u w
    constructor
    · intro h
      refine ⟨h.ne, ?_⟩
      obtain ⟨i, j, hT, hc⟩ := (hadj u w).1 h
      have hij := (hT1 _ _ hT).1
      have hj := (meet i j hij).2 hT
      have hij' : (i : ℝ) ≤ j := by exact_mod_cast hij.le
      rcases hc with ⟨a, b⟩ | ⟨a, b⟩
      · exact ⟨(j : ℝ) / n, (mem _ u).2 ⟨i, a, hij', hj⟩, (mem _ w).2 ⟨j, b, le_rfl, glo j⟩⟩
      · exact ⟨(j : ℝ) / n, (mem _ u).2 ⟨j, b, le_rfl, glo j⟩, (mem _ w).2 ⟨i, a, hij', hj⟩⟩
    · rintro ⟨huw, x, hx1, hx2⟩
      have hx : x = (x * n) / n := by field_simp
      rw [hx] at hx1 hx2
      obtain ⟨i, a, a1, a2⟩ := (mem _ u).1 hx1
      obtain ⟨j, b, b1, b2⟩ := (mem _ w).1 hx2
      rw [hadj]
      rcases lt_trichotomy i j with h | h | h
      · exact ⟨i, j, (meet i j h).1 (b1.trans a2), Or.inl ⟨a, b⟩⟩
      · exact absurd (by rw [← a, ← b, h]) huw
      · exact ⟨j, i, (meet j i h).1 (a1.trans b2), Or.inr ⟨b, a⟩⟩

end FHM

#print axioms FHM.orderToPCA
