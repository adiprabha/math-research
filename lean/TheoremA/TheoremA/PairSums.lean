import TheoremA.Tuples
import TheoremA.Finite4
import TheoremA.Finite6
import TheoremA.Finite8
import TheoremA.PowerSums

/-!
# Lemma 4 and the pair monoid polynomial (first half of Proposition 5)
-/

set_option linter.unusedSectionVars false
set_option linter.deprecated false

open Finset

namespace FHM

universe u
variable {V : Type u} [Fintype V] [DecidableEq V] {G : SimpleGraph V}

/-- monomial of a tuple -/
noncomputable def W {n : ℕ} (f : Fin n → V) : SF V := ∏ i, zv (f i)

theorem perm_sum {n : ℕ} (Φ : (Fin n → V) → SF V) (s : Fin n → Fin n)
    (hs : Function.Injective s) : ∑ f, Φ (f ∘ s) * W f = ∑ f, Φ f * W f := by
  let σ : Fin n ≃ Fin n := Equiv.ofBijective s (Finite.injective_iff_bijective.1 hs)
  have h1 : ∀ f : Fin n → V, W (f ∘ s) = W f := by
    intro f
    unfold W
    exact σ.prod_comp fun i => zv (f i)
  have h2 := (Equiv.arrowCongr σ.symm (Equiv.refl V)).sum_comp fun f => Φ f * W f
  rw [← h2]
  apply Finset.sum_congr rfl
  intro f _
  have : (Equiv.arrowCongr σ.symm (Equiv.refl V)) f = f ∘ s := by
    funext i; simp [σ]
  rw [this, h1]

theorem list_perm {n : ℕ} (Φ : (Fin n → V) → Bool) (L : List (Fin n → Fin n))
    (hL : ∀ s ∈ L, Function.Injective s) :
    (L.length : SF V) * ∑ f, ind (Φ f) * W f =
      ∑ f, (((L.map fun s => (Φ (f ∘ s)).toNat).sum : ℕ) : SF V) * W f := by
  induction L with
  | nil => simp
  | cons s L ih =>
    have h1 := ih fun t ht => hL t (List.mem_cons_of_mem _ ht)
    have h2 := perm_sum (fun f => (ind (Φ f) : SF V)) s (hL s List.mem_cons_self)
    simp only [List.length_cons, List.map_cons, List.sum_cons, Nat.cast_add, Nat.cast_one, add_mul,
      Finset.sum_add_distrib, one_mul]
    rw [h1, ← h2, add_comm]
    rfl

/-- Conflict relation on pairs. -/
def Np (e f : Pr G) : Prop := e ≠ f ∧ ¬HasTri G (e.1 ∪ f.1)

theorem Np_symm (e f : Pr G) (h : Np e f) : Np f e :=
  ⟨h.1.symm, by rw [Finset.union_comm]; exact h.2⟩

theorem Pr.exists (e : Pr G) : ∃ a b, bb G a b = true ∧ e.1 = {a, b} := by
  obtain ⟨e, he, hs⟩ := e
  obtain ⟨a, b, hab, rfl⟩ := Finset.card_eq_two.1 he
  exact ⟨a, b, (stable_pair hab).1 hs, rfl⟩

theorem Pr.not_disjoint (e : Pr G) : ¬Disjoint e.1 e.1 := by
  rw [disjoint_self]
  intro h
  have := e.2.1
  rw [h] at this; simp at this

theorem zs_pair {a b : V} (h : bb G a b = true) : zs {a, b} = zv a * zv b :=
  Finset.prod_pair (bb_iff.1 h).1

theorem zs_triple {a b c : V} (h : (bb G a b && (bb G a c && bb G b c)) = true) :
    zs {a, b, c} = zv a * (zv b * zv c) := by
  simp only [Bool.and_eq_true, bb_iff] at h
  unfold zs
  rw [Finset.prod_insert (by simp [h.1.1, h.2.1.1]), Finset.prod_pair h.2.2.1]

