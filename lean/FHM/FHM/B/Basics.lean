import FHM.B.Defs

/-!
# Part B: small shared tools

Elimination rules for claw- and net-freeness, rotations of induced `C₄`s, and elementary facts on
traces.  All proved; every component file may import this file.
-/

set_option linter.unusedSectionVars false
set_option linter.deprecated false

noncomputable section

open Finset

namespace FHM

variable {V : Type*} {G : SimpleGraph V}

/-- `claw(c; x, y, z)` is impossible. -/
theorem ClawFree.elim (h : ClawFree G) {c x y z : V} (hx : G.Adj c x) (hy : G.Adj c y)
    (hz : G.Adj c z) (dxy : x ≠ y) (dxz : x ≠ z) (dyz : y ≠ z) (nxy : ¬G.Adj x y)
    (nxz : ¬G.Adj x z) (nyz : ¬G.Adj y z) : False := by
  refine h ⟨![c, x, y, z], ?_, ?_⟩
  · intro i j
    fin_cases i <;> fin_cases j <;>
      simp [hx.ne, hy.ne, hz.ne, hx.ne', hy.ne', hz.ne', dxy, dxz, dyz, dxy.symm, dxz.symm,
        dyz.symm]
  · intro i j
    fin_cases i <;> fin_cases j <;>
      simp [claw_adj_iff, hx, hy, hz, hx.symm, hy.symm, hz.symm, nxy, nxz, nyz, G.adj_comm y x,
        G.adj_comm z x, G.adj_comm z y]

/-- `net(p, q, r; x, y, z)` is impossible (`x ∼ p`, `y ∼ q`, `z ∼ r`).  Distinctness of the six
vertices follows from the stated adjacencies and non-adjacencies. -/
theorem NetFree.elim (h : NetFree G) {p q r x y z : V} (hpq : G.Adj p q) (hqr : G.Adj q r)
    (hpr : G.Adj p r) (hx : G.Adj p x) (hy : G.Adj q y) (hz : G.Adj r z)
    (py : ¬G.Adj p y) (pz : ¬G.Adj p z) (qx : ¬G.Adj q x) (qz : ¬G.Adj q z) (rx : ¬G.Adj r x)
    (ry : ¬G.Adj r y) (xy : ¬G.Adj x y) (xz : ¬G.Adj x z) (yz : ¬G.Adj y z) : False := by
  have d1 : p ≠ y := fun e => xy (e ▸ hx.symm)
  have d2 : p ≠ z := fun e => xz (e ▸ hx.symm)
  have d3 : q ≠ x := fun e => xy (e ▸ hy)
  have d4 : q ≠ z := fun e => yz (e ▸ hy.symm)
  have d5 : r ≠ x := fun e => xz (e ▸ hz)
  have d6 : r ≠ y := fun e => yz (e ▸ hz)
  have d7 : x ≠ y := fun e => py (e ▸ hx)
  have d8 : x ≠ z := fun e => pz (e ▸ hx)
  have d9 : y ≠ z := fun e => qz (e ▸ hy)
  refine h ⟨![p, q, r, x, y, z], ?_, ?_⟩
  · intro i j
    fin_cases i <;> fin_cases j <;>
      simp [hpq.ne, hqr.ne, hpr.ne, hx.ne, hy.ne, hz.ne, hpq.ne', hqr.ne', hpr.ne', hx.ne', hy.ne',
        hz.ne', d1, d2, d3, d4, d5, d6, d7, d8, d9, d1.symm, d2.symm, d3.symm, d4.symm, d5.symm,
        d6.symm, d7.symm, d8.symm, d9.symm]
  · intro i j
    fin_cases i <;> fin_cases j <;>
      simp [net_adj_iff, hpq, hqr, hpr, hx, hy, hz, hpq.symm, hqr.symm, hpr.symm, hx.symm, hy.symm,
        hz.symm, py, pz, qx, qz, rx, ry, xy, xz, yz, G.adj_comm y p, G.adj_comm z p,
        G.adj_comm x q, G.adj_comm z q, G.adj_comm x r, G.adj_comm y r, G.adj_comm y x,
        G.adj_comm z x, G.adj_comm z y]

