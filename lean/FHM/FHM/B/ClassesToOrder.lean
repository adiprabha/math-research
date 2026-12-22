import FHM.B.Components
import FHM.B.Basics

/-!
# Component `ClassesToOrder` ("The cyclic order", Lemmas B:lem:edges and B:lem:interval Steps 1, 2)

A class model yields a cyclic vertex order with interval adjacency.
-/

noncomputable section

open Finset

namespace FHM

/-! ## Sorting key inside a class -/

section key
variable {V : Type} [Fintype V] {G : SimpleGraph V} {M : ℕ} {c : V → ZMod M}

open Classical in
/-- `N⁺(u)` with respect to `c`. -/
def nOut (G : SimpleGraph V) (c : V → ZMod M) (u : V) : Finset V :=
  univ.filter fun w => G.Adj u w ∧ (c w = c u + 1 ∨ c w = c u + 2)

open Classical in
/-- `N⁻(u)` with respect to `c`. -/
def nIn (G : SimpleGraph V) (c : V → ZMod M) (u : V) : Finset V :=
  univ.filter fun w => G.Adj u w ∧ (c u = c w + 1 ∨ c u = c w + 2)

theorem below_iff {u v : V} (h : c u = c v) :
    Below G c u v ↔ nOut G c u ⊆ nOut G c v ∧ nIn G c v ⊆ nIn G c u := by
  simp only [Below, nOut, nIn, subset_iff, mem_filter, mem_univ, true_and, h]
  constructor
  · rintro ⟨a, b⟩
    exact ⟨fun w hw => ⟨a w hw.1 hw.2, hw.2⟩, fun w hw => ⟨b w hw.1 hw.2, hw.2⟩⟩
  · rintro ⟨a, b⟩
    exact ⟨fun w h1 h2 => (a ⟨h1, h2⟩).1, fun w h1 h2 => (b ⟨h1, h2⟩).1⟩

/-- `#N⁺(u) - #N⁻(u)`. -/
def dKey (G : SimpleGraph V) (c : V → ZMod M) (u : V) : ℤ := (nOut G c u).card - (nIn G c u).card

/-- In a class, the key describes the preorder `⪯`. -/
theorem below_of_dKey_le (hG : ClassModel G M c) {u v : V} (h : c u = c v)
    (hd : dKey G c u ≤ dKey G c v) : Below G c u v := by
  rcases hG.compare u v h with k | k
  · exact k
  · rw [below_iff h.symm] at k
    rw [below_iff h]
    have h1 := card_le_card k.1
    have h2 := card_le_card k.2
    unfold dKey at hd
    exact ⟨(eq_of_subset_of_card_le k.1 (by omega)).ge, (eq_of_subset_of_card_le k.2 (by omega)).ge⟩

/-- The list of the vertices: classes in the order of `ZMod.val`, each class sorted by `⪯`. -/
theorem exists_sorted (hG : ClassModel G M c) :
    ∃ e : Fin (Fintype.card V) ≃ V, ∀ i j, i < j →
      (c (e i)).val ≤ (c (e j)).val ∧ (c (e i) = c (e j) → Below G c (e i) (e j)) := by
  let key : V → ℕ ×ₗ ℤ ×ₗ Fin (Fintype.card V) := fun u =>
    toLex ((c u).val, toLex (dKey G c u, Fintype.equivFin V u))
  have hinj : Function.Injective key := by
    intro u v h
    simp only [key, EmbeddingLike.apply_eq_iff_eq, Prod.mk.injEq] at h
    exact h.2.2
  let _ : LinearOrder V := LinearOrder.lift' key hinj
  let e := monoEquivOfFin V rfl
  refine ⟨e.toEquiv, fun i j hij => ?_⟩
  have h : key (e i) < key (e j) := e.strictMono hij
  simp only [key, Prod.Lex.toLex_lt_toLex] at h
  change (c (e i)).val ≤ (c (e j)).val ∧ (c (e i) = c (e j) → Below G c (e i) (e j))
  rcases h with h | ⟨h1, h2⟩
  · exact ⟨h.le, fun k => absurd h (by rw [k]; exact lt_irrefl _)⟩
  · refine ⟨h1.le, fun k => below_of_dKey_le hG k ?_⟩
    rcases h2 with h2 | h2
    · exact h2.le
    · exact h2.1.le

