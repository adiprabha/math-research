import FHM.B.Reduction

/-!
# Component `ReductionClass` (Lemma B:lem:reduction (b), (c), (d))
-/

set_option linter.unusedSectionVars false

noncomputable section

open Finset

namespace FHM

section
variable {V : Type*} {G : SimpleGraph V} {A B : Finset V} {a₁ a₂ b₁ b₂ : V}

open Classical in
/-- `A ↦ a`, `B ↦ b`, identity elsewhere. -/
def coll (A B : Finset V) (a b : V) (v : V) : V :=
  if v ∈ A then a else if v ∈ B then b else v

theorem coll_mem (a₁ a₂ b₁ : V) {a : V} (ha : a = a₁ ∨ a = a₂) (v : V) :
    coll A B a b₁ v ∈ redSet A B a₁ a₂ b₁ := by
  unfold coll redSet
  split_ifs with h1 h2
  · exact Or.inr (ha.elim Or.inl fun h => Or.inr (Or.inl h))
  · exact Or.inr (Or.inr (Or.inr rfl))
  · exact Or.inl ⟨h1, h2⟩

/-- Step 5: `θ` maps edges to edges or points. -/
theorem coll_adj (h : HomPair G A B) (c : Crossing G A B a₁ a₂ b₁ b₂) {v w : V}
    (hvw : G.Adj v w) :
    coll A B a₁ b₁ v = coll A B a₁ b₁ w ∨ G.Adj (coll A B a₁ b₁ v) (coll A B a₁ b₁ w) := by
  unfold coll
  by_cases vA : v ∈ A <;> by_cases wA : w ∈ A <;> by_cases vB : v ∈ B <;> by_cases wB : w ∈ B <;>
    simp only [vA, vB, wA, wB, ite_true, ite_false, true_or] <;> right
  all_goals first
    | exact c.h11
    | exact c.h11.symm
    | exact hvw
    | exact absurd vB (h.disj _ vA)
    | exact absurd wB (h.disj _ wA)
    | exact (h.homA _ wA wB _ vA _ c.ha₁ hvw.symm).symm
    | exact h.homA _ vA vB _ wA _ c.ha₁ hvw
    | exact (h.homB _ wA wB _ vB _ c.hb₁ hvw.symm).symm
    | exact h.homB _ vA vB _ wB _ c.hb₁ hvw

theorem redSet_connected (h : HomPair G A B) (c : Crossing G A B a₁ a₂ b₁ b₂)
    (hG : G.Connected) : (G.induce (redSet A B a₁ a₂ b₁)).Connected := by
  set H := G.induce (redSet A B a₁ a₂ b₁) with hH
  let θ : V → redSet A B a₁ a₂ b₁ := fun v => ⟨coll A B a₁ b₁ v, coll_mem a₁ a₂ b₁ (Or.inl rfl) v⟩
  have hθ : ∀ v w, G.Reachable v w → H.Reachable (θ v) (θ w) := by
    rintro v w ⟨p⟩
    induction p with
    | nil => exact SimpleGraph.Reachable.refl _
    | cons hadj _ ih =>
      refine SimpleGraph.Reachable.trans ?_ ih
      rcases coll_adj h c hadj with e | e
      · rw [show θ _ = θ _ from Subtype.ext e]
      · exact SimpleGraph.Adj.reachable e
  have hne : a₁ ≠ a₂ := fun e => c.h21 (e ▸ c.h11)
  have b1A : b₁ ∉ A := fun k => h.disj _ k c.hb₁
  have key : ∀ x : redSet A B a₁ a₂ b₁, ∃ v, H.Reachable x (θ v) := by
    rintro ⟨x, hx⟩
    rcases hx with hx | rfl | rfl | rfl
    · refine ⟨x, ?_⟩
      rw [show θ x = ⟨x, Or.inl hx⟩ from Subtype.ext (by simp [θ, coll, hx.1, hx.2])]
    · refine ⟨x, ?_⟩
      rw [show θ x = ⟨x, Or.inr (Or.inl rfl)⟩ from Subtype.ext (by simp [θ, coll, c.ha₁])]
    · refine ⟨a₁, SimpleGraph.Adj.reachable ?_⟩
      show G.Adj x (coll A B a₁ b₁ a₁)
      have := h.cliqueA _ c.ha₂ _ c.ha₁ hne.symm
      simpa [coll, c.ha₁] using this
    · refine ⟨x, ?_⟩
      rw [show θ x = ⟨x, Or.inr (Or.inr (Or.inr rfl))⟩ from
        Subtype.ext (by simp [θ, coll, c.hb₁, b1A])]
  have : Nonempty (redSet A B a₁ a₂ b₁) := ⟨θ a₁⟩
  refine ⟨fun x y => ?_⟩
  obtain ⟨v, hv⟩ := key x
  obtain ⟨w, hw⟩ := key y
  exact hv.trans ((hθ v w (hG.preconnected v w)).trans hw.symm)

