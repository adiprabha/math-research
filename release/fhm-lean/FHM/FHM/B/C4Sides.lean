import FHM.B.C4Stable

/-!
# Component `C4Sides` (Lemma B:lem:C4, Steps 3, 4, 7)
-/

noncomputable section

namespace FHM

variable {V : Type*} {G : SimpleGraph V}

/-- `v` lies on one of the four sides. -/
def OnSide (G : SimpleGraph V) (c₁ c₂ c₃ c₄ v : V) : Prop :=
  Side G c₁ c₂ c₃ c₄ v ∨ Side G c₂ c₃ c₄ c₁ v ∨ Side G c₃ c₄ c₁ c₂ v ∨ Side G c₄ c₁ c₂ c₃ v

/-- Step 3: no edge between a far vertex and a vertex with three neighbours on the cycle. -/
theorem IsC4.far_big (hcl : ClawFree G) {c₁ c₂ c₃ c₄ : V} (h : IsC4 G c₁ c₂ c₃ c₄) {z u : V}
    (hz : Far4 G c₁ c₂ c₃ c₄ z) (hu : Big4 G c₁ c₂ c₃ c₄ u) : ¬G.Adj z u := by
  intro a
  rcases hu with ⟨h1, h3, -⟩ | ⟨h2, h4, -⟩
  · exact hcl.elim a.symm h1 h3 (fun e => hz.2.1 (e ▸ h.h12)) (fun e => hz.2.1 (e ▸ h.h23.symm))
      h.d13 hz.1 hz.2.2.1 h.n13
  · exact hcl.elim a.symm h2 h4 (fun e => hz.1 (e ▸ h.h12.symm)) (fun e => hz.1 (e ▸ h.h41))
      h.d24 hz.2.1 hz.2.2.2 h.n24

/-- A neighbour of a far vertex is far or on a side. -/
theorem IsC4.far_nbr (hcl : ClawFree G) {c₁ c₂ c₃ c₄ : V} (h : IsC4 G c₁ c₂ c₃ c₄) {z u : V}
    (hz : Far4 G c₁ c₂ c₃ c₄ z) (a : G.Adj z u) :
    Far4 G c₁ c₂ c₃ c₄ u ∨ OnSide G c₁ c₂ c₃ c₄ u := by
  rcases h.position hcl u (fun e => hz.1 (e ▸ a)) (fun e => hz.2.1 (e ▸ a))
    (fun e => hz.2.2.1 (e ▸ a)) (fun e => hz.2.2.2 (e ▸ a)) with k | k | k
  · exact Or.inl k
  · exact absurd a (h.far_big hcl hz k)
  · exact Or.inr k

/-- Step (7a), forwards: `x ∈ E₁`, `y ∈ E₂`, `z ∼ x` give `z ∼ y`. -/
theorem IsC4.push (hcl : ClawFree G) (hnt : NetFree G) {c₁ c₂ c₃ c₄ : V}
    (h : IsC4 G c₁ c₂ c₃ c₄) {x y z : V} (hz : Far4 G c₁ c₂ c₃ c₄ z)
    (hx : Side G c₁ c₂ c₃ c₄ x) (hy : Side G c₂ c₃ c₄ c₁ y) (a : G.Adj z x) : G.Adj z y := by
  obtain ⟨x1, x2, x3, x4⟩ := hx
  obtain ⟨y2, y3, y4, y1⟩ := hy
  obtain ⟨z1, z2, z3, z4⟩ := hz
  by_contra hn
  by_cases xy : G.Adj x y
  · exact hcl.elim a.symm xy x1 (fun e => z2 (e ▸ y2)) (fun e => z2 (e ▸ h.h12))
      (fun e => h.n13 (e ▸ y3)) hn z1 y1
  · exact hnt.elim (p := x) (q := c₁) (r := c₂) (x := z) (y := c₄) (z := y) x1 h.h12 x2 a.symm
      h.h41.symm y2.symm x4 xy (fun k => z1 k.symm) (fun k => y1 k.symm) (fun k => z2 k.symm)
      h.n24 z4 hn (fun k => y4 k.symm)

