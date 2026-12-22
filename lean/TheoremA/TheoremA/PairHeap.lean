import TheoremA.PairSums

/-!
# The enlarged pair monoid (Proposition 5) and power sums of the products of two roots
-/

set_option linter.unusedSectionVars false
set_option linter.deprecated false

open Finset

namespace FHM

universe u
variable {V : Type u} [Fintype V] [DecidableEq V] (G : SimpleGraph V)

/-- Pieces: pairs, and one (weighted) big piece for every 6-tuple of vertices. -/
abbrev Pc : Type u := Pr G ⊕ (Fin 6 → V)

variable {G}

/-- Conflict relation of the enlarged monoid. -/
def Npc : Pc G → Pc G → Prop
  | .inl e, .inl f => Np e f
  | x, y => x ≠ y

theorem Npc_symm (x y : Pc G) (h : Npc x y) : Npc y x := by
  cases x <;> cases y
  · exact Np_symm _ _ h
  · exact Ne.symm h
  · exact Ne.symm h
  · exact Ne.symm h

theorem Npc_irrefl (x : Pc G) : ¬Npc x x := by
  cases x
  · exact fun h => h.1 rfl
  · exact fun h => h rfl

/-- Weights of the pieces. -/
noncomputable def cpc : Pc G → SF V
  | .inl e => zs e.1
  | .inr f => dl G f • W f

def dpc : Pc G → ℕ
  | .inl _ => 1
  | .inr _ => 3

theorem dpc_pos (x : Pc G) : 1 ≤ dpc x := by cases x <;> simp [dpc]

theorem cpc_sq (x : Pc G) : cpc x * cpc x = 0 := by
  cases x with
  | inl e => exact zs_mul_self e.not_disjoint
  | inr f =>
    have : W f * W f = 0 := by
      have h : W f = zv (f 0) * ∏ i : Fin 5, zv (f i.succ) := Fin.prod_univ_succ _
      rw [h, mul_mul_mul_comm, zv_sq, zero_mul]
    simp only [cpc]
    rw [smul_mul_smul_comm, this, smul_zero]

theorem zs_pos (S : Finset V) : zs S ∈ Pos S.card := by
  have := Pos.prod S (fun v => zv v) (fun _ => 1) (fun v _ => Pos.zv v)
  simpa [zs] using this

theorem cpc_pos (x : Pc G) : cpc x ∈ Pos (2 * dpc x) := by
  cases x with
  | inl e => have := zs_pos e.1; rw [e.2.1] at this; exact this
  | inr f =>
    have := Pos.prod univ (fun i => zv (f i)) (fun _ => 1) (fun i _ => Pos.zv (f i))
    simp only [sum_const, card_univ, Fintype.card_fin, smul_eq_mul, mul_one] at this
    exact Pos.smul this (dl_nonneg f)