open Classical in
/-- `i_k` -/
noncomputable def ii (G : SimpleGraph V) (k : ℕ) : SF V :=
  ∑ S : Finset (Pr G) with Stable (Np (G := G)) S ∧ S.card = k, ∏ e ∈ S, zs e.1

theorem ii_zero : ii G 0 = 1 := by
  classical
  unfold ii
  rw [Finset.sum_eq_single ∅]
  · simp
  · intro S hS hne
    exact absurd (Finset.card_eq_zero.1 (Finset.mem_filter.1 hS).2.2) hne
  · intro h; exact absurd (by simp [Stable]) h

theorem sg_one : sg G 1 = ∑ a, zv a := by
  classical
  unfold sg
  symm
  refine Finset.sum_bij (fun a _ => {a}) ?_ ?_ ?_ ?_
  · intro a _
    rw [mem_filter]
    refine ⟨mem_univ _, ?_, card_singleton _⟩
    intro i hi j hj
    rw [mem_singleton] at hi hj
    subst hi; subst hj; exact G.irrefl
  · intro a _ b _ h; simpa using h
  · intro S hS
    simp only [mem_filter, mem_univ, true_and] at hS
    obtain ⟨a, rfl⟩ := Finset.card_eq_one.1 hS.2
    exact ⟨a, mem_univ _, rfl⟩
  · intro a _; simp

theorem ii_one : ii G 1 = sg G 2 := by
  classical
  have h1 : ii G 1 = ∑ e : Pr G, zs e.1 := by
    unfold ii
    symm
    refine Finset.sum_bij (fun a _ => {a}) ?_ ?_ ?_ ?_
    · intro a _
      simp [Stable, Np]
    · intro a _ b _ h; simpa using h
    · intro S hS
      simp only [mem_filter, mem_univ, true_and] at hS
      obtain ⟨a, rfl⟩ := Finset.card_eq_one.1 hS.2
      exact ⟨a, mem_univ _, rfl⟩
    · intro a _; simp
  rw [h1]
  unfold sg zs
  symm
  exact Finset.sum_subtype _ (by simp [and_comm]) _

open Classical in
theorem two_ii : 2 * ii G 2 = ∑ e : Pr G, ∑ f : Pr G,
    if HasTri G (e.1 ∪ f.1) then zs e.1 * zs f.1 else 0 := by
  have h2 := sum_card_eq 2 (fun S : Finset (Pr G) =>
    if Stable (Np (G := G)) S then ∏ e ∈ S, zs e.1 else 0)
  have h1 : ii G 2 = ∑ S : Finset (Pr G) with S.card = 2,
      if Stable (Np (G := G)) S then ∏ e ∈ S, zs e.1 else 0 := by
    rw [ii, ← Finset.sum_filter, Finset.filter_filter]
    apply Finset.sum_congr _ fun _ _ => rfl
    ext S; simp [and_comm]
  rw [← h1] at h2
  have h6 : ((Nat.factorial 2 : ℕ) : SF V) = 2 := by norm_num [Nat.factorial]
  rw [h6] at h2
  rw [h2, sum_cons]
  apply Finset.sum_congr rfl; intro e _
  rw [sum_cons]
  apply Finset.sum_congr rfl; intro f _
  rw [sum_nil]
  have him : univ.image ![e, f] = {e, f} := by
    ext x; simp [Fin.exists_fin_two, eq_comm]
  have hinj : Function.Injective ![e, f] ↔ e ≠ f := by
    constructor
    · intro h e
      have := @h 0 1 (by simpa using e)
      simp at this
    · intro h i j hij
      fin_cases i <;> fin_cases j <;> simp_all
  rw [him, if_congr hinj rfl rfl]
  by_cases hef : e = f
  · subst hef
    simp [zs_mul_self e.not_disjoint]
  · rw [if_pos hef, Finset.prod_pair hef]
    congr 1
    have h3 := Np_symm f e
    have h4 := Np_symm e f
    have : Np e f ↔ ¬HasTri G (e.1 ∪ f.1) := by simp [Np, hef]
    have h5 : ¬Np e e := by simp [Np]
    have h6 : ¬Np f f := by simp [Np]
    simp only [Stable, mem_insert, mem_singleton, forall_eq_or_imp, forall_eq]
    apply propext
    tauto

