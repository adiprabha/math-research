import FHM.B.Components

/-!
# Part B: closure properties of `EPositive`, the reduction step, disjoint unions

Proved here (no component is assumed): nonnegative combinations, blow-up bookkeeping
(Lemma B:lem:reduction (a), (e) Steps 6 and 7), and multiplicativity over disjoint unions
(Lemma B:lem:mult).
-/

set_option linter.unusedSectionVars false
set_option linter.deprecated false

noncomputable section

open Finset MvPolynomial

namespace FHM

/-! ## Closure of `EPositive` -/

/-- `EPositive` does not depend on the chosen instances. -/
theorem EPositive.inst {V : Type*} {i₁ i₂ : Fintype V} {d₁ d₂ : DecidableEq V} {G : SimpleGraph V}
    (h : @EPositive V i₁ d₁ G) : @EPositive V i₂ d₂ G := by
  cases Subsingleton.elim i₁ i₂
  cases Subsingleton.elim d₁ d₂
  exact h

/-- Nonnegative combinations. -/
theorem EPositive.of_sum {V ι : Type*} [Fintype V] [DecidableEq V] {G : SimpleGraph V}
    (t : Finset ι) (w : ι → ℚ) (H : ι → SimpleGraph V) (hw : ∀ i ∈ t, 0 ≤ w i)
    (hH : ∀ i ∈ t, EPositive (H i))
    (h : ∀ N, chromSym N G = ∑ i ∈ t, w i • chromSym N (H i)) : EPositive G := by
  classical
  choose! P hP hP' using hH
  refine ⟨∑ i ∈ t, w i • P i, fun d => ?_, fun N => ?_⟩
  · rw [coeff_sum]
    refine Finset.sum_nonneg fun i hi => ?_
    rw [coeff_smul, smul_eq_mul]
    exact mul_nonneg (hw i hi) (hP i hi d)
  · rw [map_sum, h]
    refine Finset.sum_congr rfl fun i hi => ?_
    rw [map_smul, hP' i hi]

/-- `X_G` is multiplicative over a partition of the vertices without crossing edges. -/
theorem chromSym_mul {V : Type*} [Fintype V] [DecidableEq V] (G : SimpleGraph V) (p : V → Prop)
    [DecidablePred p] (h : ∀ u v, p u → ¬p v → ¬G.Adj u v) (N : ℕ) :
    chromSym N G = chromSym N (G.induce {v | p v}) * chromSym N (G.induce {v | ¬p v}) := by
  classical
  unfold chromSym
  rw [Finset.sum_mul_sum, ← Finset.sum_product', Finset.univ_product_univ]
  refine Fintype.sum_equiv (Equiv.piEquivPiSubtypeProd p fun _ => Fin N) _ _ fun κ => ?_
  have e : (∀ u v, G.Adj u v → κ u ≠ κ v) ↔
      (∀ u v : {v // p v}, G.Adj u v → κ u ≠ κ v) ∧
        ∀ u v : {v // ¬p v}, G.Adj u v → κ u ≠ κ v := by
    refine ⟨fun k => ⟨fun u v => k u v, fun u v => k u v⟩, fun k u v huv => ?_⟩
    by_cases hu : p u <;> by_cases hv : p v
    · exact k.1 ⟨u, hu⟩ ⟨v, hv⟩ huv
    · exact absurd huv (h u v hu hv)
    · exact absurd huv.symm (h v u hv hu)
    · exact k.2 ⟨u, hu⟩ ⟨v, hv⟩ huv
  have e2 : (∏ v, (X (κ v) : MvPolynomial (Fin N) ℚ)) =
      (∏ v : {v // p v}, X (κ v)) * ∏ v : {v // ¬p v}, X (κ v) :=
    (Fintype.prod_subtype_mul_prod_subtype p fun v => (X (κ v) : MvPolynomial (Fin N) ℚ)).symm
  by_cases h1 : ∀ u v : {v // p v}, G.Adj u v → κ u ≠ κ v
  · by_cases h2 : ∀ u v : {v // ¬p v}, G.Adj u v → κ u ≠ κ v
    · rw [if_pos (e.2 ⟨h1, h2⟩), e2]
      exact (congrArg₂ (· * ·) (if_pos h1) (if_pos h2)).symm
    · rw [if_neg fun k => h2 (e.1 k).2]
      exact ((congrArg₂ (· * ·) rfl (if_neg h2)).trans (mul_zero _)).symm
  · rw [if_neg fun k => h1 (e.1 k).1]
    exact ((congrArg₂ (· * ·) (if_neg h1) rfl).trans (zero_mul _)).symm

/-- Coefficientwise nonnegativity is preserved by products. -/
theorem coeff_mul_nonneg {P Q : MvPolynomial ℕ ℚ} (hP : ∀ d, 0 ≤ P.coeff d)
    (hQ : ∀ d, 0 ≤ Q.coeff d) (d) : 0 ≤ (P * Q).coeff d := by
  classical
  rw [coeff_mul]
  exact Finset.sum_nonneg fun x _ => mul_nonneg (hP _) (hQ _)

theorem EPositive.of_split {V : Type*} [Fintype V] [DecidableEq V] {G : SimpleGraph V}
    (p : V → Prop) [DecidablePred p] (h : ∀ u v, p u → ¬p v → ¬G.Adj u v)
    (h1 : EPositive (G.induce {v | p v})) (h2 : EPositive (G.induce {v | ¬p v})) :
    EPositive G := by
  obtain ⟨P, hP, hP'⟩ := h1
  obtain ⟨Q, hQ, hQ'⟩ := h2
  exact ⟨P * Q, coeff_mul_nonneg hP hQ, fun N => by rw [map_mul, hP', hQ', chromSym_mul G p h]⟩

/-! ## Induced subgraphs -/

theorem HasInduced.of_induce {W V : Type*} {H : SimpleGraph W} {G : SimpleGraph V} {s : Set V}
    (h : HasInduced H (G.induce s)) : HasInduced H G := by
  obtain ⟨f, hf, h⟩ := h
  exact ⟨fun i => f i, fun i j e => hf (Subtype.ext e), h⟩

theorem ClawFree.induce {V : Type*} {G : SimpleGraph V} (h : ClawFree G) (s : Set V) :
    ClawFree (G.induce s) := fun k => h k.of_induce

theorem NetFree.induce {V : Type*} {G : SimpleGraph V} (h : NetFree G) (s : Set V) :
    NetFree (G.induce s) := fun k => h k.of_induce

/-! ## Blow-ups -/

theorem blow_id {V : Type*} (G : SimpleGraph V) : blow G id = G := by
  ext x y
  constructor
  · rintro ⟨h, k | k⟩
    · exact absurd k h
    · exact k
  · exact fun h => ⟨h.ne, Or.inr h⟩

theorem blow_induce {V W : Type*} (G : SimpleGraph V) (s : Set V) (π : W → V)
    (h : ∀ x, π x ∈ s) : blow (G.induce s) (fun x => ⟨π x, h x⟩) = blow G π := by
  ext x y
  simp [blow]

section
variable {V W : Type*} [Fintype W] [DecidableEq V]

/-- The preimage of `A`: the set `Ã` of the manuscript. -/
def pre (π : W → V) (A : Finset V) : Finset W := univ.filter fun x => π x ∈ A

theorem mem_pre {π : W → V} {A : Finset V} {x : W} : x ∈ pre π A ↔ π x ∈ A := by simp [pre]

theorem HomPair.symm {G : SimpleGraph V} {A B : Finset V} (h : HomPair G A B) : HomPair G B A :=
  ⟨fun v hb ha => h.disj v ha hb, h.cliqueB, h.cliqueA, fun u a b => h.homB u b a,
    fun u a b => h.homA u b a⟩

theorem Crossing.symm {G : SimpleGraph V} {A B : Finset V} {a₁ a₂ b₁ b₂ : V}
    (h : Crossing G A B a₁ a₂ b₁ b₂) : Crossing G B A b₁ b₂ a₁ a₂ :=
  ⟨h.hb₁, h.hb₂, h.ha₁, h.ha₂, h.h11.symm, h.h22.symm, fun k => h.h21 k.symm,
    fun k => h.h12 k.symm⟩

theorem HomPair.blow {G : SimpleGraph V} {A B : Finset V} (h : HomPair G A B) (π : W → V) :
    HomPair (blow G π) (pre π A) (pre π B) where
  disj x hx hy := h.disj _ (mem_pre.1 hx) (mem_pre.1 hy)
  cliqueA x hx y hy hxy := ⟨hxy, or_iff_not_imp_left.2
    (h.cliqueA _ (mem_pre.1 hx) _ (mem_pre.1 hy))⟩
  cliqueB x hx y hy hxy := ⟨hxy, or_iff_not_imp_left.2
    (h.cliqueB _ (mem_pre.1 hx) _ (mem_pre.1 hy))⟩
  homA u hA hB x hx y hy k := by
    rw [mem_pre] at *
    refine ⟨fun e => hA (e ▸ hy), Or.inr (h.homA _ hA hB _ hx _ hy ?_)⟩
    exact k.2.resolve_left fun e => hA (e ▸ hx)
  homB u hA hB x hx y hy k := by
    rw [mem_pre] at *
    refine ⟨fun e => hB (e ▸ hy), Or.inr (h.homB _ hA hB _ hx _ hy ?_)⟩
    exact k.2.resolve_left fun e => hB (e ▸ hx)

open Classical in
/-- The new projection: `s ⊆ Ã` goes to `a₂`, the rest of `Ã` to `a₁`, and `B̃` to `b₁`. -/
def repl (A B : Finset V) (a₁ a₂ b₁ : V) (s : Finset W) (π : W → V) (x : W) : V :=
  if π x ∈ A then (if x ∈ s then a₂ else a₁) else if π x ∈ B then b₁ else π x

theorem repl_mem {A B : Finset V} {a₁ a₂ b₁ : V} {s : Finset W} {π : W → V} (x : W) :
    repl A B a₁ a₂ b₁ s π x ∈ redSet A B a₁ a₂ b₁ := by
  unfold repl redSet
  split_ifs <;> simp_all

/-- Lemma B:lem:reduction (e), Step 7: the graphs `J_k` are blow-ups of the reduced base graph. -/
theorem split_blow {G : SimpleGraph V} {A B : Finset V} {a₁ a₂ b₁ b₂ : V} (h : HomPair G A B)
    (c : Crossing G A B a₁ a₂ b₁ b₂) (π : W → V) (s : Finset W) :
    splitPair (blow G π) (pre π A) (pre π B) s = blow G (repl A B a₁ a₂ b₁ s π) := by
  classical
  have d1 := h.disj
  have hne : a₁ ≠ a₂ := fun e => c.h21 (e ▸ c.h11)
  have a12 := h.cliqueA _ c.ha₁ _ c.ha₂ hne
  have hA : ∀ u, u ∉ A → u ∉ B → ∀ a ∈ A, ∀ a' ∈ A, (G.Adj u a ↔ G.Adj u a') :=
    fun u hu hu' a ha a' ha' => ⟨h.homA u hu hu' a ha a' ha', h.homA u hu hu' a' ha' a ha⟩
  have hB : ∀ u, u ∉ A → u ∉ B → ∀ a ∈ B, ∀ a' ∈ B, (G.Adj u a ↔ G.Adj u a') :=
    fun u hu hu' a ha a' ha' => ⟨h.homB u hu hu' a ha a' ha', h.homB u hu hu' a' ha' a ha⟩
  have ka : ∀ x y, x ≠ y → π x ∈ A → π y ∈ A → (π x = π y ∨ G.Adj (π x) (π y)) :=
    fun x y _ hx hy => or_iff_not_imp_left.2 (h.cliqueA _ hx _ hy)
  have kb : ∀ x y, x ≠ y → π x ∈ B → π y ∈ B → (π x = π y ∨ G.Adj (π x) (π y)) :=
    fun x y _ hx hy => or_iff_not_imp_left.2 (h.cliqueB _ hx _ hy)
  have a1B := d1 _ c.ha₁
  have a2B := d1 _ c.ha₂
  have b1A : b₁ ∉ A := fun k => d1 _ k c.hb₁
  have n1 : a₁ ≠ b₁ := fun e => a1B (e ▸ c.hb₁)
  have n2 : a₂ ≠ b₁ := fun e => a2B (e ▸ c.hb₁)
  ext x y
  show (x ≠ y ∧ _) ↔ (x ≠ y ∧ _)
  refine and_congr_right fun hxy => ?_
  simp only [mem_pre]
  show (_ ∨ _ ∨ (_ ∧ _ ∧ (x ≠ y ∧ (π x = π y ∨ G.Adj (π x) (π y))))) ↔ _
  by_cases xA : π x ∈ A
  · have xB := d1 _ xA
    by_cases yA : π y ∈ A
    · have yB := d1 _ yA
      have := ka x y hxy xA yA
      by_cases xs : x ∈ s <;> by_cases ys : y ∈ s <;>
        simp [repl, xA, yA, xs, ys, xB, yB, hxy, this, a12, a12.symm]
    · by_cases yB : π y ∈ B
      · by_cases xs : x ∈ s <;> simp [repl, xA, yA, xs, xB, yB, c.h11, c.h21, n2]
      · have e : ∀ a ∈ A, (a = π y ∨ G.Adj a (π y)) ↔ G.Adj (π y) (π x) := fun a ha => by
          rw [hA _ yA yB (π x) xA a ha, G.adj_comm]
          exact or_iff_right fun e => yA (e ▸ ha)
        by_cases xs : x ∈ s <;>
          simp [repl, xA, yA, xs, xB, yB, hxy, e _ xA, e _ c.ha₁, e _ c.ha₂]
  · by_cases xB : π x ∈ B
    · by_cases yA : π y ∈ A
      · have yB := d1 _ yA
        by_cases ys : y ∈ s <;>
          simp [repl, xA, yA, ys, xB, yB, c.h11.symm, n2.symm, G.adj_comm b₁ a₂, c.h21]
      · by_cases yB : π y ∈ B
        · simp [repl, xA, yA, xB, yB, hxy, kb x y hxy xB yB]
        · have e : ∀ a ∈ B, (a = π y ∨ G.Adj a (π y)) ↔ G.Adj (π y) (π x) := fun a ha => by
            rw [hB _ yA yB (π x) xB a ha, G.adj_comm]
            exact or_iff_right fun e => yB (e ▸ ha)
          simp [repl, xA, yA, xB, yB, hxy, e _ xB, e _ c.hb₁]
    · by_cases yA : π y ∈ A
      · have yB := d1 _ yA
        have e : ∀ a ∈ A, (π x = a ∨ G.Adj (π x) a) ↔ G.Adj (π x) (π y) := fun a ha => by
          rw [hA _ xA xB (π y) yA a ha]
          exact or_iff_right fun e => xA (e ▸ ha)
        by_cases ys : y ∈ s <;>
          simp [repl, xA, yA, ys, xB, yB, hxy, e _ yA, e _ c.ha₁, e _ c.ha₂]
      · by_cases yB : π y ∈ B
        · have e : ∀ a ∈ B, (π x = a ∨ G.Adj (π x) a) ↔ G.Adj (π x) (π y) := fun a ha => by
            rw [hB _ xA xB (π y) yB a ha]
            exact or_iff_right fun e => xB (e ▸ ha)
          simp [repl, xA, yA, xB, yB, hxy, e _ yB, e _ c.hb₁]
        · simp [repl, xA, yA, xB, yB, hxy]

end

/-- Lemma B:lem:reduction (a). -/
theorem card_redSet_lt {V : Type*} [Fintype V] {G : SimpleGraph V} {A B : Finset V}
    {a₁ a₂ b₁ b₂ : V} (h : HomPair G A B) (c : Crossing G A B a₁ a₂ b₁ b₂)
    [Fintype (redSet A B a₁ a₂ b₁)] :
    Fintype.card (redSet A B a₁ a₂ b₁) < Fintype.card V := by
  classical
  refine Fintype.card_subtype_lt (x := b₂) ?_
  rintro (k | k | k | k)
  · exact k.2 c.hb₂
  · exact h.disj _ c.ha₁ (k ▸ c.hb₂)
  · exact h.disj _ c.ha₂ (k ▸ c.hb₂)
  · exact c.h21 (k ▸ c.h22)

end FHM