open Classical Polynomial in
theorem pair_J (hK : HK (bb G)) (hC : HC (bb G)) (hS : HS (bb G)) :
    ∑ S : Finset (Pc G) with Stable Npc S, (-1) ^ S.card * ∏ i ∈ S, (C (cpc i) * X ^ dpc i) =
      1 - C (sg G 2) * X + C (sg G 1 * sg G 3) * X ^ 2 - C (sg G 3 * sg G 3) * X ^ 3 := by
  let g : Finset (Pc G) → (SF V)[X] := fun S =>
    (-1) ^ S.card * ∏ i ∈ S, (C (cpc i) * X ^ dpc i)
  show ∑ S : Finset (Pc G) with Stable Npc S, g S = _
  rw [← Finset.sum_filter_add_sum_filter_not _ (fun S : Finset (Pc G) => ∃ f, Sum.inr f ∈ S)]
  have big : ∑ S ∈ (univ.filter fun S : Finset (Pc G) => Stable Npc S) with
      (∃ f, Sum.inr f ∈ S), g S = -(C (∑ f : Fin 6 → V, dl G f • W f) * X ^ 3) := by
    rw [map_sum, Finset.sum_mul, ← Finset.sum_neg_distrib]
    symm
    refine Finset.sum_bij (fun f _ => {Sum.inr f}) ?_ ?_ ?_ ?_
    · intro f _
      simp [Stable, Npc_irrefl]
    · intro f _ f' _ h; simpa using h
    · intro S hS
      simp only [mem_filter, mem_univ, true_and] at hS
      obtain ⟨hs, f, hf⟩ := hS
      refine ⟨f, mem_univ _, ?_⟩
      symm
      rw [Finset.eq_singleton_iff_unique_mem]
      refine ⟨hf, fun y hy => ?_⟩
      by_contra hne
      have := hs y hy _ hf
      apply this
      cases y <;> exact hne
    · intro f _
      simp [g, cpc, dpc]
  have small : ∑ S ∈ (univ.filter fun S : Finset (Pc G) => Stable Npc S) with
      ¬(∃ f, Sum.inr f ∈ S), g S = ∑ T : Finset (Pr G) with Stable (Np (G := G)) T,
        (-1) ^ T.card * (C (∏ e ∈ T, zs e.1) * X ^ T.card) := by
    refine Finset.sum_nbij' (fun S => S.toLeft) (fun T => T.disjSum ∅) ?_ ?_ ?_ ?_ ?_
    · intro S hS
      simp only [mem_filter, mem_univ, true_and] at hS ⊢
      intro e he f hf
      exact hS.1 _ (Finset.mem_toLeft.1 he) _ (Finset.mem_toLeft.1 hf)
    · intro T hT
      simp only [mem_filter, mem_univ, true_and] at hT ⊢
      refine ⟨?_, by simp⟩
      intro x hx y hy
      cases x <;> cases y <;> simp at hx hy
      exact hT _ hx _ hy
    · intro S hS
      simp only [mem_filter, mem_univ, true_and] at hS
      ext x
      cases x with
      | inl e => simp
      | inr f => simp; exact fun h => hS.2 ⟨f, h⟩
    · intro T _; ext x; simp
    · intro S hS
      simp only [mem_filter, mem_univ, true_and] at hS
      have hr : S = S.toLeft.map ⟨Sum.inl, Sum.inl_injective⟩ := by
        ext x
        cases x with
        | inl e => simp
        | inr f => simp; exact fun h => hS.2 ⟨f, h⟩
      have hc : S.card = S.toLeft.card := by
        conv_lhs => rw [hr]
        rw [Finset.card_map]
      simp only [g]
      rw [hc]
      congr 1
      conv_lhs => rw [hr]
      rw [Finset.prod_map]
      simp only [Function.Embedding.coeFn_mk, cpc, dpc, pow_one]
      rw [Finset.prod_mul_distrib, Finset.prod_const, map_prod]
  have fib : ∑ T : Finset (Pr G) with Stable (Np (G := G)) T,
        (-1) ^ T.card * (C (∏ e ∈ T, zs e.1) * X ^ T.card) =
      ∑ k ∈ range 4, (-1) ^ k * (C (ii G k) * X ^ k) := by
    rw [← Finset.sum_fiberwise_of_maps_to
      (s := univ.filter fun T : Finset (Pr G) => Stable (Np (G := G)) T)
      (t := range 4) (g := Finset.card)
      (fun T hT => by
        have := lemma4c hK hC hS T (Finset.mem_filter.1 hT).2; simp; omega)]
    apply Finset.sum_congr rfl
    intro k _
    rw [ii, map_sum, Finset.sum_mul, Finset.mul_sum, Finset.filter_filter]
    apply Finset.sum_congr rfl
    intro T hT
    rw [(Finset.mem_filter.1 hT).2.2]
  rw [big, small, fib, ← lemma4b hK hC hS, ← lemma4a hK hC]
  simp only [Finset.sum_range_succ, Finset.sum_range_zero, ii_zero, ii_one, map_add]
  simp only [map_one]
  ring