theorem stable3 {ι : Type*} [DecidableEq ι] {N : ι → ι → Prop} (hN : ∀ i j, N i j → N j i)
    (hi : ∀ i, ¬N i i) {e f g : ι} :
    Stable N {e, f, g} ↔ ¬N e f ∧ ¬N e g ∧ ¬N f g := by
  constructor
  · intro h
    exact ⟨h e (by simp) f (by simp), h e (by simp) g (by simp), h f (by simp) g (by simp)⟩
  · rintro ⟨h1, h2, h3⟩ i hi' j hj'
    simp only [mem_insert, mem_singleton] at hi' hj'
    rcases hi' with rfl | rfl | rfl <;> rcases hj' with rfl | rfl | rfl <;>
      first
      | exact hi _
      | assumption
      | exact fun h => h1 (hN _ _ h)
      | exact fun h => h2 (hN _ _ h)
      | exact fun h => h3 (hN _ _ h)

open Classical in
theorem six_ii : 6 * ii G 3 = ∑ e : Pr G, ∑ f : Pr G, ∑ g : Pr G,
    if HasTri G (e.1 ∪ f.1) ∧ HasTri G (e.1 ∪ g.1) ∧ HasTri G (f.1 ∪ g.1) then
      zs e.1 * (zs f.1 * zs g.1) else 0 := by
  have h2 := sum_card_eq 3 (fun S : Finset (Pr G) =>
    if Stable (Np (G := G)) S then ∏ e ∈ S, zs e.1 else 0)
  have h1 : ii G 3 = ∑ S : Finset (Pr G) with S.card = 3,
      if Stable (Np (G := G)) S then ∏ e ∈ S, zs e.1 else 0 := by
    rw [ii, ← Finset.sum_filter, Finset.filter_filter]
    apply Finset.sum_congr _ fun _ _ => rfl
    ext S; simp [and_comm]
  rw [← h1] at h2
  have h6 : ((Nat.factorial 3 : ℕ) : SF V) = 6 := by norm_num [Nat.factorial]
  rw [h6] at h2
  rw [h2, sum_cons]
  apply Finset.sum_congr rfl; intro e _
  rw [sum_cons]
  apply Finset.sum_congr rfl; intro f _
  rw [sum_cons]
  apply Finset.sum_congr rfl; intro g _
  rw [sum_nil]
  have him : univ.image ![e, f, g] = {e, f, g} := by
    ext x; simp [Fin.exists_fin_succ, eq_comm]
  have hinj : Function.Injective ![e, f, g] ↔ e ≠ f ∧ e ≠ g ∧ f ≠ g := by
    constructor
    · intro h
      refine ⟨fun e => ?_, fun e => ?_, fun e => ?_⟩
      · have := @h 0 1 (by simpa using e); simp at this
      · have := @h 0 2 (by simpa using e); simp at this
      · have := @h 1 2 (by simpa using e); simp at this
    · rintro ⟨h1, h2, h3⟩ i j hij
      fin_cases i <;> fin_cases j <;> simp_all
  rw [him, if_congr hinj rfl rfl]
  by_cases hef : e = f
  · subst hef
    simp [← mul_assoc, zs_mul_self e.not_disjoint]
  by_cases heg : e = g
  · subst heg
    have : zs e.1 * (zs f.1 * zs e.1) = 0 := by
      rw [mul_left_comm, zs_mul_self e.not_disjoint, mul_zero]
    simp [this]
  by_cases hfg : f = g
  · subst hfg
    simp [zs_mul_self f.not_disjoint]
  rw [if_pos ⟨hef, heg, hfg⟩, Finset.prod_insert (by simp [hef, heg]), Finset.prod_pair hfg]
  congr 1
  have a1 : Np e f ↔ ¬HasTri G (e.1 ∪ f.1) := by simp [Np, hef]
  have a2 : Np e g ↔ ¬HasTri G (e.1 ∪ g.1) := by simp [Np, heg]
  have a3 : Np f g ↔ ¬HasTri G (f.1 ∪ g.1) := by simp [Np, hfg]
  rw [stable3 Np_symm (fun e h => h.1 rfl), a1, a2, a3, not_not, not_not, not_not]

