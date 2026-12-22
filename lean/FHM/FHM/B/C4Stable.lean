import FHM.B.Components
import FHM.B.Basics

/-!
# Component `C4Stable` (Lemma B:lem:C4, Steps 1, 2, 6)

Also contains the position lemma for a vertex relative to an induced `C₄` (Step 1), used by
`C4Sides` and `ForcedClosure`.
-/

noncomputable section

namespace FHM

variable {V : Type*} {G : SimpleGraph V}

/-- At least three neighbours on the cycle. -/
def Big4 (G : SimpleGraph V) (c₁ c₂ c₃ c₄ v : V) : Prop :=
  (G.Adj v c₁ ∧ G.Adj v c₃ ∧ (G.Adj v c₂ ∨ G.Adj v c₄)) ∨
    (G.Adj v c₂ ∧ G.Adj v c₄ ∧ (G.Adj v c₁ ∨ G.Adj v c₃))

/-- A neighbour of `c₁` off the cycle is adjacent to `c₂` or `c₄`. -/
theorem IsC4.next (hcl : ClawFree G) {c₁ c₂ c₃ c₄ : V} (h : IsC4 G c₁ c₂ c₃ c₄) {v : V}
    (d2 : v ≠ c₂) (d4 : v ≠ c₄) (h1 : G.Adj v c₁) : G.Adj v c₂ ∨ G.Adj v c₄ := by
  by_contra hn
  push Not at hn
  exact hcl.elim h1.symm h.h12 h.h41.symm d2 d4 h.d24 hn.1 hn.2 h.n24

/-- Step 1: position of a vertex off the cycle. -/
theorem IsC4.position (hcl : ClawFree G) {c₁ c₂ c₃ c₄ : V} (h : IsC4 G c₁ c₂ c₃ c₄) (v : V)
    (d1 : v ≠ c₁) (d2 : v ≠ c₂) (d3 : v ≠ c₃) (d4 : v ≠ c₄) :
    Far4 G c₁ c₂ c₃ c₄ v ∨ Big4 G c₁ c₂ c₃ c₄ v ∨ Side G c₁ c₂ c₃ c₄ v ∨ Side G c₂ c₃ c₄ c₁ v ∨
      Side G c₃ c₄ c₁ c₂ v ∨ Side G c₄ c₁ c₂ c₃ v := by
  have h1 := h.next hcl d2 d4
  have h2 := h.rot.next hcl d3 d1
  have h3 := h.rot.rot.next hcl d4 d2
  have h4 := h.rot.rot.rot.next hcl d1 d3
  unfold Far4 Big4 Side
  by_cases a1 : G.Adj v c₁ <;> by_cases a2 : G.Adj v c₂ <;> by_cases a3 : G.Adj v c₃ <;>
    by_cases a4 : G.Adj v c₄ <;> simp_all

/-- Step 2: `E₁` is a clique. -/
theorem IsC4.side_clique (hcl : ClawFree G) {c₁ c₂ c₃ c₄ : V} (h : IsC4 G c₁ c₂ c₃ c₄) {u v : V}
    (hu : Side G c₁ c₂ c₃ c₄ u) (hv : Side G c₁ c₂ c₃ c₄ v) (hne : u ≠ v) : G.Adj u v := by
  by_contra hn
  exact hcl.elim hu.1.symm hv.1.symm h.h41.symm hne (fun e => h.n24 (e ▸ hu.2.1).symm)
    (fun e => h.n24 (e ▸ hv.2.1).symm) hn hu.2.2.2 hv.2.2.2

/-- The indicator of adjacency. -/
def adjInd (G : SimpleGraph V) (u v : V) : ℕ := open Classical in if G.Adj u v then 1 else 0

theorem adjInd_le (u v : V) : adjInd G u v ≤ 1 := by unfold adjInd; split <;> omega
theorem adjInd_one {u v : V} : adjInd G u v = 1 ↔ G.Adj u v := by unfold adjInd; split <;> simp_all
theorem adjInd_zero {u v : V} : adjInd G u v = 0 ↔ ¬G.Adj u v := by unfold adjInd; split <;> simp_all

/-- Three distinct pairwise non-adjacent vertices are not all adjacent to `c`. -/
theorem adjInd_three (hcl : ClawFree G) {c x y z : V} (dxy : x ≠ y) (dxz : x ≠ z) (dyz : y ≠ z)
    (nxy : ¬G.Adj x y) (nxz : ¬G.Adj x z) (nyz : ¬G.Adj y z) :
    adjInd G x c + adjInd G y c + adjInd G z c ≤ 2 := by
  by_contra hn
  have h1 := adjInd_le (G := G) x c
  have h2 := adjInd_le (G := G) y c
  have h3 := adjInd_le (G := G) z c
  exact hcl.elim (adjInd_one.1 (by omega : adjInd G x c = 1)).symm
    (adjInd_one.1 (by omega : adjInd G y c = 1)).symm (adjInd_one.1 (by omega : adjInd G z c = 1)).symm
    dxy dxz dyz nxy nxz nyz

/-- A vertex which is not far has at least two neighbours on the cycle (also if it lies on it). -/
theorem IsC4.two_le (hcl : ClawFree G) {c₁ c₂ c₃ c₄ : V} (h : IsC4 G c₁ c₂ c₃ c₄) {v : V}
    (hv : ¬Far4 G c₁ c₂ c₃ c₄ v) : 2 ≤ adjInd G v c₁ + adjInd G v c₂ + adjInd G v c₃ + adjInd G v c₄ := by
  by_cases d1 : v = c₁
  · subst d1
    have := adjInd_one.2 h.h12; have := adjInd_one.2 h.h41.symm; omega
  by_cases d2 : v = c₂
  · subst d2
    have := adjInd_one.2 h.h23; have := adjInd_one.2 h.h12.symm; omega
  by_cases d3 : v = c₃
  · subst d3
    have := adjInd_one.2 h.h34; have := adjInd_one.2 h.h23.symm; omega
  by_cases d4 : v = c₄
  · subst d4
    have := adjInd_one.2 h.h41; have := adjInd_one.2 h.h34.symm; omega
  have := h.position hcl v d1 d2 d3 d4
  unfold Big4 Side at this
  simp only [← adjInd_one (G := G)] at this
  rcases this with k | k | k | k | k | k
  · exact absurd k hv
  all_goals omega

