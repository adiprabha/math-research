import FHM.B.C4Sides

/-!
# Component `ForcedClosure` (Lemma B:lem:closure)

The connectivity condition (J2) of the manuscript is replaced by the cut property that is used:
every partition of `A` (or `B`) into two non-empty parts is crossed by an incomparable pair.
-/

noncomputable section

open Finset

namespace FHM

variable {V : Type*} {G : SimpleGraph V}

/-- Invariants (J1), (J2) of the enlargement process. -/
structure ClInv (G : SimpleGraph V) (x z : V) (A B : Finset V) : Prop where
  disj : ∀ v, v ∈ A → v ∉ B
  cliqueA : ∀ a ∈ A, ∀ a' ∈ A, a ≠ a' → G.Adj a a'
  cliqueB : ∀ b ∈ B, ∀ b' ∈ B, b ≠ b' → G.Adj b b'
  xA : ∀ a ∈ A, G.Adj x a
  xB : ∀ b ∈ B, ¬G.Adj x b
  zA : ∀ a ∈ A, ¬G.Adj z a
  zB : ∀ b ∈ B, ¬G.Adj z b
  cutA : ∀ p : V → Prop, (∃ a ∈ A, p a) → (∃ a ∈ A, ¬p a) →
    ∃ a a' b b', Crossing G A B a a' b b' ∧ p a ∧ ¬p a'
  cutB : ∀ p : V → Prop, (∃ b ∈ B, p b) → (∃ b ∈ B, ¬p b) →
    ∃ a a' b b', Crossing G A B a a' b b' ∧ p b ∧ ¬p b'

theorem Crossing.swap {A B : Finset V} {a a' b b' : V} (h : Crossing G A B a a' b b') :
    Crossing G A B a' a b' b := ⟨h.ha₂, h.ha₁, h.hb₂, h.hb₁, h.h22, h.h11, h.h21, h.h12⟩

theorem Crossing.mono {A B A' B' : Finset V} (hA : A ⊆ A') (hB : B ⊆ B') {a a' b b' : V}
    (h : Crossing G A B a a' b b') : Crossing G A' B' a a' b b' :=
  ⟨hA h.ha₁, hA h.ha₂, hB h.hb₁, hB h.hb₂, h.h11, h.h22, h.h12, h.h21⟩

section
variable {x z : V} {A B : Finset V}

/-- The four-cycle `a a' b' b` of a crossing. -/
theorem ClInv.c4 (I : ClInv G x z A B) {a a' b b' : V} (k : Crossing G A B a a' b b') :
    IsC4 G a a' b' b where
  h12 := I.cliqueA _ k.ha₁ _ k.ha₂ fun e => k.h21 (e ▸ k.h11)
  h23 := k.h22
  h34 := I.cliqueB _ k.hb₂ _ k.hb₁ fun e => k.h12 (e ▸ k.h11)
  h41 := k.h11.symm
  n13 := k.h12
  n24 := k.h21
  d13 := fun e => I.disj _ k.ha₁ (e ▸ k.hb₂)
  d24 := fun e => I.disj _ k.ha₂ (e ▸ k.hb₁)

theorem ClInv.far (I : ClInv G x z A B) {a a' b b' : V} (k : Crossing G A B a a' b b') :
    Far4 G a a' b' b z := ⟨I.zA _ k.ha₁, I.zA _ k.ha₂, I.zB _ k.hb₂, I.zB _ k.hb₁⟩

