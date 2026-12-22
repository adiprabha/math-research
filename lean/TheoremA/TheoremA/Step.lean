import TheoremA.PairHeap
import TheoremA.Finite5

/-!
# Lemma 6 and the insertion step of Theorem 7
-/

set_option linter.unusedSectionVars false
set_option linter.deprecated false

open Finset

namespace FHM

universe u

/-! ### Single pushes -/
section single
variable {ι : Type*} [Fintype ι] [DecidableEq ι] {N : ι → ι → Prop}

theorem push_self {h : ι → ℕ} {g : ι} : push N h {g} g ≠ 0 := by
  rw [push_of_mem (Finset.mem_singleton_self g)]; omega

theorem push_other {h : ι → ℕ} {g i : ι} (hi : i ≠ g) : push N h {g} i = h i :=
  push_of_not_mem (by simpa using hi)

theorem snk_push_sub {h : ι → ℕ} {g : ι} : snk (push N h {g}) ⊆ insert g (snk h) := by
  intro i hi
  rw [mem_snk] at hi
  by_cases e : i = g
  · simp [e]
  · rw [push_other e] at hi
    exact Finset.mem_insert_of_mem (mem_snk.2 hi)

theorem snk_push_conn {h : ι → ℕ} {g j : ι} (hg : h g = 0) (hj : N g j) (hj0 : h j ≠ 0) :
    snk (push N h {g}) = snk h := by
  ext i
  rw [mem_snk, mem_snk]
  by_cases e : i = g
  · subst e
    have := lt_push (h := h) (Finset.mem_singleton_self i) hj
    constructor <;> intro <;> omega
  · rw [push_other e]

theorem snk_push_zero {h : ι → ℕ} {g : ι} (h0 : ∀ i, h i = 0) :
    snk (push N h {g}) = {g} := by
  classical
  ext i
  rw [mem_snk, mem_singleton]
  by_cases e : i = g
  · subst e
    rw [push_of_mem (Finset.mem_singleton_self i)]
    have : (univ.filter (N i)).sup h = 0 := by
      apply Nat.le_zero.1
      exact Finset.sup_le fun j _ => by simp [h0]
    simp [this]
  · rw [push_other e]; simp [h0, e]

theorem snk_nonempty {h : ι → ℕ} (hh : IsHeap N h) {i : ι} (hi : h i ≠ 0) : (snk h).Nonempty := by
  obtain ⟨j, hj⟩ := hh.levels i (h i - 1) 1 (by omega) le_rfl
  exact ⟨j, mem_snk.2 hj⟩

theorem single_stable (hN : ∀ i, ¬N i i) (g : ι) : ∀ i ∈ ({g} : Finset ι), ∀ j ∈ ({g} : Finset ι),
    ¬N i j := by
  intro i hi j hj
  rw [mem_singleton] at hi hj; subst hi; subst hj; exact hN _

theorem src_push_self (hN : ∀ i, ¬N i i) {h : ι → ℕ} {g : ι} : Src N (push N h {g}) g :=
  src_push (single_stable hN g) (Finset.mem_singleton_self g)

theorem src_of_push {h : ι → ℕ} {g i : ι} (hg : h g = 0) (hi : i ≠ g)
    (hs : Src N (push N h {g}) i) : Src N h i := by
  refine ⟨by simpa [push_other hi] using hs.1, fun j hj => ?_⟩
  have h1 := hs.2 j hj
  rw [push_other hi] at h1
  by_cases e : j = g
  · subst e; omega
  · rwa [push_other e] at h1

theorem src_nonadj (hN : ∀ i j, N i j → N j i) {h : ι → ℕ} {i j : ι} (hi : Src N h i)
    (hj : Src N h j) : ¬N i j := by
  intro hij
  have := hi.2 j hij
  have := hj.2 i (hN _ _ hij)
  omega

theorem hdeg_push (deg : ι → ℕ) {h : ι → ℕ} {g : ι} (hg : h g = 0) :
    hdeg deg (push N h {g}) = deg g + hdeg deg h := by
  unfold hdeg
  rw [← Finset.add_sum_erase univ _ (mem_univ g), ← Finset.add_sum_erase univ _ (mem_univ g)
    (f := fun i => if h i = 0 then 0 else deg i), if_neg push_self, if_pos hg, zero_add]
  congr 1
  apply Finset.sum_congr rfl
  intro i hi
  rw [push_other (Finset.ne_of_mem_erase hi)]