/-- Step (7a), backwards. -/
theorem IsC4.push' (hcl : ClawFree G) (hnt : NetFree G) {c₁ c₂ c₃ c₄ : V}
    (h : IsC4 G c₁ c₂ c₃ c₄) {x y z : V} (hz : Far4 G c₁ c₂ c₃ c₄ z)
    (hx : Side G c₁ c₂ c₃ c₄ x) (hy : Side G c₂ c₃ c₄ c₁ y) (a : G.Adj z y) : G.Adj z x := by
  -- the reflected cycle `c₃ c₂ c₁ c₄`
  have h' : IsC4 G c₃ c₂ c₁ c₄ := h.rot.refl
  exact h'.push hcl hnt ⟨hz.2.2.1, hz.2.1, hz.1, hz.2.2.2⟩ ⟨hy.2.1, hy.1, hy.2.2.2, hy.2.2.1⟩
    ⟨hx.2.1, hx.1, hx.2.2.2, hx.2.2.1⟩ a

/-- Step (7b). -/
theorem IsC4.complete (hcl : ClawFree G) (hnt : NetFree G) {c₁ c₂ c₃ c₄ : V}
    (h : IsC4 G c₁ c₂ c₃ c₄) {x y z : V} (hz : Far4 G c₁ c₂ c₃ c₄ z)
    (hx : Side G c₁ c₂ c₃ c₄ x) (hy : Side G c₂ c₃ c₄ c₁ y)
    (hw : ∃ w, OnSide G c₁ c₂ c₃ c₄ w ∧ G.Adj z w) :
    ∀ w, OnSide G c₁ c₂ c₃ c₄ w → G.Adj z w := by
  have f12 := fun {x y : V} => h.push hcl hnt (x := x) (y := y) hz
  have f21 := fun {x y : V} => h.push' hcl hnt (x := x) (y := y) hz
  have f23 := fun {x y : V} => h.rot.push hcl hnt (x := x) (y := y) hz.rot
  have f32 := fun {x y : V} => h.rot.push' hcl hnt (x := x) (y := y) hz.rot
  have f41 := fun {x y : V} => h.rot.rot.rot.push hcl hnt (x := x) (y := y) hz.rot.rot.rot
  have f14 := fun {x y : V} => h.rot.rot.rot.push' hcl hnt (x := x) (y := y) hz.rot.rot.rot
  have key : G.Adj z x ∧ G.Adj z y := by
    obtain ⟨w, k | k | k | k, a⟩ := hw
    · have b := f12 k hy a
      exact ⟨f21 hx hy b, b⟩
    · have b := f21 hx k a
      exact ⟨b, f12 hx hy b⟩
    · have b := f32 hy k a
      exact ⟨f21 hx hy b, b⟩
    · have b := f41 k hx a
      exact ⟨b, f12 hx hy b⟩
  rintro w (k | k | k | k)
  · exact f21 k hy key.2
  · exact f12 hx k key.1
  · exact f23 hy k key.2
  · exact f14 k hx key.1