open Classical in
/-- Proposition 5: connected heaps of the enlarged pair monoid give power sums of the `rᵢrⱼ`. -/
theorem prop5 (hK : HK (bb G)) (hC : HC (bb G)) (hS : HS (bb G)) {S : Type*} [CommRing S]
    (f : SF V →+* S) (r1 r2 r3 : S)
    (h1 : f (sg G 1) = r1 + r2 + r3) (h2 : f (sg G 2) = r1 * r2 + r1 * r3 + r2 * r3)
    (h3 : f (sg G 3) = r1 * r2 * r3) (n : ℕ) (hn : 1 ≤ n) :
    f (HP (Npc (G := G)) cpc dpc n) = (r1 * r2) ^ n + (r1 * r3) ^ n + (r2 * r3) ^ n := by
  refine heap_newton Npc cpc dpc Npc_symm cpc_sq (pair_J hK hC hS) f _ _ _ ?_ ?_ ?_ n hn
  · rw [h2]
  · rw [map_mul, h1, h3]; ring
  · rw [map_mul, h3]; ring

open Classical Polynomial in
/-- Lemma 2(ii)/D-heaps: connected heaps of vertices give power sums of the `rᵢ`. -/
theorem dheaps (hα : ∀ S : Finset V, Stable G.Adj S → S.card ≤ 3) {S : Type*} [CommRing S]
    (f : SF V →+* S) (r1 r2 r3 : S)
    (h1 : f (sg G 1) = r1 + r2 + r3) (h2 : f (sg G 2) = r1 * r2 + r1 * r3 + r2 * r3)
    (h3 : f (sg G 3) = r1 * r2 * r3) (n : ℕ) (hn : 1 ≤ n) :
    f (HP G.Adj zv (fun _ => 1) n) = r1 ^ n + r2 ^ n + r3 ^ n := by
  refine heap_newton G.Adj zv (fun _ => 1) (fun _ _ h => h.symm) zv_sq ?_ f _ _ _ h1 h2 h3 n hn
  have h0 : sg G 0 = 1 := by
    unfold sg
    rw [Finset.sum_eq_single ∅]
    · simp
    · intro S hS hne
      exact absurd (Finset.card_eq_zero.1 (Finset.mem_filter.1 hS).2.2) hne
    · intro h; exact absurd (by simp [Stable]) h
  have e : ∀ T : Finset V, (-1 : (SF V)[X]) ^ T.card * ∏ i ∈ T, (C (zv i) * X ^ 1) =
      (-1) ^ T.card * (C (∏ v ∈ T, zv v) * X ^ T.card) := by
    intro T
    rw [Finset.prod_mul_distrib, Finset.prod_const, map_prod, pow_one]
  simp_rw [e]
  rw [← Finset.sum_fiberwise_of_maps_to
    (s := univ.filter fun T : Finset V => Stable G.Adj T)
    (t := range 4) (g := Finset.card)
    (fun T hT => by
      have := hα T (Finset.mem_filter.1 hT).2; simp; omega)]
  have : ∀ k, ∑ T ∈ (univ.filter fun T : Finset V => Stable G.Adj T) with T.card = k,
      (-1 : (SF V)[X]) ^ T.card * (C (∏ v ∈ T, zv v) * X ^ T.card) =
      (-1) ^ k * (C (sg G k) * X ^ k) := by
    intro k
    rw [sg, map_sum, Finset.sum_mul, Finset.mul_sum, Finset.filter_filter]
    apply Finset.sum_congr rfl
    intro T hT
    rw [(Finset.mem_filter.1 hT).2.2]
  simp_rw [this]
  simp only [Finset.sum_range_succ, Finset.sum_range_zero, h0]
  simp only [map_one]
  ring

end FHM
