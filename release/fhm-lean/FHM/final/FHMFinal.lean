import FHM.Main
import ProperCircularArc

/-!
# The unconditional theorem

`pcaPositive` : `PCAPositive`, from the third-party library `ProperCircularArc`
(github.com/goombamaui/ProperCircularArcGraphs, commit 9c0f9ab, Apache-2.0, A. Vailaya).  The two
bridge arguments are those of that project's `comparator/Solution.lean`.
-/

set_option linter.deprecated false

noncomputable section

open Finset MvPolynomial

namespace FHM

theorem chromSym_eq_lib {V : Type*} [Fintype V] [DecidableEq V] (N : ℕ) (G : SimpleGraph V) :
    chromSym N G = ProperCircularArc.chromSym N G := by
  classical
  unfold chromSym ProperCircularArc.chromSym
  refine Finset.sum_congr rfl fun κ _ => ?_
  by_cases h : ∀ u v, G.Adj u v → κ u ≠ κ v
  · rw [if_pos h, if_pos (show ProperCircularArc.IsProper G κ from h)]
  · rw [if_neg h, if_neg (show ¬ProperCircularArc.IsProper G κ from h)]

theorem isPCA_to_lib {V : Type*} {G : SimpleGraph V} (hG : IsPCA G) :
    ProperCircularArc.IsPCA G := by
  obtain ⟨s, ℓ, hℓ, hprop, hadj⟩ := hG
  let P : ProperCircularArc.PCAModel V :=
    { s := s
      len := ℓ
      len_nonneg := fun v => (hℓ v).1
      len_lt_one := fun v => (hℓ v).2
      proper := hprop }
  refine ⟨P, ?_⟩
  ext u v
  exact (hadj u v).symm

/-- Every proper circular arc graph is `e`-positive (external theorem). -/
theorem pcaPositive : PCAPositive := by
  intro V _ _ G hG
  obtain ⟨h1, h2⟩ := ProperCircularArc.pca_graph_epositive_infinite G (isPCA_to_lib hG)
  exact ⟨_, h1, fun N => by rw [chromSym_eq_lib]; exact h2 N⟩

/-- The conjecture, from the conditional main theorem. -/
theorem fhm_of_conditionalMain (h : ConditionalMain) (V : Type) [Fintype V] [DecidableEq V]
    (G : SimpleGraph V) (hc : ClawFree G) (hn : NetFree G) : EPositive G :=
  h pcaPositive V G hc hn

/-- **The Foley–Hoàng–Merkel conjecture**: every finite graph with no induced claw and no induced
net is `e`-positive. -/
theorem fhm (V : Type) [Fintype V] [DecidableEq V] (G : SimpleGraph V) (hc : ClawFree G)
    (hn : NetFree G) : EPositive G :=
  fhm_of_conditionalMain conditionalMain V G hc hn

end FHM
