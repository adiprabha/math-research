import TheoremA.Statement
import TheoremA.Heap
import TheoremA.SqFree
import TheoremA.Roots

/-!
# The chromatic symmetric function as a top coefficient (Lemma 1 of the informal proof)
-/

set_option linter.unusedSectionVars false
set_option linter.deprecated false

open Finset TensorProduct

namespace FHM

universe u
variable {V : Type u} [Fintype V] [DecidableEq V] (G : SimpleGraph V)

open Classical in
/-- `s_k`: sum of `z^S` over stable `k`-sets. -/
noncomputable def sg (k : ℕ) : SF V :=
  ∑ S : Finset V with Stable G.Adj S ∧ S.card = k, ∏ v ∈ S, zv v

theorem sg_pos (k : ℕ) : sg G k ∈ Pos k := by
  classical
  apply Pos.sum
  intro S hS
  have := Pos.prod S (fun v => zv v) (fun _ => 1) (fun v _ => Pos.zv v)
  simpa [(Finset.mem_filter.1 hS).2.2] using this

/-- There is a commutative `ℚ`-algebra containing `R` and the polynomial ring in the colour
variables, with a linear map extracting the top coefficient (namely the tensor product). -/
theorem exists_BB (V : Type u) [Fintype V] [DecidableEq V] (N : ℕ) :
    ∃ (B : Type u) (_ : CommRing B) (_ : Algebra ℚ B) (iL : SF V →+* B)
      (iR : MvPolynomial (Fin N) ℚ →+* B) (Lx : B →ₗ[ℚ] MvPolynomial (Fin N) ℚ),
      ∀ r y, Lx (iL r * iR y) = top r • y := by
  refine ⟨SF V ⊗[ℚ] MvPolynomial (Fin N) ℚ, inferInstance, inferInstance,
    Algebra.TensorProduct.includeLeftRingHom,
    (Algebra.TensorProduct.includeRight :
      MvPolynomial (Fin N) ℚ →ₐ[ℚ] SF V ⊗[ℚ] MvPolynomial (Fin N) ℚ).toRingHom,
    (TensorProduct.lid ℚ (MvPolynomial (Fin N) ℚ)).toLinearMap ∘ₗ
      LinearMap.rTensor (MvPolynomial (Fin N) ℚ) (top (V := V)), ?_⟩
  intro r y
  have : (Algebra.TensorProduct.includeLeftRingHom r : SF V ⊗[ℚ] MvPolynomial (Fin N) ℚ) *
      (Algebra.TensorProduct.includeRight :
        MvPolynomial (Fin N) ℚ →ₐ[ℚ] SF V ⊗[ℚ] MvPolynomial (Fin N) ℚ).toRingHom y =
      r ⊗ₜ[ℚ] y := by
    simp
  rw [this]
  simp

/-- A chosen such algebra. -/
def BB (V : Type u) [Fintype V] [DecidableEq V] (N : ℕ) : Type u := (exists_BB V N).choose

noncomputable instance (N : ℕ) : CommRing (BB V N) := (exists_BB V N).choose_spec.choose
noncomputable instance (N : ℕ) : Algebra ℚ (BB V N) :=
  (exists_BB V N).choose_spec.choose_spec.choose
noncomputable def iL (N : ℕ) : SF V →+* BB V N :=
  (exists_BB V N).choose_spec.choose_spec.choose_spec.choose
noncomputable def iR (N : ℕ) : MvPolynomial (Fin N) ℚ →+* BB V N :=
  (exists_BB V N).choose_spec.choose_spec.choose_spec.choose_spec.choose
noncomputable def Lx (N : ℕ) : BB V N →ₗ[ℚ] MvPolynomial (Fin N) ℚ :=
  (exists_BB V N).choose_spec.choose_spec.choose_spec.choose_spec.choose_spec.choose
theorem Lx_mul {N : ℕ} (r : SF V) (y : MvPolynomial (Fin N) ℚ) :
    Lx N (iL N r * iR N y) = top r • y :=
  (exists_BB V N).choose_spec.choose_spec.choose_spec.choose_spec.choose_spec.choose_spec r y

noncomputable def xx (N : ℕ) (i : Fin N) : BB V N := iR N (MvPolynomial.X i)

