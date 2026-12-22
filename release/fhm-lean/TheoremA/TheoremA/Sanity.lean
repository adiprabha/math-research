import TheoremA.Statement
import TheoremA.Tuples

/-!
# Sanity: `EPositive` is a real restriction

The claw and the net are not `e`-positive in the sense of `EPositive`; each satisfies all the
hypotheses of Theorem A except one.  (`X_claw` has `e₂₂`-coefficient `-2`, `X_net` has
`e₃₃`-coefficient `-6`.)  The proofs evaluate at `(i, -i)`, resp. at the cube roots of unity.
-/

set_option linter.unusedSectionVars false
set_option linter.deprecated false

noncomputable section
open Finset

namespace FHM

/-- If all elementary symmetric functions of a point of `ℂ^N` are nonnegative rationals, the value
of an `e`-positive `X_G` there is a nonnegative rational. -/
theorem eval_nonneg {V : Type*} [Fintype V] [DecidableEq V] {G : SimpleGraph V} (h : EPositive G)
    {N : ℕ} (x : Fin N → ℂ) (y : ℕ → ℚ) (hy : ∀ j, 0 ≤ y j)
    (hx : ∀ j, MvPolynomial.aeval x (MvPolynomial.esymm (Fin N) ℚ (j + 1)) = (y j : ℂ)) :
    ∃ q : ℚ, 0 ≤ q ∧ MvPolynomial.aeval x (chromSym N G) = (q : ℂ) := by
  obtain ⟨P, hP, hN⟩ := h
  refine ⟨MvPolynomial.eval y P, ?_, ?_⟩
  · rw [MvPolynomial.eval_eq]
    exact Finset.sum_nonneg fun d _ => mul_nonneg (hP d) (Finset.prod_nonneg fun i _ =>
      pow_nonneg (hy i) _)
  · have hc : MvPolynomial.aeval x (MvPolynomial.aeval
        (fun j : ℕ => MvPolynomial.esymm (Fin N) ℚ (j + 1)) P) =
        MvPolynomial.aeval (fun j => MvPolynomial.aeval x (MvPolynomial.esymm (Fin N) ℚ (j + 1))) P := by
      rw [← AlgHom.comp_apply, MvPolynomial.comp_aeval]
    rw [← hN N, hc, MvPolynomial.aeval_def, MvPolynomial.eval₂_eq, MvPolynomial.eval_eq]
    push_cast
    apply Finset.sum_congr rfl
    intro d _
    congr 1
    apply Finset.prod_congr rfl
    intro i _
    congr 1
    exact hx i

theorem aeval_esymm' {N : ℕ} (x : Fin N → ℂ) (k : ℕ) :
    MvPolynomial.aeval x (MvPolynomial.esymm (Fin N) ℚ k) =
      ∑ t ∈ powersetCard k univ, ∏ i ∈ t, x i := by
  simp [MvPolynomial.esymm, map_sum, map_prod]

