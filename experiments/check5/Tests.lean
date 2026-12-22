import TheoremA.Main
import TheoremA.Sanity
/-! check 5: independent tests of the definitions in TheoremA/Statement.lean -/
open MvPolynomial Finset
namespace Check5
open FHM

/-! ### The hypotheses are the textbook ones -/
theorem hasInduced_iff {W V : Type*} (H : SimpleGraph W) (G : SimpleGraph V) :
    HasInduced H G ↔ ∃ S : Set V, Nonempty (H ≃g G.induce S) := by
  constructor
  · rintro ⟨f, hf, h⟩
    refine ⟨Set.range f, ⟨⟨Equiv.ofInjective f hf, ?_⟩⟩⟩
    intro a b
    simpa using (h a b).symm
  · rintro ⟨S, ⟨e⟩⟩
    refine ⟨fun w => (e w : V), fun a b hab => e.injective (Subtype.ext hab), fun i j => ?_⟩
    exact (e.map_rel_iff (a := i) (b := j)).symm

theorem hasInduced_iff_mathlib {W V : Type*} (H : SimpleGraph W) (G : SimpleGraph V) :
    HasInduced H G ↔ H.IsIndContained G := by
  constructor
  · rintro ⟨f, hf, h⟩; exact ⟨⟨⟨f, hf⟩, fun {a b} => (h a b).symm⟩⟩
  · rintro ⟨e⟩; exact ⟨e, e.injective, fun i j => e.map_rel_iff.symm⟩

theorem alpha_iff_indepNum {V : Type*} [Fintype V] (G : SimpleGraph V) :
    AlphaLeThree G ↔ G.indepNum ≤ 3 := by
  classical
  constructor
  · intro h
    by_contra hc
    obtain ⟨S, hS⟩ := G.exists_isNIndepSet_indepNum
    obtain ⟨T, hT, hT4⟩ := Finset.exists_subset_card_eq (show 4 ≤ S.card by rw [hS.card_eq]; omega)
    let e := (T.equivFinOfCardEq hT4).symm
    refine h ⟨fun i => (e i : V), fun i j hij => e.injective (Subtype.ext hij), fun i j hadj => ?_⟩
    exact hS.isIndepSet (hT (e i).2) (hT (e j).2) hadj.ne hadj
  · rintro h ⟨f, hf, hi⟩
    have h1 : G.IsIndepSet (univ.image f : Finset V) := by
      intro a ha b hb _
      simp only [coe_image, coe_univ, Set.image_univ, Set.mem_range] at ha hb
      obtain ⟨i, rfl⟩ := ha; obtain ⟨j, rfl⟩ := hb; exact hi i j
    have := h1.card_le_indepNum
    rw [Finset.card_image_of_injective _ hf] at this
    simp at this; omega

/-- the complete edge lists: 3 edges in the claw, 6 in the net -/
theorem claw_edges : (univ.filter fun p : Fin 4 × Fin 4 => claw.Adj p.1 p.2) =
    {(0,1),(1,0),(0,2),(2,0),(0,3),(3,0)} := by decide
theorem net_edges : (univ.filter fun p : Fin 6 × Fin 6 => net.Adj p.1 p.2) =
    {(0,1),(1,0),(1,2),(2,1),(0,2),(2,0),(0,3),(3,0),(1,4),(4,1),(2,5),(5,2)} := by decide

/-! ### the class is not empty / not everything -/
def P3 : SimpleGraph (Fin 3) := SimpleGraph.fromRel fun i j => i.val + 1 = j.val
def C5 : SimpleGraph (Fin 5) := SimpleGraph.fromRel fun i j => j = i + 1
instance : DecidableRel P3.Adj := fun i j => by unfold P3; infer_instance
instance : DecidableRel C5.Adj := fun i j => by unfold C5; infer_instance

theorem small {n : ℕ} (G : SimpleGraph (Fin n)) (hn : n ≤ 3) :
    ClawFree G ∧ NetFree G ∧ AlphaLeThree G := by
  refine ⟨?_, ?_, ?_⟩ <;>
  · rintro ⟨f, hf, -⟩; have := Fintype.card_le_of_injective f hf; simp at this; omega
