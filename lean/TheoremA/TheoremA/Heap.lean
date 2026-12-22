import Mathlib

set_option linter.unusedSectionVars false
set_option linter.deprecated false

/-!
# Heaps of pieces as level functions, and the pyramid identity

A heap with pieces in `ι` (each piece used at most once) and conflict relation `N` is a function
`h : ι → ℕ`, `h i = 0` meaning "absent" and `h i = k ≥ 1` meaning "on level `k`".
-/

open Finset

namespace FHM

variable {ι : Type*} [Fintype ι] [DecidableEq ι] (N : ι → ι → Prop)

structure IsHeap (h : ι → ℕ) : Prop where
  ne : ∀ i j, N i j → h i = h j → h i = 0
  step : ∀ i, 2 ≤ h i → ∃ j, N i j ∧ h j + 1 = h i

/-- `i` is a source (nothing above it). -/
def Src (h : ι → ℕ) (i : ι) : Prop := h i ≠ 0 ∧ ∀ j, N i j → h j < h i

open Classical in
/-- Put all the pieces of `S` on top. -/
noncomputable def push (h : ι → ℕ) (S : Finset ι) (i : ι) : ℕ :=
  if i ∈ S then 1 + (univ.filter (N i)).sup h else h i

/-- Remove the pieces of `S`. -/
def pop (h : ι → ℕ) (S : Finset ι) (i : ι) : ℕ := if i ∈ S then 0 else h i

variable {N}

theorem IsHeap.zero : IsHeap N (fun _ => 0) := ⟨fun _ _ _ _ => rfl, fun _ h => by simp at h⟩

theorem push_of_mem {h : ι → ℕ} {S : Finset ι} {i : ι} (hi : i ∈ S) :
    push N h S i = 1 + (by classical exact (univ.filter (N i)).sup h) := by simp [push, hi]

theorem push_of_not_mem {h : ι → ℕ} {S : Finset ι} {i : ι} (hi : i ∉ S) :
    push N h S i = h i := by simp [push, hi]

theorem lt_push {h : ι → ℕ} {S : Finset ι} {i j : ι} (hi : i ∈ S) (hij : N i j) :
    h j < push N h S i := by
  classical
  rw [push_of_mem hi]
  have : h j ≤ (univ.filter (N i)).sup h := Finset.le_sup (by simpa using hij)
  omega

theorem IsHeap.pop (hN : ∀ i j, N i j → N j i) {H : ι → ℕ} (hH : IsHeap N H) {S : Finset ι}
    (hS : ∀ i ∈ S, Src N H i) : IsHeap N (pop H S) := by
  constructor
  · intro i j hij h
    by_cases h1 : i ∈ S
    · simp [FHM.pop, h1]
    · by_cases h2 : j ∈ S
      · simpa [FHM.pop, h1, h2] using h
      · simp only [FHM.pop, h1, h2, if_false] at h ⊢
        exact hH.ne i j hij h
  · intro i hi
    unfold FHM.pop at *
    split_ifs at hi with h1
    · omega
    · obtain ⟨j, hj, e⟩ := hH.step i hi
      refine ⟨j, hj, ?_⟩
      have : j ∉ S := by
        intro hjS
        have := (hS j hjS).2 i (hN _ _ hj)
        omega
      simp [this, h1, e]

