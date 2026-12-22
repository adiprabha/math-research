import TheoremA.Step

/-!
# The one-step inequality `E(b+1,d+1) ≥ c·s₃·E(b,d)` (Theorem 7, claims (I) and (II) combined)
-/

set_option linter.unusedSectionVars false
set_option linter.deprecated false

open Finset

namespace FHM

universe u

section gen
variable {ι : Type*} [Fintype ι] [DecidableEq ι] {N : ι → ι → Prop}

theorem snk_sub_push {h : ι → ℕ} {g : ι} (hg : h g = 0) : snk h ⊆ snk (push N h {g}) := by
  intro i hi
  rw [mem_snk] at hi ⊢
  rw [push_other (by rintro rfl; omega)]; exact hi

theorem snk_empty_iff {h : ι → ℕ} (hh : IsHeap N h) : snk h = ∅ ↔ ∀ i, h i = 0 := by
  constructor
  · intro h0 i
    by_contra hi
    obtain ⟨j, hj⟩ := snk_nonempty hh hi
    rw [h0] at hj; simp at hj
  · intro h0
    ext i; simp [mem_snk, h0]

theorem wt_push (deg : ι → ℕ) {h : ι → ℕ} (hh : IsHeap N h) {g : ι} (hg : h g = 0)
    (hd : deg g = 1) (hv : (snk (push N h {g})).card ≤ 1) :
    wt deg (push N h {g}) = wt deg h := by
  by_cases h0 : ∀ i, h i = 0
  · unfold wt
    rw [snk_push_zero h0, if_neg (by simp), if_pos ((snk_empty_iff hh).2 h0)]
    simp [hd]
  · have hne : (snk h).Nonempty := by
      rw [Finset.nonempty_iff_ne_empty, Ne, snk_empty_iff hh]; exact h0
    have : snk h = snk (push N h {g}) :=
      Finset.eq_of_subset_of_card_le (snk_sub_push hg) (hv.trans (Finset.card_pos.2 hne))
    unfold wt; rw [← this]

theorem mon_factor {A : Type*} [CommRing A] (a : ι → A) {h : ι → ℕ} {i : ι} (hi : h i ≠ 0) :
    ∃ r, mon a h = a i * r := by
  refine ⟨∏ j ∈ univ.erase i, if h j = 0 then 1 else a j, ?_⟩
  unfold mon
  rw [← Finset.mul_prod_erase univ _ (mem_univ i), if_neg hi]

theorem mon_zero {A : Type*} [CommRing A] (a : ι → A) {h : ι → ℕ} (hi : ∀ i, h i = 0) :
    mon a h = 1 := by simp [mon, hi]

theorem hdeg_eq_zero {deg : ι → ℕ} (hd : ∀ i, 1 ≤ deg i) {h : ι → ℕ} :
    hdeg deg h = 0 ↔ ∀ i, h i = 0 := by
  unfold hdeg
  rw [Finset.sum_eq_zero_iff]
  constructor
  · intro H i
    by_contra hi
    have := H i (mem_univ i)
    rw [if_neg hi] at this
    have := hd i
    omega
  · intro H i _
    simp [H]

end gen

variable {V : Type u} [Fintype V] [DecidableEq V] {G : SimpleGraph V}

noncomputable def mS (x : State G) : SF V := mon cpc x.1 * mon zv x.2
noncomputable def wS (x : State G) : ℚ := (wt dpc x.1 : ℕ)

theorem wS_nonneg (x : State G) : 0 ≤ wS x := by unfold wS; positivity

/-- Admissible: one heap is empty or there is a peelable pair. -/
def Adm (x : State G) : Prop := (∀ i, x.1 i = 0) ∨ (∀ i, x.2 i = 0) ∨ (Peel x).Nonempty

variable (G) in
open Classical in
noncomputable def Sts (b d : ℕ) : Finset (State G) :=
  (heaps Npc ×ˢ heaps G.Adj).filter fun x =>
    Cn x ∧ hdeg dpc x.1 = b ∧ hdeg (fun _ => 1) x.2 = d ∧ Adm x