theorem P3_ok : ClawFree P3 ∧ NetFree P3 ∧ AlphaLeThree P3 := small _ (by norm_num)
theorem empty_ok : ClawFree (⊥ : SimpleGraph (Fin 0)) ∧ NetFree (⊥ : SimpleGraph (Fin 0)) ∧
    AlphaLeThree (⊥ : SimpleGraph (Fin 0)) := small _ (by norm_num)
theorem twoK1_ok : ClawFree (⊥ : SimpleGraph (Fin 2)) ∧ NetFree (⊥ : SimpleGraph (Fin 2)) ∧
    AlphaLeThree (⊥ : SimpleGraph (Fin 2)) := small _ (by norm_num)
theorem C5_ok : ClawFree C5 ∧ NetFree C5 ∧ AlphaLeThree C5 := by
  refine ⟨?_, ?_, ?_⟩
  · rintro ⟨f, hf, h⟩
    have key : ∀ a b c d : Fin 5, ¬(C5.Adj a b ∧ C5.Adj a c ∧ C5.Adj a d ∧
        b ≠ c ∧ b ≠ d ∧ c ≠ d) := by decide
    exact key (f 0) (f 1) (f 2) (f 3) ⟨(h 0 1).1 (by decide), (h 0 2).1 (by decide),
      (h 0 3).1 (by decide), hf.ne (by decide), hf.ne (by decide), hf.ne (by decide)⟩
  · rintro ⟨f, hf, -⟩; have := Fintype.card_le_of_injective f hf; simp at this
  · rintro ⟨f, hf, h⟩
    have key : ∀ a b c : Fin 5, ¬(a ≠ b ∧ a ≠ c ∧ b ≠ c ∧
        ¬C5.Adj a b ∧ ¬C5.Adj a c ∧ ¬C5.Adj b c) := by decide
    exact key (f 0) (f 1) (f 2) ⟨hf.ne (by decide), hf.ne (by decide), hf.ne (by decide),
      h _ _, h _ _, h _ _⟩
theorem edgeless4_not : ¬AlphaLeThree (⊥ : SimpleGraph (Fin 4)) := fun h =>
  h ⟨id, Function.injective_id, by simp⟩
/-- the hypotheses really exclude: claw and net -/
theorem claw_net_excluded : ¬ClawFree claw ∧ ¬NetFree net :=
  ⟨claw_not_clawFree, net_not_netFree⟩

theorem C5_epos : EPositive C5 := theoremA _ _ C5_ok.1 C5_ok.2.1 C5_ok.2.2

/-! ### chromSym on tiny graphs, and P exhibited by hand (without theoremA) -/
theorem chrom_edge : chromSym 2 (⊤ : SimpleGraph (Fin 2)) = 2 * X 0 * X 1 := by
  classical
  unfold chromSym
  rw [Fintype.sum_eq_add (![0, 1] : Fin 2 → Fin 2) ![1, 0] (by decide)]
  · rw [if_pos (by decide), if_pos (by decide)]; simp [Fin.prod_univ_two]; ring
  · rintro κ ⟨h1, h2⟩
    rw [if_neg]; intro h
    have := h 0 1 (by simp)
    revert h1 h2 this; clear h; revert κ; decide
theorem chrom_2K1 : chromSym 2 (⊥ : SimpleGraph (Fin 2)) = (X 0 + X 1) ^ 2 := by
  unfold chromSym
  simp only [SimpleGraph.bot_adj, false_imp_iff, implies_true, if_true]
  rw [← (Fin.consEquiv fun _ : Fin 2 => Fin 2).sum_comp, Fintype.sum_prod_type]
  simp only [Fin.sum_univ_two, Fin.prod_univ_two]
  have : ∀ (a : Fin 2) (g : Fin 1 → Fin 2), (Fin.consEquiv fun _ : Fin 2 => Fin 2) (a, g) 1 = g 0 :=
    fun _ _ => rfl
  have h0 : ∀ (a : Fin 2) (g : Fin 1 → Fin 2), (Fin.consEquiv fun _ : Fin 2 => Fin 2) (a, g) 0 = a :=
    fun _ _ => rfl
  simp only [this, h0]
  have h : ∀ F : Fin 2 → MvPolynomial (Fin 2) ℚ, ∑ g : Fin 1 → Fin 2, F (g 0) = F 0 + F 1 := by
    intro F
    rw [← Fin.sum_univ_two]; exact (Equiv.funUnique (Fin 1) (Fin 2)).sum_comp F
  rw [h fun i => X 0 * X i, h fun i => X 1 * X i]; ring
