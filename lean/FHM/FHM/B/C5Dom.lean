import FHM.B.Components
import FHM.B.Basics

/-! # Lemma B:lem:tools (T2): induced five-cycles are dominating -/

set_option linter.unusedSectionVars false
set_option linter.deprecated false

noncomputable section

open Finset

namespace FHM

section
variable {V : Type*} {G : SimpleGraph V}

theorem IsC5.rot {h₁ h₂ h₃ h₄ h₅ : V} (h : IsC5 G h₁ h₂ h₃ h₄ h₅) : IsC5 G h₂ h₃ h₄ h₅ h₁ :=
  ⟨h.a23, h.a34, h.a45, h.a51, h.a12, h.n24, h.n35, h.n41, h.n52, h.n13⟩

/-- In a connected graph some edge leaves every non-trivial set of vertices. -/
theorem exists_cut_edge (hG : G.Connected) (P : V → Prop) {a b : V} (ha : P a) (hb : ¬P b) :
    ∃ x y, G.Adj x y ∧ P x ∧ ¬P y := by
  by_contra hcon
  push Not at hcon
  have : ∀ {x y : V}, G.Walk x y → P x → P y := by
    intro x y w
    induction w with
    | nil => exact id
    | cons h _ ih => exact fun hx => ih (hcon _ _ h hx)
  obtain ⟨w⟩ := hG.preconnected a b
  exact hb (this w ha)

/-- `y` cannot have `h₁` as a neighbour without `h₂` or `h₅`. -/
theorem c5_single (hc : ClawFree G) {h₁ h₂ h₃ h₄ h₅ y z : V} (h : IsC5 G h₁ h₂ h₃ h₄ h₅)
    (hz : G.Adj z y) (z2 : ¬G.Adj z h₂) (z5 : ¬G.Adj z h₅) (y1 : G.Adj y h₁) (y2 : ¬G.Adj y h₂)
    (y5 : ¬G.Adj y h₅) : False :=
  hc.elim y1.symm h.a12 h.a51.symm (fun e => z2 (e ▸ hz)) (fun e => z5 (e ▸ hz))
    (fun e => h.n24 (e ▸ h.a45.symm)) y2 y5
    (fun q => h.n52 q.symm)

/-- `y` cannot have the two non-adjacent neighbours `h₁`, `h₃`. -/
theorem c5_cross (hc : ClawFree G) {h₁ h₂ h₃ h₄ h₅ y z : V} (h : IsC5 G h₁ h₂ h₃ h₄ h₅)
    (hz : G.Adj z y) (z1 : ¬G.Adj z h₁) (z3 : ¬G.Adj z h₃) (z2 : ¬G.Adj z h₂)
    (y1 : G.Adj y h₁) (y3 : G.Adj y h₃) : False :=
  hc.elim hz.symm y1 y3 (fun e => z2 (e ▸ h.a12)) (fun e => z2 (e ▸ h.a23.symm))
    (fun e => h.n35 (e ▸ h.a51.symm)) z1 z3 h.n13

/-- `N(y) ∩ H = {h₁, h₂}` gives a net. -/
theorem c5_pair (hn : NetFree G) {h₁ h₂ h₃ h₄ h₅ y z : V} (h : IsC5 G h₁ h₂ h₃ h₄ h₅)
    (hz : G.Adj z y) (z1 : ¬G.Adj z h₁) (z2 : ¬G.Adj z h₂) (z3 : ¬G.Adj z h₃) (z5 : ¬G.Adj z h₅)
    (y1 : G.Adj y h₁) (y2 : G.Adj y h₂) (y3 : ¬G.Adj y h₃) (y5 : ¬G.Adj y h₅) : False :=
  hn.elim y1 h.a12 y2 hz.symm h.a51.symm h.a23 y5 y3 (fun q => z1 q.symm) h.n13
    (fun q => z2 q.symm) (fun q => h.n52 q.symm) z5 z3 (fun q => h.n35 q.symm)

end

theorem c5Dom : C5Dom := by
  intro V _ G hG hc hn h₁ h₂ h₃ h₄ h₅ h v
  by_contra hv
  obtain ⟨z, y, hz, fz, fy⟩ := exists_cut_edge hG
    (fun x => ¬(G.Adj x h₁ ∨ G.Adj x h₂ ∨ G.Adj x h₃ ∨ G.Adj x h₄ ∨ G.Adj x h₅))
    (a := v) (b := h₁) hv (fun q => q (Or.inr (Or.inl h.a12)))
  simp only [not_or] at fz
  obtain ⟨z1, z2, z3, z4, z5⟩ := fz
  rw [not_not] at fy
  have r2 := h.rot
  have r3 := r2.rot
  have r4 := r3.rot
  have r5 := r4.rot
  have s1 := c5_single hc h hz z2 z5
  have s2 := c5_single hc r2 hz z3 z1
  have s3 := c5_single hc r3 hz z4 z2
  have s4 := c5_single hc r4 hz z5 z3
  have s5 := c5_single hc r5 hz z1 z4
  have x1 := c5_cross hc h hz z1 z3 z2
  have x2 := c5_cross hc r2 hz z2 z4 z3
  have x3 := c5_cross hc r3 hz z3 z5 z4
  have x4 := c5_cross hc r4 hz z4 z1 z5
  have x5 := c5_cross hc r5 hz z5 z2 z1
  have p1 := c5_pair hn h hz z1 z2 z3 z5
  have p2 := c5_pair hn r2 hz z2 z3 z4 z1
  have p3 := c5_pair hn r3 hz z3 z4 z5 z2
  have p4 := c5_pair hn r4 hz z4 z5 z1 z3
  have p5 := c5_pair hn r5 hz z5 z1 z2 z4
  by_cases y1 : G.Adj y h₁ <;> by_cases y2 : G.Adj y h₂ <;> by_cases y3 : G.Adj y h₃ <;>
    by_cases y4 : G.Adj y h₄ <;> by_cases y5 : G.Adj y h₅ <;> simp_all

end FHM