theorem sum4 (F : V → V → V → V → SF V) :
    ∑ a, ∑ b, ∑ c, ∑ d, F a b c d = ∑ f : Fin 4 → V, F (f 0) (f 1) (f 2) (f 3) := by
  simp only [sum_cons, sum_nil]; rfl

theorem sum6 (F : V → V → V → V → V → V → SF V) :
    ∑ a, ∑ b, ∑ c, ∑ d, ∑ e, ∑ g, F a b c d e g =
      ∑ f : Fin 6 → V, F (f 0) (f 1) (f 2) (f 3) (f 4) (f 5) := by
  simp only [sum_cons, sum_nil]; rfl

theorem W4 (f : Fin 4 → V) : W f = zv (f 0) * zv (f 1) * (zv (f 2) * zv (f 3)) := by
  simp [W, Fin.prod_univ_succ]; ring

theorem W6 (f : Fin 6 → V) : W f = zv (f 0) * zv (f 1) * (zv (f 2) * zv (f 3) *
    (zv (f 4) * zv (f 5))) := by
  simp [W, Fin.prod_univ_succ]; ring

open Classical in
theorem eight_ii : 8 * ii G 2 = ∑ f : Fin 4 → V, ind (Phi4 (bb G) f) * W f := by
  have h1 : ∀ e : Pr G, 2 * ∑ f : Pr G, (if HasTri G (e.1 ∪ f.1) then zs e.1 * zs f.1 else 0) =
      ∑ c, ∑ d, ind (bb G c d) *
        (if HasTri G (e.1 ∪ {c, d}) then zs e.1 * zs {c, d} else 0) := fun e =>
    pair_sum fun f => if HasTri G (e.1 ∪ f) then zs e.1 * zs f else 0
  have h2 := pair_sum (G := G) fun e => ∑ c, ∑ d, ind (bb G c d) *
        (if HasTri G (e ∪ {c, d}) then zs e * zs {c, d} else 0)
  calc 8 * ii G 2 = 2 * (2 * (2 * ii G 2)) := by ring
    _ = 2 * ∑ e : Pr G, 2 * ∑ f : Pr G,
        (if HasTri G (e.1 ∪ f.1) then zs e.1 * zs f.1 else 0) := by
        rw [two_ii, Finset.mul_sum]
    _ = _ := by
      simp_rw [h1]
      rw [h2]
      have := sum4 fun a b c d => ind (phi2 (bb G a b) (bb G c d) (bb G a c) (bb G a d)
        (bb G b c) (bb G b d)) * (zv a * zv b * (zv c * zv d))
      simp only [W4]
      refine Eq.trans ?_ this
      · apply Finset.sum_congr rfl; intro a _
        apply Finset.sum_congr rfl; intro b _
        rw [Finset.mul_sum]
        apply Finset.sum_congr rfl; intro c _
        rw [Finset.mul_sum]
        apply Finset.sum_congr rfl; intro d _
        unfold phi2
        cases hab : bb G a b
        · simp [ind_false]
        cases hcd : bb G c d
        · simp [ind_false]
        rw [hasTri_iff hab hcd, zs_pair hab, zs_pair hcd]
        cases commB (bb G a c) (bb G a d) (bb G b c) (bb G b d) <;> simp [ind_true, ind_false]

