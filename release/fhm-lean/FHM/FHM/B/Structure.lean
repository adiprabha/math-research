import FHM.B.Components
import FHM.B.Basics

/-!
# Part B: the structure theorem from the components

`arrangement_exists`: Lemma B:lem:tools (T1), Lemma B:lem:classes and the paragraph "Cyclic clique
arrangement", from the components `C4Stable`, `C5Dom`, `LinkingGraph`, `PathOrCycle`.
`classModel_of_arrangement`: the class function `V → ℤ/2m` and its properties, from `CompareMixed`,
`CompareOut`, `Between`.
`structure_theorem`: (b) ⇒ (a) of Theorem B:thm:structure.
-/

set_option linter.unusedSectionVars false
set_option linter.deprecated false

noncomputable section

open Finset

namespace FHM

variable {V : Type} [Fintype V] {G : SimpleGraph V}

theorem exists_maxStable (h : ¬AlphaLeThree G) : ∃ S, MaxStable G S ∧ 4 ≤ S.card := by
  classical
  unfold AlphaLeThree at h
  rw [not_not] at h
  obtain ⟨f, hf, hs⟩ := h
  obtain ⟨S, hS, hm⟩ := Finset.exists_max_image
    (univ.filter fun T : Finset V => ∀ u ∈ T, ∀ v ∈ T, ¬G.Adj u v) Finset.card ⟨∅, by simp⟩
  simp only [mem_filter, mem_univ, true_and] at hS hm
  refine ⟨S, ⟨hS, hm⟩, ?_⟩
  have := hm (univ.map ⟨f, hf⟩) (by simp [hs])
  simpa using this

theorem not_side_corner {c₁ c₂ c₃ c₄ : V} (h : IsC4 G c₁ c₂ c₃ c₄) :
    ¬Side G c₁ c₂ c₃ c₄ c₁ ∧ ¬Side G c₂ c₃ c₄ c₁ c₁ ∧ ¬Side G c₃ c₄ c₁ c₂ c₁ ∧
      ¬Side G c₄ c₁ c₂ c₃ c₁ :=
  ⟨fun k => k.1.ne rfl, fun k => h.n13 k.2.1, fun k => h.n13 k.1, fun k => k.2.1.ne rfl⟩