/-- Step (7c): every far vertex is complete to the sides. -/
theorem IsC4.far_complete (hc : G.Connected) (hcl : ClawFree G) (hnt : NetFree G) {c₁ c₂ c₃ c₄ : V}
    (h : IsC4 G c₁ c₂ c₃ c₄) {x y : V}
    (hx : Side G c₁ c₂ c₃ c₄ x) (hy : Side G c₂ c₃ c₄ c₁ y) {z : V} (hz : Far4 G c₁ c₂ c₃ c₄ z) :
    ∀ w, OnSide G c₁ c₂ c₃ c₄ w → G.Adj z w := by
  have step : ∀ v w, G.Adj v w → (Far4 G c₁ c₂ c₃ c₄ v → G.Adj v x) →
      Far4 G c₁ c₂ c₃ c₄ w → G.Adj w x := by
    intro v w a hv hw
    rcases h.far_nbr hcl hw a.symm with k | k
    · have vx := hv k
      have vy := h.push hcl hnt k hx hy vx
      by_contra wx
      have wy : ¬G.Adj w y := fun q => wx (h.push' hcl hnt hw hx hy q)
      by_cases xy : G.Adj x y
      · exact hnt.elim (p := v) (q := x) (r := y) (x := w) (y := c₁) (z := c₃) vx xy vy a hx.1
          hy.2.1 k.1 k.2.2.1 (fun q => wx q.symm) hx.2.2.1 (fun q => wy q.symm) hy.2.2.2 hw.1
          hw.2.2.1 h.n13
      · exact hcl.elim a vx vy (fun e => hw.1 (e ▸ hx.1)) (fun e => hw.2.1 (e ▸ hy.1))
          (fun e => hy.2.2.2 (e ▸ hx.1)) wx wy xy
    · exact h.complete hcl hnt hw hx hy ⟨v, k, a.symm⟩ x (Or.inl hx)
  have all : ∀ v, Far4 G c₁ c₂ c₃ c₄ v → G.Adj v x := by
    intro v
    obtain ⟨p⟩ := hc.preconnected c₁ v
    have : ∀ (u v : V), G.Walk u v → (Far4 G c₁ c₂ c₃ c₄ u → G.Adj u x) →
        Far4 G c₁ c₂ c₃ c₄ v → G.Adj v x := by
      intro u v p
      induction p with
      | nil => exact id
      | cons a _ ih => exact fun q => ih (step _ _ a q)
    exact this _ _ p fun k => absurd h.h12 k.2.1
  exact h.complete hcl hnt hz hx hy ⟨x, Or.inl hx, all z hz⟩

/-- Step 4: a stable set in `C ∪ D_*` has at most two elements. -/
theorem IsC4.no_three (hcl : ClawFree G) {c₁ c₂ c₃ c₄ : V} (h : IsC4 G c₁ c₂ c₃ c₄) {u₁ u₂ u₃ : V}
    (d12 : u₁ ≠ u₂) (d13 : u₁ ≠ u₃) (d23 : u₂ ≠ u₃) (n12 : ¬G.Adj u₁ u₂) (n13 : ¬G.Adj u₁ u₃)
    (n23 : ¬G.Adj u₂ u₃)
    (hu : ∀ u, u = u₁ ∨ u = u₂ ∨ u = u₃ →
      ¬Far4 G c₁ c₂ c₃ c₄ u ∧ ¬OnSide G c₁ c₂ c₃ c₄ u) : False := by
  have col := fun c => adjInd_three (G := G) (c := c) hcl d12 d13 d23 n12 n13 n23
  have s1 := col c₁
  have s2 := col c₂
  have s3 := col c₃
  have s4 := col c₄
  -- a vertex on the cycle kills its own column and has weight two; otherwise the weight is `≥ 3`
  have row : ∀ u, u = u₁ ∨ u = u₂ ∨ u = u₃ →
      2 ≤ adjInd G u c₁ + adjInd G u c₂ + adjInd G u c₃ + adjInd G u c₄ ∧
      (3 ≤ adjInd G u c₁ + adjInd G u c₂ + adjInd G u c₃ + adjInd G u c₄ ∨
        u = c₁ ∨ u = c₂ ∨ u = c₃ ∨ u = c₄) := by
    intro u k
    refine ⟨h.two_le hcl (hu u k).1, ?_⟩
    by_contra hn
    push Not at hn
    obtain ⟨hn, e1, e2, e3, e4⟩ := hn
    rcases h.position hcl u e1 e2 e3 e4 with q | q | q
    · exact (hu u k).1 q
    · unfold Big4 at q
      simp only [← adjInd_one (G := G)] at q
      omega
    · exact (hu u k).2 q
  have zero : ∀ u c, u = u₁ ∨ u = u₂ ∨ u = u₃ → u = c →
      adjInd G u₁ c + adjInd G u₂ c + adjInd G u₃ c = 0 := by
    have r := fun a : V => adjInd_zero.2 (G.irrefl (v := a))
    have a12 := adjInd_zero.2 n12
    have a13 := adjInd_zero.2 n13
    have a23 := adjInd_zero.2 n23
    have a21 := adjInd_zero.2 fun k => n12 (SimpleGraph.Adj.symm k)
    have a31 := adjInd_zero.2 fun k => n13 (SimpleGraph.Adj.symm k)
    have a32 := adjInd_zero.2 fun k => n23 (SimpleGraph.Adj.symm k)
    rintro u c k rfl
    rcases k with rfl | rfl | rfl <;> simp only [r, a12, a13, a23, a21, a31, a32]
  obtain ⟨r1, t1⟩ := row u₁ (by simp)
  obtain ⟨r2, t2⟩ := row u₂ (by simp)
  obtain ⟨r3, t3⟩ := row u₃ (by simp)
  rcases t1 with t1 | t1 | t1 | t1 | t1 <;> rcases t2 with t2 | t2 | t2 | t2 | t2 <;>
    first
    | exact d12 (t1.trans t2.symm)
    | (rcases t3 with t3 | t3 | t3 | t3 | t3 <;>
        first
        | exact d13 (t1.trans t3.symm)
        | exact d23 (t2.trans t3.symm)
        | ((try have z1 := zero u₁ _ (Or.inl rfl) t1)
           (try have z2 := zero u₂ _ (Or.inr (Or.inl rfl)) t2)
           (try have z3 := zero u₃ _ (Or.inr (Or.inr rfl)) t3)
           omega))

/-- Lemma B:lem:C4, Step 7. -/
theorem c4Sides (hS : C4Stable) : C4Sides := by
  rintro V _ G ⟨hc, hcl, hnt, hα⟩ c₁ c₂ c₃ c₄ h ⟨z, hz⟩ x y hx hy
  have full := fun {z : V} (hz : Far4 G c₁ c₂ c₃ c₄ z) => h.far_complete hc hcl hnt hx hy hz
  obtain ⟨f, hf, hs⟩ := not_not.1 hα
  by_cases hfar : ∀ k, ¬Far4 G c₁ c₂ c₃ c₄ (f k)
  · obtain ⟨⟨i, hi⟩, ⟨j, hj⟩, ⟨k, hk⟩, -⟩ := hS V G hcl c₁ c₂ c₃ c₄ h f hf hs hfar
    exact hcl.elim (full hz _ (Or.inl hi)) (full hz _ (Or.inr (Or.inl hj)))
      (full hz _ (Or.inr (Or.inr (Or.inl hk)))) (fun e => hj.2.2.2 (e ▸ hi.1))
      (fun e => hk.2.2.1 (e ▸ hi.1)) (fun e => hk.2.2.2 (e ▸ hj.1)) (hs _ _) (hs _ _) (hs _ _)
  · push Not at hfar
    obtain ⟨p, hp⟩ := hfar
    have others : ∀ k, k ≠ p → ¬Far4 G c₁ c₂ c₃ c₄ (f k) ∧ ¬OnSide G c₁ c₂ c₃ c₄ (f k) := by
      refine fun k hk => ⟨fun q => ?_, fun q => hs _ _ (full hp _ q)⟩
      exact hcl.elim (full hp x (Or.inl hx)).symm (full q x (Or.inl hx)).symm hx.1
        (hf.ne hk.symm) (fun e => hp.2.1 (e ▸ h.h12)) (fun e => q.2.1 (e ▸ h.h12)) (hs _ _) hp.1 q.1
    have : ∃ i j k : Fin 4, i ≠ p ∧ j ≠ p ∧ k ≠ p ∧ i ≠ j ∧ i ≠ k ∧ j ≠ k := by
      clear others hp; revert p; decide
    obtain ⟨i, j, k, hi, hj, hk, ij, ik, jk⟩ := this
    refine h.no_three hcl (hf.ne ij) (hf.ne ik) (hf.ne jk) (hs _ _) (hs _ _) (hs _ _) ?_
    rintro u (rfl | rfl | rfl)
    exacts [others i hi, others j hj, others k hk]

end FHM

#print axioms FHM.c4Sides
