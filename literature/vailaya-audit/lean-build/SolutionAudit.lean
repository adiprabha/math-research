/-
Copyright (c) 2026 Aarush Vailaya. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Aarush Vailaya
-/
import Mathlib
import ProperCircularArc

/-!
# Solution: the main statements, proved from the `ProperCircularArc` library

The definitions are copied verbatim from `Challenge.lean`; the comparator checks that they are
identical, constant by constant. The bridge lemmas identify them with the library definitions,
and the theorems are the corresponding library theorems.
-/

noncomputable section

open Finset MvPolynomial

namespace Comparator

/-! ## Chromatic symmetric functions -/

open Classical in
/-- The chromatic symmetric function `X_G(x_1, …, x_N)`: the sum of `∏_v x_{κ(v)}` over all proper
colourings `κ : V → Fin N`, that is, colourings with `κ u ≠ κ v` whenever `u` and `v` are adjacent
(Definition 2 of the paper). -/
def chromSym {V : Type*} [Fintype V] [DecidableEq V] (N : ℕ) (G : SimpleGraph V) :
    MvPolynomial (Fin N) ℚ :=
  ∑ κ : V → Fin N, if ∀ u v, G.Adj u v → κ u ≠ κ v then ∏ v, X (κ v) else 0

/-! ## Graph classes -/

/-- The preimage in `ℝ` of the closed arc `[s, s + ℓ]` of the circle `ℝ/ℤ`. -/
def arcLift (s ℓ : ℝ) : Set ℝ := {x | ∃ m : ℤ, s + m ≤ x ∧ x ≤ s + ℓ + m}

/-- `G` is a *proper circular arc graph*: there are closed arcs `[s_v, s_v + ℓ_v]` of the circle
`ℝ/ℤ`, with `0 ≤ ℓ_v < 1`, none of which contains another, such that two distinct vertices are
adjacent exactly when their arcs intersect. -/
def IsPCA {V : Type*} (G : SimpleGraph V) : Prop :=
  ∃ s ℓ : V → ℝ, (∀ v, 0 ≤ ℓ v ∧ ℓ v < 1) ∧
    (∀ u v, u ≠ v → ¬arcLift (s u) (ℓ u) ⊆ arcLift (s v) (ℓ v)) ∧
    ∀ u v, G.Adj u v ↔ u ≠ v ∧ (arcLift (s u) (ℓ u) ∩ arcLift (s v) (ℓ v)).Nonempty

/-- `G` is a *natural unit interval graph* on `0, …, n - 1`: if `i < j` are adjacent, then so are
`i, l` and `l, j` for every `i < l < j` (Definition 3 of the paper). -/
def IsNUIG {n : ℕ} (G : SimpleGraph (Fin n)) : Prop :=
  ∀ i j : Fin n, i < j → G.Adj i j → ∀ l : Fin n, i < l → l < j → G.Adj i l ∧ G.Adj l j

/-- The identification of vertex `n + r` with vertex `r`, for `r < k`. -/
def piN {n k : ℕ} (hk : k ≤ n) (u : Fin (n + k)) : Fin n :=
  if h : (u : ℕ) < n then ⟨u, h⟩ else ⟨u - n, by have := u.2; omega⟩

/-- The trace `tr 𝐆` of the marked graph `𝐆 = (G, (n+1, …, n+k), (1, …, k))`: the graph on
`0, …, n - 1` obtained from `G` by identifying vertex `n + r` with vertex `r` for `r < k`
(Definition 4 of the paper). -/
def cycTrace {n k : ℕ} (hk : k ≤ n) (G : SimpleGraph (Fin (n + k))) : SimpleGraph (Fin n) where
  Adj p q := p ≠ q ∧ ∃ u v, piN hk u = p ∧ piN hk v = q ∧ G.Adj u v
  symm := ⟨fun _ _ ⟨hpq, u, v, hu, hv, h⟩ => ⟨hpq.symm, v, u, hv, hu, h.symm⟩⟩
  loopless := ⟨fun _ h => h.1 rfl⟩

/-! ## Hikita's tableaux -/

/-- The coefficient `A(y ∣ σ)` of the paper, for a set `σ` of positive integers:
`A(1 ∣ σ) = ∏_{t ∈ σ} (t - 1)/t`,
`A(s + 1 ∣ σ) = (s + 1)/s · ∏_{t ∈ σ, t ≠ s} (s - t + 1)/(s - t)` for `s ∈ σ`,
and `A(y ∣ σ) = 0` otherwise. -/
def A (y : ℕ) (σ : Finset ℕ) : ℚ :=
  if y = 1 then ∏ t ∈ σ, ((t : ℚ) - 1) / t
  else if y - 1 ∈ σ then
    (y : ℚ) / ((y : ℚ) - 1) * ∏ t ∈ σ.erase (y - 1), ((y : ℚ) - t) / ((y : ℚ) - 1 - t)
  else 0