theorem IsHeap.push (hN : ∀ i j, N i j → N j i) {h : ι → ℕ} (hh : IsHeap N h) {S : Finset ι}
    (hS0 : ∀ i ∈ S, h i = 0) (hS : ∀ i ∈ S, ∀ j ∈ S, ¬N i j) : IsHeap N (push N h S) := by
  classical
  constructor
  · intro i j hij e
    by_cases hi : i ∈ S
    · by_cases hj : j ∈ S
      · exact absurd hij (hS i hi j hj)
      · have := lt_push (h := h) hi hij
        rw [push_of_not_mem hj] at e
        omega
    · by_cases hj : j ∈ S
      · have := lt_push (h := h) hj (hN _ _ hij)
        rw [push_of_not_mem hi] at e
        omega
      · rw [push_of_not_mem hi] at e ⊢
        rw [push_of_not_mem hj] at e
        exact hh.ne i j hij e
  · intro i hi
    by_cases hiS : i ∈ S
    · rw [push_of_mem hiS] at hi ⊢
      have hne : (univ.filter (N i)).Nonempty := by
        by_contra hcon
        rw [Finset.not_nonempty_iff_eq_empty] at hcon
        simp [hcon] at hi
      obtain ⟨j, hj, e⟩ := Finset.exists_mem_eq_sup _ hne h
      have hj' : N i j := by simpa using hj
      refine ⟨j, hj', ?_⟩
      have : j ∉ S := fun hjS => hS i hiS j hjS hj'
      rw [push_of_not_mem this, ← e, add_comm]
    · rw [push_of_not_mem hiS] at hi ⊢
      obtain ⟨j, hj, e⟩ := hh.step i hi
      refine ⟨j, hj, ?_⟩
      have : j ∉ S := by
        intro hjS
        have := hS0 j hjS
        omega
      rw [push_of_not_mem this, e]

theorem src_push {h : ι → ℕ} {S : Finset ι}
    (hS : ∀ i ∈ S, ∀ j ∈ S, ¬N i j) {i : ι} (hi : i ∈ S) : Src N (push N h S) i := by
  constructor
  · rw [push_of_mem hi]; omega
  · intro j hij
    have : j ∉ S := fun hjS => hS i hi j hjS hij
    rw [push_of_not_mem this]
    exact lt_push hi hij

theorem pop_push {h : ι → ℕ} {S : Finset ι} (hS0 : ∀ i ∈ S, h i = 0) :
    pop (push N h S) S = h := by
  funext i
  unfold pop
  split_ifs with hi
  · exact (hS0 i hi).symm
  · exact push_of_not_mem hi

theorem push_pop (hN : ∀ i j, N i j → N j i) {H : ι → ℕ} (hH : IsHeap N H) {S : Finset ι} (hS : ∀ i ∈ S, Src N H i) :
    push N (pop H S) S = H := by
  classical
  funext i
  by_cases hi : i ∈ S
  · have hsi := hS i hi
    have hstab : ∀ j, N i j → j ∉ S → pop H S j = H j := fun j _ hj => by simp [pop, hj]
    rw [push_of_mem hi]
    apply le_antisymm
    · have : (univ.filter (N i)).sup (pop H S) ≤ H i - 1 := by
        apply Finset.sup_le
        intro j hj
        have hj' : N i j := by simpa using hj
        have := hsi.2 j hj'
        unfold pop
        split_ifs <;> omega
      have := hsi.1
      omega
    · rcases Nat.lt_or_ge (H i) 2 with h2 | h2
      · omega
      · obtain ⟨j, hj, e⟩ := hH.step i h2
        have hjS : j ∉ S := by
          intro hjS
          have h1 := hS j hjS
          have := h1.2 i (hN _ _ hj)
          omega
        have : pop H S j ≤ (univ.filter (N i)).sup (pop H S) :=
          Finset.le_sup (by simpa using hj)
        rw [hstab j hj hjS] at this
        omega
  · rw [push_of_not_mem hi]
    simp [pop, hi]

/-! ### Finiteness -/

theorem IsHeap.levels {h : ι → ℕ} (hh : IsHeap N h) (i : ι) :
    ∀ k m, h i = m + k → 1 ≤ m → ∃ j, h j = m := by
  intro k
  induction k generalizing i with
  | zero => intro m e _; exact ⟨i, by simpa using e⟩
  | succ k ih =>
    intro m e hm
    obtain ⟨j, _, e'⟩ := hh.step i (by omega)
    exact ih j m (by omega) hm

theorem IsHeap.le_card {h : ι → ℕ} (hh : IsHeap N h) (i : ι) : h i ≤ Fintype.card ι := by
  have : Finset.Icc 1 (h i) ⊆ univ.image h := by
    intro m hm
    rw [Finset.mem_Icc] at hm
    obtain ⟨j, hj⟩ := hh.levels i (h i - m) m (by omega) hm.1
    exact Finset.mem_image.2 ⟨j, mem_univ _, hj⟩
  have h2 := (Finset.card_le_card this).trans Finset.card_image_le
  simpa using h2