/-- The key fact `(∗)`: `u ∉ A ∪ B`, mixed on `{a, a'}` or on `{b, b'}`, has at least three
neighbours on the cycle and is not adjacent to `z`. -/
theorem ClInv.key (I : ClInv G x z A B) (hcl : ClawFree G)
    (hS : ∀ c₁ c₂ c₃ c₄, IsC4 G c₁ c₂ c₃ c₄ → (∃ z, Far4 G c₁ c₂ c₃ c₄ z) →
      ∀ x y, Side G c₁ c₂ c₃ c₄ x → Side G c₂ c₃ c₄ c₁ y → False)
    {a a' b b' : V} (k : Crossing G A B a a' b b') {u : V} (uA : u ∉ A) (uB : u ∉ B)
    (hm : ¬(G.Adj u a ↔ G.Adj u a') ∨ ¬(G.Adj u b ↔ G.Adj u b')) :
    Big4 G a a' b' b u ∧ ¬G.Adj z u := by
  have h := I.c4 k
  have hz := I.far k
  have hx : Side G a a' b' b x := ⟨I.xA _ k.ha₁, I.xA _ k.ha₂, I.xB _ k.hb₂, I.xB _ k.hb₁⟩
  have big : Big4 G a a' b' b u := by
    rcases h.position hcl u (fun e => uA (e ▸ k.ha₁)) (fun e => uA (e ▸ k.ha₂))
      (fun e => uB (e ▸ k.hb₂)) (fun e => uB (e ▸ k.hb₁)) with q | q | q | q | q | q
    · obtain ⟨q1, q2, q3, q4⟩ := q; simp [q1, q2, q3, q4] at hm
    · exact q
    · obtain ⟨q1, q2, q3, q4⟩ := q; simp [q1, q2, q3, q4] at hm
    · exact (hS _ _ _ _ h ⟨z, hz⟩ x u hx q).elim
    · obtain ⟨q1, q2, q3, q4⟩ := q; simp [q1, q2, q3, q4] at hm
    · exact (hS _ _ _ _ h.rot.rot.rot ⟨z, hz.rot.rot.rot⟩ u x q hx).elim
  exact ⟨big, h.far_big hcl hz big⟩