theorem claw_not_epositive : ¬EPositive claw := by
  intro h
  obtain ⟨q, hq, e⟩ := eval_nonneg h (N := 2) ![Complex.I, -Complex.I]
    (fun j => if j = 1 then 1 else 0) (fun j => by split_ifs <;> norm_num) (by
      intro j
      rw [aeval_esymm']
      rcases j with _ | _ | j
      · simp [Finset.powersetCard_one]
      · rw [show powersetCard (0 + 1 + 1) (univ : Finset (Fin 2)) = {univ} by decide]
        simp
      · rw [Finset.powersetCard_eq_empty.2 (by simp)]
        simp)
  have h1 : MvPolynomial.aeval ![Complex.I, -Complex.I] (chromSym 2 claw) = (-2 : ℂ) := by
    unfold chromSym
    have hc : ∀ κ : Fin 4 → Fin 2, (∀ u v, claw.Adj u v → κ u ≠ κ v) ↔
        (κ 0 ≠ κ 1 ∧ κ 0 ≠ κ 2 ∧ κ 0 ≠ κ 3) := by
      intro κ
      simp only [claw_adj_iff]
      constructor
      · intro h; exact ⟨h 0 1 (by decide), h 0 2 (by decide), h 0 3 (by decide)⟩
      · rintro ⟨h1, h2, h3⟩ u v ⟨huv, h⟩
        rcases h with rfl | rfl
        · fin_cases v <;> simp_all
        · apply Ne.symm; fin_cases u <;> simp_all
    simp_rw [hc]
    rw [map_sum]
    simp only [sum_cons, sum_nil, Fin.sum_univ_two, Fin.prod_univ_four]
    simp
    ring_nf
  rw [h1] at e
  have : (q : ℂ) = ((-2 : ℚ) : ℂ) := by rw [← e]; norm_num
  have := Rat.cast_injective this
  linarith

/-- number of proper colourings of the net with three colours and given colour sum mod 3 -/
theorem net_counts : ∀ s : Fin 3, (univ.filter fun κ : Fin 6 → Fin 3 =>
    (∀ u v, net.Adj u v → κ u ≠ κ v) ∧ ∑ v, κ v = s).card = if s = 0 then 12 else 18 := by
  decide +kernel

theorem net_not_epositive : ¬EPositive net := by
  intro h
  obtain ⟨w, hw⟩ : ∃ w : ℂ, w ^ 2 + w + 1 = 0 := by
    obtain ⟨w, hw⟩ := IsAlgClosed.exists_root (Polynomial.X ^ 2 + Polynomial.X + 1 : Polynomial ℂ)
      (by
        rw [show (Polynomial.X ^ 2 + Polynomial.X + 1 : Polynomial ℂ) =
          Polynomial.C 1 * Polynomial.X ^ 2 + Polynomial.C 1 * Polynomial.X + Polynomial.C 1 by simp,
          Polynomial.degree_quadratic one_ne_zero]
        decide)
    exact ⟨w, by simpa [Polynomial.IsRoot] using hw⟩
  have hw3 : w ^ 3 = 1 := by linear_combination (w - 1) * hw
  obtain ⟨q, hq, e⟩ := eval_nonneg h (N := 3) (fun i => w ^ (i : ℕ))
    (fun j => if j = 2 then 1 else 0) (fun j => by split_ifs <;> norm_num) (by
      intro j
      rw [aeval_esymm']
      rcases j with _ | _ | _ | j
      · simp [Finset.powersetCard_one, Fin.sum_univ_three]
        linear_combination hw
      · rw [show powersetCard (0 + 1 + 1) (univ : Finset (Fin 3)) = {{0, 1}, {0, 2}, {1, 2}} by
          decide, Finset.sum_insert (by decide), Finset.sum_insert (by decide),
          Finset.sum_singleton, Finset.prod_pair (by decide), Finset.prod_pair (by decide),
          Finset.prod_pair (by decide)]
        simp
        linear_combination hw + hw3
      · rw [show powersetCard (0 + 1 + 1 + 1) (univ : Finset (Fin 3)) = {univ} by decide]
        simp [Fin.prod_univ_three]
        linear_combination hw3
      · rw [Finset.powersetCard_eq_empty.2 (by simp)]
        simp)
  have hmod : ∀ n : ℕ, w ^ n = w ^ (n % 3) := by
    intro n
    conv_lhs => rw [← Nat.div_add_mod n 3, pow_add, pow_mul, hw3, one_pow, one_mul]
  have h1 : MvPolynomial.aeval (fun i : Fin 3 => w ^ (i : ℕ)) (chromSym 3 net) = (-6 : ℂ) := by
    classical
    unfold chromSym
    rw [map_sum]
    have h2 : ∀ κ : Fin 6 → Fin 3, MvPolynomial.aeval (fun i : Fin 3 => w ^ (i : ℕ))
        (if ∀ u v, net.Adj u v → κ u ≠ κ v then ∏ v, (MvPolynomial.X (κ v) :
          MvPolynomial (Fin 3) ℚ) else 0) =
        ∑ s : Fin 3, if (∀ u v, net.Adj u v → κ u ≠ κ v) ∧ ∑ v, κ v = s then w ^ (s : ℕ) else 0 := by
      intro κ
      by_cases hp : ∀ u v, net.Adj u v → κ u ≠ κ v
      · rw [if_pos hp, map_prod]
        simp only [MvPolynomial.aeval_X, hp]
        rw [Finset.prod_pow_eq_pow_sum, hmod]
        have : (∑ v, (κ v : ℕ)) % 3 = ((∑ v, κ v : Fin 3) : ℕ) := by
          simp only [Fin.sum_univ_six, Fin.val_add]
          omega
        rw [this, Finset.sum_eq_single (∑ v, κ v), if_pos ⟨hp, rfl⟩]
        · intro s _ hs
          rw [if_neg fun h => hs h.2.symm]
        · simp
      · rw [if_neg hp, map_zero]
        simp [hp]
    refine (Finset.sum_congr rfl fun κ _ => ?_).trans ((Finset.sum_congr rfl fun κ _ => h2 κ).trans ?_)
    · congr
    rw [Finset.sum_comm]
    have h5 : ∀ s : Fin 3, (∑ κ : Fin 6 → Fin 3,
        if (∀ u v, net.Adj u v → κ u ≠ κ v) ∧ ∑ v, κ v = s then w ^ (s : ℕ) else 0) =
        (univ.filter fun κ : Fin 6 → Fin 3 =>
          (∀ u v, net.Adj u v → κ u ≠ κ v) ∧ ∑ v, κ v = s).card • w ^ (s : ℕ) := by
      intro s; rw [← Finset.sum_filter, Finset.sum_const]
    simp_rw [h5]
    have h3 := net_counts
    have h4 : ∀ s : Fin 3, (univ.filter fun κ : Fin 6 → Fin 3 =>
      (∀ u v, net.Adj u v → κ u ≠ κ v) ∧ ∑ v, κ v = s).card = if s = 0 then 12 else 18 := by
      intro s; convert h3 s
    simp_rw [h4]
    simp [Fin.sum_univ_three]
    linear_combination 18 * hw
  rw [h1] at e
  have : (q : ℂ) = ((-6 : ℚ) : ℂ) := by rw [← e]; norm_num
  have := Rat.cast_injective this
  linarith

end FHM
