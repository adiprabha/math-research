import Mathlib

/-!
# Formal roots, Newton recursion, expansion into elementary symmetric polynomials
-/

set_option linter.unusedSectionVars false
set_option linter.deprecated false

open Finset Polynomial

namespace FHM

universe u

/-- Every triple `(s₁,s₂,s₃)` in a commutative ring is the triple of elementary symmetric
functions of three elements of an extension ring. -/
theorem exists_roots (R : Type u) [CommRing R] (s1 s2 s3 : R) :
    ∃ (S : Type u) (_ : CommRing S) (f : R →+* S) (r1 r2 r3 : S), Function.Injective f ∧
      f s1 = r1 + r2 + r3 ∧ f s2 = r1 * r2 + r1 * r3 + r2 * r3 ∧ f s3 = r1 * r2 * r3 := by
  rcases subsingleton_or_nontrivial R with hR | hR
  · exact ⟨R, inferInstance, RingHom.id R, 0, 0, 0, Function.injective_id,
      Subsingleton.elim _ _, Subsingleton.elim _ _, Subsingleton.elim _ _⟩
  let p : R[X] := X ^ 3 + (- C s1 * X ^ 2 + C s2 * X - C s3)
  have hpd : (- C s1 * X ^ 2 + C s2 * X - C s3 : R[X]).degree < (3 : ℕ) := by
    have : (- C s1 * X ^ 2 + C s2 * X - C s3 : R[X]) = C (-s1) * X ^ 2 + C s2 * X + C (-s3) := by
      simp [sub_eq_add_neg]
    rw [this]
    exact lt_of_le_of_lt degree_quadratic_le (by norm_cast)
  have hp : p.Monic := monic_X_pow_add hpd
  have hp' : p.degree = 3 := by
    rw [degree_add_eq_left_of_degree_lt (by rwa [degree_X_pow]), degree_X_pow]; rfl
  let S1 := AdjoinRoot p
  let f1 : R →+* S1 := AdjoinRoot.of p
  have hf1 : Function.Injective f1 :=
    AdjoinRoot.of.injective_of_monic_of_degree_pos hp (by rw [hp']; norm_num)
  let r1 : S1 := AdjoinRoot.root p
  have h1 : r1 ^ 3 - f1 s1 * r1 ^ 2 + f1 s2 * r1 - f1 s3 = 0 := by
    have := AdjoinRoot.eval₂_root p
    simp only [p, eval₂_add, eval₂_sub, eval₂_mul, eval₂_neg, eval₂_pow, eval₂_X, eval₂_C] at this
    linear_combination this
  have : Nontrivial S1 := hf1.nontrivial
  let c1 : S1 := f1 s1 - r1
  let c2 : S1 := f1 s2 - r1 * c1
  let q : S1[X] := X ^ 2 + (- C c1 * X + C c2)
  have hqd : (- C c1 * X + C c2 : S1[X]).degree < (2 : ℕ) := by
    rw [← C_neg]
    exact lt_of_le_of_lt degree_linear_le (by norm_cast)
  have hq : q.Monic := monic_X_pow_add hqd
  have hq' : q.degree = 2 := by
    rw [degree_add_eq_left_of_degree_lt (by rwa [degree_X_pow]), degree_X_pow]; rfl
  let S2 := AdjoinRoot q
  let f2 : S1 →+* S2 := AdjoinRoot.of q
  have hf2 : Function.Injective f2 :=
    AdjoinRoot.of.injective_of_monic_of_degree_pos hq (by rw [hq']; norm_num)
  let r2 : S2 := AdjoinRoot.root q
  have h2 : r2 ^ 2 - f2 c1 * r2 + f2 c2 = 0 := by
    have := AdjoinRoot.eval₂_root q
    simp only [q, eval₂_add, eval₂_mul, eval₂_neg, eval₂_pow, eval₂_X, eval₂_C] at this
    linear_combination this
  have h1' := congrArg f2 h1
  simp only [map_add, map_sub, map_mul, map_pow, map_zero] at h1'
  have e1 : f2 c1 = f2 (f1 s1) - f2 r1 := by simp [c1]
  have e2 : f2 c2 = f2 (f1 s2) - f2 r1 * (f2 (f1 s1) - f2 r1) := by simp [c2, c1]
  rw [e1, e2] at h2
  refine ⟨S2, inferInstance, f2.comp f1, f2 r1, r2, f2 (f1 s1) - f2 r1 - r2, hf2.comp hf1, ?_, ?_, ?_⟩
  · simp
  · simp only [RingHom.comp_apply]
    linear_combination h2
  · simp only [RingHom.comp_apply]
    linear_combination (-1 : S2) * h1' + f2 r1 * h2

/-- Newton's recursion identifies the coefficients of `P` with power sums of the roots. -/
theorem newton {R S : Type*} [CommRing R] [CommRing S] (f : R →+* S) {s1 s2 s3 : R} {r1 r2 r3 : S}
    (h1 : f s1 = r1 + r2 + r3) (h2 : f s2 = r1 * r2 + r1 * r3 + r2 * r3)
    (h3 : f s3 = r1 * r2 * r3) {P : R[X]}
    (hP : (1 - C s1 * X + C s2 * X ^ 2 - C s3 * X ^ 3) * P =
      C s1 * X - C (2 * s2) * X ^ 2 + C (3 * s3) * X ^ 3) :
    P.coeff 0 = 0 ∧ ∀ n, 1 ≤ n → f (P.coeff n) = r1 ^ n + r2 ^ n + r3 ^ n := by
  have hP' : P = C s1 * (X ^ 1 * P) - C s2 * (X ^ 2 * P) + C s3 * (X ^ 3 * P) +
      (C s1 * X ^ 1 - C (2 * s2) * X ^ 2 + C (3 * s3) * X ^ 3) := by
    linear_combination hP
  have c0 : P.coeff 0 = 0 := by
    have := congrArg (fun p => coeff p 0) hP'
    simpa [coeff_X_pow_mul', coeff_X_pow] using this
  have c1 : P.coeff 1 = s1 := by
    have := congrArg (fun p => coeff p 1) hP'
    simp only [coeff_add, coeff_sub, coeff_C_mul, coeff_X_pow_mul', coeff_X_pow] at this
    simpa [c0] using this
  have c2 : P.coeff 2 = s1 * P.coeff 1 - 2 * s2 := by
    have := congrArg (fun p => coeff p 2) hP'
    simp only [coeff_add, coeff_sub, coeff_C_mul, coeff_X_pow_mul', coeff_X_pow] at this
    simp [c0] at this
    linear_combination this
  have c3 : P.coeff 3 = s1 * P.coeff 2 - s2 * P.coeff 1 + 3 * s3 := by
    have := congrArg (fun p => coeff p 3) hP'
    simp only [coeff_add, coeff_sub, coeff_C_mul, coeff_X_pow_mul', coeff_X_pow] at this
    simp [c0] at this
    linear_combination this
  have cn : ∀ n, P.coeff (n + 4) =
      s1 * P.coeff (n + 3) - s2 * P.coeff (n + 2) + s3 * P.coeff (n + 1) := by
    intro n
    have := congrArg (fun p => coeff p (n + 4)) hP'
    simp only [coeff_add, coeff_sub, coeff_C_mul, coeff_X_pow_mul', coeff_X_pow] at this
    simp at this
    linear_combination this
  refine ⟨c0, ?_⟩
  have key : ∀ n, f (P.coeff (n + 1)) = r1 ^ (n + 1) + r2 ^ (n + 1) + r3 ^ (n + 1) ∧
      f (P.coeff (n + 2)) = r1 ^ (n + 2) + r2 ^ (n + 2) + r3 ^ (n + 2) ∧
      f (P.coeff (n + 3)) = r1 ^ (n + 3) + r2 ^ (n + 3) + r3 ^ (n + 3) := by
    intro n
    induction n with
    | zero =>
      have k1 : f (P.coeff 1) = r1 + r2 + r3 := by rw [c1, h1]
      have k2 : f (P.coeff 2) = r1 ^ 2 + r2 ^ 2 + r3 ^ 2 := by
        rw [c2]; simp only [map_sub, map_mul, map_ofNat, h1, h2, k1]; ring
      have k3 : f (P.coeff 3) = r1 ^ 3 + r2 ^ 3 + r3 ^ 3 := by
        rw [c3]; simp only [map_sub, map_add, map_mul, map_ofNat, h1, h2, h3, k1, k2]; ring
      exact ⟨by simpa using k1, by simpa using k2, by simpa using k3⟩
    | succ n ih =>
      obtain ⟨i1, i2, i3⟩ := ih
      refine ⟨i2, i3, ?_⟩
      show f (P.coeff (n + 4)) = r1 ^ (n + 4) + r2 ^ (n + 4) + r3 ^ (n + 4)
      rw [cn]; simp only [map_sub, map_add, map_mul, h1, h2, h3, i1, i2, i3]; ring
  intro n hn
  obtain ⟨m, rfl⟩ : ∃ m, n = m + 1 := ⟨n - 1, by omega⟩
  exact (key m).1

/-- `e_k(x)`. -/
def ek {S : Type*} [CommRing S] {N : ℕ} (x : Fin N → S) (k : ℕ) : S :=
  ∑ T ∈ powersetCard k univ, ∏ i ∈ T, x i

theorem prod_one_add_root {S : Type*} [CommRing S] {N : ℕ} (x : Fin N → S) (r : S) (K : ℕ)
    (hK : N < K) : ∏ i, (1 + r * x i) = ∑ k ∈ range K, r ^ k * ek x k := by
  rw [Finset.prod_one_add, Finset.sum_powerset]
  have : ∀ k, ∑ t ∈ powersetCard k univ, ∏ i ∈ t, r * x i = r ^ k * ek x k := by
    intro k
    unfold ek
    rw [Finset.mul_sum]
    apply Finset.sum_congr rfl
    intro t ht
    rw [Finset.prod_mul_distrib, Finset.prod_const, (Finset.mem_powersetCard.1 ht).2]
  simp_rw [this]
  rw [card_univ, Fintype.card_fin]
  apply Finset.sum_subset
  · intro k hk; simp at hk ⊢; omega
  · intro k _ hk
    have : powersetCard k (univ : Finset (Fin N)) = ∅ := by
      apply Finset.powersetCard_eq_empty.2; simp at hk ⊢; omega
    simp [ek, this]

/-- The symmetrised monomial. -/
def symMon {S : Type*} [CommRing S] (r1 r2 r3 : S) (a b c : ℕ) : S :=
  r1 ^ a * r2 ^ b * r3 ^ c + r1 ^ a * r3 ^ b * r2 ^ c + r2 ^ a * r1 ^ b * r3 ^ c +
  r2 ^ a * r3 ^ b * r1 ^ c + r3 ^ a * r1 ^ b * r2 ^ c + r3 ^ a * r2 ^ b * r1 ^ c

theorem prod3 {S : Type*} [CommRing S] {N : ℕ} (x : Fin N → S) (r1 r2 r3 : S) (K : ℕ) (hK : N < K) :
    ∏ i, (1 + r1 * x i) * (1 + r2 * x i) * (1 + r3 * x i) =
      ∑ a ∈ range K, ∑ b ∈ range K, ∑ c ∈ range K,
        r1 ^ a * r2 ^ b * r3 ^ c * (ek x a * ek x b * ek x c) := by
  rw [Finset.prod_mul_distrib, Finset.prod_mul_distrib, prod_one_add_root x r1 K hK,
    prod_one_add_root x r2 K hK, prod_one_add_root x r3 K hK, Finset.sum_mul_sum, Finset.sum_mul]
  apply Finset.sum_congr rfl; intro a _
  rw [Finset.sum_mul]
  apply Finset.sum_congr rfl; intro b _
  rw [Finset.mul_sum]
  apply Finset.sum_congr rfl; intro c _
  ring

theorem expand {S : Type*} [CommRing S] {N : ℕ} (x : Fin N → S) {s1 s2 s3 : S} (r1 r2 r3 : S)
    (h1 : s1 = r1 + r2 + r3) (h2 : s2 = r1 * r2 + r1 * r3 + r2 * r3) (h3 : s3 = r1 * r2 * r3)
    (K : ℕ) (hK : N < K) :
    6 * ∏ i, (1 + s1 * x i + s2 * x i ^ 2 + s3 * x i ^ 3) =
      ∑ a ∈ range K, ∑ b ∈ range K, ∑ c ∈ range K,
        symMon r1 r2 r3 a b c * (ek x a * ek x b * ek x c) := by
  have e : ∀ u v w : S, s1 = u + v + w → s2 = u * v + u * w + v * w → s3 = u * v * w →
      ∏ i, (1 + s1 * x i + s2 * x i ^ 2 + s3 * x i ^ 3) = ∑ a ∈ range K, ∑ b ∈ range K,
        ∑ c ∈ range K, u ^ a * v ^ b * w ^ c * (ek x a * ek x b * ek x c) := by
    intro u v w e1 e2 e3
    rw [← prod3 x u v w K hK]
    apply Finset.prod_congr rfl
    intro i _
    rw [e1, e2, e3]; ring
  have a1 := e r1 r2 r3 (by rw [h1]) (by rw [h2]) (by rw [h3])
  have a2 := e r1 r3 r2 (by rw [h1]; ring) (by rw [h2]; ring) (by rw [h3]; ring)
  have a3 := e r2 r1 r3 (by rw [h1]; ring) (by rw [h2]; ring) (by rw [h3]; ring)
  have a4 := e r2 r3 r1 (by rw [h1]; ring) (by rw [h2]; ring) (by rw [h3]; ring)
  have a5 := e r3 r1 r2 (by rw [h1]; ring) (by rw [h2]; ring) (by rw [h3]; ring)
  have a6 := e r3 r2 r1 (by rw [h1]; ring) (by rw [h2]; ring) (by rw [h3]; ring)
  have : (6 : S) * ∏ i, (1 + s1 * x i + s2 * x i ^ 2 + s3 * x i ^ 3) =
      ∏ i, (1 + s1 * x i + s2 * x i ^ 2 + s3 * x i ^ 3) +
      ∏ i, (1 + s1 * x i + s2 * x i ^ 2 + s3 * x i ^ 3) +
      ∏ i, (1 + s1 * x i + s2 * x i ^ 2 + s3 * x i ^ 3) +
      ∏ i, (1 + s1 * x i + s2 * x i ^ 2 + s3 * x i ^ 3) +
      ∏ i, (1 + s1 * x i + s2 * x i ^ 2 + s3 * x i ^ 3) +
      ∏ i, (1 + s1 * x i + s2 * x i ^ 2 + s3 * x i ^ 3) := by ring
  rw [this]
  nth_rw 1 [a1]; nth_rw 1 [a2]; nth_rw 1 [a3]; nth_rw 1 [a4]; nth_rw 1 [a5]; rw [a6]
  simp_rw [← Finset.sum_add_distrib]
  apply Finset.sum_congr rfl; intro a _
  apply Finset.sum_congr rfl; intro b _
  apply Finset.sum_congr rfl; intro c _
  unfold symMon; ring

end FHM