variable (N) in
open Classical in
/-- The finite set of all heaps. -/
noncomputable def heaps : Finset (ι → ℕ) :=
  (Fintype.piFinset fun _ => range (Fintype.card ι + 1)).filter (IsHeap N)

theorem mem_heaps {h : ι → ℕ} : h ∈ heaps N ↔ IsHeap N h := by
  classical
  unfold heaps
  rw [mem_filter, Fintype.mem_piFinset]
  refine ⟨fun h => h.2, fun hh => ⟨fun i => ?_, hh⟩⟩
  have := hh.le_card i
  simp; omega

/-- Sinks. -/
def snk (h : ι → ℕ) : Finset ι := univ.filter fun i => h i = 1

variable (N) in
open Classical in
noncomputable def srcs (h : ι → ℕ) : Finset ι := univ.filter fun i => Src N h i

omit [DecidableEq ι] in
theorem mem_snk {h : ι → ℕ} {i : ι} : i ∈ snk h ↔ h i = 1 := by simp [snk]
omit [DecidableEq ι] in
theorem mem_srcs {h : ι → ℕ} {i : ι} : i ∈ srcs N h ↔ Src N h i := by simp [srcs]

theorem snk_pop {h : ι → ℕ} {S : Finset ι} : snk (pop h S) = snk h \ S := by
  ext i; simp only [mem_snk, mem_sdiff, pop]; split_ifs <;> simp_all

section ring
variable {A : Type*} [CommRing A] (a : ι → A)

/-- The monomial of a heap. -/
def mon (h : ι → ℕ) : A := ∏ i, if h i = 0 then 1 else a i

variable (N) in
def Stable (S : Finset ι) : Prop := ∀ i ∈ S, ∀ j ∈ S, ¬N i j

theorem mon_push {h : ι → ℕ} {S : Finset ι} (hS0 : ∀ i ∈ S, h i = 0) :
    mon a (push N h S) = (∏ i ∈ S, a i) * mon a h := by
  classical
  have h1 : (∏ i ∈ S, a i) = ∏ i, if i ∈ S then a i else 1 := by simp
  unfold mon
  rw [h1, ← Finset.prod_mul_distrib]
  apply Finset.prod_congr rfl
  intro i _
  by_cases hi : i ∈ S
  · have : push N h S i ≠ 0 := by rw [push_of_mem hi]; omega
    simp [hi, this, hS0 i hi]
  · simp [hi, push_of_not_mem hi]

theorem mul_mon_eq_zero (ha : ∀ i, a i * a i = 0) {h : ι → ℕ} {S : Finset ι} {i : ι}
    (hi : i ∈ S) (h0 : h i ≠ 0) : (∏ i ∈ S, a i) * mon a h = 0 := by
  classical
  unfold mon
  rw [← Finset.mul_prod_erase S a hi, ← Finset.mul_prod_erase univ _ (mem_univ i), if_neg h0]
  rw [mul_mul_mul_comm, ha, zero_mul]

/-- toggling a source that is not a sink -/
theorem toggle {U K : Finset ι} {x y : ι} (hy : y ∈ U) (hyK : y ∉ K) :
    ∑ S ∈ U.powerset, (if K \ S = {x} then (-1 : A) ^ S.card else 0) = 0 := by
  rw [← Finset.insert_erase hy, Finset.sum_powerset_insert (Finset.notMem_erase y U),
    ← Finset.sum_add_distrib]
  apply Finset.sum_eq_zero
  intro S hS
  have hyS : y ∉ S := fun h => Finset.notMem_erase y U (Finset.mem_powerset.1 hS h)
  have : K \ insert y S = K \ S := by
    ext z; simp only [mem_sdiff, mem_insert]
    constructor
    · rintro ⟨h1, h2⟩; exact ⟨h1, fun h => h2 (Or.inr h)⟩
    · rintro ⟨h1, h2⟩; exact ⟨h1, fun h => h.elim (fun e => hyK (e ▸ h1)) h2⟩
  rw [this, Finset.card_insert_of_notMem hyS]
  split_ifs <;> ring