/-- Adding `u` to `B`. -/
theorem ClInv.addB [DecidableEq V] (I : ClInv G x z A B) {u : V} (uA : u ∉ A)
    (hB : ∀ b ∈ B, G.Adj u b) (hx : ¬G.Adj x u) (hz : ¬G.Adj z u) {a a' b b' : V}
    (k : Crossing G A B a a' b b') (h1 : G.Adj a u) (h2 : ¬G.Adj a' u) :
    ClInv G x z A (insert u B) where
  disj v hv := by
    rw [mem_insert, not_or]
    exact ⟨fun e => uA (e ▸ hv), I.disj v hv⟩
  cliqueA := I.cliqueA
  cliqueB p hp q hq hne := by
    rcases mem_insert.1 hp with rfl | hp' <;> rcases mem_insert.1 hq with rfl | hq'
    · exact absurd rfl hne
    · exact hB _ hq'
    · exact (hB _ hp').symm
    · exact I.cliqueB _ hp' _ hq' hne
  xA := I.xA
  xB b hb := (mem_insert.1 hb).elim (fun e => e ▸ hx) (I.xB b)
  zA := I.zA
  zB b hb := (mem_insert.1 hb).elim (fun e => e ▸ hz) (I.zB b)
  cutA p h h' := by
    obtain ⟨a, a', b, b', k, r⟩ := I.cutA p h h'
    exact ⟨a, a', b, b', k.mono (Subset.refl _) (subset_insert _ _), r⟩
  cutB p h h' := by
    have k' : Crossing G A (insert u B) a a' u b' :=
      ⟨k.ha₁, k.ha₂, mem_insert_self _ _, mem_insert_of_mem k.hb₂, h1, k.h22, k.h12, h2⟩
    by_cases c : ∃ b ∈ B, p b
    · by_cases c' : ∃ b ∈ B, ¬p b
      · obtain ⟨a, a', b, b', k, r⟩ := I.cutB p c c'
        exact ⟨a, a', b, b', k.mono (Subset.refl _) (subset_insert _ _), r⟩
      · push Not at c'
        have pu : ¬p u := by
          obtain ⟨b, hb, pb⟩ := h'
          rcases mem_insert.1 hb with rfl | hb
          · exact pb
          · exact absurd (c' b hb) pb
        exact ⟨a', a, b', u, k'.swap, c' _ k.hb₂, pu⟩
    · push Not at c
      have pu : p u := by
        obtain ⟨b, hb, pb⟩ := h
        rcases mem_insert.1 hb with rfl | hb
        · exact pb
        · exact absurd pb (c b hb)
      exact ⟨a, a', u, b', k', pu, c _ k.hb₂⟩

/-- Adding `u` to `A`. -/
theorem ClInv.addA [DecidableEq V] (I : ClInv G x z A B) {u : V} (uB : u ∉ B)
    (hA : ∀ a ∈ A, G.Adj u a) (hx : G.Adj x u) (hz : ¬G.Adj z u) {a a' b b' : V}
    (k : Crossing G A B a a' b b') (h1 : G.Adj u b) (h2 : ¬G.Adj u b') :
    ClInv G x z (insert u A) B where
  disj v hv := (mem_insert.1 hv).elim (fun e => e ▸ uB) (I.disj v)
  cliqueB := I.cliqueB
  cliqueA p hp q hq hne := by
    rcases mem_insert.1 hp with rfl | hp' <;> rcases mem_insert.1 hq with rfl | hq'
    · exact absurd rfl hne
    · exact hA _ hq'
    · exact (hA _ hp').symm
    · exact I.cliqueA _ hp' _ hq' hne
  xB := I.xB
  xA b hb := (mem_insert.1 hb).elim (fun e => e ▸ hx) (I.xA b)
  zB := I.zB
  zA b hb := (mem_insert.1 hb).elim (fun e => e ▸ hz) (I.zA b)
  cutB p h h' := by
    obtain ⟨a, a', b, b', k, r⟩ := I.cutB p h h'
    exact ⟨a, a', b, b', k.mono (subset_insert _ _) (Subset.refl _), r⟩
  cutA p h h' := by
    have k' : Crossing G (insert u A) B u a' b b' :=
      ⟨mem_insert_self _ _, mem_insert_of_mem k.ha₂, k.hb₁, k.hb₂, h1, k.h22, h2, k.h21⟩
    by_cases c : ∃ b ∈ A, p b
    · by_cases c' : ∃ b ∈ A, ¬p b
      · obtain ⟨a, a', b, b', k, r⟩ := I.cutA p c c'
        exact ⟨a, a', b, b', k.mono (subset_insert _ _) (Subset.refl _), r⟩
      · push Not at c'
        have pu : ¬p u := by
          obtain ⟨b, hb, pb⟩ := h'
          rcases mem_insert.1 hb with rfl | hb
          · exact pb
          · exact absurd (c' b hb) pb
        exact ⟨a', u, b', b, k'.swap, c' _ k.ha₂, pu⟩
    · push Not at c
      have pu : p u := by
        obtain ⟨b, hb, pb⟩ := h
        rcases mem_insert.1 hb with rfl | hb
        · exact pb
        · exact absurd pb (c b hb)
      exact ⟨u, a', b, b', k', pu, c _ k.ha₂⟩

/-- Step 4: if some outside vertex is mixed on `A` or on `B`, one of the sets can be enlarged. -/
theorem ClInv.enlarge [DecidableEq V] (I : ClInv G x z A B) (hxz : G.Adj x z) (hcl : ClawFree G)
    (hS : ∀ c₁ c₂ c₃ c₄, IsC4 G c₁ c₂ c₃ c₄ → (∃ z, Far4 G c₁ c₂ c₃ c₄ z) →
      ∀ x y, Side G c₁ c₂ c₃ c₄ x → Side G c₂ c₃ c₄ c₁ y → False)
    {u : V} (uA : u ∉ A) (uB : u ∉ B)
    (hm : ((∃ a ∈ A, G.Adj u a) ∧ ∃ a ∈ A, ¬G.Adj u a) ∨
      ((∃ b ∈ B, G.Adj u b) ∧ ∃ b ∈ B, ¬G.Adj u b)) :
    ClInv G x z A (insert u B) ∨ ClInv G x z (insert u A) B := by
  -- (4a)
  have four_a : ((∃ b ∈ B, G.Adj u b) ∧ ∃ b ∈ B, ¬G.Adj u b) →
      ∃ a a' b b', Crossing G A B a a' b b' ∧ G.Adj u b ∧ ¬G.Adj u b' ∧ G.Adj u a ∧
        ¬G.Adj z u ∧ G.Adj x u := by
    rintro ⟨h, h'⟩
    obtain ⟨a, a', b, b', k, ub, ub'⟩ := I.cutB (G.Adj u) h h'
    obtain ⟨big, zu⟩ := I.key hcl hS k uA uB (Or.inr fun q => ub' (q.1 ub))
    have ua : G.Adj u a ∧ G.Adj u a' := by unfold Big4 at big; tauto
    refine ⟨a, a', b, b', k, ub, ub', ua.1, zu, ?_⟩
    by_contra xu
    exact hcl.elim (I.xA _ k.ha₂).symm ua.2.symm k.h22 (fun e => I.xB _ k.hb₁ (e ▸ ub))
      (fun e => k.h12 (e ▸ (I.xA _ k.ha₁).symm)) (fun e => uB (e ▸ k.hb₂)) xu (I.xB _ k.hb₂) ub'
  by_cases mA : (∃ a ∈ A, G.Adj u a) ∧ ∃ a ∈ A, ¬G.Adj u a
  · -- (4b)
    obtain ⟨a, a', b, b', k, ua, ua'⟩ := I.cutA (G.Adj u) mA.1 mA.2
    obtain ⟨big, zu⟩ := I.key hcl hS k uA uB (Or.inl fun q => ua' (q.1 ua))
    have ub : G.Adj u b ∧ G.Adj u b' := by unfold Big4 at big; tauto
    have xu : ¬G.Adj x u := fun xu =>
      hcl.elim hxz xu (I.xA _ k.ha₂) (fun e => I.zA _ k.ha₁ (e ▸ ua))
        (fun e => I.zB _ k.hb₂ (e ▸ k.h22)) (fun e => uA (e ▸ k.ha₂)) zu (I.zA _ k.ha₂) ua'
    have hB : ∀ q ∈ B, G.Adj u q := by
      intro q hq
      by_contra n
      obtain ⟨-, -, -, -, -, -, -, -, -, t⟩ := four_a ⟨⟨b, k.hb₁, ub.1⟩, q, hq, n⟩
      exact xu t
    exact Or.inl (I.addB uA hB xu zu k ua.symm fun q => ua' q.symm)
  · -- (4c)
    obtain ⟨a, a', b, b', k, ub, ub', ua, zu, xu⟩ := four_a (hm.resolve_left mA)
    have hA : ∀ q ∈ A, G.Adj u q := by
      intro q hq
      by_contra n
      exact mA ⟨⟨a, k.ha₁, ua⟩, q, hq, n⟩
    exact Or.inr (I.addA uB hA xu zu k ub ub')

end

/-- Step 5: the process ends in a homogeneous pair. -/
theorem ClInv.finish [Fintype V] {x z : V} (hxz : G.Adj x z) (hcl : ClawFree G)
    (hS : ∀ c₁ c₂ c₃ c₄, IsC4 G c₁ c₂ c₃ c₄ → (∃ z, Far4 G c₁ c₂ c₃ c₄ z) →
      ∀ x y, Side G c₁ c₂ c₃ c₄ x → Side G c₂ c₃ c₄ c₁ y → False) :
    ∀ (n : ℕ) (A B : Finset V), 2 * Fintype.card V - (A.card + B.card) = n → ClInv G x z A B →
      ∃ A' B', A ⊆ A' ∧ B ⊆ B' ∧ HomPair G A' B' := by
  classical
  intro n
  induction n using Nat.strong_induction_on with
  | _ n ih =>
    intro A B hn I
    by_cases hm : ∃ u, u ∉ A ∧ u ∉ B ∧ (((∃ a ∈ A, G.Adj u a) ∧ ∃ a ∈ A, ¬G.Adj u a) ∨
      ((∃ b ∈ B, G.Adj u b) ∧ ∃ b ∈ B, ¬G.Adj u b))
    · obtain ⟨u, uA, uB, hm⟩ := hm
      have cA := card_insert_of_notMem uA
      have cB := card_insert_of_notMem uB
      have lA := card_le_univ (insert u A)
      have lB := card_le_univ (insert u B)
      rcases I.enlarge hxz hcl hS uA uB hm with J | J
      · obtain ⟨A', B', h1, h2, h3⟩ := ih _ (by omega) A (insert u B) rfl J
        exact ⟨A', B', h1, (subset_insert _ _).trans h2, h3⟩
      · obtain ⟨A', B', h1, h2, h3⟩ := ih _ (by omega) (insert u A) B rfl J
        exact ⟨A', B', (subset_insert _ _).trans h1, h2, h3⟩
    · refine ⟨A, B, Subset.refl _, Subset.refl _, I.disj, I.cliqueA, I.cliqueB, ?_, ?_⟩
      · intro u uA uB a ha a' ha' k
        by_contra k'
        exact hm ⟨u, uA, uB, Or.inl ⟨⟨a, ha, k⟩, a', ha', k'⟩⟩
      · intro u uA uB a ha a' ha' k
        by_contra k'
        exact hm ⟨u, uA, uB, Or.inr ⟨⟨a, ha, k⟩, a', ha', k'⟩⟩

/-- The closure lemma, started from a far vertex `z` with a neighbour `x ∈ E₁`. -/
theorem closure_of_side [Fintype V] (hcl : ClawFree G)
    (hS : ∀ c₁ c₂ c₃ c₄, IsC4 G c₁ c₂ c₃ c₄ → (∃ z, Far4 G c₁ c₂ c₃ c₄ z) →
      ∀ x y, Side G c₁ c₂ c₃ c₄ x → Side G c₂ c₃ c₄ c₁ y → False)
    {c₁ c₂ c₃ c₄ : V} (h : IsC4 G c₁ c₂ c₃ c₄) {x z : V} (hz : Far4 G c₁ c₂ c₃ c₄ z)
    (hzx : G.Adj z x) (hx : Side G c₁ c₂ c₃ c₄ x) :
    ∃ (A B : Finset V) (a₁ a₂ b₁ b₂ : V), HomPair G A B ∧ Crossing G A B a₁ a₂ b₁ b₂ := by
  classical
  have k : Crossing G {c₁, c₂} {c₄, c₃} c₁ c₂ c₄ c₃ :=
    ⟨by simp, by simp, by simp, by simp, h.h41.symm, h.h23, h.n13, h.n24⟩
  have I : ClInv G x z {c₁, c₂} {c₄, c₃} := by
    refine ⟨?_, ?_, ?_, ?_, ?_, ?_, ?_, ?_, ?_⟩
    · simp [h.h41.ne', h.d13, h.d24, h.h23.ne]
    · simp [h.h12, h.h12.symm]
    · simp [h.h34, h.h34.symm]
    · simp [hx.1, hx.2.1]
    · simp [hx.2.2.1, hx.2.2.2]
    · simp [hz.1, hz.2.1]
    · simp [hz.2.2.1, hz.2.2.2]
    · intro p h1 h2
      by_cases p1 : p c₁
      · exact ⟨_, _, _, _, k, p1, by simpa [p1] using h2⟩
      · exact ⟨_, _, _, _, k.swap, by simpa [p1] using h1, p1⟩
    · intro p h1 h2
      by_cases p1 : p c₄
      · exact ⟨_, _, _, _, k, p1, by simpa [p1] using h2⟩
      · exact ⟨_, _, _, _, k.swap, by simpa [p1] using h1, p1⟩
  obtain ⟨A, B, hA, hB, hP⟩ := ClInv.finish hzx.symm hcl hS _ _ _ rfl I
  exact ⟨A, B, _, _, _, _, hP, k.mono hA hB⟩

/-- Lemma B:lem:closure. -/
theorem forcedClosure (hS : C4Sides) : ForcedClosure := by
  intro V _ G hG c₁ c₂ c₃ c₄ h ⟨z₀, hz₀⟩
  have hS' := hS V G hG
  -- an edge between a far vertex and a vertex which is not far
  obtain ⟨z, x, hz, hx, a⟩ : ∃ z x, Far4 G c₁ c₂ c₃ c₄ z ∧ ¬Far4 G c₁ c₂ c₃ c₄ x ∧ G.Adj z x := by
    by_contra hn
    push Not at hn
    obtain ⟨p⟩ := hG.conn.preconnected z₀ c₁
    have : ∀ (u v : V), G.Walk u v → Far4 G c₁ c₂ c₃ c₄ u → Far4 G c₁ c₂ c₃ c₄ v := by
      intro u v p
      induction p with
      | nil => exact id
      | cons a _ ih => exact fun q => ih (by_contra fun r => hn _ _ q r a)
    exact (this _ _ p hz₀).2.1 h.h12
  rcases (h.far_nbr hG.claw hz a).resolve_left hx with k | k | k | k
  · exact closure_of_side hG.claw hS' h hz a k
  · exact closure_of_side hG.claw hS' h.rot hz.rot a k
  · exact closure_of_side hG.claw hS' h.rot.rot hz.rot.rot a k
  · exact closure_of_side hG.claw hS' h.rot.rot.rot hz.rot.rot.rot a k

end FHM

#print axioms FHM.forcedClosure