/-- (T1), first half. -/
theorem avoid_of_stable (h4 : C4Stable) (hc : ClawFree G) (hd : DomC4 G) {m : ℕ} (hm : 4 ≤ m)
    {s : ZMod m → V} (hi : Function.Injective s) (hs : ∀ i j, ¬G.Adj (s i) (s j))
    (c₁ c₂ c₃ c₄ : V) (h : IsC4 G c₁ c₂ c₃ c₄) (i : ZMod m) : s i ≠ c₁ := by
  rintro rfl
  let f : Fin 4 → V := fun k => s (i + ((k : ℕ) : ZMod m))
  have hf : Function.Injective f := by
    intro a b e
    have e1 := add_left_cancel (hi e)
    rw [ZMod.natCast_eq_natCast_iff', Nat.mod_eq_of_lt (by omega), Nat.mod_eq_of_lt (by omega)] at e1
    exact Fin.ext e1
  obtain ⟨⟨k1, h1⟩, ⟨k2, h2⟩, ⟨k3, h3⟩, ⟨k4, h4⟩⟩ :=
    h4 V G hc _ _ _ _ h f hf (fun _ _ => hs _ _) (fun _ => hd _ _ _ _ h _)
  have hg : Function.Injective ![k1, k2, k3, k4] := by
    have a12 : k1 ≠ k2 := by rintro rfl; exact h1.2.2.1 h2.2.1
    have a13 : k1 ≠ k3 := by rintro rfl; exact h1.2.2.1 h3.1
    have a14 : k1 ≠ k4 := by rintro rfl; exact h1.2.2.2 h4.1
    have a23 : k2 ≠ k3 := by rintro rfl; exact h2.2.2.1 h3.2.1
    have a24 : k2 ≠ k4 := by rintro rfl; exact h2.2.2.1 h4.1
    have a34 : k3 ≠ k4 := by rintro rfl; exact h3.2.2.1 h4.2.1
    intro a b
    fin_cases a <;> fin_cases b <;>
      simp [a12, a13, a14, a23, a24, a34, a12.symm, a13.symm, a14.symm, a23.symm, a24.symm,
        a34.symm]
  obtain ⟨a, ha⟩ := (Finite.injective_iff_surjective.1 hg) 0
  have f0 : f 0 = s i := by simp [f]
  obtain ⟨n1, n2, n3, n4⟩ := not_side_corner h
  fin_cases a <;> simp at ha <;> subst ha
  · exact n1 (f0 ▸ h1)
  · exact n2 (f0 ▸ h2)
  · exact n3 (f0 ▸ h3)
  · exact n4 (f0 ▸ h4)

/-- Lemma B:lem:classes and the cyclic clique arrangement. -/
theorem arrangement_exists (h4 : C4Stable) (h5 : C5Dom) (hL : LinkingGraph) (hP : PathOrCycle)
    (H : Cls G) (hd : DomC4 G) : ∃ m, ∃ s : ZMod m → V, Arrangement G m s := by
  classical
  obtain ⟨S, hS, hcard⟩ := exists_maxStable H.alpha
  obtain ⟨L1, L2⟩ := hL V G S H.conn H.claw H.net hS hcard
  have hc : Fintype.card {x // x ∈ S} = S.card := Fintype.card_coe S
  obtain ⟨e, he, hadj⟩ := hP _ (linkGraph G S) L1 (by omega) L2
  generalize Fintype.card {x // x ∈ S} = m at *
  have hm : 4 ≤ m := by omega
  let s : ZMod m → V := fun i => (e i).1
  have hi : Function.Injective s := fun i j h => he.1 (Subtype.ext h)
  have hmem : ∀ i, s i ∈ S := fun i => (e i).2
  have hsurj : ∀ r ∈ S, ∃ i, s i = r := fun r hr => by
    obtain ⟨i, h⟩ := he.2 ⟨r, hr⟩
    exact ⟨i, congrArg Subtype.val h⟩
  have hst : ∀ i j, ¬G.Adj (s i) (s j) := fun i j => hS.1 _ (hmem i) _ (hmem j)
  have hav := avoid_of_stable h4 H.claw hd hm hi hst
  have hne : ∀ i j, i ≠ j → s i ≠ s j := fun i j h k => h (hi k)
  -- closed neighbourhoods meet `S`
  have hnear : ∀ v, ∃ i, Near G v (s i) := by
    intro v
    by_contra hcon
    push Not at hcon
    have hvS : v ∉ S := fun hv => by
      obtain ⟨i, rfl⟩ := hsurj v hv
      exact hcon i (near_self _)
    have hvn : ∀ r ∈ S, ¬G.Adj v r := fun r hr k => by
      obtain ⟨i, rfl⟩ := hsurj r hr
      exact hcon i (Or.inr k)
    have := hS.2 (insert v S) (by
      intro a ha b hb
      rw [mem_insert] at ha hb
      rcases ha with rfl | ha <;> rcases hb with rfl | hb
      · exact G.loopless.irrefl _
      · exact hvn b hb
      · exact fun k => hvn a ha k.symm
      · exact hS.1 a ha b hb)
    rw [card_insert_of_notMem hvS] at this
    omega
  -- two members of a trace are consecutive
  have hcons : ∀ v i j, Near G v (s i) → Near G v (s j) → i ≠ j → j = i + 1 ∨ i = j + 1 :=
    fun v i j a b hij => hadj i j ⟨fun k => hij (he.1 k), Or.inl ⟨v, a, b⟩⟩
  -- a trace with two members consists of neighbours
  have hstrict : ∀ v i j, Near G v (s i) → Near G v (s j) → i ≠ j → G.Adj v (s i) := by
    intro v i j a b hij
    rcases a with a | a
    · subst a
      exact absurd (b.resolve_left (hne j i hij.symm)) (hst _ _)
    · exact a
  have htrace : ∀ v, ∃ i, TV G s i v ∨ TW G s i v := by
    intro v
    obtain ⟨i, hvi⟩ := hnear v
    by_cases h : ∃ j, j ≠ i ∧ Near G v (s j)
    · obtain ⟨j, hji, hvj⟩ := h
      have h3 : ∀ k, Near G v (s k) → k = i ∨ k = j := by
        intro k hk
        by_contra hcon
        push Not at hcon
        exact H.claw.elim (hstrict v i j hvi hvj hji.symm) (hstrict v j i hvj hvi hji)
          (hstrict v k i hk hvi hcon.1) (hne _ _ hji.symm) (hne _ _ hcon.1.symm)
          (hne _ _ hcon.2.symm) (hst _ _) (hst _ _) (hst _ _)
      rcases hcons v i j hvi hvj hji.symm with k | k
      · refine ⟨i, Or.inr fun l => ⟨fun hl => k ▸ h3 l hl, ?_⟩⟩
        rintro (rfl | rfl)
        · exact hvi
        · exact k ▸ hvj
      · refine ⟨j, Or.inr fun l => ⟨fun hl => k ▸ (h3 l hl).symm, ?_⟩⟩
        rintro (rfl | rfl)
        · exact hvj
        · exact k ▸ hvi
    · push Not at h
      refine ⟨i, Or.inl fun j => ⟨fun hj => ?_, fun hj => hj ▸ hvi⟩⟩
      by_contra hji
      exact h j hji hj
  have hTr : ∀ i v, TV G s i v → TrOne G S (s i) v := by
    intro i v hv r hr
    obtain ⟨j, rfl⟩ := hsurj r hr
    exact (hv j).trans ⟨fun h => h ▸ rfl, fun h => hi h⟩
  refine ⟨m, s, ⟨H.claw, H.net, hm, hi, hst, hd, hav, h5 V G H.conn H.claw H.net, htrace, ?_, ?_⟩⟩
  · -- classes are cliques
    intro u v huv hne'
    by_contra hnadj
    obtain ⟨i, hu | hu⟩ := htrace u
    · have hv : TV G s i v := fun j => (huv j).symm.trans (hu j)
      have key : ∀ x, TV G s i x → ∀ r ∈ S.erase (s i), x ≠ r ∧ ¬G.Adj x r := by
        intro x hx r hr
        obtain ⟨hr1, hr2⟩ := mem_erase.1 hr
        have : ¬Near G x r := fun k => hr1 ((hTr i x hx r hr2).1 k)
        exact ⟨fun k => this (Or.inl k.symm), fun k => this (Or.inr k)⟩
      have hvE : v ∉ S.erase (s i) := fun k => (key v hv v k).1 rfl
      have huE : u ∉ insert v (S.erase (s i)) := by
        rw [mem_insert]
        rintro (k | k)
        · exact hne' k
        · exact (key u hu u k).1 rfl
      have := hS.2 (insert u (insert v (S.erase (s i)))) (by
        intro a ha b hb
        rw [mem_insert, mem_insert] at ha hb
        rcases ha with rfl | rfl | ha <;> rcases hb with rfl | rfl | hb
        · exact G.loopless.irrefl _
        · exact hnadj
        · exact (key _ hu b hb).2
        · exact fun k => hnadj k.symm
        · exact G.loopless.irrefl _
        · exact (key _ hv b hb).2
        · exact fun k => (key _ hu a ha).2 k.symm
        · exact fun k => (key _ hv a ha).2 k.symm
        · exact hS.1 a (mem_of_mem_erase ha) b (mem_of_mem_erase hb))
      rw [card_insert_of_notMem huE, card_insert_of_notMem hvE,
        card_erase_of_mem (hmem i)] at this
      omega
    · have hv : TW G s i v := fun j => (huv j).symm.trans (hu j)
      have n := (add_one_ne hm i).symm
      exact hav (s i) u (s (i + 1)) v
        ⟨(hstrict u _ _ hu.near hu.near' n).symm, hstrict u _ _ hu.near' hu.near n.symm,
          (hstrict v _ _ hv.near' hv.near n.symm).symm, hstrict v _ _ hv.near hv.near' n,
          hst _ _, hnadj, hne _ _ n, hne'⟩ i rfl
  · -- links
    intro v w hvw hdis
    have key : ∀ v w, G.Adj v w → (∀ j, ¬(Near G v (s j) ∧ Near G w (s j))) →
        ∃ i, TV G s i w := by
      intro v w hvw hdis
      obtain ⟨i, hw | hw⟩ := htrace w
      · exact ⟨i, hw⟩
      · exfalso
        have n := (add_one_ne hm i).symm
        have k1 : ¬Near G v (s i) := fun k => hdis i ⟨k, hw.near⟩
        have k2 : ¬Near G v (s (i + 1)) := fun k => hdis _ ⟨k, hw.near'⟩
        exact H.claw.elim (hstrict w _ _ hw.near hw.near' n) (hstrict w _ _ hw.near' hw.near n.symm)
          hvw.symm (hne _ _ n) (fun k => k1 (Or.inl k)) (fun k => k2 (Or.inl k)) (hst _ _)
          (fun k => k1 (Or.inr k.symm)) (fun k => k2 (Or.inr k.symm))
    obtain ⟨j, hw⟩ := key v w hvw hdis
    obtain ⟨i, hv⟩ := key w v hvw.symm fun j k => hdis j k.symm
    have hij : i ≠ j := by rintro rfl; exact hdis i ⟨hv.near, hw.near⟩
    rcases hadj i j ⟨fun k => hij (he.1 k), Or.inr ⟨v, w, hvw, hTr i v hv, hTr j w hw⟩⟩ with k | k
    · subst k; exact ⟨i, Or.inl ⟨hv, hw⟩⟩
    · subst k; exact ⟨j, Or.inr ⟨hw, hv⟩⟩

/-! ## The class function -/

section cls
variable {m : ℕ}

/-- Doubling `ℤ/m → ℤ/2m`. -/
def dbl (m : ℕ) : ZMod m →+ ZMod (2 * m) :=
  ZMod.lift m ⟨(zmultiplesHom (ZMod (2 * m))) 2, by
    have := ZMod.natCast_self (2 * m)
    push_cast at this
    simpa [mul_comm] using this⟩

theorem dbl_intCast (k : ℤ) : dbl m (k : ZMod m) = ((2 * k : ℤ) : ZMod (2 * m)) := by
  simp [dbl, mul_comm]

theorem dbl_one : dbl m 1 = 2 := by simpa using dbl_intCast (m := m) 1

theorem dbl_succ (i : ZMod m) : dbl m (i + 1) = dbl m i + 2 := by rw [map_add, dbl_one]

theorem dbl_inj : Function.Injective (dbl m) := by
  intro i j h
  obtain ⟨a, rfl⟩ := ZMod.intCast_surjective i
  obtain ⟨b, rfl⟩ := ZMod.intCast_surjective j
  rw [dbl_intCast, dbl_intCast, ZMod.intCast_eq_intCast_iff_dvd_sub] at h
  rw [ZMod.intCast_eq_intCast_iff_dvd_sub]
  push_cast at h
  rw [← mul_sub] at h
  exact Int.dvd_of_mul_dvd_mul_left (by norm_num) h

theorem dbl_ne (i j : ZMod m) : dbl m i ≠ dbl m j + 1 := by
  intro h
  obtain ⟨a, rfl⟩ := ZMod.intCast_surjective i
  obtain ⟨b, rfl⟩ := ZMod.intCast_surjective j
  have h' : ((2 * a : ℤ) : ZMod (2 * m)) = ((2 * b + 1 : ℤ) : ZMod (2 * m)) := by
    rw [← dbl_intCast, h, dbl_intCast]; push_cast; ring
  rw [ZMod.intCast_eq_intCast_iff_dvd_sub] at h'
  have : (2 : ℤ) ∣ 2 * b + 1 - 2 * a := dvd_trans ⟨m, by push_cast; ring⟩ h'
  omega

end cls

theorem classModel_of_arrangement (hM : CompareMixed) (hO : CompareOut) (hB : Between)
    {m : ℕ} {s : ZMod m → V} (A : Arrangement G m s) :
    ∃ c : V → ZMod (2 * m), ClassModel G (2 * m) c := by
  classical
  have hm := A.four
  have hex : ∀ v, ∃ x, ∀ i, (x = dbl m i ↔ TV G s i v) ∧ (x = dbl m i + 1 ↔ TW G s i v) := by
    intro v
    obtain ⟨i, h | h⟩ := A.trace v
    · refine ⟨dbl m i, fun j => ⟨⟨fun e => dbl_inj e ▸ h, fun h' => by rw [h.unique h']⟩,
        ⟨fun e => absurd e (dbl_ne i j), fun h' => (h.not_TW hm h').elim⟩⟩⟩
    · refine ⟨dbl m i + 1, fun j => ⟨⟨fun e => absurd e.symm (dbl_ne j i),
        fun h' => (h'.not_TW hm h).elim⟩,
        ⟨fun e => dbl_inj (add_right_cancel e) ▸ h, fun h' => by rw [h.unique hm h']⟩⟩⟩
  choose c hc using hex
  have hV : ∀ v i, c v = dbl m i ↔ TV G s i v := fun v i => (hc v i).1
  have hW : ∀ v i, c v = dbl m i + 1 ↔ TW G s i v := fun v i => (hc v i).2
  have hsame : ∀ u v, c u = c v → SameTr G s u v := by
    intro u v h
    obtain ⟨i, hu | hu⟩ := A.trace u
    · have hv := (hV v i).1 (h ▸ (hV u i).2 hu)
      exact fun j => (hu j).trans (hv j).symm
    · have hv := (hW v i).1 (h ▸ (hW u i).2 hu)
      exact fun j => (hu j).trans (hv j).symm
  -- being one or two steps ahead
  have hahead : ∀ v w, (c w = c v + 1 ∨ c w = c v + 2) ↔ Ahead G s v w := by
    intro v w
    constructor
    · intro h
      obtain ⟨i, hv | hv⟩ := A.trace v
      · rw [(hV v i).2 hv, ← dbl_succ, hV, hW] at h
        exact ⟨i, Or.inl ⟨hv, h⟩⟩
      · rw [(hW v i).2 hv, show dbl m i + 1 + 1 = dbl m (i + 1) by rw [dbl_succ]; ring,
          show dbl m i + 1 + 2 = dbl m (i + 1) + 1 by rw [dbl_succ]; ring, hV, hW] at h
        exact ⟨i, Or.inr ⟨hv, h⟩⟩
    · rintro ⟨i, ⟨hv, h⟩ | ⟨hv, h⟩⟩
      · rw [(hV v i).2 hv, ← dbl_succ, hV, hW]
        exact h
      · rw [(hW v i).2 hv, show dbl m i + 1 + 1 = dbl m (i + 1) by rw [dbl_succ]; ring,
          show dbl m i + 1 + 2 = dbl m (i + 1) + 1 by rw [dbl_succ]; ring, hV, hW]
        exact h
  -- Lemma B:lem:compare, Steps 2 and 3
  have hout : ∀ u v, SameTr G s u v → u ≠ v → ∀ w, G.Adj u w → Ahead G s u w → ¬G.Adj v w →
      ∀ w', G.Adj v w' → Ahead G s v w' → G.Adj u w' := by
    intro u v huv hne w a1 a2 a3 w' b1 b2
    by_contra b3
    exact hO V G m s A u v w' w huv hne b2 b1 b3 a2 a1 a3
  have hin : ∀ u v, SameTr G s u v → u ≠ v → ∀ w, G.Adj u w → Ahead G s w u → ¬G.Adj v w →
      ∀ w', G.Adj v w' → Ahead G s w' v → G.Adj u w' := by
    intro u v huv hne w a1 a2 a3 w' b1 b2
    by_contra b3
    exact hO V G m _ A.refl u v w' w (fun j => huv (-j)) hne b2.refl b1 b3 a2.refl a1 a3
  refine ⟨c, by omega, fun u v h => A.clique u v (hsame u v h), ?_, ?_, ?_⟩
  · -- (B:eq:dist)
    intro u v huv
    rw [hahead, hahead]
    by_cases hd : ∀ j, ¬(Near G u (s j) ∧ Near G v (s j))
    · obtain ⟨i, ⟨a, b⟩ | ⟨a, b⟩⟩ := A.link u v huv hd
      · exact Or.inr (Or.inl ⟨i, Or.inl ⟨a, Or.inr b⟩⟩)
      · exact Or.inr (Or.inr ⟨i, Or.inl ⟨a, Or.inr b⟩⟩)
    · push Not at hd
      obtain ⟨j, h1, h2⟩ := hd
      obtain ⟨a, ha | ha⟩ := A.trace u <;> obtain ⟨b, hb | hb⟩ := A.trace v
      · have e1 := (ha j).1 h1
        have e2 := (hb j).1 h2
        subst e1; subst e2
        exact Or.inl (((hV _ _).2 ha).trans ((hV _ _).2 hb).symm)
      · have e1 := (ha j).1 h1
        subst e1
        rcases (hb j).1 h2 with e2 | e2
        · subst e2; exact Or.inr (Or.inl ⟨j, Or.inl ⟨ha, Or.inl hb⟩⟩)
        · subst e2; exact Or.inr (Or.inr ⟨b, Or.inr ⟨hb, Or.inl ha⟩⟩)
      · have e2 := (hb j).1 h2
        subst e2
        rcases (ha j).1 h1 with e1 | e1
        · subst e1; exact Or.inr (Or.inr ⟨j, Or.inl ⟨hb, Or.inl ha⟩⟩)
        · subst e1; exact Or.inr (Or.inl ⟨a, Or.inr ⟨ha, Or.inl hb⟩⟩)
      · rcases (ha j).1 h1 with e1 | e1 <;> rcases (hb j).1 h2 with e2 | e2
        · subst e1; subst e2
          exact Or.inl (((hW _ _).2 ha).trans ((hW _ _).2 hb).symm)
        · subst e1; subst e2
          exact Or.inr (Or.inr ⟨b, Or.inr ⟨hb, Or.inr ha⟩⟩)
        · subst e2; subst e1
          exact Or.inr (Or.inl ⟨a, Or.inr ⟨ha, Or.inr hb⟩⟩)
        · have : a = b := add_right_cancel (e1.symm.trans e2)
          subst this
          exact Or.inl (((hW _ _).2 ha).trans ((hW _ _).2 hb).symm)
  · -- Lemma B:lem:compare, Step 4
    intro u v h
    by_cases hne : u = v
    · subst hne; exact Or.inl ⟨fun w a _ => a, fun w a _ => a⟩
    have huv := hsame u v h
    have hvu : SameTr G s v u := fun j => (huv j).symm
    unfold Below
    simp only [hahead]
    by_contra hcon
    rw [not_or, not_and_or, not_and_or] at hcon
    push Not at hcon
    obtain ⟨h1 | h1, h2 | h2⟩ := hcon <;> obtain ⟨w, a, b, d⟩ := h1 <;> obtain ⟨w', a', b', d'⟩ := h2
    · exact d' (hout u v huv hne w a b d w' a' b')
    · exact hM V G m s A v u w w' hvu (Ne.symm hne) b a b' a' d d'
    · exact hM V G m s A u v w' w huv hne b' a' b a d' d
    · exact d (hin u v huv hne w' a' b' d' w a b)
  · intro v t y hvy ht hy
    obtain ⟨i, hv | hv⟩ := A.trace v
    · rw [(hV v i).2 hv, hW] at ht
      rw [(hV v i).2 hv, ← dbl_succ, hV] at hy
      exact hB V G m s A i v t y hvy (Or.inl ⟨hv, ht, hy⟩)
    · rw [(hW v i).2 hv, show dbl m i + 1 + 1 = dbl m (i + 1) by rw [dbl_succ]; ring, hV] at ht
      rw [(hW v i).2 hv, show dbl m i + 1 + 2 = dbl m (i + 1) + 1 by rw [dbl_succ]; ring, hW] at hy
      exact hB V G m s A i v t y hvy (Or.inr ⟨hv, ht, hy⟩)

/-- Proposition B:prop:arc. -/
theorem isPCA_of_domC4 (h4 : C4Stable) (h5 : C5Dom) (hL : LinkingGraph) (hP : PathOrCycle)
    (hM : CompareMixed) (hO : CompareOut) (hB : Between) (hC : ClassesToOrder) (hA : OrderToPCA)
    (H : Cls G) (hd : DomC4 G) : IsPCA G := by
  obtain ⟨m, s, A⟩ := arrangement_exists h4 h5 hL hP H hd
  obtain ⟨c, hc⟩ := classModel_of_arrangement hM hO hB A
  have := H.conn.nonempty
  exact hA V G (hC V G _ c hc)

end FHM