/-- Step 4, with `a₂` used for the vertex in `A` in all cases. -/
theorem redSet_alpha (h : HomPair G A B) (c : Crossing G A B a₁ a₂ b₁ b₂)
    (hG : ¬AlphaLeThree G) : ¬AlphaLeThree (G.induce (redSet A B a₁ a₂ b₁)) := by
  unfold AlphaLeThree at hG ⊢
  rw [not_not] at hG ⊢
  obtain ⟨f, hf, hs⟩ := hG
  have a2B := h.disj _ c.ha₂
  have b1A : b₁ ∉ A := fun k => h.disj _ k c.hb₁
  have oneA : ∀ i j, f i ∈ A → f j ∈ A → i = j := fun i j hi hj => by
    by_contra hij
    exact hs i j (h.cliqueA _ hi _ hj (hf.ne hij))
  have oneB : ∀ i j, f i ∈ B → f j ∈ B → i = j := fun i j hi hj => by
    by_contra hij
    exact hs i j (h.cliqueB _ hi _ hj (hf.ne hij))
  have key : ∀ i j, i ≠ j → coll A B a₂ b₁ (f i) ≠ coll A B a₂ b₁ (f j) ∧
      ¬G.Adj (coll A B a₂ b₁ (f i)) (coll A B a₂ b₁ (f j)) := by
    intro i j hij
    have hA := fun p q => hij (oneA i j p q)
    have hB := fun p q => hij (oneB i j p q)
    have hne := hf.ne hij
    have hn := hs i j
    unfold coll
    by_cases vA : f i ∈ A <;> by_cases wA : f j ∈ A <;> by_cases vB : f i ∈ B <;>
      by_cases wB : f j ∈ B <;> simp only [vA, vB, wA, wB, ite_true, ite_false] <;>
      first
      | exact absurd wA (hA vA)
      | exact absurd wB (hB vB)
      | exact absurd vB (h.disj _ vA)
      | exact absurd wB (h.disj _ wA)
      | exact ⟨hne, hn⟩
      | exact ⟨fun e => a2B (e ▸ c.hb₁), c.h21⟩
      | exact ⟨fun e => a2B (e ▸ c.hb₁), fun k => c.h21 k.symm⟩
      | exact ⟨fun e => wA (e ▸ c.ha₂), fun k => hn (h.homA _ wA wB _ c.ha₂ _ vA k.symm).symm⟩
      | exact ⟨fun e => vA (e ▸ c.ha₂), fun k => hn (h.homA _ vA vB _ c.ha₂ _ wA k)⟩
      | exact ⟨fun e => wB (e ▸ c.hb₁), fun k => hn (h.homB _ wA wB _ c.hb₁ _ vB k.symm).symm⟩
      | exact ⟨fun e => vB (e ▸ c.hb₁), fun k => hn (h.homB _ vA vB _ c.hb₁ _ wB k)⟩
  refine ⟨fun i => ⟨coll A B a₂ b₁ (f i), coll_mem a₁ a₂ b₁ (Or.inr rfl) _⟩, ?_, ?_⟩
  · intro i j e
    by_contra hij
    exact (key i j hij).1 (congrArg Subtype.val e)
  · intro i j e
    by_cases hij : i = j
    · subst hij; exact e.ne rfl
    · exact (key i j hij).2 e

end

theorem reductionClass : ReductionClass := fun _ _ _ _ _ _ _ _ _ hG h c =>
  ⟨redSet_connected h c hG.conn, hG.claw.induce _, hG.net.induce _, redSet_alpha h c hG.alpha⟩

end FHM

#print axioms FHM.reductionClass