end key

/-! ## The periodic list -/

/-- The periodic list `v` with its class index `γ : ℤ → ℤ`, and (B:eq:order). -/
theorem exists_periodic {V : Type} [Fintype V] [Nonempty V] {G : SimpleGraph V} {M : ℕ}
    {c : V → ZMod M} (hG : ClassModel G M c) :
    ∃ (n : ℕ) (v : ℤ → V) (γ : ℤ → ℤ), 0 < n ∧ (∀ i j, v i = v j ↔ (n : ℤ) ∣ j - i) ∧
      Function.Surjective v ∧ (∀ i k : ℤ, γ (i + k * n) = γ i + k * M) ∧
      (∀ i j, i < j → γ i ≤ γ j) ∧ (∀ i, ((γ i : ℤ) : ZMod M) = c (v i)) ∧
      ∀ i j, i < j → γ i = γ j → G.Adj (v i) (v j) ∧ Below G c (v i) (v j) := by
  obtain ⟨n, hn, e, he⟩ : ∃ n, n = Fintype.card V ∧ ∃ e : Fin n ≃ V, ∀ i j, i < j →
      (c (e i)).val ≤ (c (e j)).val ∧ (c (e i) = c (e j) → Below G c (e i) (e j)) :=
    ⟨_, rfl, exists_sorted hG⟩
  have : NeZero M := ⟨by have := hG.eight; omega⟩
  have hn0 : 0 < n := hn ▸ Fintype.card_pos
  have hnz : (0 : ℤ) < n := by exact_mod_cast hn0
  have hlt : ∀ i : ℤ, (i % n).toNat < n := fun i => by
    have := Int.emod_lt_of_pos i hnz
    have := Int.emod_nonneg i hnz.ne'
    omega
  let r : ℤ → Fin n := fun i => ⟨(i % n).toNat, hlt i⟩
  have hr : ∀ i j, r i = r j ↔ i % n = j % n := fun i j => by
    have := Int.emod_nonneg i hnz.ne'
    have := Int.emod_nonneg j hnz.ne'
    simp only [r, Fin.mk.injEq]
    omega
  have hrlt : ∀ i j, r i < r j ↔ i % n < j % n := fun i j => by
    have := Int.emod_nonneg i hnz.ne'
    have := Int.emod_nonneg j hnz.ne'
    simp only [r, Fin.mk_lt_mk]
    omega
  let γ : ℤ → ℤ := fun i => ((c (e (r i))).val : ℤ) + (i / n) * M
  have hval : ∀ i, ((c (e (r i))).val : ℤ) < M := fun i => by exact_mod_cast ZMod.val_lt _
  have hv : ∀ i j, e (r i) = e (r j) ↔ (n : ℤ) ∣ j - i := fun i j => by
    rw [e.injective.eq_iff, hr]
    exact Int.modEq_iff_dvd
  -- comparison of the blocks
  have blk : ∀ i j : ℤ, i < j → (i / n = j / n ∧ r i < r j) ∨ γ i < γ j := by
    intro i j hij
    have hd : i / n ≤ j / n := Int.ediv_le_ediv hnz hij.le
    rcases hd.lt_or_eq with h | h
    · right
      have h' : (i / n + 1) * (M : ℤ) ≤ (j / n) * M :=
        mul_le_mul_of_nonneg_right (by omega) (by positivity)
      have := hval i
      simp only [γ]
      linarith [Int.natCast_nonneg (c (e (r j))).val]
    · left
      refine ⟨h, (hrlt i j).2 ?_⟩
      have a := Int.emod_add_mul_ediv i n
      have b := Int.emod_add_mul_ediv j n
      rw [h] at a
      omega
  refine ⟨n, fun i => e (r i), γ, hn0, hv, fun x => ?_, fun i k => ?_, fun i j hij => ?_,
    fun i => ?_, fun i j hij hg => ?_⟩
  · refine ⟨((e.symm x : Fin n) : ℕ), ?_⟩
    have : r ((e.symm x : Fin n) : ℕ) = e.symm x := by
      apply Fin.ext
      have h := (e.symm x).2
      simp only [r]
      rw [Int.emod_eq_of_lt (by positivity) (by exact_mod_cast h)]
      simp
    simp only [this, Equiv.apply_symm_apply]
  · have h1 : r (i + k * n) = r i := (hr _ _).2 (Int.add_mul_emod_self_right i k n)
    simp only [γ, h1, Int.add_mul_ediv_right i k hnz.ne']
    ring
  · rcases blk i j hij with ⟨h1, h2⟩ | h
    · have := (he _ _ h2).1
      simp only [γ, h1]
      have : ((c (e (r i))).val : ℤ) ≤ (c (e (r j))).val := by exact_mod_cast this
      linarith
    · exact h.le
  · simp [γ]
  · rcases blk i j hij with ⟨h1, h2⟩ | h
    · have hc : c (e (r i)) = c (e (r j)) := by
        apply ZMod.val_injective M
        simp only [γ, h1] at hg
        have : ((c (e (r i))).val : ℤ) = (c (e (r j))).val := by linarith
        exact_mod_cast this
      exact ⟨hG.clique _ _ hc (e.injective.ne h2.ne), (he _ _ h2).2 hc⟩
    · omega

/-- Component `ClassesToOrder`. -/
theorem classesToOrder : ClassesToOrder := by
  intro V _ _ G M c hG
  obtain ⟨n, v, γ, hn, hv, hsurj, hper, hmono, hcast, hord⟩ := exists_periodic hG
  have hM := hG.eight
  have hper1 : ∀ i, γ (i + n) = γ i + M := fun i => by simpa using hper i 1
  have hv1 : ∀ i, v (i + n) = v i := fun i => (hv _ _).2 ⟨-1, by ring⟩
  -- class differences
  have hdiff : ∀ i j (d : ℤ), γ j = γ i + d → c (v j) = c (v i) + (d : ZMod M) := by
    intro i j d h
    rw [← hcast, ← hcast, h]
    push_cast
    rfl
  -- Lemma B:lem:edges, Step 2, for different classes
  have edge : ∀ x y (d : ℤ), 0 < d → d ≤ 2 → G.Adj x y → c y = c x + (d : ZMod M) →
      ∃ i j, (i < j ∧ γ j - γ i ≤ 2 ∧ G.Adj (v i) (v j)) ∧ v i = x ∧ v j = y := by
    intro x y d d0 d2 hadj hc
    obtain ⟨i, rfl⟩ := hsurj x
    obtain ⟨j, rfl⟩ := hsurj y
    have h0 : ((γ j - γ i - d : ℤ) : ZMod M) = 0 := by
      push_cast
      rw [hcast, hcast, hc]
      ring
    obtain ⟨k, hk⟩ := (ZMod.intCast_zmod_eq_zero_iff_dvd _ _).1 h0
    have hj : γ (j + -k * n) = γ i + d := by rw [hper]; linarith
    have hvj : v (j + -k * n) = v j := (hv _ _).2 ⟨k, by ring⟩
    refine ⟨i, j + -k * n, ⟨?_, by omega, by rw [hvj]; exact hadj⟩, rfl, hvj⟩
    rcases lt_trichotomy i (j + -k * n) with h | h | h
    · exact h
    · rw [← h] at hj; omega
    · have := hmono _ _ h; omega
  refine ⟨n, v, fun i j => i < j ∧ γ j - γ i ≤ 2 ∧ G.Adj (v i) (v j), hn, hv, hsurj, ?_, ?_, ?_, ?_⟩
  · rintro i j ⟨h1, h2, -⟩
    refine ⟨h1, ?_⟩
    by_contra h
    push Not at h
    have : γ (i + n) ≤ γ j := by
      rcases h.lt_or_eq with h | h
      · exact hmono _ _ h
      · rw [h]
    rw [hper1] at this
    omega
  · intro i j
    simp only [hper1, hv1, add_lt_add_iff_right, add_sub_add_right_eq_sub]
  · -- Lemma B:lem:interval
    rintro i t j hit htj ⟨hij, hg, hadj⟩
    have g1 := hmono _ _ hit
    have g2 := hmono _ _ htj
    suffices h : G.Adj (v i) (v t) ∧ G.Adj (v t) (v j) from
      ⟨⟨hit, by omega, h.1⟩, ⟨htj, by omega, h.2⟩⟩
    -- `v j ∈ N⁺(v i)` if the classes differ
    have out : γ i < γ j → c (v j) = c (v i) + 1 ∨ c (v j) = c (v i) + 2 := by
      intro h
      rcases (by omega : γ j = γ i + 1 ∨ γ j = γ i + 2) with k | k
      · left; simpa using hdiff _ _ _ k
      · right; simpa using hdiff _ _ _ k
    rcases g1.eq_or_lt with a | a
    · obtain ⟨a1, a2⟩ := hord _ _ hit a
      refine ⟨a1, ?_⟩
      rcases g2.eq_or_lt with b | b
      · exact (hord _ _ htj b).1
      · exact a2.1 _ hadj (out (by omega))
    · rcases g2.eq_or_lt with b | b
      · obtain ⟨b1, b2⟩ := hord _ _ htj b
        exact ⟨(b2.2 _ hadj.symm (out (by omega))).symm, b1⟩
      · exact hG.between _ _ _ hadj (by simpa using hdiff i t 1 (by omega))
          (by simpa using hdiff i j 2 (by omega))
  · -- Lemma B:lem:edges
    intro x y
    constructor
    · intro h
      rcases hG.dist x y h with hc | (hc | hc) | (hc | hc)
      · -- same class: move `y` into the block of `x`
        obtain ⟨i, rfl⟩ := hsurj x
        obtain ⟨j, rfl⟩ := hsurj y
        have h0 : ((γ j - γ i : ℤ) : ZMod M) = 0 := by
          push_cast; rw [hcast, hcast, hc, sub_self]
        obtain ⟨k, hk⟩ := (ZMod.intCast_zmod_eq_zero_iff_dvd _ _).1 h0
        have hj : γ (j + -k * n) = γ i := by rw [hper]; linarith
        have hvj : v (j + -k * n) = v j := (hv _ _).2 ⟨k, by ring⟩
        rcases lt_trichotomy i (j + -k * n) with l | l | l
        · exact ⟨i, _, ⟨l, by omega, by rw [hvj]; exact h⟩, Or.inl ⟨rfl, hvj⟩⟩
        · exact absurd (by rw [← hvj, ← l]) h.ne
        · exact ⟨_, i, ⟨l, by omega, by rw [hvj]; exact h.symm⟩, Or.inr ⟨hvj, rfl⟩⟩
      · obtain ⟨i, j, hT, a, b⟩ := edge x y 1 (by omega) (by omega) h (by simpa using hc)
        exact ⟨i, j, hT, Or.inl ⟨a, b⟩⟩
      · obtain ⟨i, j, hT, a, b⟩ := edge x y 2 (by omega) (by omega) h (by simpa using hc)
        exact ⟨i, j, hT, Or.inl ⟨a, b⟩⟩
      · obtain ⟨i, j, hT, a, b⟩ := edge y x 1 (by omega) (by omega) h.symm (by simpa using hc)
        exact ⟨i, j, hT, Or.inr ⟨a, b⟩⟩
      · obtain ⟨i, j, hT, a, b⟩ := edge y x 2 (by omega) (by omega) h.symm (by simpa using hc)
        exact ⟨i, j, hT, Or.inr ⟨a, b⟩⟩
    · rintro ⟨i, j, ⟨-, -, h⟩, ⟨rfl, rfl⟩ | ⟨rfl, rfl⟩⟩
      · exact h
      · exact h.symm

end FHM

#print axioms FHM.classesToOrder