theorem mem_Sts {b d : ℕ} {x : State G} : x ∈ Sts G b d ↔
    (IsHeap Npc x.1 ∧ IsHeap G.Adj x.2) ∧
      Cn x ∧ hdeg dpc x.1 = b ∧ hdeg (fun _ => 1) x.2 = d ∧ Adm x := by
  classical
  simp [Sts, mem_heaps]

variable (G) in
noncomputable def EE (b d : ℕ) : SF V := ∑ x ∈ Sts G b d, wS x • mS x

theorem mS_pos (x : State G) : mS x ∈ Pos (2 * hdeg dpc x.1 + hdeg (fun _ => 1) x.2) := by
  unfold mS
  apply Pos.mul
  · have := Pos.prod (V := V) univ (fun i => if x.1 i = 0 then 1 else cpc i)
      (fun i => if x.1 i = 0 then 0 else 2 * dpc i) (fun i _ => by
        split_ifs
        · exact Pos.one
        · exact cpc_pos i)
    unfold mon hdeg
    rw [Finset.mul_sum]
    convert this using 2
    apply Finset.sum_congr rfl
    intro i _
    split_ifs <;> simp
  · have := Pos.prod (V := V) univ (fun i => if x.2 i = 0 then 1 else zv i)
      (fun i => if x.2 i = 0 then 0 else 1) (fun i _ => by
        split_ifs
        · exact Pos.one
        · exact Pos.zv i)
    exact this

theorem mS_mul_zero {x : State G} {T : Tr G} (h : ¬Gd x T) : mS x * zs T.1 = 0 := by
  unfold Gd at h
  rw [not_and_or] at h
  rcases h with h | h
  · push Not at h
    obtain ⟨e, he, hd⟩ := h
    obtain ⟨r, hr⟩ := mon_factor cpc he
    unfold mS
    rw [hr]
    calc cpc (Sum.inl e) * r * mon zv x.2 * zs T.1
        = (zs e.1 * zs T.1) * (r * mon zv x.2) := by simp only [cpc]; ring
      _ = 0 := by rw [zs_mul_self hd, zero_mul]
  · push Not at h
    obtain ⟨v, hv, hx⟩ := h
    obtain ⟨r, hr⟩ := mon_factor zv hx
    have h2 : zs T.1 = zv v * ∏ w ∈ T.1.erase v, zv w := (Finset.mul_prod_erase _ _ hv).symm
    unfold mS
    rw [hr, h2]
    calc mon cpc x.1 * (zv v * r) * (zv v * ∏ w ∈ T.1.erase v, zv w)
        = (zv v * zv v) * (mon cpc x.1 * r * ∏ w ∈ T.1.erase v, zv w) := by ring
      _ = 0 := by rw [zv_sq, zero_mul]

theorem mS_ps {x : State G} {T : Tr G} (hg : Gd x T) {u : V} (hu : u ∈ T.1) :
    mS (ps x T u) = mS x * zs T.1 := by
  unfold mS ps
  simp only
  rw [mon_push _ (by simpa using hg.er_zero hu), mon_push _ (by simpa using hg.2 u hu),
    Finset.prod_singleton, Finset.prod_singleton]
  have : zs T.1 = zv u * zs (er T u).1 := by
    rw [er_val hu]; exact (Finset.mul_prod_erase _ _ hu).symm
  rw [this]
  simp only [cpc]
  ring

theorem ps_mem {b d : ℕ} {x : State G} (hx : x ∈ Sts G b d) {T : Tr G} (hg : Gd x T) {u : V}
    (hu : u ∈ Vld x T) : ps x T u ∈ Sts G (b + 1) (d + 1) := by
  classical
  rw [mem_Sts] at hx ⊢
  obtain ⟨huT, hv⟩ := Finset.mem_filter.1 hu
  refine ⟨⟨hx.1.1.push Npc_symm (by simpa using hg.er_zero huT) (single_stable Npc_irrefl _),
    hx.1.2.push (fun _ _ h => h.symm) (by simpa using hg.2 u huT)
      (single_stable (fun _ => G.irrefl) _)⟩, hv, ?_, ?_, Or.inr (Or.inr ⟨_, peel_push_mem huT⟩)⟩
  · simp only [ps]
    rw [hdeg_push _ (hg.er_zero huT), hx.2.2.1, add_comm]; rfl
  · simp only [ps]
    rw [hdeg_push _ (hg.2 u huT), hx.2.2.2.1, add_comm]

