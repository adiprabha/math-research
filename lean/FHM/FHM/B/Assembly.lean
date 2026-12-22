import FHM.B.Reduction
import FHM.B.Structure

/-!
# Part B: the assembly

`conditionalMain_of_components`: the conditional main theorem from the components of
`FHM.B.Components` and Theorem A.
-/

set_option linter.unusedSectionVars false
set_option linter.deprecated false

noncomputable section

open Finset

namespace FHM

/-- The structure theorem, (b) ⇒ (a): a graph of the class is a proper circular arc graph or has a
crossing homogeneous pair of cliques. -/
theorem pca_or_crossing (hF : ForcedClosure) (h4 : C4Stable) (h5 : C5Dom) (hL : LinkingGraph)
    (hP : PathOrCycle) (hM : CompareMixed) (hO : CompareOut) (hB : Between)
    (hC : ClassesToOrder) (hA : OrderToPCA) {V : Type} [Fintype V] {G : SimpleGraph V}
    (H : Cls G) : IsPCA G ∨
      ∃ (A B : Finset V) (a₁ a₂ b₁ b₂ : V), HomPair G A B ∧ Crossing G A B a₁ a₂ b₁ b₂ := by
  by_cases hd : DomC4 G
  · exact Or.inl (isPCA_of_domC4 h4 h5 hL hP hM hO hB hC hA H hd)
  · unfold DomC4 at hd
    push Not at hd
    obtain ⟨c₁, c₂, c₃, c₄, hc, z, hz⟩ := hd
    exact Or.inr (hF V G H c₁ c₂ c₃ c₄ hc ⟨z, hz⟩)

/-- Theorem B: every blow-up of a graph of the class is `e`-positive (induction on the number of
vertices of the base graph, for all blow-ups at once). -/
theorem theoremB (hV : PCAPositive) (hAv : Averaging) (hBl : PCABlow) (hR : ReductionClass)
    (hS : ∀ (V : Type) [Fintype V] (G : SimpleGraph V), Cls G → IsPCA G ∨
      ∃ (A B : Finset V) (a₁ a₂ b₁ b₂ : V), HomPair G A B ∧ Crossing G A B a₁ a₂ b₁ b₂) :
    ∀ (n : ℕ) (V : Type) [Fintype V] (G : SimpleGraph V), Fintype.card V = n → Cls G →
      ∀ (W : Type) [Fintype W] [DecidableEq W] (π : W → V), EPositive (blow G π) := by
  classical
  intro n
  induction n using Nat.strong_induction_on with
  | _ n ih =>
  intro V _ G hn H W _ _ π
  rcases hS V G H with hp | ⟨A, B, a₁, a₂, b₁, b₂, hAB, hc⟩
  · exact hV W _ (hBl V W G π hp)
  -- one reduction step, for the pair whose first member has the smaller blow-up
  have step : ∀ (A B : Finset V) (a₁ a₂ b₁ b₂ : V), HomPair G A B → Crossing G A B a₁ a₂ b₁ b₂ →
      (pre π A).card ≤ (pre π B).card → EPositive (blow G π) := by
    intro A B a₁ a₂ b₁ b₂ hAB hc hle
    obtain ⟨w, hw, -, hsum⟩ := hAv W (blow G π) (pre π A) (pre π B) (hAB.blow π) hle
    refine EPositive.of_sum _ w _ (fun s _ => hw s) (fun s _ => ?_) hsum
    rw [split_blow hAB hc, ← blow_induce G (redSet A B a₁ a₂ b₁) _ (fun x => repl_mem x)]
    exact ih _ (hn ▸ card_redSet_lt hAB hc) _ _ rfl (hR V G A B a₁ a₂ b₁ b₂ H hAB hc) W _
  rcases le_total (pre π A).card (pre π B).card with h | h
  · exact step A B a₁ a₂ b₁ b₂ hAB hc h
  · exact step B A b₁ b₂ a₁ a₂ hAB.symm hc.symm h

/-- Lemma B:lem:mult and Step 1 of the main theorem: the connected case suffices. -/
theorem epositive_of_connected
    (h : ∀ (V : Type) [Fintype V] [DecidableEq V] (G : SimpleGraph V), G.Connected → ClawFree G →
      NetFree G → EPositive G) :
    ∀ (n : ℕ) (V : Type) [Fintype V] [DecidableEq V] (G : SimpleGraph V), Fintype.card V = n →
      ClawFree G → NetFree G → ¬AlphaLeThree G → EPositive G := by
  classical
  -- all graphs, with Theorem A for small independence number
  suffices H : ∀ (n : ℕ) (V : Type) [Fintype V] [DecidableEq V] (G : SimpleGraph V),
      Fintype.card V = n → ClawFree G → NetFree G → EPositive G from
    fun n V _ _ G hn a b _ => H n V G hn a b
  intro n
  induction n using Nat.strong_induction_on with
  | _ n ih =>
  intro V _ _ G hn hc hnet
  by_cases ha : AlphaLeThree G
  · exact theoremA V G hc hnet ha
  by_cases hcon : G.Connected
  · exact h V G hcon hc hnet
  have hne : Nonempty V := by
    by_contra hem
    rw [not_nonempty_iff] at hem
    exact ha fun ⟨f, _⟩ => hem.elim (f 0)
  have hpre : ¬G.Preconnected := fun k => hcon ⟨k⟩
  unfold SimpleGraph.Preconnected at hpre
  push Not at hpre
  obtain ⟨u, v, huv⟩ := hpre
  refine EPositive.of_split (fun x => G.Reachable u x)
    (fun x y hx hy k => hy (hx.trans k.reachable)) ?_ ?_
  · exact EPositive.inst (ih _ (hn ▸ Fintype.card_subtype_lt (x := v) huv) {x // G.Reachable u x} _
      rfl (hc.induce {x | G.Reachable u x}) (hnet.induce {x | G.Reachable u x}))
  · exact EPositive.inst (ih _ (hn ▸ Fintype.card_subtype_lt (x := u) (fun k => k (.refl u)))
      {x // ¬G.Reachable u x} _
      rfl (hc.induce {x | ¬G.Reachable u x}) (hnet.induce {x | ¬G.Reachable u x}))

/-- **The assembly**: the conditional main theorem from the components.  `C4Sides` and
`ForcedClosure` may be proved from the component they follow from. -/
theorem conditionalMain_of_components (hAv : Averaging) (hBl : PCABlow) (hR : ReductionClass)
    (h4 : C4Stable) (h4s : C4Stable → C4Sides) (hF : C4Sides → ForcedClosure) (h5 : C5Dom)
    (hL : LinkingGraph) (hP : PathOrCycle) (hM : CompareMixed) (hO : CompareOut) (hB : Between)
    (hC : ClassesToOrder) (hA : OrderToPCA) : ConditionalMain := by
  classical
  refine conditionalMain_of_alpha_ge_four fun hV V _ _ G hc hn ha => ?_
  refine epositive_of_connected (fun V _ _ G hcon hc hn => ?_) _ V G rfl hc hn ha
  by_cases ha : AlphaLeThree G
  · exact theoremA V G hc hn ha
  · have := theoremB hV hAv hBl hR
      (fun V _ G H => pca_or_crossing (hF (h4s h4)) h4 h5 hL hP hM hO hB hC hA H)
      _ V G rfl ⟨hcon, hc, hn, ha⟩ V id
    rwa [blow_id] at this

end FHM
