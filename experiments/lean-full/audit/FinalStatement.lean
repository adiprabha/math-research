import FHMFinal
import TheoremA.Sanity
import Bridge5
import DefTests
/-! Audit: the conjecture in the manuscript's wording, from `FHM.fhm`. -/
open Finset
namespace AuditFHM
open FHM Check5

open Classical in
/-- `fhm` with every project definition of the statement unfolded (checked by `:=`). -/
theorem fhm_unfolded : ∀ (V : Type) [Fintype V] [DecidableEq V] (G : SimpleGraph V),
    (¬∃ f : Fin 4 → V, Function.Injective f ∧ ∀ i j,
      (i ≠ j ∧ ((i, j) ∈ [((0 : Fin 4), (1 : Fin 4)), (0, 2), (0, 3)] ∨
        (j, i) ∈ [((0 : Fin 4), (1 : Fin 4)), (0, 2), (0, 3)])) ↔ G.Adj (f i) (f j)) →
    (¬∃ f : Fin 6 → V, Function.Injective f ∧ ∀ i j,
      (i ≠ j ∧ ((i, j) ∈ [((0 : Fin 6), (1 : Fin 6)), (1, 2), (0, 2), (0, 3), (1, 4), (2, 5)] ∨
        (j, i) ∈ [((0 : Fin 6), (1 : Fin 6)), (1, 2), (0, 2), (0, 3), (1, 4), (2, 5)])) ↔
          G.Adj (f i) (f j)) →
    ∃ P : MvPolynomial ℕ ℚ, (∀ d : ℕ →₀ ℕ, 0 ≤ P.coeff d) ∧ ∀ N : ℕ,
      MvPolynomial.aeval (fun j : ℕ => MvPolynomial.esymm (Fin N) ℚ (j + 1)) P =
        ∑ κ : V → Fin N, if ∀ u v, G.Adj u v → κ u ≠ κ v then ∏ v, MvPolynomial.X (κ v) else 0 := fhm