theorem chrom_empty (N : ℕ) : chromSym N (⊥ : SimpleGraph (Fin 0)) = 1 := by simp [chromSym]

theorem epos_K1 : EPositive (⊥ : SimpleGraph (Fin 1)) := by
  classical
  refine ⟨X 0, fun d => by rw [coeff_X]; split_ifs <;> norm_num, fun N => ?_⟩
  rw [aeval_X, zero_add, esymm_one]
  unfold chromSym
  simp only [SimpleGraph.bot_adj, false_imp_iff, implies_true, if_true, Finset.univ_unique,
    Finset.prod_singleton]
  exact ((Equiv.funUnique (Fin 1) (Fin N)).sum_comp (fun i => (X i : MvPolynomial (Fin N) ℚ))).symm
theorem epos_empty : EPositive (⊥ : SimpleGraph (Fin 0)) := by
  classical
  exact ⟨1, fun d => by rw [coeff_one]; split_ifs <;> norm_num, fun N => by rw [chrom_empty, map_one]⟩

/-- the definition of `chromSym` does not depend on the instances -/
theorem chromSym_inst {V : Type*} (i i' : Fintype V) (j j' : DecidableEq V) (N : ℕ)
    (G : SimpleGraph V) : @chromSym V i j N G = @chromSym V i' j' N G := by
  obtain rfl := Subsingleton.elim i i'
  obtain rfl := Subsingleton.elim j j'
  rfl
/-- universe 0 and instances are no restriction -/
theorem any_universe {V : Type*} [Finite V] (G : SimpleGraph V) (h1 : ¬claw.IsIndContained G)
    (h2 : ¬net.IsIndContained G) (h3 : G.indepNum ≤ 3) :
    letI := Fintype.ofFinite V; letI := Classical.decEq V; EPositive G := by
  letI := Fintype.ofFinite V; letI := Classical.decEq V
  exact epositive_of_alpha_le_three G (mt (hasInduced_iff_mathlib _ _).1 h1)
    (mt (hasInduced_iff_mathlib _ _).1 h2) ((alpha_iff_indepNum G).2 h3)
/-- `theoremA` has literally the expected type -/
example : ∀ (V : Type) [Fintype V] [DecidableEq V] (G : SimpleGraph V),
    (¬∃ f : Fin 4 → V, Function.Injective f ∧ ∀ i j, claw.Adj i j ↔ G.Adj (f i) (f j)) →
    (¬∃ f : Fin 6 → V, Function.Injective f ∧ ∀ i j, net.Adj i j ↔ G.Adj (f i) (f j)) →
    (¬∃ f : Fin 4 → V, Function.Injective f ∧ ∀ i j, ¬G.Adj (f i) (f j)) →
    ∃ P : MvPolynomial ℕ ℚ, (∀ d : ℕ →₀ ℕ, 0 ≤ P.coeff d) ∧ ∀ N : ℕ,
      aeval (fun j : ℕ => esymm (Fin N) ℚ (j + 1)) P = chromSym N G := theoremA
end Check5
#print axioms Check5.hasInduced_iff
#print axioms Check5.alpha_iff_indepNum
#print axioms Check5.C5_epos
#print axioms Check5.chrom_edge
#print axioms Check5.epos_K1
#print axioms Check5.any_universe
#print axioms FHM.chk8_true
#print axioms FHM.net_not_epositive