/-! ## Rotations and reflections of induced four-cycles -/

theorem IsC4.rot {c₁ c₂ c₃ c₄ : V} (h : IsC4 G c₁ c₂ c₃ c₄) : IsC4 G c₂ c₃ c₄ c₁ :=
  ⟨h.h23, h.h34, h.h41, h.h12, h.n24, fun k => h.n13 k.symm, h.d24, h.d13.symm⟩

theorem IsC4.refl {c₁ c₂ c₃ c₄ : V} (h : IsC4 G c₁ c₂ c₃ c₄) : IsC4 G c₂ c₁ c₄ c₃ :=
  ⟨h.h12.symm, h.h41.symm, h.h34.symm, h.h23.symm, h.n24, h.n13, h.d24, h.d13⟩

theorem Far4.rot {c₁ c₂ c₃ c₄ v : V} (h : Far4 G c₁ c₂ c₃ c₄ v) : Far4 G c₂ c₃ c₄ c₁ v :=
  ⟨h.2.1, h.2.2.1, h.2.2.2, h.1⟩

theorem Far4.refl {c₁ c₂ c₃ c₄ v : V} (h : Far4 G c₁ c₂ c₃ c₄ v) : Far4 G c₂ c₁ c₄ c₃ v :=
  ⟨h.2.1, h.1, h.2.2.2, h.2.2.1⟩

/-! ## Traces -/

section traces
variable {m : ℕ} {s : ZMod m → V}

theorem near_self (v : V) : Near G v v := Or.inl rfl

theorem TV.near {i : ZMod m} {v : V} (h : TV G s i v) : Near G v (s i) := (h i).2 rfl
theorem TW.near {i : ZMod m} {v : V} (h : TW G s i v) : Near G v (s i) := (h i).2 (Or.inl rfl)
theorem TW.near' {i : ZMod m} {v : V} (h : TW G s i v) : Near G v (s (i + 1)) :=
  (h (i + 1)).2 (Or.inr rfl)

theorem one_ne (hm : 4 ≤ m) : (1 : ZMod m) ≠ 0 := by
  have : Fact (1 < m) := ⟨by omega⟩
  exact one_ne_zero

theorem two_ne (hm : 4 ≤ m) : (1 + 1 : ZMod m) ≠ 0 := by
  have h := (ZMod.natCast_eq_zero_iff 2 m).not.2 (fun h => by have := Nat.le_of_dvd (by omega) h; omega)
  push_cast at h
  rwa [one_add_one_eq_two]

theorem three_ne (hm : 4 ≤ m) : (1 + 1 + 1 : ZMod m) ≠ 0 := by
  have h := (ZMod.natCast_eq_zero_iff 3 m).not.2 (fun h => by have := Nat.le_of_dvd (by omega) h; omega)
  push_cast at h
  rwa [one_add_one_eq_two, two_add_one_eq_three]

theorem add_one_ne (hm : 4 ≤ m) (i : ZMod m) : i + 1 ≠ i := fun h => one_ne hm (by simpa using h)
theorem add_two_ne (hm : 4 ≤ m) (i : ZMod m) : i + 1 + 1 ≠ i := fun h =>
  two_ne hm (by rwa [add_assoc, add_eq_left] at h)
theorem add_three_ne (hm : 4 ≤ m) (i : ZMod m) : i + 1 + 1 + 1 ≠ i := fun h =>
  three_ne hm (by rwa [add_assoc, add_assoc, add_eq_left, ← add_assoc] at h)