/-- only finitely many colourings have a given monomial, so `Nat.card` in `XG` is a true count -/
theorem XG_finite {V : Type*} [Fintype V] (G : SimpleGraph V) (d : ℕ →₀ ℕ) :
    Finite {κ : V → ℕ // (∀ u v, G.Adj u v → κ u ≠ κ v) ∧ ∑ v, Finsupp.single (κ v) 1 = d} := by
  classical
  refine Finite.of_injective (β := V → d.support) (fun κ v => ⟨κ.1 v, ?_⟩) ?_
  · rw [Finsupp.mem_support_iff]
    intro h
    have h2 := DFunLike.congr_fun κ.2.2 (κ.1 v)
    rw [h, Finsupp.finset_sum_apply] at h2
    have := Finset.sum_eq_zero_iff.1 h2 v (mem_univ v)
    simp at this
  · intro κ κ' h
    apply Subtype.ext; funext v
    exact congrArg Subtype.val (congrFun h v)

/-- converse of the bridge: the two notions of `e`-positivity are equivalent -/
theorem epositive_iff {V : Type*} [Fintype V] [DecidableEq V] (G : SimpleGraph V) :
    EPositive G ↔ ∃ c, IsExpansion G c ∧ ∀ l, 0 ≤ c l := by
  classical
  refine ⟨exists_expansion, ?_⟩
  rintro ⟨c, hc, h0⟩
  refine ⟨∑ l, MvPolynomial.monomial (expo l) (c l), fun d => ?_, fun N => ?_⟩
  · rw [MvPolynomial.coeff_sum]
    refine Finset.sum_nonneg fun l _ => ?_
    rw [MvPolynomial.coeff_monomial]; split_ifs
    · exact h0 l
    · exact le_rfl
  · rw [(expansion_iff G c).1 hc N, map_sum]
    refine Finset.sum_congr rfl fun l _ => ?_
    rw [MvPolynomial.aeval_monomial, ← ev_expo, Algebra.smul_def]; rfl

theorem chromSym_iso {V W : Type*} [Fintype V] [DecidableEq V] [Fintype W] [DecidableEq W]
    {G : SimpleGraph V} {H : SimpleGraph W} (e : G ≃g H) (N : ℕ) : chromSym N G = chromSym N H := by
  classical
  unfold chromSym
  have k : ∀ v, e.symm (e v) = v := e.toEquiv.symm_apply_apply
  refine Fintype.sum_equiv (e.toEquiv.arrowCongr (Equiv.refl _)) _ _ fun κ => ?_
  refine if_congr ?_ ?_ rfl
  · constructor
    · intro h u v huv
      exact h _ _ (e.symm.map_rel_iff.2 huv)
    · intro h u v huv
      have := h _ _ (e.map_rel_iff.2 huv)
      change κ (e.symm (e u)) ≠ κ (e.symm (e v)) at this
      rwa [k, k] at this
  · exact Fintype.prod_equiv e.toEquiv _ _ fun v => by
      change MvPolynomial.X (κ v) = MvPolynomial.X (κ (e.symm (e v)))
      rw [k]

/-- **The conjecture in textbook terms**: finite vertex set in any universe, Mathlib's
`K_{1,3}` and induced containment, coefficients in the elementary basis. -/
theorem fhm_textbook {V : Type*} [Fintype V] (G : SimpleGraph V)
    (h1 : ¬(completeBipartiteGraph (Fin 1) (Fin 3)).IsIndContained G)
    (h2 : ¬net.IsIndContained G) :
    (∃! c, IsExpansion G c) ∧ ∀ c, IsExpansion G c → ∀ l, 0 ≤ c l := by
  classical
  let e : G ≃g G.map (Fintype.equivFin V).toEmbedding := SimpleGraph.Iso.map _ G
  refine bridge ?_
  have c1 : ClawFree (G.map (Fintype.equivFin V).toEmbedding) := by
    intro h
    obtain ⟨i⟩ := claw_iso_K13
    obtain ⟨g⟩ := (hasInduced_iff_mathlib _ _).1 h
    exact h1 ⟨(e.symm.toEmbedding.comp g).comp i.toEmbedding⟩
  have c2 : NetFree (G.map (Fintype.equivFin V).toEmbedding) := by
    intro h
    obtain ⟨g⟩ := (hasInduced_iff_mathlib _ _).1 h
    exact h2 ⟨e.symm.toEmbedding.comp g⟩
  obtain ⟨P, hP, hN⟩ := fhm _ _ c1 c2
  exact ⟨P, hP, fun N => (hN N).trans (chromSym_iso e N).symm⟩

/-- The manuscript's wording (`G[S]` isomorphic to claw / net). -/
theorem fhm_manuscript {V : Type*} [Fintype V] (G : SimpleGraph V)
    (h1 : ¬∃ S : Set V, Nonempty (claw ≃g G.induce S))
    (h2 : ¬∃ S : Set V, Nonempty (net ≃g G.induce S)) :
    (∃! c, IsExpansion G c) ∧ ∀ c, IsExpansion G c → ∀ l, 0 ≤ c l := by
  refine fhm_textbook G (fun ⟨g⟩ => h1 ?_) (fun h => h2 ?_)
  · obtain ⟨i⟩ := claw_iso_K13
    exact (hasInduced_iff_set _ _).1 ((hasInduced_iff_mathlib _ _).2 ⟨g.comp i.symm.toEmbedding⟩)
  · exact (hasInduced_iff_set _ _).1 ((hasInduced_iff_mathlib _ _).2 h)

/-- both hypotheses of `fhm` are needed -/
theorem hyps_used :
    (¬∀ (V : Type) [Fintype V] [DecidableEq V] (G : SimpleGraph V), NetFree G → EPositive G) ∧
    (¬∀ (V : Type) [Fintype V] [DecidableEq V] (G : SimpleGraph V), ClawFree G → EPositive G) :=
  ⟨fun h => claw_not_epositive (h _ claw claw_other.1), fun h => net_not_epositive (h _ net net_other.1)⟩

/-- With one pendant edge of the net removed the statement would be FALSE (the net refutes it). -/
theorem weak_net_false : ¬∀ (V : Type) [Fintype V] [DecidableEq V] (G : SimpleGraph V), ClawFree G →
    ¬HasInduced (mk 6 [(0,1),(1,2),(0,2),(0,3),(1,4)]) G → EPositive G := by
  refine fun h => net_not_epositive (h _ net net_other.1 ?_)
  rintro ⟨f, hf, e⟩
  obtain ⟨y, hy⟩ : ∃ y, net.Adj (f 5) y := by
    have : ∀ x, ∃ y, net.Adj x y := by decide
    exact this _
  obtain ⟨i, rfl⟩ := Finite.injective_iff_surjective.mp hf y
  have : ∀ i, ¬(mk 6 [(0,1),(1,2),(0,2),(0,3),(1,4)]).Adj 5 i := by unfold mk; decide
  exact this i ((e 5 i).2 hy)

theorem C8_epos : EPositive C8 := fhm _ _ C8_ok.1 C8_ok.2
theorem P7_epos : EPositive P7 := fhm _ _ P7_ok.1 P7_ok.2
end AuditFHM
#check @AuditFHM.fhm_textbook
#check @AuditFHM.fhm_manuscript
#print axioms AuditFHM.fhm_unfolded
#print axioms AuditFHM.XG_finite
#print axioms AuditFHM.epositive_iff
#print axioms AuditFHM.fhm_textbook
#print axioms AuditFHM.fhm_manuscript
#print axioms AuditFHM.hyps_used
#print axioms AuditFHM.C8_epos
#print axioms AuditFHM.weak_net_false
#print AddMonoidAlgebra.coeff
#print MvPolynomial.esymm
#print MvPolynomial
#check @MvPolynomial.aeval_X
