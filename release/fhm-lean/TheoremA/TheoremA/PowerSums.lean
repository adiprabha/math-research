import TheoremA.Heap
import TheoremA.Roots
import TheoremA.SqFree

/-!
# Connected heaps and power sums of the formal roots
-/

set_option linter.unusedSectionVars false
set_option linter.deprecated false

open Finset Polynomial

namespace FHM

variable {ι : Type*} [Fintype ι] [DecidableEq ι] (N : ι → ι → Prop)
variable {R : Type*} [CommRing R] (c : ι → R) (deg : ι → ℕ)

/-- Degree of a heap. -/
def hdeg (h : ι → ℕ) : ℕ := ∑ i, if h i = 0 then 0 else deg i

/-- Generating function of heaps of degree `n` with a unique sink, weighted by `deg` of the sink. -/
noncomputable def HP (n : ℕ) : R :=
  ∑ h ∈ heaps N with ((snk h).card = 1 ∧ hdeg deg h = n), ((∑ i ∈ snk h, deg i : ℕ) : R) * mon c h

theorem mon_deg (h : ι → ℕ) :
    mon (fun i => C (c i) * X ^ deg i) h = C (mon c h) * X ^ hdeg deg h := by
  unfold mon hdeg
  rw [← Finset.prod_pow_eq_pow_sum, map_prod, ← Finset.prod_mul_distrib]
  apply Finset.prod_congr rfl
  intro i _
  split_ifs <;> simp

open Classical in
theorem heap_newton (hN : ∀ i j, N i j → N j i) (hc : ∀ i, c i * c i = 0) {s1 s2 s3 : R}
    (hJ : ∑ S : Finset ι with Stable N S, (-1) ^ S.card * ∏ i ∈ S, (C (c i) * X ^ deg i) =
      1 - C s1 * X + C s2 * X ^ 2 - C s3 * X ^ 3)
    {S : Type*} [CommRing S] (f : R →+* S) (r1 r2 r3 : S)
    (h1 : f s1 = r1 + r2 + r3) (h2 : f s2 = r1 * r2 + r1 * r3 + r2 * r3)
    (h3 : f s3 = r1 * r2 * r3) (n : ℕ) (hn : 1 ≤ n) :
    f (HP N c deg n) = r1 ^ n + r2 ^ n + r3 ^ n := by
  have hp := pyramid_weighted (N := N) (fun i => C (c i) * X ^ deg i) hN
    (fun i => by
      calc _ = C (c i * c i) * (X ^ deg i * X ^ deg i) := by rw [C_mul]; ring
        _ = 0 := by rw [hc, C_0, zero_mul]) (fun i => ((deg i : ℕ) : R[X]))
  rw [hJ] at hp
  have hr : -∑ S : Finset ι with Stable N S, (-1) ^ S.card *
      ((∑ i ∈ S, ((deg i : ℕ) : R[X])) * ∏ i ∈ S, (C (c i) * X ^ deg i)) =
      C s1 * X - C (2 * s2) * X ^ 2 + C (3 * s3) * X ^ 3 := by
    have hd := congrArg (fun p => -(X * derivative p)) hJ
    simp only [derivative_sum, Finset.mul_sum] at hd
    rw [← Finset.sum_neg_distrib] at hd ⊢
    have e : -(X * derivative (1 - C s1 * X + C s2 * X ^ 2 - C s3 * X ^ 3)) =
        C s1 * X - C (2 * s2) * X ^ 2 + C (3 * s3) * X ^ 3 := by
      simp only [derivative_sub, derivative_add, derivative_one, derivative_C_mul, derivative_X,
        derivative_X_pow, C_mul]
      simp
      ring
    rw [← e, ← hd]
    apply Finset.sum_congr rfl
    intro T _
    congr 1
    have h1 : ∏ i ∈ T, (C (c i) * X ^ deg i) = C (∏ i ∈ T, c i) * X ^ (∑ i ∈ T, deg i) := by
      rw [Finset.prod_mul_distrib, Finset.prod_pow_eq_pow_sum, map_prod]
    have h2 : ((-1 : R[X]) ^ T.card) = C ((-1) ^ T.card) := by simp
    rw [h1, h2, ← Nat.cast_sum]
    generalize (∑ i ∈ T, deg i) = m
    rw [derivative_C_mul, derivative_C_mul, derivative_X_pow]
    cases m with
    | zero => simp
    | succ m => simp [pow_succ]; ring
  rw [hr] at hp
  obtain ⟨_, key⟩ := newton f h1 h2 h3 hp
  rw [← key n hn]
  congr 1
  unfold HP
  rw [finset_sum_coeff]
  rw [← Finset.filter_filter, Finset.sum_filter]
  apply Finset.sum_congr rfl
  intro h _
  rw [mon_deg, ← Nat.cast_sum, ← C_eq_natCast, ← mul_assoc, ← C_mul, coeff_C_mul, coeff_X_pow]
  by_cases hh : hdeg deg h = n
  · simp [hh]
  · simp [hh, Ne.symm hh]

end FHM