theorem toggle' (U : Finset ι) (x : ι) :
    ∑ S ∈ U.powerset, (if U \ S = {x} then (-1 : A) ^ S.card else 0) =
      if x ∈ U then -(-1) ^ U.card else 0 := by
  split_ifs with hx
  · rw [Finset.sum_eq_single (U.erase x)]
    · have : U \ U.erase x = {x} := by
        ext z; simp only [mem_sdiff, mem_erase, mem_singleton]
        constructor
        · rintro ⟨h1, h2⟩; by_contra h; exact h2 ⟨h, h1⟩
        · rintro rfl; exact ⟨hx, fun h => h.1 rfl⟩
      rw [if_pos this, Finset.card_erase_of_mem hx]
      obtain ⟨m, hm⟩ : ∃ m, U.card = m + 1 :=
        ⟨U.card - 1, by have := Finset.card_pos.2 ⟨x, hx⟩; omega⟩
      rw [hm, pow_succ]; simp
    · intro S hS hne
      rw [if_neg]
      intro h
      apply hne
      rw [← Finset.sdiff_singleton_eq_erase, ← h,
        Finset.sdiff_sdiff_eq_self (Finset.mem_powerset.1 hS)]
    · intro h; exact absurd (Finset.mem_powerset.2 (Finset.erase_subset _ _)) h
  · apply Finset.sum_eq_zero
    intro S _
    rw [if_neg]
    intro h
    exact hx (Finset.mem_sdiff.1 (h ▸ Finset.mem_singleton_self x : x ∈ U \ S)).1

theorem snk_eq_srcs {H : ι → ℕ} (hH : IsHeap N H) (h : srcs N H ⊆ snk H) :
    ∀ i, H i ≤ 1 := by
  by_contra hcon
  push Not at hcon
  obtain ⟨i, hi⟩ := hcon
  obtain ⟨m, _, hm⟩ := Finset.exists_max_image univ H ⟨i, mem_univ i⟩
  have hmi := hm i (mem_univ i)
  have : m ∈ srcs N H := by
    rw [mem_srcs]
    refine ⟨by omega, fun j hj => lt_of_le_of_ne (hm j (mem_univ j)) fun e => ?_⟩
    have := hH.ne m j hj e.symm
    omega
  have := mem_snk.1 (h this)
  omega

