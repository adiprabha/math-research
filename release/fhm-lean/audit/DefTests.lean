import TheoremA.Main
import TheoremA.Sanity
/-! Audit: the definitions in TheoremA/Statement.lean are the textbook ones. No use of `fhm`. -/
open MvPolynomial Finset
namespace AuditFHM
open FHM

theorem claw_edges : (univ.filter fun p : Fin 4 × Fin 4 => p.1 < p.2 ∧ claw.Adj p.1 p.2) =
    {(0,1),(0,2),(0,3)} := by decide
theorem net_edges : (univ.filter fun p : Fin 6 × Fin 6 => p.1 < p.2 ∧ net.Adj p.1 p.2) =
    {(0,1),(0,2),(1,2),(0,3),(1,4),(2,5)} := by decide

/-- the claw is Mathlib's `K_{1,3}` -/
theorem claw_iso_K13 : Nonempty (completeBipartiteGraph (Fin 1) (Fin 3) ≃g claw) := by
  refine ⟨⟨finSumFinEquiv, ?_⟩⟩
  rintro (a | a) (b | b) <;> fin_cases a <;> fin_cases b <;>
    simp [claw_adj_iff, completeBipartiteGraph] <;> decide

/-- `HasInduced` is Mathlib's `IsIndContained` -/
theorem hasInduced_iff_mathlib {W V : Type*} (H : SimpleGraph W) (G : SimpleGraph V) :
    HasInduced H G ↔ H.IsIndContained G := by
  constructor
  · rintro ⟨f, hf, h⟩; exact ⟨⟨⟨f, hf⟩, fun {a b} => (h a b).symm⟩⟩
  · rintro ⟨e⟩; exact ⟨e, e.injective, fun i j => e.map_rel_iff.symm⟩

/-- ... and the manuscript's "isomorphic to `G[S]` for some `S`" -/
theorem hasInduced_iff_set {W V : Type*} (H : SimpleGraph W) (G : SimpleGraph V) :
    HasInduced H G ↔ ∃ S : Set V, Nonempty (H ≃g G.induce S) := by
  constructor
  · rintro ⟨f, hf, h⟩
    refine ⟨Set.range f, ⟨⟨Equiv.ofInjective f hf, ?_⟩⟩⟩
    intro a b
    simpa using (h a b).symm
  · rintro ⟨S, ⟨e⟩⟩
    refine ⟨fun w => (e w : V), fun a b hab => e.injective (Subtype.ext hab), fun i j => ?_⟩
    exact (e.map_rel_iff (a := i) (b := j)).symm