theorem TV.unique {i j : ZMod m} {v : V} (h : TV G s i v) (h' : TV G s j v) : i = j :=
  (h' i).1 h.near

theorem TV.not_TW (hm : 4 ≤ m) {i j : ZMod m} {v : V} (h : TV G s i v) (h' : TW G s j v) :
    False := by
  have h1 := (h j).1 h'.near
  have h2 := (h (j + 1)).1 h'.near'
  exact add_one_ne hm j (h2.trans h1.symm)

theorem TW.unique (hm : 4 ≤ m) {i j : ZMod m} {v : V} (h : TW G s i v) (h' : TW G s j v) :
    i = j := by
  rcases (h' i).1 h.near with e | e
  · exact e
  rcases (h' (i + 1)).1 h.near' with e' | e'
  · rw [e] at e'; exact absurd e' (add_two_ne hm j)
  · exact add_right_cancel e'

end traces

/-- A stable set of an arrangement: the trace of `s i` is `{s i}`. -/
theorem Arrangement.tv_self {m : ℕ} {s : ZMod m → V} (h : Arrangement G m s) (i : ZMod m) :
    TV G s i (s i) := fun j =>
  ⟨fun k => k.elim (fun e => h.inj e) (fun e => absurd e (h.stable _ _)), fun e => Or.inl (by rw [e])⟩

/-! ## Reflection of an arrangement -/

theorem TV.refl {m : ℕ} {s : ZMod m → V} {i : ZMod m} {v : V} :
    TV G (fun j => s (-j)) (-i) v ↔ TV G s i v := by
  constructor
  · intro h j
    simpa using h (-j)
  · intro h j
    simpa [neg_eq_iff_eq_neg] using h (-j)

theorem TW.refl {m : ℕ} {s : ZMod m → V} {i : ZMod m} {v : V} :
    TW G (fun j => s (-j)) (-(i + 1)) v ↔ TW G s i v := by
  have e : ∀ j : ZMod m, (-j = i ∨ -j = i + 1) ↔ (j = -(i + 1) ∨ j = -(i + 1) + 1) := by
    intro j
    rw [neg_eq_iff_eq_neg, neg_eq_iff_eq_neg, or_comm]
    simp
  constructor
  · intro h j
    have := h (-j)
    simp only [neg_neg] at this
    rw [this, ← e, neg_neg]
  · intro h j
    rw [← e]
    exact h (-j)

theorem Ahead.refl {m : ℕ} {s : ZMod m → V} {v w : V} (h : Ahead G s v w) :
    Ahead G (fun j => s (-j)) w v := by
  obtain ⟨i, ⟨a, b | b⟩ | ⟨a, b | b⟩⟩ := h
  · refine ⟨-(i + 1), Or.inr ⟨TW.refl.2 b, Or.inl ?_⟩⟩
    have := TV.refl.2 a
    rwa [show -(i + 1) + 1 = -i by ring]
  · refine ⟨-(i + 1), Or.inl ⟨TV.refl.2 b, Or.inr ?_⟩⟩
    have := TV.refl.2 a
    rwa [show -(i + 1) + 1 = -i by ring]
  · exact ⟨-(i + 1), Or.inl ⟨TV.refl.2 b, Or.inl (TW.refl.2 a)⟩⟩
  · refine ⟨-(i + 1 + 1), Or.inr ⟨TW.refl.2 b, Or.inr ?_⟩⟩
    have := TW.refl.2 a
    rwa [show -(i + 1 + 1) + 1 = -(i + 1) by ring]

/-- Reversing the cyclic numbering gives an arrangement again. -/
theorem Arrangement.refl {m : ℕ} {s : ZMod m → V} (h : Arrangement G m s) :
    Arrangement G m (fun j => s (-j)) where
  claw := h.claw
  net := h.net
  four := h.four
  inj i j e := neg_injective (h.inj e)
  stable i j := h.stable _ _
  dom4 := h.dom4
  avoid c₁ c₂ c₃ c₄ hc i := h.avoid c₁ c₂ c₃ c₄ hc _
  dom5 := h.dom5
  trace v := (h.trace v).elim fun i hi =>
    hi.elim (fun k => ⟨-i, Or.inl (TV.refl.2 k)⟩) (fun k => ⟨-(i + 1), Or.inr (TW.refl.2 k)⟩)
  clique u v huv := h.clique u v fun j => by simpa using huv (-j)
  link v w hvw hd := by
    obtain ⟨i, k⟩ := h.link v w hvw fun j => by simpa using hd (-j)
    refine ⟨-(i + 1), ?_⟩
    rw [show -(i + 1) + 1 = -i by ring, TV.refl, TV.refl, TV.refl, TV.refl]
    exact k.elim (fun k => Or.inr k.symm) (fun k => Or.inl k.symm)

end FHM