open Classical in
theorem factor_eq {G : SimpleGraph V} (hα : ∀ S : Finset V, Stable G.Adj S → S.card ≤ 3) {N : ℕ}
    (i : Fin N) :
    1 + iL N (sg G 1) * xx N i + iL N (sg G 2) * xx N i ^ 2 + iL N (sg G 3) * xx N i ^ 3 =
      ∑ S : Finset V with Stable G.Adj S, iL N (∏ v ∈ S, zv v) * xx N i ^ S.card := by
  rw [← Finset.sum_fiberwise_of_maps_to (s := univ.filter fun S : Finset V => Stable G.Adj S)
    (t := range 4) (g := Finset.card)
    (fun S hS => by have := hα S (Finset.mem_filter.1 hS).2; simp; omega)]
  have h : ∀ k, ∑ S ∈ (univ.filter fun S : Finset V => Stable G.Adj S) with S.card = k,
      iL N (∏ v ∈ S, zv v) * xx N i ^ S.card = iL N (sg G k) * xx N i ^ k := by
    intro k
    rw [sg, map_sum, Finset.sum_mul, Finset.filter_filter]
    apply Finset.sum_congr rfl
    intro S hS
    rw [(Finset.mem_filter.1 hS).2.2]
  simp_rw [h]
  have h0 : sg G 0 = 1 := by
    unfold sg
    rw [Finset.sum_eq_single ∅]
    · simp
    · intro S hS hne
      exact absurd (Finset.card_eq_zero.1 (Finset.mem_filter.1 hS).2.2) hne
    · intro h; exact absurd (by simp [Stable]) h
  simp [Finset.sum_range_succ, h0]