open Classical in
theorem ii_48 : 48 * ii G 3 = ∑ f : Fin 6 → V, ind (Phi6 (bb G) f) * W f := by
  let F : Finset V → Finset V → Finset V → SF V := fun e f g =>
    if HasTri G (e ∪ f) ∧ HasTri G (e ∪ g) ∧ HasTri G (f ∪ g) then zs e * (zs f * zs g) else 0
  have h1 : ∀ e f, 2 * ∑ g : Pr G, F e f g.1 = ∑ a, ∑ b, ind (bb G a b) * F e f {a, b} :=
    fun e f => pair_sum (F e f)
  have h2 : ∀ e, 2 * ∑ f : Pr G, 2 * ∑ g : Pr G, F e f.1 g.1 =
      ∑ c, ∑ d, ind (bb G c d) * ∑ a, ∑ b, ind (bb G a b) * F e {c, d} {a, b} := by
    intro e
    simp_rw [h1]
    exact pair_sum fun f => ∑ a, ∑ b, ind (bb G a b) * F e f {a, b}
  have h3 : 2 * ∑ e : Pr G, 2 * ∑ f : Pr G, 2 * ∑ g : Pr G, F e.1 f.1 g.1 =
      ∑ a, ∑ b, ind (bb G a b) * ∑ c, ∑ d, ind (bb G c d) *
        ∑ x, ∑ y, ind (bb G x y) * F {a, b} {c, d} {x, y} := by
    simp_rw [h2]
    exact pair_sum fun e => ∑ c, ∑ d, ind (bb G c d) * ∑ a, ∑ b, ind (bb G a b) * F e {c, d} {a, b}
  calc 48 * ii G 3 = 8 * (6 * ii G 3) := by ring
    _ = 2 * ∑ e : Pr G, 2 * ∑ f : Pr G, 2 * ∑ g : Pr G, F e.1 f.1 g.1 := by
        rw [six_ii]
        simp_rw [← Finset.mul_sum]
        ring
    _ = _ := by
      rw [h3]
      have := sum6 fun a b c d x y => ind (phi3 (bb G a b) (bb G c d) (bb G x y)
        (bb G a c) (bb G a d) (bb G b c) (bb G b d)
        (bb G a x) (bb G a y) (bb G b x) (bb G b y)
        (bb G c x) (bb G c y) (bb G d x) (bb G d y)) *
          (zv a * zv b * (zv c * zv d * (zv x * zv y)))
      simp only [W6]
      refine Eq.trans ?_ this
      apply Finset.sum_congr rfl; intro a _
      apply Finset.sum_congr rfl; intro b _
      simp only [Finset.mul_sum]
      apply Finset.sum_congr rfl; intro c _
      apply Finset.sum_congr rfl; intro d _
      apply Finset.sum_congr rfl; intro x _
      apply Finset.sum_congr rfl; intro y _
      unfold phi3
      cases hab : bb G a b
      · simp [ind_false]
      cases hcd : bb G c d
      · simp [ind_false]
      cases hxy : bb G x y
      · simp [ind_false]
      simp only [F]
      rw [hasTri_iff hab hcd, hasTri_iff hab hxy, hasTri_iff hcd hxy, zs_pair hab, zs_pair hcd,
        zs_pair hxy]
      cases commB (bb G a c) (bb G a d) (bb G b c) (bb G b d) <;>
      cases commB (bb G a x) (bb G a y) (bb G b x) (bb G b y) <;>
      cases commB (bb G c x) (bb G c y) (bb G d x) (bb G d y) <;> simp [ind_true, ind_false]

theorem six_s3 : 6 * sg G 3 = ∑ a, ∑ b, ∑ c, ind (bb G a b && (bb G a c && bb G b c)) *
    (zv a * (zv b * zv c)) := by
  rw [triple_sum (G := G) (F := zs) (sg G 3) rfl]
  apply Finset.sum_congr rfl; intro a _
  apply Finset.sum_congr rfl; intro b _
  apply Finset.sum_congr rfl; intro c _
  cases h : (bb G a b && (bb G a c && bb G b c))
  · simp [ind_false]
  · rw [zs_triple h]

theorem s13_6 : 6 * (sg G 1 * sg G 3) = ∑ f : Fin 4 → V, ind (Psi4 (bb G) f) * W f := by
  have := sum4 fun a b c d => ind (bb G a b && (bb G a c && bb G b c)) *
    (zv a * zv b * (zv c * zv d))
  simp only [W4]
  refine Eq.trans ?_ this
  rw [mul_left_comm, six_s3, sg_one, mul_comm, Finset.sum_mul]
  apply Finset.sum_congr rfl; intro a _
  rw [Finset.sum_mul]
  apply Finset.sum_congr rfl; intro b _
  rw [Finset.sum_mul]
  apply Finset.sum_congr rfl; intro c _
  rw [Finset.mul_sum]
  apply Finset.sum_congr rfl; intro d _
  ring