/-- The weight of a heap: total degree of its sinks, or `1` for the empty heap. -/
def wt (deg : ι → ℕ) (h : ι → ℕ) : ℕ := if snk h = ∅ then 1 else ∑ i ∈ snk h, deg i

end single

variable {V : Type u} [Fintype V] [DecidableEq V] {G : SimpleGraph V}

variable (G) in
/-- Triples of `G`. -/
abbrev Tr : Type u := {T : Finset V // T.card = 3 ∧ Stable G.Adj T}

noncomputable instance : Fintype (Tr G) := by classical infer_instance

theorem Stable.mono {N : V → V → Prop} {S T : Finset V} (h : Stable N T) (hS : S ⊆ T) :
    Stable N S := fun i hi j hj => h i (hS hi) j (hS hj)

theorem Tr.nonempty (T : Tr G) : ∃ u, u ∈ T.1 := by
  have := T.2.1
  exact Finset.card_pos.1 (by omega)

/-- `T - u` (junk value if `u ∉ T`). -/
noncomputable def er (T : Tr G) (u : V) : Pr G :=
  if h : u ∈ T.1 then ⟨T.1.erase u, by rw [Finset.card_erase_of_mem h, T.2.1],
      T.2.2.mono (Finset.erase_subset _ _)⟩
  else ⟨T.1.erase T.nonempty.choose, by
      rw [Finset.card_erase_of_mem T.nonempty.choose_spec, T.2.1],
      T.2.2.mono (Finset.erase_subset _ _)⟩

theorem er_val {T : Tr G} {u : V} (h : u ∈ T.1) : (er T u).1 = T.1.erase u := by
  simp [er, h]

/-- States: pairs (heap of pieces, heap of vertices). -/
abbrev State (G : SimpleGraph V) : Type u := (Pc G → ℕ) × (V → ℕ)

noncomputable def ps (x : State G) (T : Tr G) (u : V) : State G :=
  (push Npc x.1 {Sum.inl (er T u)}, push G.Adj x.2 {u})

open Classical in
/-- Peelable pairs. -/
noncomputable def Peel (x : State G) : Finset (Pr G × V) :=
  univ.filter fun p => Src Npc x.1 (Sum.inl p.1) ∧ Src G.Adj x.2 p.2 ∧ p.2 ∉ p.1.1 ∧
    Stable G.Adj (insert p.2 p.1.1)

theorem mem_Peel {x : State G} {p : Pr G × V} : p ∈ Peel x ↔
    Src Npc x.1 (Sum.inl p.1) ∧ Src G.Adj x.2 p.2 ∧ p.2 ∉ p.1.1 ∧
      Stable G.Adj (insert p.2 p.1.1) := by simp [Peel]

/-- `T` is disjoint from the state. -/
def Gd (x : State G) (T : Tr G) : Prop :=
  (∀ e : Pr G, x.1 (Sum.inl e) ≠ 0 → Disjoint e.1 T.1) ∧ ∀ v ∈ T.1, x.2 v = 0

/-- Each heap is empty or connected. -/
def Cn (x : State G) : Prop := (snk x.1).card ≤ 1 ∧ (snk x.2).card ≤ 1

theorem Gd.er_zero {x : State G} {T : Tr G} (h : Gd x T) {u : V} (hu : u ∈ T.1) :
    x.1 (Sum.inl (er T u)) = 0 := by
  by_contra hne
  have h1 := h.1 _ hne
  rw [er_val hu] at h1
  have h2 : (T.1.erase u).card = 2 := by rw [Finset.card_erase_of_mem hu, T.2.1]
  obtain ⟨a, ha⟩ := Finset.card_pos.1 (by omega : 0 < (T.1.erase u).card)
  exact Finset.disjoint_left.1 h1 ha (Finset.mem_of_mem_erase ha)

theorem stable_insert2 (hα : ∀ S : Finset V, Stable G.Adj S → S.card ≤ 3) {S : Finset V} {v : V}
    (hS : Stable G.Adj S) (hc : 3 ≤ S.card) (hv : v ∉ S) (h : ∀ w ∈ S, ¬G.Adj v w) : False := by
  have h1 : Stable G.Adj (insert v S) := by
    intro i hi j hj
    rw [mem_insert] at hi hj
    rcases hi with rfl | hi <;> rcases hj with rfl | hj
    · exact G.irrefl
    · exact h j hj
    · exact fun a => h i hi a.symm
    · exact hS i hi j hj
  have := hα _ h1
  rw [Finset.card_insert_of_notMem hv] at this
  omega

/-- (P1): a source of the vertex heap is in at most one peelable pair. -/
theorem P1 (hα : ∀ S : Finset V, Stable G.Adj S → S.card ≤ 3) {h : Pc G → ℕ} {e e' : Pr G} {v : V}
    (he : Src Npc h (Sum.inl e)) (he' : Src Npc h (Sum.inl e'))
    (hv : v ∉ e.1) (hs : Stable G.Adj (insert v e.1))
    (hv' : v ∉ e'.1) (hs' : Stable G.Adj (insert v e'.1)) : e = e' := by
  by_contra hne
  have h1 := src_nonadj Npc_symm he he'
  have h2 : HasTri G (e.1 ∪ e'.1) := by
    by_contra hn; exact h1 ⟨hne, hn⟩
  obtain ⟨T, hT, hT3, hTs⟩ := h2
  refine stable_insert2 hα (v := v) hTs (by omega) (fun hvT => ?_) (fun w hw => ?_)
  · rcases Finset.mem_union.1 (hT hvT) with h | h
    · exact hv h
    · exact hv' h
  · rcases Finset.mem_union.1 (hT hw) with h | h
    · exact hs _ (mem_insert_self _ _) _ (mem_insert_of_mem h)
    · exact hs' _ (mem_insert_self _ _) _ (mem_insert_of_mem h)

/-- (P2): a source pair is in at most one peelable pair. -/
theorem P2 (hα : ∀ S : Finset V, Stable G.Adj S → S.card ≤ 3) {h : V → ℕ} {e : Pr G} {v v' : V}
    (hv0 : Src G.Adj h v) (hv0' : Src G.Adj h v')
    (hv : v ∉ e.1) (hs : Stable G.Adj (insert v e.1))
    (hv' : v' ∉ e.1) (hs' : Stable G.Adj (insert v' e.1)) : v = v' := by
  by_contra hne
  have h1 := src_nonadj (fun _ _ h => G.symm h) hv0 hv0'
  refine stable_insert2 hα (v := v) hs' ?_ ?_ ?_
  · rw [Finset.card_insert_of_notMem hv', e.2.1]
  · simp [hne, hv]
  · intro w hw
    rcases mem_insert.1 hw with rfl | hw
    · exact h1
    · exact hs _ (mem_insert_self _ _) _ (mem_insert_of_mem hw)

/-- survival of a peelable pair after the insertion of `T` with choice `u` -/
def Surv (T : Tr G) (u : V) (p : Pr G × V) : Prop :=
  HasTri G ((er T u).1 ∪ p.1.1) ∧ ¬G.Adj u p.2

open Classical in
/-- (P3) -/
theorem peel_push (hα : ∀ S : Finset V, Stable G.Adj S → S.card ≤ 3) {x : State G} {T : Tr G}
    (hg : Gd x T) {u : V} (hu : u ∈ T.1) :
    Peel (ps x T u) ⊆ insert (er T u, u) ((Peel x).filter (Surv T u)) := by
  rintro ⟨e, v⟩ hp
  rw [mem_Peel] at hp
  obtain ⟨h1, h2, h3, h4⟩ := hp
  simp only [ps] at h1 h2 h3 h4
  have s1 : Src Npc (push Npc x.1 {Sum.inl (er T u)}) (Sum.inl (er T u)) :=
    src_push_self Npc_irrefl
  have s2 : Src G.Adj (push G.Adj x.2 {u}) u := src_push_self (fun _ => G.irrefl)
  have hu1 : u ∉ (er T u).1 := by rw [er_val hu]; simp
  have hu2 : Stable G.Adj (insert u (er T u).1) := by
    rw [er_val hu, Finset.insert_erase hu]; exact T.2.2
  rw [mem_insert]
  by_cases he : e = er T u
  · left
    subst he
    have := P2 hα h2 s2 h3 h4 hu1 hu2
    rw [this]
  · by_cases hv : v = u
    · subst hv
      exact absurd (P1 hα h1 s1 h3 h4 hu1 hu2) he
    · right
      rw [mem_filter, mem_Peel]
      refine ⟨⟨src_of_push (hg.er_zero hu) (by simpa using he) h1,
        src_of_push (hg.2 u hu) hv h2, h3, h4⟩, ?_, ?_⟩
      · have := src_nonadj Npc_symm s1 h1
        by_contra hn
        exact this ⟨Ne.symm he, hn⟩
      · exact src_nonadj (fun _ _ h => G.symm h) s2 h2

theorem peel_push_mem {x : State G} {T : Tr G} {u : V} (hu : u ∈ T.1) :
    (er T u, u) ∈ Peel (ps x T u) := by
  rw [mem_Peel]
  refine ⟨src_push_self Npc_irrefl, src_push_self (fun _ => G.irrefl), ?_, ?_⟩
  · rw [er_val hu]; simp
  · show Stable G.Adj (insert u (er T u).1)
    rw [er_val hu, Finset.insert_erase hu]; exact T.2.2

theorem snd_injOn (hα : ∀ S : Finset V, Stable G.Adj S → S.card ≤ 3) (x : State G) :
    Set.InjOn Prod.snd (Peel x : Set (Pr G × V)) := by
  rintro ⟨e, v⟩ hp ⟨e', v'⟩ hp' h
  rw [Finset.mem_coe, mem_Peel] at hp hp'
  dsimp only at h hp hp'
  subst h
  rw [P1 hα hp.1 hp'.1 hp.2.2.1 hp.2.2.2 hp'.2.2.1 hp'.2.2.2]

theorem fst_injOn (hα : ∀ S : Finset V, Stable G.Adj S → S.card ≤ 3) (x : State G) :
    Set.InjOn Prod.fst (Peel x : Set (Pr G × V)) := by
  rintro ⟨e, v⟩ hp ⟨e', v'⟩ hp' h
  rw [Finset.mem_coe, mem_Peel] at hp hp'
  dsimp only at h hp hp'
  subst h
  rw [P2 hα hp.2.1 hp'.2.1 hp.2.2.1 hp.2.2.2 hp'.2.2.1 hp'.2.2.2]

theorem snd_stable (x : State G) : Stable G.Adj ((Peel x).image Prod.snd) := by
  intro v hv v' hv'
  obtain ⟨p, hp, rfl⟩ := Finset.mem_image.1 hv
  obtain ⟨p', hp', rfl⟩ := Finset.mem_image.1 hv'
  exact src_nonadj (fun _ _ h => G.symm h) (mem_Peel.1 hp).2.1 (mem_Peel.1 hp').2.1

theorem peel_card (hα : ∀ S : Finset V, Stable G.Adj S → S.card ≤ 3) (x : State G) :
    (Peel x).card ≤ 3 := by
  rw [← Finset.card_image_of_injOn (snd_injOn hα x)]
  exact hα _ (snd_stable x)

/-! ### Lemma 6 -/

theorem Tr.exists (T : Tr G) : ∃ a b c, a ≠ b ∧ a ≠ c ∧ b ≠ c ∧ T.1 = {a, b, c} ∧
    bb G a b = true ∧ bb G a c = true ∧ bb G b c = true := by
  obtain ⟨T, h, hs⟩ := T
  obtain ⟨a, b, c, h1, h2, h3, rfl⟩ := Finset.card_eq_three.1 h
  rw [stable_triple h1 h2 h3] at hs
  simp only [Bool.and_eq_true] at hs
  exact ⟨a, b, c, h1, h2, h3, rfl, hs.1, hs.2.1, hs.2.2⟩

theorem er_eqs (T : Tr G) {a b c : V} (h1 : a ≠ b) (h2 : a ≠ c) (h3 : b ≠ c)
    (h : T.1 = {a, b, c}) : (er T a).1 = {b, c} ∧ (er T b).1 = {a, c} ∧ (er T c).1 = {a, b} := by
  refine ⟨?_, ?_, ?_⟩ <;> rw [er_val (by simp [h]), h] <;> ext x <;>
    simp only [mem_erase, mem_insert, mem_singleton] <;> constructor
  · tauto
  · rintro (rfl | rfl)
    · exact ⟨h1.symm, by simp⟩
    · exact ⟨h2.symm, by simp⟩
  · tauto
  · rintro (rfl | rfl)
    · exact ⟨h1, by simp⟩
    · exact ⟨h3.symm, by simp⟩
  · tauto
  · rintro (rfl | rfl)
    · exact ⟨h2, by simp⟩
    · exact ⟨h3, by simp⟩

/-- **Lemma 6(i)**. -/
theorem lemma6i (hK : HK (bb G)) (hC : HC (bb G)) (T : Tr G) (f : Pr G) :
    ∃ u ∈ T.1, ¬HasTri G ((er T u).1 ∪ f.1) := by
  obtain ⟨a, b, c, h1, h2, h3, hT, e1, e2, e3⟩ := T.exists
  obtain ⟨y, z, e4, hf⟩ := f.exists
  obtain ⟨k1, k2, k3⟩ := er_eqs T h1 h2 h3 hT
  have := lem6i_thm bb_symm hK hC a b c y z e1 e2 e3 e4
  simp only [Bool.or_eq_true, Bool.not_eq_true'] at this
  rcases this with (h | h) | h
  · refine ⟨a, by simp [hT], ?_⟩
    rw [k1, hf, hasTri_iff e3 e4, h]; simp
  · refine ⟨b, by simp [hT], ?_⟩
    rw [k2, hf, hasTri_iff e2 e4, h]; simp
  · refine ⟨c, by simp [hT], ?_⟩
    rw [k3, hf, hasTri_iff e1 e4, h]; simp

/-- **Lemma 6(ii)**. -/
theorem lemma6ii (hK : HK (bb G)) (hC : HC (bb G)) (T : Tr G) (f : Pr G) {x : V} (hx : x ∉ T.1)
    (hxf : x ∉ f.1) (hs : Stable G.Adj (insert x f.1)) :
    ∃ u ∈ T.1, ¬HasTri G ((er T u).1 ∪ f.1) ∧ G.Adj u x := by
  obtain ⟨a, b, c, h1, h2, h3, hT, e1, e2, e3⟩ := T.exists
  obtain ⟨y, z, e4, hf⟩ := f.exists
  obtain ⟨k1, k2, k3⟩ := er_eqs T h1 h2 h3 hT
  have e5 : bb G y x = true := by
    rw [bb_iff]; refine ⟨?_, hs _ (by simp [hf]) _ (by simp)⟩
    rintro rfl; exact hxf (by simp [hf])
  have e6 : bb G z x = true := by
    rw [bb_iff]; refine ⟨?_, hs _ (by simp [hf]) _ (by simp)⟩
    rintro rfl; exact hxf (by simp [hf])
  have adj : ∀ u ∈ T.1, bb G u x = false → G.Adj u x := by
    intro u hu h
    rcases bb_false.1 h with rfl | h
    · exact absurd hu hx
    · exact h
  have := lem6ii_thm bb_symm hK hC a b c y z x e1 e2 e3 e4 e5 e6
  simp only [Bool.or_eq_true, Bool.and_eq_true, Bool.not_eq_true'] at this
  rcases this with (⟨h, h'⟩ | ⟨h, h'⟩) | ⟨h, h'⟩
  · refine ⟨a, by simp [hT], ?_, adj a (by simp [hT]) h'⟩
    rw [k1, hf, hasTri_iff e3 e4, h]; simp
  · refine ⟨b, by simp [hT], ?_, adj b (by simp [hT]) h'⟩
    rw [k2, hf, hasTri_iff e2 e4, h]; simp
  · refine ⟨c, by simp [hT], ?_, adj c (by simp [hT]) h'⟩
    rw [k3, hf, hasTri_iff e1 e4, h]; simp

/-! ### Claim (II) of Theorem 7 -/

theorem np_of {x : State G} {T : Tr G} (hg : Gd x T) {u : V} (hu : u ∈ T.1) {f : Pr G}
    (hf : x.1 (Sum.inl f) ≠ 0) (h : ¬HasTri G ((er T u).1 ∪ f.1)) :
    Npc (Sum.inl (er T u)) (Sum.inl f) := by
  refine ⟨?_, h⟩
  rintro rfl
  exact hf (hg.er_zero hu)

theorem valid1_of {x : State G} (hx : (snk x.1).card ≤ 1) {T : Tr G} (hg : Gd x T) {u : V}
    (hu : u ∈ T.1) {j : Pc G} (hj : x.1 j ≠ 0) (h : Npc (Sum.inl (er T u)) j) :
    (snk (ps x T u).1).card ≤ 1 := by
  simp only [ps]
  rw [snk_push_conn (hg.er_zero hu) h hj]; exact hx

theorem valid2_of {x : State G} (hx : (snk x.2).card ≤ 1) {T : Tr G} (hg : Gd x T) {u : V}
    (hu : u ∈ T.1) {j : V} (hj : x.2 j ≠ 0) (h : G.Adj u j) :
    (snk (ps x T u).2).card ≤ 1 := by
  simp only [ps]
  rw [snk_push_conn (hg.2 u hu) h hj]; exact hx

open Classical in
/-- set of valid choices -/
noncomputable def Vld (x : State G) (T : Tr G) : Finset V := T.1.filter fun u => Cn (ps x T u)

theorem claimII (hα : ∀ S : Finset V, Stable G.Adj S → S.card ≤ 3)
    (hK : HK (bb G)) (hC : HC (bb G)) (hS : HS (bb G)) {x : State G}
    (hx : Cn x) {T : Tr G} (hg : Gd x T)
    (ha : (∀ i, x.1 i = 0) ∨ (∀ i, x.2 i = 0) ∨ (Peel x).Nonempty) :
    ((if (∀ i, x.1 i = 0) ∧ (∀ i, x.2 i = 0) then 3 else 1 : ℕ) : ℚ) ≤
      ∑ u ∈ Vld x T, (1 : ℚ) / (Peel (ps x T u)).card := by
  classical
  have kpos : ∀ u ∈ T.1, 0 < ((Peel (ps x T u)).card : ℚ) := fun u hu => by
    exact_mod_cast Finset.card_pos.2 ⟨_, peel_push_mem hu⟩
  have kle : ∀ u ∈ T.1, (Peel (ps x T u)).card ≤ 1 + ((Peel x).filter (Surv T u)).card :=
    fun u hu => by
      have := Finset.card_le_card (peel_push hα hg hu)
      have h2 := Finset.card_insert_le (er T u, u) ((Peel x).filter (Surv T u))
      omega
  -- lower bound for one term
  have term : ∀ u ∈ Vld x T, ∀ k : ℕ, 0 < k → (Peel (ps x T u)).card ≤ k →
      (1 : ℚ) / k ≤ 1 / (Peel (ps x T u)).card := by
    intro u hu k hk h
    exact one_div_le_one_div_of_le (kpos u (Finset.mem_filter.1 hu).1) (by exact_mod_cast h)
  have nn : ∀ u ∈ Vld x T, (0 : ℚ) ≤ 1 / (Peel (ps x T u)).card := fun u _ => by positivity
  have mem : ∀ u, u ∈ T.1 → (snk (ps x T u).1).card ≤ 1 → (snk (ps x T u).2).card ≤ 1 →
      u ∈ Vld x T := fun u hu h1 h2 => Finset.mem_filter.2 ⟨hu, h1, h2⟩
  have empty1 : (∀ i, x.1 i = 0) → ∀ u, (snk (ps x T u).1).card ≤ 1 := by
    intro h u; simp only [ps]; rw [snk_push_zero h]; simp
  have empty2 : (∀ i, x.2 i = 0) → ∀ u, (snk (ps x T u).2).card ≤ 1 := by
    intro h u; simp only [ps]; rw [snk_push_zero h]; simp
  by_cases hP : (Peel x).Nonempty
  · -- both heaps nonempty
    obtain ⟨p0, hp0⟩ := hP
    have hn1 : ¬∀ i, x.1 i = 0 := fun h => (mem_Peel.1 hp0).1.1 (h _)
    rw [if_neg (fun h => hn1 h.1)]
    push_cast
    -- Lemma 6(ii) for each peelable pair
    have cov : ∀ p ∈ Peel x, ∃ u ∈ Vld x T, ¬Surv T u p := by
      intro p hp
      have hp' := mem_Peel.1 hp
      obtain ⟨u, hu, h1, h2⟩ := lemma6ii hK hC T p.1 (x := p.2)
        (fun h => hp'.2.1.1 (hg.2 _ h)) hp'.2.2.1 hp'.2.2.2
      exact ⟨u, mem u hu (valid1_of hx.1 hg hu hp'.1.1 (np_of hg hu hp'.1.1 h1))
        (valid2_of hx.2 hg hu hp'.2.1.1 h2), fun h => h1 h.1⟩
    have kle' : ∀ u ∈ T.1, ∀ Q ⊆ Peel x, (∀ p ∈ Q, ¬Surv T u p) →
        (Peel (ps x T u)).card + Q.card ≤ 1 + (Peel x).card := by
      intro u hu Q hQ h
      have h1 := kle u hu
      have h2 : (Peel x).filter (Surv T u) ⊆ Peel x \ Q := by
        intro p hp
        rw [mem_filter] at hp
        exact Finset.mem_sdiff.2 ⟨hp.1, fun hq => h p hq hp.2⟩
      have h3 := Finset.card_le_card h2
      rw [Finset.card_sdiff_of_subset hQ] at h3
      have := Finset.card_le_card hQ
      omega
    have hc3 := peel_card hα x
    have hc1 : 1 ≤ (Peel x).card := Finset.card_pos.2 ⟨p0, hp0⟩
    obtain hc | hc | hc : (Peel x).card = 1 ∨ (Peel x).card = 2 ∨ (Peel x).card = 3 := by omega
    · obtain ⟨u, hu, hs⟩ := cov p0 hp0
      have h1 := kle' u (Finset.mem_filter.1 hu).1 {p0} (by simpa using hp0) (by simpa using hs)
      rw [hc, card_singleton] at h1
      calc (1 : ℚ) = 1 / (1 : ℕ) := by norm_num
        _ ≤ _ := term u hu 1 one_pos (by omega)
        _ ≤ _ := Finset.single_le_sum (f := fun u => (1 : ℚ) / (Peel (ps x T u)).card) nn hu
    · obtain ⟨p, q, hpq, hPe⟩ := Finset.card_eq_two.1 hc
      have hp : p ∈ Peel x := by simp [hPe]
      have hq : q ∈ Peel x := by simp [hPe]
      obtain ⟨u, hu, hs⟩ := cov p hp
      obtain ⟨v, hv, ht⟩ := cov q hq
      by_cases huv : u = v
      · subst huv
        have h1 := kle' u (Finset.mem_filter.1 hu).1 {p, q} (by rw [hPe]) (by simp [hs, ht])
        rw [hc, Finset.card_pair hpq] at h1
        calc (1 : ℚ) = 1 / (1 : ℕ) := by norm_num
          _ ≤ _ := term u hu 1 one_pos (by omega)
          _ ≤ _ := Finset.single_le_sum (f := fun u => (1 : ℚ) / (Peel (ps x T u)).card) nn hu
      · have h1 := kle' u (Finset.mem_filter.1 hu).1 {p} (by simpa using hp) (by simpa using hs)
        have h2 := kle' v (Finset.mem_filter.1 hv).1 {q} (by simpa using hq) (by simpa using ht)
        rw [hc, card_singleton] at h1 h2
        have t1 := term u hu 2 two_pos (by omega)
        have t2 := term v hv 2 two_pos (by omega)
        have hsub : ({u, v} : Finset V) ⊆ Vld x T := by
          intro w hw
          rcases mem_insert.1 hw with rfl | hw
          · exact hu
          · rw [mem_singleton.1 hw]; exact hv
        calc (1 : ℚ) = 1 / (2 : ℕ) + 1 / (2 : ℕ) := by norm_num
          _ ≤ _ := add_le_add t1 t2
          _ = ∑ w ∈ {u, v}, (1 : ℚ) / (Peel (ps x T w)).card := by rw [Finset.sum_pair huv]
          _ ≤ _ := Finset.sum_le_sum_of_subset_of_nonneg hsub fun w hw _ => nn w hw
    · -- three peelable pairs: all choices are valid
      have all : ∀ u ∈ T.1, u ∈ Vld x T ∧ ∃ p ∈ Peel x, ¬Surv T u p := by
        intro u hu
        have a1 : ∃ p ∈ Peel x, G.Adj u p.2 := by
          by_contra hcon
          push Not at hcon
          refine stable_insert2 hα (v := u) (snd_stable x) ?_ ?_ ?_
          · rw [Finset.card_image_of_injOn (snd_injOn hα x), hc]
          · intro h
            obtain ⟨p, hp, e⟩ := Finset.mem_image.1 h
            exact (mem_Peel.1 hp).2.1.1 (by rw [e]; exact hg.2 u hu)
          · intro w hw
            obtain ⟨p, hp, rfl⟩ := Finset.mem_image.1 hw
            exact hcon p hp
        have a2 : ∃ p ∈ Peel x, ¬HasTri G ((er T u).1 ∪ p.1.1) := by
          by_contra hcon
          push Not at hcon
          have hnot : er T u ∉ (Peel x).image Prod.fst := by
            intro h
            obtain ⟨p, hp, e⟩ := Finset.mem_image.1 h
            exact (mem_Peel.1 hp).1.1 (by rw [e]; exact hg.er_zero hu)
          have hst : Stable (Np (G := G)) (insert (er T u) ((Peel x).image Prod.fst)) := by
            intro i hi j hj
            rw [mem_insert] at hi hj
            rcases hi with rfl | hi <;> rcases hj with rfl | hj
            · exact fun h => h.1 rfl
            · obtain ⟨p, hp, rfl⟩ := Finset.mem_image.1 hj
              exact fun h => h.2 (hcon p hp)
            · obtain ⟨p, hp, rfl⟩ := Finset.mem_image.1 hi
              exact fun h => h.2 (by rw [Finset.union_comm]; exact hcon p hp)
            · obtain ⟨p, hp, rfl⟩ := Finset.mem_image.1 hi
              obtain ⟨q, hq, rfl⟩ := Finset.mem_image.1 hj
              exact src_nonadj Npc_symm (mem_Peel.1 hp).1 (mem_Peel.1 hq).1
          have := lemma4c hK hC hS _ hst
          rw [Finset.card_insert_of_notMem hnot,
            Finset.card_image_of_injOn (fst_injOn hα x), hc] at this
          omega
        obtain ⟨p, hp, h1⟩ := a1
        obtain ⟨q, hq, h2⟩ := a2
        refine ⟨mem u hu ?_ ?_, p, hp, fun h => h.2 h1⟩
        · exact valid1_of hx.1 hg hu (mem_Peel.1 hq).1.1 (np_of hg hu (mem_Peel.1 hq).1.1 h2)
        · exact valid2_of hx.2 hg hu (mem_Peel.1 hp).2.1.1 h1
      have hV : Vld x T = T.1 := Finset.Subset.antisymm (Finset.filter_subset _ _)
        fun u hu => (all u hu).1
      rw [hV]
      calc (1 : ℚ) = ∑ u ∈ T.1, (1 : ℚ) / (3 : ℕ) := by
            rw [Finset.sum_const, T.2.1]; norm_num
        _ ≤ _ := by
            apply Finset.sum_le_sum
            intro u hu
            obtain ⟨hv, p, hp, hs⟩ := all u hu
            have h1 := kle' u hu {p} (by simpa using hp) (by simpa using hs)
            rw [hc, card_singleton] at h1
            exact term u hv 3 (by norm_num) (by omega)
  · -- one of the heaps is empty
    have hP0 : Peel x = ∅ := Finset.not_nonempty_iff_eq_empty.1 hP
    have one : ∀ u ∈ Vld x T, (1 : ℚ) ≤ 1 / (Peel (ps x T u)).card := by
      intro u hu
      have h1 := kle u (Finset.mem_filter.1 hu).1
      rw [hP0] at h1
      have := term u hu 1 one_pos (by simpa using h1)
      simpa using this
    have ex1 : (∃ u, u ∈ Vld x T) → (1 : ℚ) ≤ ∑ u ∈ Vld x T, (1 : ℚ) / (Peel (ps x T u)).card := by
      rintro ⟨u, hu⟩
      exact (one u hu).trans
        (Finset.single_le_sum (f := fun u => (1 : ℚ) / (Peel (ps x T u)).card) nn hu)
    by_cases h1 : ∀ i, x.1 i = 0
    · by_cases h2 : ∀ i, x.2 i = 0
      · rw [if_pos ⟨h1, h2⟩]
        have hV : Vld x T = T.1 := Finset.Subset.antisymm (Finset.filter_subset _ _)
          fun u hu => mem u hu (empty1 h1 u) (empty2 h2 u)
        rw [hV] at one ⊢
        calc ((3 : ℕ) : ℚ) = ∑ u ∈ T.1, (1 : ℚ) := by rw [Finset.sum_const, T.2.1]; norm_num
          _ ≤ _ := Finset.sum_le_sum one
      · rw [if_neg (fun h => h2 h.2)]
        push_cast
        apply ex1
        push Not at h2
        obtain ⟨v, hv⟩ := h2
        have : ∃ u ∈ T.1, G.Adj u v := by
          by_contra hcon
          push Not at hcon
          exact stable_insert2 hα (v := v) T.2.2 (by rw [T.2.1]) (fun h => hv (hg.2 v h))
            fun w hw h => hcon w hw h.symm
        obtain ⟨u, hu, h⟩ := this
        exact ⟨u, mem u hu (empty1 h1 u) (valid2_of hx.2 hg hu hv h)⟩
    · have h2 : ∀ i, x.2 i = 0 := by tauto
      rw [if_neg (fun h => h1 h.1)]
      push_cast
      apply ex1
      push Not at h1
      obtain ⟨j, hj⟩ := h1
      cases j with
      | inl f =>
        obtain ⟨u, hu, h⟩ := lemma6i hK hC T f
        exact ⟨u, mem u hu (valid1_of hx.1 hg hu hj (np_of hg hu hj h)) (empty2 h2 u)⟩
      | inr f =>
        obtain ⟨u, hu⟩ := T.nonempty
        exact ⟨u, mem u hu (valid1_of hx.1 hg hu hj (by intro h; exact Sum.inl_ne_inr h))
          (empty2 h2 u)⟩

end FHM