open Classical in
/-- Lemma 1: `X_G` is the top coefficient of `∏ᵢ (1 + s₁ xᵢ + s₂ xᵢ² + s₃ xᵢ³)`. -/
theorem chrom_eq {G : SimpleGraph V} (hα : ∀ S : Finset V, Stable G.Adj S → S.card ≤ 3) (N : ℕ) :
    Lx N (∏ i, (1 + iL N (sg G 1) * xx N i + iL N (sg G 2) * xx N i ^ 2 +
      iL N (sg G 3) * xx N i ^ 3)) = chromSym N G := by
  simp_rw [factor_eq hα]
  rw [Finset.prod_univ_sum, map_sum]
  have h1 : ∀ p : Fin N → Finset V, Lx N (∏ i, iL N (∏ v ∈ p i, zv v) * xx N i ^ (p i).card) =
      if ∀ v, (univ.filter fun i => v ∈ p i).card = 1 then
        ∏ i, MvPolynomial.X i ^ (p i).card else 0 := by
    intro p
    rw [Finset.prod_mul_distrib, ← map_prod]
    simp only [xx, ← map_pow]
    rw [← map_prod, Lx_mul]
    have : ∏ i, ∏ v ∈ p i, zv v = ∏ v, zv v ^ (univ.filter fun i => v ∈ p i).card := by
      simp_rw [← Finset.prod_const]
      apply Finset.prod_comm'
      simp
    rw [this, top_prod]
    split_ifs <;> simp
  simp_rw [h1]
  unfold chromSym
  rw [← Finset.sum_filter, ← Finset.sum_filter]
  symm
  refine Finset.sum_bij (fun κ _ i => univ.filter fun v => κ v = i) ?_ ?_ ?_ ?_
  · intro κ hκ
    simp only [mem_filter, mem_univ, true_and, Fintype.mem_piFinset] at hκ ⊢
    refine ⟨fun i a ha b hb hab => ?_, fun v => ?_⟩
    · simp only [mem_filter, mem_univ, true_and] at ha hb
      exact hκ a b hab (ha.trans hb.symm)
    · rw [Finset.card_eq_one]; exact ⟨κ v, by ext i; simp [eq_comm]⟩
  · intro κ _ κ' _ h
    funext v
    have := congrFun h (κ v)
    have hv : v ∈ univ.filter fun w => κ w = κ v := by simp
    rw [this] at hv
    simpa [eq_comm] using hv
  · intro p hp
    simp only [mem_filter, mem_univ, true_and, Fintype.mem_piFinset] at hp
    obtain ⟨hs, hc⟩ := hp
    choose κ hκ using fun v => Finset.card_eq_one.1 (hc v)
    have hκ' : ∀ v i, v ∈ p i ↔ κ v = i := by
      intro v i
      have : i ∈ (univ.filter fun i => v ∈ p i) ↔ i ∈ ({κ v} : Finset (Fin N)) := by rw [hκ v]
      simpa [eq_comm] using this
    refine ⟨κ, ?_, ?_⟩
    · simp only [mem_filter, mem_univ, true_and]
      intro a b hab e
      exact hs (κ b) a ((hκ' _ _).2 e) b ((hκ' _ _).2 rfl) hab
    · funext i; ext v; simp [hκ']
  · intro κ _
    have : ∀ i, (MvPolynomial.X i : MvPolynomial (Fin N) ℚ) ^ (univ.filter fun v => κ v = i).card =
        ∏ v ∈ univ.filter (fun v => κ v = i), MvPolynomial.X (κ v) := by
      intro i
      rw [← Finset.prod_const]
      apply Finset.prod_congr rfl
      intro v hv
      rw [(Finset.mem_filter.1 hv).2]
    simp_rw [this]
    rw [Finset.prod_fiberwise]

/-! ### From nonnegativity of the symmetrised monomials to `e`-positivity -/

def NN {σ : Type*} (p : MvPolynomial σ ℚ) : Prop := ∀ d, 0 ≤ p.coeff d

theorem NN.mul {σ : Type*} {p q : MvPolynomial σ ℚ} (hp : NN p) (hq : NN q) : NN (p * q) := by
  classical
  intro d
  rw [MvPolynomial.coeff_mul]
  exact Finset.sum_nonneg fun x _ => mul_nonneg (hp _) (hq _)

theorem NN.sum {σ ι : Type*} (s : Finset ι) (f : ι → MvPolynomial σ ℚ) (h : ∀ i ∈ s, NN (f i)) :
    NN (∑ i ∈ s, f i) := by
  intro d
  rw [MvPolynomial.coeff_sum]
  exact Finset.sum_nonneg fun i hi => h i hi d

theorem NN.C {σ : Type*} {c : ℚ} (hc : 0 ≤ c) : NN (MvPolynomial.C c : MvPolynomial σ ℚ) := by
  classical
  intro d; rw [MvPolynomial.coeff_C]; split_ifs <;> simp [hc]

noncomputable def Y : ℕ → MvPolynomial ℕ ℚ
  | 0 => 1
  | j + 1 => MvPolynomial.X j

theorem NN_Y (k : ℕ) : NN (Y k) := by
  classical
  intro d
  cases k with
  | zero => rw [Y, MvPolynomial.coeff_one]; split_ifs <;> norm_num
  | succ j => rw [Y, MvPolynomial.coeff_X']; split_ifs <;> norm_num

theorem aeval_Y (N k : ℕ) : MvPolynomial.aeval (fun j : ℕ => MvPolynomial.esymm (Fin N) ℚ (j + 1))
    (Y k) = MvPolynomial.esymm (Fin N) ℚ k := by
  cases k with
  | zero => simp [Y]
  | succ j => simp [Y]

theorem ek_xx (N k : ℕ) : ek (xx (V := V) N) k = iR N (MvPolynomial.esymm (Fin N) ℚ k) := by
  simp [ek, xx, MvPolynomial.esymm, map_sum, map_prod]

theorem ek_map {S T : Type*} [CommRing S] [CommRing T] (g : S →+* T) {N : ℕ} (x : Fin N → S)
    (k : ℕ) : g (ek x k) = ek (fun i => g (x i)) k := by
  simp [ek, map_sum, map_prod]

theorem epositive_of (hα : ∀ S : Finset V, Stable G.Adj S → S.card ≤ 3)
    (M : ℕ → ℕ → ℕ → SF V) (hM : ∀ a b c, M a b c ∈ Pos (a + b + c))
    (hM' : ∀ (S : Type u) [CommRing S] (f : SF V →+* S) (r1 r2 r3 : S),
      f (sg G 1) = r1 + r2 + r3 → f (sg G 2) = r1 * r2 + r1 * r3 + r2 * r3 →
      f (sg G 3) = r1 * r2 * r3 → ∀ a b c, f (M a b c) = symMon r1 r2 r3 a b c) :
    EPositive G := by
  let n := Fintype.card V
  let T : ℕ → ℕ → ℕ → MvPolynomial ℕ ℚ := fun a b c =>
    MvPolynomial.C (top (M a b c) / 6) * (Y a * Y b * Y c)
  refine ⟨∑ a ∈ range (n + 1), ∑ b ∈ range (n + 1), ∑ c ∈ range (n + 1), T a b c, ?_, ?_⟩
  · refine NN.sum _ _ fun a _ => NN.sum _ _ fun b _ => NN.sum _ _ fun c _ => ?_
    exact (NN.C (div_nonneg (top_nonneg (hM a b c)) (by norm_num))).mul
      (((NN_Y a).mul (NN_Y b)).mul (NN_Y c))
  · intro N
    have ext : ∀ K, n + 1 ≤ K →
        ∑ a ∈ range (n + 1), ∑ b ∈ range (n + 1), ∑ c ∈ range (n + 1), T a b c =
        ∑ a ∈ range K, ∑ b ∈ range K, ∑ c ∈ range K, T a b c := by
      intro K hK
      have h0 : ∀ a b c, (n + 1 ≤ a ∨ n + 1 ≤ b ∨ n + 1 ≤ c) → T a b c = 0 := by
        intro a b c h
        have : top (M a b c) = 0 := top_eq_zero (hM a b c) (by show _ ≠ n; omega)
        simp [T, this]
      have hs : range (n + 1) ⊆ range K := by
        intro x hx; simp at hx ⊢; omega
      have e1 : ∀ a b, ∑ c ∈ range (n + 1), T a b c = ∑ c ∈ range K, T a b c := fun a b =>
        Finset.sum_subset hs fun c _ hc => h0 _ _ _ (by simp at hc; omega)
      have e2 : ∀ a, ∑ b ∈ range (n + 1), ∑ c ∈ range K, T a b c =
          ∑ b ∈ range K, ∑ c ∈ range K, T a b c := fun a =>
        Finset.sum_subset hs fun b _ hb => Finset.sum_eq_zero fun c _ =>
          h0 _ _ _ (by simp at hb; omega)
      simp_rw [e1, e2]
      exact Finset.sum_subset hs fun a _ ha => Finset.sum_eq_zero fun b _ =>
        Finset.sum_eq_zero fun c _ => h0 _ _ _ (by simp at ha; omega)
    let K := max (n + 1) (N + 1)
    rw [ext K (le_max_left _ _)]
    have hNK : N < K := lt_of_lt_of_le (Nat.lt_succ_self N) (le_max_right _ _)
    obtain ⟨S, _, g, r1, r2, r3, hg, h1, h2, h3⟩ :=
      exists_roots (BB V N) (iL N (sg G 1)) (iL N (sg G 2)) (iL N (sg G 3))
    have key : (6 : BB V N) * ∏ i, (1 + iL N (sg G 1) * xx N i + iL N (sg G 2) * xx N i ^ 2 +
        iL N (sg G 3) * xx N i ^ 3) = ∑ a ∈ range K, ∑ b ∈ range K, ∑ c ∈ range K,
          iL N (M a b c) * iR N (MvPolynomial.esymm (Fin N) ℚ a * MvPolynomial.esymm (Fin N) ℚ b *
            MvPolynomial.esymm (Fin N) ℚ c) := by
      apply hg
      have := expand (fun i => g (xx N i)) r1 r2 r3 h1 h2 h3 K hNK
      simp only [map_mul, map_sum, map_prod, map_add, map_pow, map_one, map_ofNat]
      rw [this]
      apply Finset.sum_congr rfl; intro a _
      apply Finset.sum_congr rfl; intro b _
      apply Finset.sum_congr rfl; intro c _
      rw [← ek_xx, ← ek_xx, ← ek_xx, ek_map, ek_map, ek_map]
      congr 1
      exact (hM' S (g.comp (iL N)) r1 r2 r3 h1 h2 h3 a b c).symm
    have key2 := congrArg (Lx N) key
    have six : ∀ y : BB V N, Lx N (6 * y) = 6 * Lx N y := by
      intro y
      have : (6 : BB V N) * y = (6 : ℚ) • y := by
        rw [Algebra.smul_def, map_ofNat]
      rw [this, map_smul, Algebra.smul_def, map_ofNat]
    rw [six, chrom_eq hα] at key2
    simp only [map_sum, Lx_mul] at key2
    have : (6 : MvPolynomial (Fin N) ℚ) ≠ 0 := by
      have : (6 : MvPolynomial (Fin N) ℚ) = MvPolynomial.C 6 := (map_ofNat MvPolynomial.C 6).symm
      rw [this, Ne, MvPolynomial.C_eq_zero]; norm_num
    apply mul_left_cancel₀ this
    rw [key2, map_sum, Finset.mul_sum]
    apply Finset.sum_congr rfl; intro a _
    rw [map_sum, Finset.mul_sum]
    apply Finset.sum_congr rfl; intro b _
    rw [map_sum, Finset.mul_sum]
    apply Finset.sum_congr rfl; intro c _
    simp only [T, map_mul, aeval_Y, MvPolynomial.aeval_C]
    rw [Algebra.smul_def]
    have : (6 : MvPolynomial (Fin N) ℚ) = algebraMap ℚ _ 6 := (map_ofNat _ 6).symm
    rw [← mul_assoc, this, ← map_mul]
    congr 2
    ring

end FHM