theorem s33_36 : 36 * (sg G 3 * sg G 3) = ∑ f : Fin 6 → V, ind (Psi6 (bb G) f) * W f := by
  have := sum6 fun a b c d x y => ind (psi3 (bb G a b) (bb G a c) (bb G b c)
    (bb G d x) (bb G d y) (bb G x y)) * (zv a * zv b * (zv c * zv d * (zv x * zv y)))
  simp only [W6]
  refine Eq.trans ?_ this
  have : 36 * (sg G 3 * sg G 3) = (6 * sg G 3) * (6 * sg G 3) := by ring
  rw [this, six_s3, Finset.sum_mul]
  apply Finset.sum_congr rfl; intro a _
  rw [Finset.sum_mul]
  apply Finset.sum_congr rfl; intro b _
  rw [Finset.sum_mul]
  apply Finset.sum_congr rfl; intro c _
  rw [Finset.mul_sum]
  apply Finset.sum_congr rfl; intro d _
  rw [Finset.mul_sum]
  apply Finset.sum_congr rfl; intro x _
  rw [Finset.mul_sum]
  apply Finset.sum_congr rfl; intro y _
  have : (ind (psi3 (bb G a b) (bb G a c) (bb G b c) (bb G d x) (bb G d y) (bb G x y)) : SF V) =
      ind (bb G a b && (bb G a c && bb G b c)) * ind (bb G d x && (bb G d y && bb G x y)) := by
    rw [← ind_and]; simp [psi3, Bool.and_assoc]
  rw [this]
  ring

theorem cancelQ {A : Type*} [CommRing A] [Algebra ℚ A] {n : ℕ} (hn : n ≠ 0) {x y : A}
    (h : (n : A) * x = n * y) : x = y := by
  have h1 : ∀ z : A, ((n : ℚ)⁻¹) • ((n : A) * z) = z := by
    intro z
    have : (n : A) * z = (n : ℚ) • z := by rw [Algebra.smul_def]; simp
    rw [this, smul_smul, inv_mul_cancel₀ (by exact_mod_cast hn), one_smul]
  rw [← h1 x, h, h1]