theorem wS_ps {b d : ℕ} {x : State G} (hx : x ∈ Sts G b d) {T : Tr G} (hg : Gd x T) {u : V}
    (hu : u ∈ Vld x T) : wS (ps x T u) = wS x := by
  classical
  rw [mem_Sts] at hx
  obtain ⟨huT, hv⟩ := Finset.mem_filter.1 hu
  unfold wS ps
  simp only
  rw [wt_push dpc hx.1.1 (hg.er_zero huT) rfl hv.1]

theorem ps_inj {x x' : State G} {T T' : Tr G} {u u' : V} (hg : Gd x T) (hg' : Gd x' T')
    (hu : u ∈ T.1) (hu' : u' ∈ T'.1) (h : ps x T u = ps x' T' u')
    (he : er T u = er T' u') (huu : u = u') : x = x' ∧ T = T' := by
  subst huu
  constructor
  · have h1 := congrArg Prod.fst h
    have h2 := congrArg Prod.snd h
    simp only [ps] at h1 h2
    rw [← he] at h1
    apply Prod.ext
    · rw [← pop_push (N := Npc) (h := x.1) (S := {Sum.inl (er T u)}) (by simpa using hg.er_zero hu),
        h1, pop_push (by rw [he]; simpa using hg'.er_zero hu')]
    · rw [← pop_push (N := G.Adj) (h := x.2) (S := {u}) (by simpa using hg.2 u hu),
        h2, pop_push (by simpa using hg'.2 u hu')]
  · apply Subtype.ext
    rw [← Finset.insert_erase hu, ← Finset.insert_erase hu', ← er_val hu, ← er_val hu', he]

theorem sg3_eq : sg G 3 = ∑ T : Tr G, zs T.1 := by
  classical
  unfold sg zs
  exact Finset.sum_subtype _ (by simp [and_comm]) _

/-- One insertion step. -/
theorem step_ineq (hα : ∀ S : Finset V, Stable G.Adj S → S.card ≤ 3)
    (hK : HK (bb G)) (hC : HC (bb G)) (hS : HS (bb G)) (b d : ℕ) :
    EE G (b + 1) (d + 1) - ((if b = 0 ∧ d = 0 then 3 else 1 : ℕ) : ℚ) • (sg G 3 * EE G b d) ∈
      Pos (2 * (b + 1) + (d + 1)) := by
  classical
  set c : ℚ := ((if b = 0 ∧ d = 0 then 3 else 1 : ℕ) : ℚ) with hc
  let A : State G → SF V := fun y => wS y • mS y
  let k : State G → ℚ := fun y => (Peel y).card
  let Y := Sts G (b + 1) (d + 1)
  let X := Sts G b d
  have hApos : ∀ y ∈ Y, A y ∈ Pos (2 * (b + 1) + (d + 1)) := by
    intro y hy
    have h := mem_Sts.1 hy
    have := mS_pos y
    rw [h.2.2.1, h.2.2.2.1] at this
    exact Pos.smul this (wS_nonneg y)
  let Q : Finset (State G × (Pr G × V)) := (Y ×ˢ univ).filter fun q => q.2 ∈ Peel q.1
  let g : State G × (Pr G × V) → SF V := fun q => (1 / k q.1) • A q.1
  let Z : Finset (State G × (Tr G × V)) :=
    (X ×ˢ (univ ×ˢ univ)).filter fun z => Gd z.1 z.2.1 ∧ z.2.2 ∈ Vld z.1 z.2.1
  let φ : State G × (Tr G × V) → State G × (Pr G × V) := fun z =>
    (ps z.1 z.2.1 z.2.2, (er z.2.1 z.2.2, z.2.2))
  -- E(b+1,d+1) = ∑_Q g + rest
  have e1 : EE G (b + 1) (d + 1) = ∑ q ∈ Q, g q + ∑ y ∈ Y, if Peel y = ∅ then A y else 0 := by
    rw [Finset.sum_filter, Finset.sum_product, ← Finset.sum_add_distrib]
    apply Finset.sum_congr rfl
    intro y _
    have : ∑ p : Pr G × V, (if (y, p).2 ∈ Peel (y, p).1 then g (y, p) else 0) =
        (k y * (1 / k y)) • A y := by
      simp only [g]
      rw [← Finset.sum_filter, Finset.sum_const, Finset.filter_mem_eq_inter, Finset.univ_inter,
        ← Nat.cast_smul_eq_nsmul ℚ, smul_smul]
    rw [this]
    by_cases h : Peel y = ∅
    · simp [k, h, A]
    · have hk : k y ≠ 0 := by
        simp only [k]; exact_mod_cast (Finset.card_pos.2 (Finset.nonempty_iff_ne_empty.2 h)).ne'
      rw [mul_one_div_cancel hk, if_neg h, one_smul, add_zero]
  have hφ : Z.image φ ⊆ Q := by
    intro q hq
    obtain ⟨⟨x, T, u⟩, hz, rfl⟩ := Finset.mem_image.1 hq
    simp only [Z, mem_filter, mem_product, mem_univ, and_true] at hz
    obtain ⟨hx, hg, hu⟩ := hz
    simp only [Q, φ, mem_filter, mem_product, mem_univ, and_true]
    exact ⟨ps_mem hx hg hu, peel_push_mem (Finset.mem_filter.1 hu).1⟩
  have hinj : Set.InjOn φ (Z : Set (State G × (Tr G × V))) := by
    rintro ⟨x, T, u⟩ hz ⟨x', T', u'⟩ hz' h
    simp only [Z, Finset.mem_coe, mem_filter, mem_product, mem_univ, and_true] at hz hz'
    simp only [φ, Prod.mk.injEq] at h
    obtain ⟨h1, h2, h3⟩ := h
    obtain ⟨r1, r2⟩ := ps_inj hz.2.1 hz'.2.1 (Finset.mem_filter.1 hz.2.2).1
      (Finset.mem_filter.1 hz'.2.2).1 h1 h2 h3
    rw [r1, r2, h3]
  have e2 : ∑ q ∈ Q, g q = ∑ q ∈ Q \ Z.image φ, g q + ∑ z ∈ Z, g (φ z) := by
    rw [← Finset.sum_sdiff hφ, Finset.sum_image hinj]
  have e3 : ∑ z ∈ Z, g (φ z) = ∑ x ∈ X, ∑ T : Tr G, if Gd x T then
      (∑ u ∈ Vld x T, (1 : ℚ) / (Peel (ps x T u)).card) • (wS x • (mS x * zs T.1)) else 0 := by
    rw [Finset.sum_filter, Finset.sum_product]
    apply Finset.sum_congr rfl
    intro x hx
    rw [Finset.sum_product]
    apply Finset.sum_congr rfl
    intro T _
    by_cases hg : Gd x T
    · simp only [hg, true_and, if_true]
      rw [← Finset.sum_filter, Finset.filter_mem_eq_inter, Finset.univ_inter, Finset.sum_smul]
      apply Finset.sum_congr rfl
      intro u hu
      simp only [g, φ, A, k]
      rw [wS_ps hx hg hu, mS_ps hg (Finset.mem_filter.1 hu).1]
    · simp [hg]
  have e4 : c • (sg G 3 * EE G b d) = ∑ x ∈ X, ∑ T : Tr G, if Gd x T then
      c • (wS x • (mS x * zs T.1)) else 0 := by
    rw [sg3_eq, mul_comm, EE, Finset.sum_mul, Finset.smul_sum]
    apply Finset.sum_congr rfl
    intro x _
    rw [Finset.mul_sum, Finset.smul_sum]
    apply Finset.sum_congr rfl
    intro T _
    split_ifs with hg
    · rw [smul_mul_assoc]
    · rw [smul_mul_assoc, mS_mul_zero hg, smul_zero, smul_zero]
  have e5 : ∑ z ∈ Z, g (φ z) - c • (sg G 3 * EE G b d) ∈ Pos (2 * (b + 1) + (d + 1)) := by
    rw [e3, e4, ← Finset.sum_sub_distrib]
    apply Pos.sum
    intro x hx
    rw [← Finset.sum_sub_distrib]
    apply Pos.sum
    intro T _
    split_ifs with hg
    · rw [← sub_smul]
      have hx' := mem_Sts.1 hx
      apply Pos.smul
      · apply Pos.smul _ (wS_nonneg x)
        have := Pos.mul (mS_pos x) (zs_pos T.1)
        rw [hx'.2.2.1, hx'.2.2.2.1, T.2.1,
          show 2 * b + d + 3 = 2 * (b + 1) + (d + 1) by ring] at this
        exact this
      · have := claimII hα hK hC hS hx'.2.1 hg hx'.2.2.2.2
        have hcc : (∀ i, x.1 i = 0) ∧ (∀ i, x.2 i = 0) ↔ b = 0 ∧ d = 0 := by
          rw [← hx'.2.2.1, ← hx'.2.2.2.1, hdeg_eq_zero dpc_pos, hdeg_eq_zero (fun _ => le_rfl)]
        rw [if_congr hcc rfl rfl] at this
        linarith
    · simpa using Pos.zero _
  rw [e1, e2]
  have : ∀ p q r s : SF V, p + q + r - s = p + (q - s) + r := by intros; ring
  rw [this]
  refine Pos.add (Pos.add ?_ e5) ?_
  · apply Pos.sum
    intro q hq
    have hq' := (Finset.mem_sdiff.1 hq).1
    simp only [Q, mem_filter, mem_product] at hq'
    have h0 : 0 ≤ 1 / k q.1 := div_nonneg zero_le_one (Nat.cast_nonneg _)
    show (1 / k q.1) • A q.1 ∈ _
    exact Pos.smul (hApos _ hq'.1.1) h0
  · apply Pos.sum
    intro y hy
    split_ifs
    · exact hApos y hy
    · exact Pos.zero _

/-! ### Boundary values and iteration -/

theorem EE_le {b d : ℕ} (hb : 1 ≤ b) (hd : 1 ≤ d) :
    HP (Npc (G := G)) cpc dpc b * HP G.Adj zv (fun _ => 1) d - EE G b d ∈ Pos (2 * b + d) := by
  classical
  let PS : Finset (State G) := (heaps Npc ×ˢ heaps G.Adj).filter fun x =>
    ((snk x.1).card = 1 ∧ hdeg dpc x.1 = b) ∧ ((snk x.2).card = 1 ∧ hdeg (fun _ => 1) x.2 = d)
  have h1 : HP (Npc (G := G)) cpc dpc b * HP G.Adj zv (fun _ => 1) d =
      ∑ x ∈ PS, wS x • mS x := by
    unfold HP
    rw [Finset.sum_mul_sum, ← Finset.sum_product', ← Finset.filter_product]
    apply Finset.sum_congr rfl
    intro x hx
    simp only [mem_filter] at hx
    have hs : ∑ i ∈ snk x.2, 1 = 1 := by simpa using hx.2.2.1
    have hw : wS x = ((∑ i ∈ snk x.1, dpc i : ℕ) : ℚ) := by
      unfold wS wt
      rw [if_neg]
      intro h; rw [h] at hx; simp at hx
    rw [hs, hw, Nat.cast_one, one_mul, mS, sf_smul, map_natCast, mul_assoc]
  have hsub : Sts G b d ⊆ PS := by
    intro x hx
    rw [mem_Sts] at hx
    simp only [PS, mem_filter, mem_product, mem_heaps]
    obtain ⟨hh, hc, hb', hd', _⟩ := hx
    refine ⟨hh, ⟨le_antisymm hc.1 ?_, hb'⟩, ⟨le_antisymm hc.2 ?_, hd'⟩⟩
    · rw [Nat.one_le_iff_ne_zero, Ne, Finset.card_eq_zero, snk_empty_iff hh.1,
        ← hdeg_eq_zero dpc_pos]
      omega
    · rw [Nat.one_le_iff_ne_zero, Ne, Finset.card_eq_zero, snk_empty_iff hh.2,
        ← hdeg_eq_zero (deg := fun _ => 1) (fun _ => le_rfl)]
      omega
  rw [h1, EE, ← Finset.sum_sdiff hsub, add_sub_cancel_right]
  apply Pos.sum
  intro x hx
  have hx' := (Finset.mem_sdiff.1 hx).1
  simp only [PS, mem_filter] at hx'
  have := mS_pos x
  rw [hx'.2.1.2, hx'.2.2.2] at this
  exact Pos.smul this (wS_nonneg x)

theorem peel_empty_right {x : State G} (h : ∀ i, x.2 i = 0) : Adm x := Or.inr (Or.inl h)

theorem EE_zero_right {b : ℕ} (hb : 1 ≤ b) : EE G b 0 = HP (Npc (G := G)) cpc dpc b := by
  classical
  unfold EE HP
  refine Finset.sum_nbij' (fun x => x.1) (fun h => (h, fun _ => 0)) ?_ ?_ ?_ ?_ ?_
  · intro x hx
    rw [mem_Sts] at hx
    obtain ⟨hh, hc, hb', _, _⟩ := hx
    simp only [mem_filter, mem_heaps]
    refine ⟨hh.1, le_antisymm hc.1 ?_, hb'⟩
    rw [Nat.one_le_iff_ne_zero, Ne, Finset.card_eq_zero, snk_empty_iff hh.1,
        ← hdeg_eq_zero dpc_pos]
    omega
  · intro h hh
    simp only [mem_filter, mem_heaps] at hh
    rw [mem_Sts]
    refine ⟨⟨hh.1, IsHeap.zero⟩, ⟨hh.2.1.le, ?_⟩, hh.2.2, ?_, Or.inr (Or.inl fun _ => rfl)⟩
    · simp [snk]
    · simp [hdeg]
  · intro x hx
    rw [mem_Sts] at hx
    have := (hdeg_eq_zero (deg := fun _ => 1) (fun _ => le_rfl)).1 hx.2.2.2.1
    apply Prod.ext
    · rfl
    · funext i; exact (this i).symm
  · intro h _; rfl
  · intro x hx
    rw [mem_Sts] at hx
    have h0 := (hdeg_eq_zero (deg := fun _ => 1) (fun _ => le_rfl)).1 hx.2.2.2.1
    have hne : snk x.1 ≠ ∅ := by
      rw [Ne, snk_empty_iff hx.1.1, ← hdeg_eq_zero dpc_pos]; omega
    rw [mS, mon_zero _ h0, mul_one, wS, wt, if_neg hne, sf_smul, map_natCast]

theorem EE_zero_left {d : ℕ} (hd : 1 ≤ d) : EE G 0 d = HP G.Adj zv (fun _ => 1) d := by
  classical
  unfold EE HP
  refine Finset.sum_nbij' (fun x => x.2) (fun h => (fun _ => 0, h)) ?_ ?_ ?_ ?_ ?_
  · intro x hx
    rw [mem_Sts] at hx
    obtain ⟨hh, hc, _, hd', _⟩ := hx
    simp only [mem_filter, mem_heaps]
    refine ⟨hh.2, le_antisymm hc.2 ?_, hd'⟩
    rw [Nat.one_le_iff_ne_zero, Ne, Finset.card_eq_zero, snk_empty_iff hh.2,
        ← hdeg_eq_zero (deg := fun _ => 1) (fun _ => le_rfl)]
    omega
  · intro h hh
    simp only [mem_filter, mem_heaps] at hh
    rw [mem_Sts]
    refine ⟨⟨IsHeap.zero, hh.1⟩, ⟨?_, hh.2.1.le⟩, ?_, hh.2.2, Or.inl fun _ => rfl⟩
    · simp [snk]
    · simp [hdeg]
  · intro x hx
    rw [mem_Sts] at hx
    have := (hdeg_eq_zero dpc_pos).1 hx.2.2.1
    apply Prod.ext
    · funext i; exact (this i).symm
    · rfl
  · intro h _; rfl
  · intro x hx
    rw [mem_Sts] at hx
    have h0 := (hdeg_eq_zero dpc_pos).1 hx.2.2.1
    have he : snk x.1 = ∅ := (snk_empty_iff hx.1.1).2 h0
    have hne : snk x.2 ≠ ∅ := by
      rw [Ne, snk_empty_iff hx.1.2, ← hdeg_eq_zero (deg := fun _ => 1) (fun _ => le_rfl)]; omega
    have hc : (snk x.2).card = 1 :=
      le_antisymm hx.2.1.2 (Finset.card_pos.2 (Finset.nonempty_iff_ne_empty.2 hne))
    have hs : ∑ i ∈ snk x.2, 1 = 1 := by simpa using hc
    rw [hs, mS, mon_zero _ h0, one_mul, wS, wt, if_pos he]
    simp

theorem EE_zero_zero : EE G 0 0 = 1 := by
  classical
  unfold EE
  rw [Finset.sum_eq_single ((fun _ => 0, fun _ => 0) : State G)]
  · have he : snk (fun _ : Pc G => 0) = ∅ := by simp [snk]
    simp [mS, mon, wS, wt, he]
  · intro x hx hne
    rw [mem_Sts] at hx
    exfalso; apply hne
    apply Prod.ext
    · funext i; exact (hdeg_eq_zero dpc_pos).1 hx.2.2.1 i
    · funext i; exact (hdeg_eq_zero (deg := fun _ => 1) (fun _ => le_rfl)).1 hx.2.2.2.1 i
  · intro h
    exfalso; apply h
    rw [mem_Sts]
    refine ⟨⟨IsHeap.zero, IsHeap.zero⟩, ⟨?_, ?_⟩, ?_, ?_, Or.inl fun _ => rfl⟩ <;> simp [snk, hdeg]

theorem iter_ineq (hα : ∀ S : Finset V, Stable G.Adj S → S.card ≤ 3)
    (hK : HK (bb G)) (hC : HC (bb G)) (hS : HS (bb G)) (b d m : ℕ) :
    EE G (b + (m + 1)) (d + (m + 1)) -
      ((if b = 0 ∧ d = 0 then 3 else 1 : ℕ) : ℚ) • (sg G 3 ^ (m + 1) * EE G b d) ∈
      Pos (2 * (b + (m + 1)) + (d + (m + 1))) := by
  induction m with
  | zero => simpa using step_ineq hα hK hC hS b d
  | succ m ih =>
    have h1 := step_ineq hα hK hC hS (b + (m + 1)) (d + (m + 1))
    rw [if_neg (by omega)] at h1
    have h2 := Pos.mul (sg_pos G 3) ih
    set c : ℚ := ((if b = 0 ∧ d = 0 then 3 else 1 : ℕ) : ℚ)
    have h3 : 3 + (2 * (b + (m + 1)) + (d + (m + 1))) =
        2 * (b + (m + 1) + 1) + (d + (m + 1) + 1) := by ring
    rw [h3] at h2
    have h4 := Pos.add h1 h2
    have h5 : EE G (b + (m + 1) + 1) (d + (m + 1) + 1) - ((1 : ℕ) : ℚ) •
        (sg G 3 * EE G (b + (m + 1)) (d + (m + 1))) + sg G 3 * (EE G (b + (m + 1)) (d + (m + 1)) -
          c • (sg G 3 ^ (m + 1) * EE G b d)) =
        EE G (b + (m + 1 + 1)) (d + (m + 1 + 1)) - c • (sg G 3 ^ (m + 1 + 1) * EE G b d) := by
      rw [mul_sub, mul_smul_comm, Nat.cast_one, one_smul, pow_succ (sg G 3) (m + 1)]
      rw [show b + (m + 1 + 1) = b + (m + 1) + 1 by ring, show d + (m + 1 + 1) = d + (m + 1) + 1 by ring]
      rw [show sg G 3 * (sg G 3 ^ (m + 1) * EE G b d) = sg G 3 ^ (m + 1) * sg G 3 * EE G b d by ring]
      ring
    rw [h5] at h4
    exact h4

end FHM