theorem inner_sum {H : ι → ℕ} (hH : IsHeap N H) (x : ι) :
    ∑ S ∈ (srcs N H).powerset, (if snk H \ S = {x} then (-1 : A) ^ S.card else 0) =
      if (∀ i, H i ≤ 1) ∧ x ∈ snk H then -(-1) ^ (snk H).card else 0 := by
  by_cases h : srcs N H ⊆ snk H
  · have h1 := snk_eq_srcs hH h
    have : srcs N H = snk H := by
      apply Finset.Subset.antisymm h
      intro i hi
      rw [mem_snk] at hi
      rw [mem_srcs]
      refine ⟨by omega, fun j hj => ?_⟩
      have h2 := h1 j
      have : H i ≠ H j := fun e => by have := hH.ne i j hj e; omega
      omega
    rw [this, toggle']
    simp [h1]
  · obtain ⟨y, hy, hyK⟩ := Finset.not_subset.1 h
    rw [toggle hy hyK, if_neg]
    rintro ⟨h1, _⟩
    apply hyK
    have h2 := h1 y
    have h3 := (mem_srcs.1 hy).1
    rw [mem_snk]; omega

theorem ind_heap {U : Finset ι} (hU : Stable N U) : IsHeap N (fun i => if i ∈ U then 1 else 0) := by
  constructor
  · intro i j hij e
    by_cases hi : i ∈ U
    · by_cases hj : j ∈ U
      · exact absurd hij (hU i hi j hj)
      · simp [hi, hj] at e
    · simp [hi]
  · intro i hi
    split_ifs at hi <;> omega

open Classical in
/-- **Pyramid identity** (Cartier–Foata / Viennot, multilinear, prescribed sink). -/
theorem pyramid (hN : ∀ i j, N i j → N j i) (ha : ∀ i, a i * a i = 0) (x : ι) :
    (∑ S : Finset ι with Stable N S, (-1) ^ S.card * ∏ i ∈ S, a i) *
      (∑ h ∈ heaps N with snk h = {x}, mon a h) =
      -∑ S : Finset ι with Stable N S ∧ x ∈ S, (-1) ^ S.card * ∏ i ∈ S, a i := by
  have step1 : (∑ S : Finset ι with Stable N S, (-1) ^ S.card * ∏ i ∈ S, a i) *
      (∑ h ∈ heaps N with snk h = {x}, mon a h) =
      ∑ p ∈ (heaps N ×ˢ (univ : Finset (Finset ι))) with
        (p.2 ⊆ srcs N p.1 ∧ snk p.1 \ p.2 = {x}), (-1) ^ p.2.card * mon a p.1 := by
    rw [Finset.sum_mul_sum, ← Finset.sum_product']
    rw [← Finset.sum_filter_of_ne (p := fun p : Finset ι × (ι → ℕ) => ∀ i ∈ p.1, p.2 i = 0)]
    · refine Finset.sum_nbij' (fun p => (push N p.2 p.1, p.1)) (fun p => (p.2, pop p.1 p.2))
        ?_ ?_ ?_ ?_ ?_
      · rintro ⟨S, h⟩ hp
        simp only [mem_filter, mem_product, mem_univ, true_and, mem_heaps] at hp ⊢
        obtain ⟨⟨hS, hh, hx⟩, h0⟩ := hp
        refine ⟨⟨hh.push hN h0 hS, trivial⟩, fun i hi => mem_srcs.2 (src_push hS hi), ?_⟩
        rw [← snk_pop, pop_push h0, hx]
      · rintro ⟨H, S⟩ hp
        simp only [mem_filter, mem_product, mem_univ, true_and, mem_heaps] at hp ⊢
        obtain ⟨⟨hH, _⟩, hS, hx⟩ := hp
        have hS' : ∀ i ∈ S, Src N H i := fun i hi => mem_srcs.1 (hS hi)
        refine ⟨⟨?_, hH.pop hN hS', by rw [snk_pop, hx]⟩, fun i hi => by simp [pop, hi]⟩
        intro i hi j hj hij
        have h1 := (hS' i hi).2 j hij
        have h2 := (hS' j hj).2 i (hN _ _ hij)
        omega
      · rintro ⟨S, h⟩ hp
        simp only [mem_filter] at hp
        simp [pop_push hp.2]
      · rintro ⟨H, S⟩ hp
        simp only [mem_filter, mem_product, mem_univ, true_and, mem_heaps] at hp
        have hS' : ∀ i ∈ S, Src N H i := fun i hi => mem_srcs.1 (hp.2.1 hi)
        simp [push_pop hN hp.1.1 hS']
      · rintro ⟨S, h⟩ hp
        simp only [mem_filter] at hp
        simp only
        rw [mon_push a hp.2, mul_assoc]
    · rintro ⟨S, h⟩ _ hne i hi
      by_contra h0
      apply hne
      simp only
      rw [mul_assoc, mul_mon_eq_zero a ha hi h0, mul_zero]
  have step2 : ∑ p ∈ (heaps N ×ˢ (univ : Finset (Finset ι))) with
        (p.2 ⊆ srcs N p.1 ∧ snk p.1 \ p.2 = {x}), (-1) ^ p.2.card * mon a p.1 =
      ∑ H ∈ heaps N, (if (∀ i, H i ≤ 1) ∧ x ∈ snk H then -(-1) ^ (snk H).card else 0) *
        mon a H := by
    rw [Finset.sum_filter, Finset.sum_product]
    apply Finset.sum_congr rfl
    intro H hH
    rw [← inner_sum (mem_heaps.1 hH) x, Finset.sum_mul, ← Finset.sum_subset (Finset.subset_univ _)]
    · apply Finset.sum_congr rfl
      intro S hS
      simp only [Finset.mem_powerset.1 hS, true_and, ite_mul, zero_mul]
    · intro S _ hS
      rw [if_neg]
      intro h
      exact hS (Finset.mem_powerset.2 h.1)
  rw [step1, step2]
  simp only [ite_mul, zero_mul]
  rw [← Finset.sum_filter, ← Finset.sum_neg_distrib]
  refine Finset.sum_nbij' (fun H => snk H) (fun U i => if i ∈ U then 1 else 0) ?_ ?_ ?_ ?_ ?_
  · intro H hH
    simp only [mem_filter, mem_heaps, mem_univ, true_and] at hH ⊢
    refine ⟨fun i hi j hj hij => ?_, hH.2.2⟩
    rw [mem_snk] at hi hj
    have := hH.1.ne i j hij (by omega)
    omega
  · intro U hU
    simp only [mem_filter, mem_heaps, mem_univ, true_and] at hU ⊢
    refine ⟨ind_heap hU.1, fun i => by split_ifs <;> omega, ?_⟩
    simp [mem_snk, hU.2]
  · intro H hH
    simp only [mem_filter, mem_heaps] at hH
    funext i
    have := hH.2.1 i
    by_cases h : H i = 1
    · simp [mem_snk, h]
    · simp [mem_snk, h]; omega
  · intro U _
    ext i; simp [mem_snk]
  · intro H hH
    simp only [mem_filter, mem_heaps] at hH
    have : mon a H = ∏ i ∈ snk H, a i := by
      unfold mon snk
      rw [Finset.prod_filter]
      apply Finset.prod_congr rfl
      intro i _
      have := hH.2.1 i
      by_cases h : H i = 1
      · simp [h]
      · have : H i = 0 := by omega
        simp [this]
    rw [this]; ring

open Classical in
/-- Weighted version: sum over heaps with a unique sink, weighted by `w` of the sink. -/
theorem pyramid_weighted (hN : ∀ i j, N i j → N j i) (ha : ∀ i, a i * a i = 0) (w : ι → A) :
    (∑ S : Finset ι with Stable N S, (-1) ^ S.card * ∏ i ∈ S, a i) *
      (∑ h ∈ heaps N with (snk h).card = 1, (∑ i ∈ snk h, w i) * mon a h) =
      -∑ S : Finset ι with Stable N S, (-1) ^ S.card * ((∑ i ∈ S, w i) * ∏ i ∈ S, a i) := by
  have e1 : ∑ h ∈ heaps N with (snk h).card = 1, (∑ i ∈ snk h, w i) * mon a h =
      ∑ x, w x * ∑ h ∈ heaps N with snk h = {x}, mon a h := by
    simp_rw [Finset.mul_sum, Finset.sum_filter]
    rw [Finset.sum_comm]
    apply Finset.sum_congr rfl
    intro h _
    split_ifs with hc
    · obtain ⟨y, hy⟩ := Finset.card_eq_one.1 hc
      rw [hy]
      simp [Finset.singleton_inj]
    · symm
      apply Finset.sum_eq_zero
      intro x _
      rw [if_neg]
      intro hx; apply hc; rw [hx]; simp
  rw [e1, Finset.mul_sum]
  have : ∀ x, (∑ S : Finset ι with Stable N S, (-1) ^ S.card * ∏ i ∈ S, a i) *
      (w x * ∑ h ∈ heaps N with snk h = {x}, mon a h) = -(w x *
      ∑ S : Finset ι with Stable N S ∧ x ∈ S, (-1) ^ S.card * ∏ i ∈ S, a i) := by
    intro x
    rw [mul_left_comm, pyramid a hN ha x]; ring
  simp_rw [this]
  rw [Finset.sum_neg_distrib]
  congr 1
  have e2 : ∀ x, w x * ∑ S : Finset ι with Stable N S ∧ x ∈ S, (-1) ^ S.card * ∏ i ∈ S, a i =
      ∑ S : Finset ι with Stable N S, if x ∈ S then
        w x * ((-1) ^ S.card * ∏ i ∈ S, a i) else 0 := by
    intro x
    rw [← Finset.filter_filter, Finset.sum_filter (fun S : Finset ι => x ∈ S), Finset.mul_sum]
    apply Finset.sum_congr rfl
    intro S _
    split_ifs <;> simp
  simp_rw [e2]
  rw [Finset.sum_comm]
  apply Finset.sum_congr rfl
  intro S _
  rw [Finset.sum_mul, Finset.mul_sum, ← Finset.sum_filter]
  rw [Finset.filter_mem_eq_inter, Finset.univ_inter]
  apply Finset.sum_congr rfl
  intro x _
  ring

end ring

end FHM