/-- **Lemma 4(a)**: `i₂ = s₁ s₃`. -/
theorem lemma4a (hK : HK (bb G)) (hC : HC (bb G)) : ii G 2 = sg G 1 * sg G 3 := by
  have h1 := list_perm (Phi4 (bb G)) perms3 perms3_inj
  have h2 := list_perm (Psi4 (bb G)) perms4 perms4_inj
  rw [← eight_ii] at h1
  rw [← s13_6] at h2
  have h3 : ∑ f : Fin 4 → V, (((perms3.map fun s => (Phi4 (bb G) (f ∘ s)).toNat).sum : ℕ) : SF V)
      * W f = ∑ f : Fin 4 → V,
        (((perms4.map fun s => (Psi4 (bb G) (f ∘ s)).toNat).sum : ℕ) : SF V) * W f := by
    apply Finset.sum_congr rfl
    intro f _
    rw [count4' bb_symm hK hC f]
  rw [h3, ← h2] at h1
  apply cancelQ (n := 24) (by norm_num)
  simp only [perms3, perms4, List.length_cons, List.length_nil] at h1
  push_cast at h1 ⊢
  linear_combination h1

/-- weight of the big piece attached to a 6-tuple -/
noncomputable def dl (G : SimpleGraph V) (f : Fin 6 → V) : ℚ :=
  ((2 * (perms10.map fun s => (Psi6 (bb G) (f ∘ s)).toNat).sum -
    (perms15.map fun s => (Phi6 (bb G) (f ∘ s)).toNat).sum : ℕ) : ℚ) / 720

theorem dl_nonneg (f : Fin 6 → V) : 0 ≤ dl G f := by unfold dl; positivity

/-- **Lemma 4(b)**: `s₃² = i₃ + Δ` with `Δ` a nonnegative combination of monomials. -/
theorem lemma4b (hK : HK (bb G)) (hC : HC (bb G)) (hS : HS (bb G)) :
    ii G 3 + ∑ f : Fin 6 → V, dl G f • W f = sg G 3 * sg G 3 := by
  have h1 := list_perm (Phi6 (bb G)) perms15 perms15_inj
  have h2 := list_perm (Psi6 (bb G)) perms10 perms10_inj
  rw [← ii_48] at h1
  rw [← s33_36] at h2
  have h3 : (720 : SF V) * ∑ f : Fin 6 → V, dl G f • W f =
      2 * ∑ f : Fin 6 → V,
        (((perms10.map fun s => (Psi6 (bb G) (f ∘ s)).toNat).sum : ℕ) : SF V) * W f -
      ∑ f : Fin 6 → V, (((perms15.map fun s => (Phi6 (bb G) (f ∘ s)).toNat).sum : ℕ) : SF V)
        * W f := by
    rw [Finset.mul_sum, Finset.mul_sum, ← Finset.sum_sub_distrib]
    apply Finset.sum_congr rfl
    intro f _
    have hc := count6' bb_symm hK hC hS f
    have e1 : (720 : SF V) * dl G f • W f = (720 * dl G f) • W f := by
      rw [sf_smul, sf_smul, map_mul, map_ofNat, mul_assoc]
    rw [e1]
    unfold dl
    rw [mul_div_cancel₀ _ (by norm_num : (720 : ℚ) ≠ 0), sf_smul, map_natCast,
      Nat.cast_sub hc]
    push_cast
    ring
  rw [← h1, ← h2] at h3
  apply cancelQ (n := 720) (by norm_num)
  simp only [perms15, perms10, List.length_cons, List.length_nil] at h3
  push_cast at h3 ⊢
  linear_combination h3

/-- **Lemma 4(c)**: at most three pairwise commuting pairs. -/
theorem lemma4c (hK : HK (bb G)) (hC : HC (bb G)) (hS : HS (bb G)) (S : Finset (Pr G))
    (h : Stable (Np (G := G)) S) : S.card ≤ 3 := by
  by_contra hcon
  obtain ⟨T, hT, hT4⟩ := Finset.exists_subset_card_eq (show 4 ≤ S.card by omega)
  let e := (T.equivFinOfCardEq hT4).symm
  have hc : ∀ i j : Fin 4, i ≠ j → HasTri G ((e i).1.1 ∪ (e j).1.1) := by
    intro i j hij
    have := h _ (hT (e i).2) _ (hT (e j).2)
    unfold Np at this
    by_contra hn
    exact this ⟨fun h => hij (e.injective (Subtype.ext h)), hn⟩
  obtain ⟨a0, b0, h0, e0⟩ := Pr.exists (e 0).1
  obtain ⟨a1, b1, h1, e1⟩ := Pr.exists (e 1).1
  obtain ⟨a2, b2, h2, e2⟩ := Pr.exists (e 2).1
  obtain ⟨a3, b3, h3, e3⟩ := Pr.exists (e 3).1
  have c01 := hc 0 1 (by decide)
  have c02 := hc 0 2 (by decide)
  have c03 := hc 0 3 (by decide)
  have c12 := hc 1 2 (by decide)
  have c13 := hc 1 3 (by decide)
  have c23 := hc 2 3 (by decide)
  rw [e0, e1, hasTri_iff h0 h1] at c01
  rw [e0, e2, hasTri_iff h0 h2] at c02
  rw [e0, e3, hasTri_iff h0 h3] at c03
  rw [e1, e2, hasTri_iff h1 h2] at c12
  rw [e1, e3, hasTri_iff h1 h3] at c13
  rw [e2, e3, hasTri_iff h2 h3] at c23
  exact no_four bb_symm hK hC hS a0 b0 a1 b1 a2 b2 a3 b3 h0 h1 h2 h3 c01 c02 c12 c03 c13 c23

end FHM