/-- `e_j(x_1, …, x_N)`, as an element of the field of rational functions. -/
def e (N j : ℕ) : FractionRing (MvPolynomial (Fin N) ℚ) :=
  algebraMap (MvPolynomial (Fin N) ℚ) _ (esymm (Fin N) ℚ j)

open Classical in
/-- The columns `c_T(N(v))` of the smaller neighbours of `v`. -/
def nbrCols {N n : ℕ} (G : SimpleGraph (Fin n)) (c : Fin n → Fin N) (v : Fin n) : Finset ℕ :=
  (univ.filter fun u => u < v ∧ G.Adj u v).image fun u => (c u : ℕ) + 1

/-- The weight of a tableau built from `T_j` by adding the vertices `v ≥ k` of `G`, where `c`
gives the columns of all vertices: `∏_{v ≥ k} A(c_T(v) ∣ c_T(N(v))) · e_{c_T(v)} / e_{c_T(v) - 1}`,
with `e_0 = 1`. -/
def weight (N : ℕ) {n : ℕ} (G : SimpleGraph (Fin n)) (k : ℕ) (c : Fin n → Fin N) :
    FractionRing (MvPolynomial (Fin N) ℚ) :=
  ∏ v : Fin n, if k ≤ (v : ℕ) then
    (A ((c v : ℕ) + 1) (nbrCols G c v) : FractionRing (MvPolynomial (Fin N) ℚ)) *
      (e N ((c v : ℕ) + 1) / e N (c v))
  else 1

/-- The height of column `y + 1` of the starting tableau `T_j`, whose row `r < k` has length
`c r + 1`. -/
def initH {N n : ℕ} (k : ℕ) (c : Fin n → Fin N) (y : ℕ) : ℕ :=
  (univ.filter fun r : Fin n => (r : ℕ) < k ∧ y ≤ (c r : ℕ)).card

/-- The number of vertices `k ≤ u < t` placed in column `y + 1`. -/
def addH {N n : ℕ} (k : ℕ) (c : Fin n → Fin N) (t y : ℕ) : ℕ :=
  (univ.filter fun u : Fin n => k ≤ (u : ℕ) ∧ (u : ℕ) < t ∧ (c u : ℕ) = y).card

/-- The height of column `y + 1` just before vertex `t` is added. -/
def colH {N n : ℕ} (k : ℕ) (c : Fin n → Fin N) (t y : ℕ) : ℕ := initH k c y + addH k c t y

/-- `c` describes a tableau: starting from `T_j` (rows of lengths `c 0 + 1, …, c (k-1) + 1`), each
vertex `v ≥ k` is added, in increasing order, on top of column `c v + 1`, and the shape stays a
partition, i.e. this column is the first one or is shorter than the column to its left. Rows
and columns then increase automatically, since each new vertex is the largest entry. -/
def IsTableau {N n : ℕ} (k : ℕ) (c : Fin n → Fin N) : Prop :=
  ∀ v : Fin n, k ≤ (v : ℕ) → (c v : ℕ) = 0 ∨ colH k c v (c v) < colH k c v ((c v : ℕ) - 1)

/-! ## Bridges to the library -/

open ProperCircularArc in
lemma chromSym_eq {V : Type*} [Fintype V] [DecidableEq V] (N : ℕ) (G : SimpleGraph V) :
    chromSym N G = ProperCircularArc.chromSym N G := by
  classical
  unfold chromSym ProperCircularArc.chromSym
  refine Finset.sum_congr rfl fun κ _ => ?_
  by_cases h : ∀ u v, G.Adj u v → κ u ≠ κ v
  · rw [if_pos h, if_pos (show IsProper G κ from h)]
  · rw [if_neg h, if_neg (show ¬IsProper G κ from h)]

lemma isPCA_lib {V : Type*} {G : SimpleGraph V} (hG : IsPCA G) : ProperCircularArc.IsPCA G := by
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

lemma cycTrace_eq {n k : ℕ} (hk : k ≤ n) (G : SimpleGraph (Fin (n + k))) :
    cycTrace hk G = ProperCircularArc.cycTrace hk G := rfl

