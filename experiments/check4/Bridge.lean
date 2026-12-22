import Solution

/-! Machine check of the bridge from the Lean conclusion to nonnegativity of the coefficients
`c_λ`: if `X_G(x_1,…,x_n) = ∑_{λ ⊢ n} c_λ e_λ(x_1,…,x_n)` with `n = |V|`, then every `c_λ ≥ 0`. -/

open MvPolynomial Finset
open Comparator (IsPCA chromSym)

namespace Check4

def NN {σ : Type*} (p : MvPolynomial σ ℚ) : Prop := ∀ d, 0 ≤ p.coeff d

lemma NN.mul {σ : Type*} {p q : MvPolynomial σ ℚ} (hp : NN p) (hq : NN q) : NN (p * q) := by
  classical
  intro d
  rw [MvPolynomial.coeff_mul]
  exact Finset.sum_nonneg fun x _ => mul_nonneg (hp _) (hq _)
lemma NN.C {σ : Type*} {a : ℚ} (ha : 0 ≤ a) : NN (C a : MvPolynomial σ ℚ) := by
  classical
  intro d; rw [MvPolynomial.coeff_C]; split_ifs <;> simp [ha]
lemma NN.X {σ : Type*} (i : σ) : NN (X i : MvPolynomial σ ℚ) := by
  classical
  intro d; rw [MvPolynomial.coeff_X']; split_ifs <;> simp
lemma NN.zero {σ : Type*} : NN (0 : MvPolynomial σ ℚ) := fun d => by simp
lemma NN.one {σ : Type*} : NN (1 : MvPolynomial σ ℚ) := by simpa using NN.C (σ := σ) (a := 1) (by norm_num)
lemma NN.pow {σ : Type*} {p : MvPolynomial σ ℚ} (hp : NN p) (k : ℕ) : NN (p ^ k) := by
  induction k with
  | zero => simpa using NN.one
  | succ k ih => rw [pow_succ]; exact ih.mul hp
lemma NN.sum {σ ι : Type*} (s : Finset ι) (f : ι → MvPolynomial σ ℚ) (h : ∀ i ∈ s, NN (f i)) :
    NN (∑ i ∈ s, f i) := by
  intro d; rw [MvPolynomial.coeff_sum]; exact Finset.sum_nonneg fun i hi => h i hi d
lemma NN.prod {σ ι : Type*} (s : Finset ι) (f : ι → MvPolynomial σ ℚ) (h : ∀ i ∈ s, NN (f i)) :
    NN (∏ i ∈ s, f i) := by
  classical
  induction s using Finset.induction_on with
  | empty => simpa using NN.one
  | insert a s ha ih =>
    rw [Finset.prod_insert ha]
    exact (h a (by simp)).mul (ih fun i hi => h i (by simp [hi]))
lemma NN.aeval {σ τ : Type*} {P : MvPolynomial τ ℚ} (hP : NN P) (f : τ → MvPolynomial σ ℚ)
    (hf : ∀ i, NN (f i)) : NN (MvPolynomial.aeval f P) := by
  rw [MvPolynomial.aeval_def, MvPolynomial.eval₂_eq]
  exact NN.sum _ _ fun d _ => (NN.C (hP d)).mul (NN.prod _ _ fun i _ => (hf i).pow _)

/-- exponent vector of `e_λ`: `y_i` (standing for `e_{i+1}`) to the multiplicity of `i+1` in `λ` -/
noncomputable def expo {n : ℕ} (l : n.Partition) : Fin n →₀ ℕ :=
  Finsupp.equivFunOnFinite.symm fun i => l.parts.count ((i : ℕ) + 1)

lemma expo_inj {n : ℕ} : Function.Injective (expo (n := n)) := by
  intro l l' h
  apply Nat.Partition.ext
  ext a
  by_cases ha : 1 ≤ a ∧ a ≤ n
  · have := DFunLike.congr_fun h (⟨a - 1, by omega⟩ : Fin n)
    simpa [expo, Nat.sub_add_cancel ha.1] using this
  · have aux : ∀ l : n.Partition, l.parts.count a = 0 := by
      intro l
      refine Multiset.count_eq_zero.2 fun hm => ha ⟨l.parts_pos hm, ?_⟩
      calc a ≤ l.parts.sum := Multiset.le_sum_of_mem hm
        _ = n := l.parts_sum
    rw [aux, aux]

lemma prod_parts {n : ℕ} (l : n.Partition) {R : Type*} [CommSemiring R] (f : ℕ → R) :
    (l.parts.map f).prod = ∏ i : Fin n, f ((i : ℕ) + 1) ^ l.parts.count ((i : ℕ) + 1) := by
  rw [Finset.prod_multiset_map_count,
    Fin.prod_univ_eq_prod_range (fun i => f (i + 1) ^ l.parts.count (i + 1)) n,
    Finset.range_eq_Ico, Finset.prod_Ico_add' (fun i => f i ^ l.parts.count i) 0 n 1]
  refine Finset.prod_subset ?_ ?_
  · intro a ha
    have hm := Multiset.mem_toFinset.1 ha
    have h1 := l.parts_pos hm
    have h2 : a ≤ n := (Multiset.le_sum_of_mem hm).trans l.parts_sum.le
    simp; omega
  · intro a _ ha
    rw [Multiset.count_eq_zero.2 (fun h => ha (Multiset.mem_toFinset.2 h)), pow_zero]

theorem esymm_big (n j : ℕ) (h : n < j) : esymm (Fin n) ℚ j = 0 := by
  rw [esymm, Finset.powersetCard_eq_empty.2 (by simpa using h), Finset.sum_empty]

/-- **Bridge.** -/
theorem coeffs_nonneg {V : Type*} [Fintype V] [DecidableEq V] (G : SimpleGraph V) (hG : IsPCA G)
    (n : ℕ) (c : n.Partition → ℚ)
    (hc : chromSym n G = ∑ l, C (c l) * (l.parts.map fun j => esymm (Fin n) ℚ j).prod) :
    ∀ l, 0 ≤ c l := by
  classical
  obtain ⟨P, hP, h⟩ := Comparator.pca_epositive G hG
  -- drop the variables standing for e_j with j > n
  let Q : MvPolynomial (Fin n) ℚ :=
    MvPolynomial.aeval (fun j : ℕ => if hj : j < n then (X ⟨j, hj⟩ : MvPolynomial (Fin n) ℚ) else 0) P
  have hQ : NN Q := NN.aeval hP _ fun i => by split_ifs <;> [exact NN.X _; exact NN.zero]
  let E : MvPolynomial (Fin n) ℚ →ₐ[ℚ] MvPolynomial (Fin n) ℚ :=
    MvPolynomial.aeval fun i : Fin n => esymm (Fin n) ℚ ((i : ℕ) + 1)
  have hinj : Function.Injective E := by
    have h0 := MvPolynomial.esymmAlgHom_injective (σ := Fin n) ℚ (n := n) (by simp)
    intro p q hpq
    apply h0
    apply Subtype.ext
    simpa [E, MvPolynomial.esymmAlgHom_apply] using hpq
  have h1 : E Q = chromSym n G := by
    rw [← h n]
    change E (MvPolynomial.aeval _ P) = _
    rw [← AlgHom.comp_apply, MvPolynomial.comp_aeval]
    congr 2
    funext j
    split_ifs with hj
    · simp [E]
    · rw [map_zero, esymm_big n _ (by omega)]
  have h2 : E (∑ l, monomial (expo l) (c l)) = chromSym n G := by
    rw [hc, map_sum]
    refine Finset.sum_congr rfl fun l _ => ?_
    rw [prod_parts]
    simp only [E, MvPolynomial.aeval_monomial, MvPolynomial.algebraMap_eq]
    congr 1
    rw [Finsupp.prod_fintype _ _ (by simp)]
    simp [expo]
  have h3 : Q = ∑ l, monomial (expo l) (c l) := hinj (h1.trans h2.symm)
  intro l
  have := hQ (expo l)
  rw [h3, MvPolynomial.coeff_sum] at this
  simpa [MvPolynomial.coeff_monomial, expo_inj.eq_iff] using this

end Check4
#print axioms Check4.coeffs_nonneg