/-- Step 6 for one side. -/
theorem c4Stable_one (hcl : ClawFree G) {c₁ c₂ c₃ c₄ : V} (h : IsC4 G c₁ c₂ c₃ c₄) (f : Fin 4 → V)
    (hf : Function.Injective f) (hs : ∀ i j, ¬G.Adj (f i) (f j))
    (hfar : ∀ k, ¬Far4 G c₁ c₂ c₃ c₄ (f k)) : ∃ k, Side G c₁ c₂ c₃ c₄ (f k) := by
  have row := fun k => h.two_le hcl (hfar k)
  have col := fun (c : V) (i j k : Fin 4) (a : i ≠ j) (b : i ≠ k) (d : j ≠ k) =>
    adjInd_three (G := G) (c := c) hcl (hf.ne a) (hf.ne b) (hf.ne d) (hs i j) (hs i k) (hs j k)
  have le := fun k c => adjInd_le (G := G) (f k) c
  have colsum : ∀ c, adjInd G (f 0) c + adjInd G (f 1) c + adjInd G (f 2) c + adjInd G (f 3) c ≤ 2 := by
    intro c
    have := col c 0 1 2 (by decide) (by decide) (by decide)
    have := col c 0 1 3 (by decide) (by decide) (by decide)
    have := col c 0 2 3 (by decide) (by decide) (by decide)
    have := col c 1 2 3 (by decide) (by decide) (by decide)
    have := le 0 c; have := le 1 c; have := le 2 c; have := le 3 c
    omega
  have r0 := row 0
  have r1 := row 1
  have r2 := row 2
  have r3 := row 3
  have s1 := colsum c₁
  have s2 := colsum c₂
  have s3 := colsum c₃
  have s4 := colsum c₄
  have roweq : ∀ k, adjInd G (f k) c₁ + adjInd G (f k) c₂ + adjInd G (f k) c₃ + adjInd G (f k) c₄ = 2 := by
    intro k; fin_cases k <;> simp only [Fin.zero_eta, Fin.mk_one, Fin.reduceFinMk] <;> omega
  -- no `f k` lies on the cycle
  have off : ∀ c, adjInd G (f 0) c + adjInd G (f 1) c + adjInd G (f 2) c + adjInd G (f 3) c = 2 →
      ∀ k, f k ≠ c := by
    intro c hc k e
    subst e
    have := fun i => adjInd_zero.2 (hs i k)
    rw [this, this, this, this] at hc
    omega
  have pos := fun k => h.position hcl (f k) (off c₁ (by omega) k) (off c₂ (by omega) k)
    (off c₃ (by omega) k) (off c₄ (by omega) k)
  have pos' : ∀ k, G.Adj (f k) c₁ → Side G c₁ c₂ c₃ c₄ (f k) ∨ Side G c₄ c₁ c₂ c₃ (f k) := by
    intro k hk
    have a := roweq k
    have b := adjInd_one.2 hk
    have p := pos k
    unfold Far4 Big4 Side at p
    unfold Side
    simp only [← adjInd_one (G := G)] at p ⊢
    omega
  have two : ∃ i j, i ≠ j ∧ G.Adj (f i) c₁ ∧ G.Adj (f j) c₁ := by
    simp only [← adjInd_one (G := G)]
    have := le 0 c₁; have := le 1 c₁; have := le 2 c₁; have := le 3 c₁
    by_cases a0 : adjInd G (f 0) c₁ = 1 <;> by_cases a1 : adjInd G (f 1) c₁ = 1
    · exact ⟨0, 1, by decide, a0, a1⟩
    · by_cases a2 : adjInd G (f 2) c₁ = 1
      · exact ⟨0, 2, by decide, a0, a2⟩
      · exact ⟨0, 3, by decide, a0, by omega⟩
    · by_cases a2 : adjInd G (f 2) c₁ = 1
      · exact ⟨1, 2, by decide, a1, a2⟩
      · exact ⟨1, 3, by decide, a1, by omega⟩
    · exact ⟨2, 3, by decide, by omega, by omega⟩
  obtain ⟨i, j, hij, hi, hj⟩ := two
  rcases pos' i hi with k | k
  · exact ⟨i, k⟩
  rcases pos' j hj with k' | k'
  · exact ⟨j, k'⟩
  exact absurd (h.rot.rot.rot.side_clique hcl k k' (hf.ne hij)) (hs i j)

/-- Lemma B:lem:C4, Step 6. -/
theorem c4Stable : C4Stable := by
  intro V _ G hcl c₁ c₂ c₃ c₄ h f hf hs hfar
  refine ⟨c4Stable_one hcl h f hf hs hfar, c4Stable_one hcl h.rot f hf hs fun k a => hfar k ?_,
    c4Stable_one hcl h.rot.rot f hf hs fun k a => hfar k ?_,
    c4Stable_one hcl h.rot.rot.rot f hf hs fun k a => hfar k ?_⟩
  · exact a.rot.rot.rot
  · exact a.rot.rot
  · exact a.rot

end FHM

#print axioms FHM.c4Stable