open ProperCircularArc in
lemma A_eq_Acoef {y : ℕ} {s : Finset ℕ} (hy : 1 ≤ y) (hs : 0 ∉ s) : A y s = Acoef y s := by
  unfold A Acoef
  by_cases h1 : y = 1
  · subst h1
    rw [if_pos rfl]
    by_cases hs1 : 1 ∈ s
    · rw [if_neg (fun h => (mem_Tset.1 h).1 hs1)]
      exact Finset.prod_eq_zero hs1 (by norm_num)
    · rw [if_pos (mem_Tset.2 ⟨hs1, Or.inl rfl⟩), cfac, if_pos rfl, one_mul, Nat.sub_self,
        Finset.erase_eq_of_notMem hs]
      refine Finset.prod_congr rfl fun t ht => ?_
      have ht0 : (t : ℚ) ≠ 0 := by
        intro h
        have : t = 0 := by exact_mod_cast h
        exact hs (this ▸ ht)
      push_cast
      rw [div_eq_div_iff ht0 (by intro h; apply ht0; linarith)]
      ring
  · rw [if_neg h1]
    by_cases hm : y - 1 ∈ s
    · rw [if_pos hm]
      by_cases hys : y ∈ s
      · rw [if_neg (fun h => (mem_Tset.1 h).1 hys)]
        refine mul_eq_zero_of_right _ (Finset.prod_eq_zero (Finset.mem_erase.2 ⟨by omega, hys⟩) ?_)
        simp
      · rw [if_pos (mem_Tset.2 ⟨hys, Or.inr ⟨hy, hm⟩⟩), cfac, if_neg h1]
    · rw [if_neg hm, if_neg]
      intro h
      rcases (mem_Tset.1 h).2 with h' | ⟨_, h'⟩
      · exact h1 h'
      · exact hm h'

open ProperCircularArc in
lemma weight_eq (N : ℕ) {n : ℕ} (G : SimpleGraph (Fin n)) (k : ℕ) (c : Fin n → Fin N) :
    weight N G k c = hwt N G k c := by
  unfold weight hwt
  refine Finset.prod_congr rfl fun v _ => ?_
  split_ifs
  · have hs : 0 ∉ nbrCols G c v := by
      intro h
      obtain ⟨u, _, hu⟩ := Finset.mem_image.1 h
      omega
    rw [A_eq_Acoef (by omega) hs, div_eq_mul_inv]
    rfl
  · rfl

/-! ## The main theorems -/

/-- **Theorem 21**. -/
theorem pca_epositive {V : Type*} [Fintype V] [DecidableEq V] (G : SimpleGraph V)
    (hG : IsPCA G) :
    ∃ P : MvPolynomial ℕ ℚ, (∀ d, 0 ≤ P.coeff d) ∧
      ∀ N, aeval (fun j : ℕ => esymm (Fin N) ℚ (j + 1)) P = chromSym N G := by
  obtain ⟨h1, h2⟩ := ProperCircularArc.pca_graph_epositive_infinite G (isPCA_lib hG)
  exact ⟨_, h1, fun N => by rw [chromSym_eq]; exact h2 N⟩

/-- **Theorem 23**. -/
theorem nuig_epositive {n : ℕ} (G : SimpleGraph (Fin n)) (hG : IsNUIG G) :
    ∃ P : MvPolynomial ℕ ℚ, (∀ d, 0 ≤ P.coeff d) ∧
      ∀ N, aeval (fun j : ℕ => esymm (Fin N) ℚ (j + 1)) P = chromSym N G := by
  classical
  obtain ⟨h1, h2⟩ := ProperCircularArc.nuig_epositive_infinite G hG
  exact ⟨_, h1, fun N => by rw [chromSym_eq]; exact h2 N⟩

open Classical in
/-- **Theorem 1**. -/
theorem pca_formula {n k : ℕ} (G : SimpleGraph (Fin (n + k))) (hG : IsNUIG G) (hk : k ≤ n)
    (hin : ∀ i j : Fin (n + k), (i : ℕ) < k → (j : ℕ) < k → i ≠ j → G.Adj i j)
    (hout : ∀ i j : Fin (n + k), n ≤ (i : ℕ) → n ≤ (j : ℕ) → i ≠ j → G.Adj i j)
    (hloop : ∀ r : ℕ, (hr : r < k) → ¬G.Adj ⟨n + r, by omega⟩ ⟨r, by omega⟩) (N : ℕ) :
    algebraMap (MvPolynomial (Fin N) ℚ) (FractionRing (MvPolynomial (Fin N) ℚ))
        (chromSym N (cycTrace hk G)) =
      ∑ j : Fin k ↪ Fin N, ∑ c : Fin (n + k) → Fin N,
        if ((∀ r, c (Fin.natAdd n r) = j r) ∧ (∀ r, c (Fin.castLE (by omega) r) = j r)) ∧
          IsTableau k c then weight N G k c else 0 := by
  rw [chromSym_eq, cycTrace_eq,
    ProperCircularArc.pca_formula_tableaux G hG hk hin hout hloop N]
  refine Fintype.sum_congr _ _ fun j => Fintype.sum_congr _ _ fun c => ?_
  rw [weight_eq]
  rfl

end Comparator

#print axioms Comparator.pca_epositive
#check @Comparator.pca_epositive