/-- four vertices spanning a claw make `ClawFree` false -/
theorem rejects {V : Type*} (G : SimpleGraph V) (c x y z : V) (h1 : G.Adj c x) (h2 : G.Adj c y)
    (h3 : G.Adj c z) (n1 : ¬G.Adj x y) (n2 : ¬G.Adj x z) (n3 : ¬G.Adj y z) (d1 : x ≠ y)
    (d2 : x ≠ z) (d3 : y ≠ z) : ¬ClawFree G := by
  refine fun h => h ⟨![c, x, y, z], ?_, ?_⟩
  · intro i j; fin_cases i <;> fin_cases j <;>
      simp [h1.ne, h2.ne, h3.ne, h1.ne', h2.ne', h3.ne', d1, d2, d3, d1.symm, d2.symm, d3.symm]
  · intro i j
    fin_cases i <;> fin_cases j <;>
      simp [claw_adj_iff, h1, h2, h3, h1.symm, h2.symm, h3.symm, n1, n2, n3,
        mt SimpleGraph.Adj.symm n1, mt SimpleGraph.Adj.symm n2, mt SimpleGraph.Adj.symm n3]

/-! ### small graphs -/
theorem clawFree_of {V : Type*} {G : SimpleGraph V}
    (h : ∀ c x, G.Adj c x → ∀ y, G.Adj c y → x ≠ y → ¬G.Adj x y → ∀ z, G.Adj c z → x ≠ z → y ≠ z →
      ¬G.Adj x z → G.Adj y z) : ClawFree G := by
  rintro ⟨f, hf, e⟩
  have n : ∀ i j, ¬claw.Adj i j → ¬G.Adj (f i) (f j) := fun i j k l => k ((e i j).2 l)
  exact n 2 3 (by decide) (h (f 0) (f 1) ((e _ _).1 (by decide)) (f 2) ((e _ _).1 (by decide))
    (hf.ne (by decide)) (n _ _ (by decide)) (f 3) ((e _ _).1 (by decide)) (hf.ne (by decide))
    (hf.ne (by decide)) (n _ _ (by decide)))
theorem netFree_of {V : Type*} {G : SimpleGraph V}
    (h : ∀ a b, G.Adj a b → ∀ c, G.Adj b c → G.Adj a c → ∀ x, G.Adj a x → ¬G.Adj b x → ¬G.Adj c x →
      ∀ y, G.Adj b y → ¬G.Adj a y → ¬G.Adj c y → ¬G.Adj x y → ∀ z, G.Adj c z → ¬G.Adj a z →
      ¬G.Adj b z → ¬G.Adj x z → G.Adj y z) : NetFree G := by
  rintro ⟨f, -, e⟩
  have p : ∀ i j, net.Adj i j → G.Adj (f i) (f j) := fun i j k => (e i j).1 k
  have n : ∀ i j, ¬net.Adj i j → ¬G.Adj (f i) (f j) := fun i j k l => k ((e i j).2 l)
  exact n 4 5 (by decide) (h (f 0) (f 1) (p _ _ (by decide)) (f 2) (p _ _ (by decide))
    (p _ _ (by decide)) (f 3) (p _ _ (by decide)) (n _ _ (by decide)) (n _ _ (by decide))
    (f 4) (p _ _ (by decide)) (n _ _ (by decide)) (n _ _ (by decide)) (n _ _ (by decide))
    (f 5) (p _ _ (by decide)) (n _ _ (by decide)) (n _ _ (by decide)) (n _ _ (by decide)))

abbrev mk (n : ℕ) (l : List (Fin n × Fin n)) : SimpleGraph (Fin n) :=
  SimpleGraph.fromRel fun i j => (i, j) ∈ l
def P4 := mk 4 [(0,1),(1,2),(2,3)]
def C5 := mk 5 [(0,1),(1,2),(2,3),(3,4),(4,0)]
def P7 := mk 7 [(0,1),(1,2),(2,3),(3,4),(4,5),(5,6)]
def C8 := mk 8 [(0,1),(1,2),(2,3),(3,4),(4,5),(5,6),(6,7),(7,0)]
def bull := mk 5 [(0,1),(1,2),(0,2),(0,3),(1,4)]
def sun3 := mk 6 [(0,1),(1,2),(0,2),(3,0),(3,1),(4,1),(4,2),(5,0),(5,2)]
instance : DecidableRel P4.Adj := fun i j => by unfold P4; infer_instance
instance : DecidableRel C5.Adj := fun i j => by unfold C5; infer_instance
instance : DecidableRel P7.Adj := fun i j => by unfold P7; infer_instance
instance : DecidableRel C8.Adj := fun i j => by unfold C8; infer_instance
instance : DecidableRel bull.Adj := fun i j => by unfold bull; infer_instance
instance : DecidableRel sun3.Adj := fun i j => by unfold sun3; infer_instance

set_option synthInstance.maxHeartbeats 1000000
set_option synthInstance.maxSize 4096
theorem P4_ok : ClawFree P4 ∧ NetFree P4 :=
  ⟨clawFree_of (by decide +kernel), netFree_of (by decide +kernel)⟩
theorem C5_ok : ClawFree C5 ∧ NetFree C5 :=
  ⟨clawFree_of (by decide +kernel), netFree_of (by decide +kernel)⟩
theorem P7_ok : ClawFree P7 ∧ NetFree P7 :=
  ⟨clawFree_of (by decide +kernel), netFree_of (by decide +kernel)⟩
theorem C8_ok : ClawFree C8 ∧ NetFree C8 :=
  ⟨clawFree_of (by decide +kernel), netFree_of (by decide +kernel)⟩
theorem bull_ok : ClawFree bull ∧ NetFree bull :=
  ⟨clawFree_of (by decide +kernel), netFree_of (by decide +kernel)⟩
theorem sun3_ok : ClawFree sun3 ∧ NetFree sun3 :=
  ⟨clawFree_of (by decide +kernel), netFree_of (by decide +kernel)⟩
theorem K4_ok : ClawFree (⊤ : SimpleGraph (Fin 4)) ∧ NetFree (⊤ : SimpleGraph (Fin 4)) :=
  ⟨clawFree_of (by decide +kernel), netFree_of (by decide +kernel)⟩
theorem edgeless_ok (n : ℕ) : ClawFree (⊥ : SimpleGraph (Fin n)) ∧ NetFree (⊥ : SimpleGraph (Fin n)) :=
  ⟨clawFree_of (by simp), netFree_of (by simp)⟩
/-- P7, C8, 4K1 have independence number at least 4, so they are outside Theorem A -/
theorem big_alpha : ¬AlphaLeThree P7 ∧ ¬AlphaLeThree C8 ∧ ¬AlphaLeThree (⊥ : SimpleGraph (Fin 4)) :=
  ⟨fun h => h ⟨![0,2,4,6], by decide, by decide⟩, fun h => h ⟨![0,2,4,6], by decide, by decide⟩,
   fun h => h ⟨id, Function.injective_id, by simp⟩⟩

/-- the complement of the 3-sun IS the net, hence is rejected -/
theorem sun3_compl : HasInduced net sun3ᶜ :=
  ⟨![3, 4, 5, 2, 0, 1], by decide, by decide +kernel⟩
theorem sun3_compl_rejected : ¬NetFree sun3ᶜ := fun h => h sun3_compl

theorem epos_K1 : EPositive (⊥ : SimpleGraph (Fin 1)) := by
  classical
  refine ⟨X 0, fun d => by rw [coeff_X]; split_ifs <;> norm_num, fun N => ?_⟩
  rw [aeval_X, zero_add, esymm_one]
  unfold chromSym
  simp only [SimpleGraph.bot_adj, false_imp_iff, implies_true, if_true, Finset.univ_unique,
    Finset.prod_singleton]
  exact ((Equiv.funUnique (Fin 1) (Fin N)).sum_comp (fun i => (X i : MvPolynomial (Fin N) ℚ))).symm

theorem chromSym_inst {V : Type*} (i i' : Fintype V) (j j' : DecidableEq V) (N : ℕ)
    (G : SimpleGraph V) : @chromSym V i j N G = @chromSym V i' j' N G := by
  obtain rfl := Subsingleton.elim i i'
  obtain rfl := Subsingleton.elim j j'
  rfl
end AuditFHM
#print axioms AuditFHM.claw_iso_K13
#print axioms AuditFHM.hasInduced_iff_mathlib
#print axioms AuditFHM.hasInduced_iff_set
#print axioms AuditFHM.rejects
#print axioms AuditFHM.C8_ok
#print axioms AuditFHM.sun3_ok
#print axioms AuditFHM.sun3_compl_rejected
#print axioms AuditFHM.big_alpha
#print axioms AuditFHM.epos_K1
#print axioms FHM.claw_not_epositive
#print axioms FHM.net_not_epositive
