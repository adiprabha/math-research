import TheoremA.FinBase
import TheoremA.Statement
import TheoremA.Heap
import TheoremA.SqFree
import TheoremA.Chrom

/-!
# Lemma 4: from sums over sets of pairs/triples to sums over tuples of vertices
-/

set_option linter.unusedSectionVars false
set_option linter.deprecated false

open Finset

namespace FHM

/-! ### The complement graph -/
section graph
variable {V : Type*} [DecidableEq V] (G : SimpleGraph V)

open Classical in
/-- Boolean adjacency in the complement graph `B`. -/
noncomputable def bb (u v : V) : Bool := decide (u ≠ v ∧ ¬G.Adj u v)

variable {G}
theorem bb_iff {u v : V} : bb G u v = true ↔ u ≠ v ∧ ¬G.Adj u v := by simp [bb]
theorem bb_symm (u v : V) : bb G u v = bb G v u := by
  rw [Bool.eq_iff_iff, bb_iff, bb_iff, ne_comm, G.adj_comm]
theorem bb_irrefl (u : V) : bb G u u = false := by simp [bb]
theorem bb_false {u v : V} : bb G u v = false ↔ u = v ∨ G.Adj u v := by
  rw [← Bool.not_eq_true, bb_iff]; tauto

theorem HK_of (h : AlphaLeThree G) : HK (bb G) := by
  intro a b c d
  by_contra hcon
  simp only [k4B, Bool.not_eq_true, Bool.not_eq_false', Bool.and_eq_true] at hcon
  obtain ⟨h1, h2, h3, h4, h5, h6⟩ := hcon
  rw [bb_iff] at h1 h2 h3 h4 h5 h6
  refine h ⟨![a, b, c, d], ?_, ?_⟩
  · intro i j hij
    fin_cases i <;> fin_cases j <;> simp_all
  · intro i j
    fin_cases i <;> fin_cases j <;> simp_all [G.adj_comm]

theorem HC_of (h : ClawFree G) : HC (bb G) := by
  intro a b c v
  by_contra hcon
  simp only [clawB, Bool.not_eq_true, Bool.or_eq_false_iff, Bool.not_eq_false',
    Bool.and_eq_true] at hcon
  obtain ⟨⟨h1, h2, h3⟩, h4, h5, h6⟩ := hcon
  have hv : ∀ x y, bb G x y = true → bb G v x = false → bb G v y = false → G.Adj v x := by
    intro x y hxy hx hy
    rcases bb_false.1 hx with rfl | h
    · rw [hxy] at hy; exact absurd hy (by simp)
    · exact h
  have a1 := hv a b h1 h4 h5
  have a2 := hv b a (by rw [bb_symm]; exact h1) h5 h4
  have a3 := hv c a (by rw [bb_symm]; exact h2) h6 h4
  rw [bb_iff] at h1 h2 h3
  have b1 := a1.ne
  have b2 := a2.ne
  have b3 := a3.ne
  refine h ⟨![v, a, b, c], ?_, ?_⟩
  · intro i j hij
    fin_cases i <;> fin_cases j <;> simp_all
  · intro i j
    rw [claw_adj_iff]
    fin_cases i <;> fin_cases j <;> simp_all [G.adj_comm]

theorem HS_of (h : NetFree G) : HS (bb G) := by
  intro x1 x2 x3 a b c
  by_contra hcon
  rw [Bool.not_eq_true] at hcon
  unfold sunB at hcon
  simp only [Bool.not_eq_false', Bool.and_eq_true, Bool.not_eq_true', Bool.or_eq_false_iff] at hcon
  obtain ⟨h12, h13, h23, a2, a3, b1, b3, c1, c2, a1, b2, c3, ab, ac, bc⟩ := hcon
  have key : ∀ u v w, bb G u v = false → bb G u w = true → bb G v w = false → G.Adj u v := by
    intro u v w h1 h2 h3
    rcases bb_false.1 h1 with rfl | h
    · rw [h2] at h3; exact absurd h3 (by simp)
    · exact h
  have key' : ∀ u v w, bb G u v = false → bb G u w = false → bb G v w = true → G.Adj u v := by
    intro u v w h1 h2 h3
    rcases bb_false.1 h1 with rfl | h
    · rw [h2] at h3; exact absurd h3 (by simp)
    · exact h
  have e1 : G.Adj a b := key a b x2 ab a2 b2
  have e2 : G.Adj a c := key a c x3 ac a3 c3
  have e3 : G.Adj b c := key b c x3 bc b3 c3
  have e4 : G.Adj a x1 := key' a x1 b a1 ab (by rw [bb_symm]; exact b1)
  have e5 : G.Adj b x2 := key' b x2 a b2 (by rw [bb_symm]; exact ab) (by rw [bb_symm]; exact a2)
  have e6 : G.Adj c x3 := key' c x3 a c3 (by rw [bb_symm]; exact ac) (by rw [bb_symm]; exact a3)
  rw [bb_iff] at h12 h13 h23 a2 a3 b1 b3 c1 c2
  have := e1.ne
  have := e2.ne
  have := e3.ne
  have := e4.ne
  have := e5.ne
  have := e6.ne
  refine h ⟨![a, b, c, x1, x2, x3], ?_, ?_⟩
  · intro i j hij
    fin_cases i <;> fin_cases j <;> simp_all
  · intro i j
    rw [net_adj_iff]
    fin_cases i <;> fin_cases j <;> simp_all [G.adj_comm]

theorem card_le_three (h : AlphaLeThree G) (S : Finset V) (hS : Stable G.Adj S) : S.card ≤ 3 := by
  by_contra hcon
  obtain ⟨T, hT, hT4⟩ := Finset.exists_subset_card_eq (show 4 ≤ S.card by omega)
  let e := (T.equivFinOfCardEq hT4).symm
  exact h ⟨fun i => (e i : V), fun i j hij => e.injective (Subtype.ext hij),
    fun i j => hS _ (hT (e i).2) _ (hT (e j).2)⟩
end graph

/-! ### Sums over `k`-sets and `k`-tuples -/
section sums
variable {α : Type*} [Fintype α] [DecidableEq α] {R : Type*} [CommRing R]

open Classical in
theorem card_inj_image {k : ℕ} (S : Finset α) (hS : S.card = k) :
    (univ.filter fun g : Fin k → α => Function.Injective g ∧ univ.image g = S).card =
      k.factorial := by
  have h1 : Fintype.card (Fin k ↪ S) = k.factorial := by
    rw [Fintype.card_embedding_eq, Fintype.card_fin, Fintype.card_coe, hS, Nat.descFactorial_self]
  rw [← h1, ← Finset.card_univ]
  symm
  refine Finset.card_bij (fun e _ i => (e i : α)) ?_ ?_ ?_
  · intro e _
    have hi : Function.Injective fun i => (e i : α) := fun i j h => e.injective (Subtype.ext h)
    simp only [mem_filter, mem_univ, true_and]
    refine ⟨hi, Finset.eq_of_subset_of_card_le ?_ ?_⟩
    · intro x hx
      obtain ⟨i, _, rfl⟩ := Finset.mem_image.1 hx
      exact (e i).2
    · rw [Finset.card_image_of_injective _ hi, hS]; simp
  · intro e _ e' _ h
    ext i
    exact congrFun h i
  · intro g hg
    simp only [mem_filter, mem_univ, true_and] at hg
    refine ⟨⟨fun i => ⟨g i, hg.2 ▸ Finset.mem_image_of_mem g (mem_univ i)⟩, ?_⟩, mem_univ _, rfl⟩
    intro i j h
    exact hg.1 (congrArg Subtype.val h)

open Classical in
theorem sum_card_eq (k : ℕ) (F : Finset α → R) :
    (k.factorial : R) * ∑ S : Finset α with S.card = k, F S =
      ∑ g : Fin k → α, if Function.Injective g then F (univ.image g) else 0 := by
  rw [← Finset.sum_filter, ← Finset.sum_fiberwise_of_maps_to
    (t := univ.filter fun S : Finset α => S.card = k) (g := fun g : Fin k → α => univ.image g),
    Finset.mul_sum]
  · apply Finset.sum_congr rfl
    intro S hS
    rw [← card_inj_image S (Finset.mem_filter.1 hS).2, Finset.filter_filter,
      ← nsmul_eq_mul, ← Finset.sum_const]
    apply Finset.sum_congr rfl
    intro g hg
    rw [(Finset.mem_filter.1 hg).2.2]
  · intro g hg
    simp only [mem_filter, mem_univ, true_and] at hg ⊢
    rw [Finset.card_image_of_injective _ hg]; simp

theorem sum_cons {n : ℕ} (F : (Fin (n + 1) → α) → R) :
    ∑ f, F f = ∑ a, ∑ g, F (Matrix.vecCons a g) := by
  rw [← (Fin.consEquiv fun _ : Fin (n + 1) => α).sum_comp, Fintype.sum_prod_type]
  rfl

theorem sum_nil (F : (Fin 0 → α) → R) : ∑ f, F f = F ![] := by
  rw [Fintype.sum_unique]; exact congrArg F (Subsingleton.elim _ _)

end sums

/-! ### The six- and four-vertex sums -/
section lemma4
variable {V : Type*} [Fintype V] [DecidableEq V] {G : SimpleGraph V}

noncomputable def zs (S : Finset V) : SF V := ∏ v ∈ S, zv v

theorem zs_mul_self {S T : Finset V} (h : ¬Disjoint S T) : zs S * zs T = 0 := by
  obtain ⟨v, hS, hT⟩ := Finset.not_disjoint_iff.1 h
  unfold zs
  rw [← Finset.mul_prod_erase S _ hS, ← Finset.mul_prod_erase T _ hT, mul_mul_mul_comm, zv_sq,
    zero_mul]

variable (G) in
/-- Vertices of the pair monoid: edges of `B`. -/
def Pr : Type _ := {e : Finset V // e.card = 2 ∧ Stable G.Adj e}

noncomputable instance : Fintype (Pr G) := by classical unfold Pr; infer_instance
instance : DecidableEq (Pr G) := by unfold Pr; infer_instance

variable (G) in
/-- `S` contains a triple. -/
def HasTri (S : Finset V) : Prop := ∃ T ⊆ S, T.card = 3 ∧ Stable G.Adj T

theorem stable_pair {a b : V} (h : a ≠ b) : Stable G.Adj {a, b} ↔ bb G a b = true := by
  rw [bb_iff]; unfold Stable
  simp only [mem_insert, mem_singleton, forall_eq_or_imp, forall_eq]
  have := G.adj_comm a b
  have := G.irrefl (v := a); have := G.irrefl (v := b)
  tauto

theorem stable_triple {a b c : V} (h : a ≠ b) (h' : a ≠ c) (h'' : b ≠ c) :
    Stable G.Adj {a, b, c} ↔ (bb G a b && (bb G a c && bb G b c)) = true := by
  simp only [Bool.and_eq_true, bb_iff]; unfold Stable
  simp only [mem_insert, mem_singleton, forall_eq_or_imp, forall_eq]
  have := G.adj_comm a b; have := G.adj_comm a c; have := G.adj_comm b c
  have := G.irrefl (v := a); have := G.irrefl (v := b); have := G.irrefl (v := c)
  tauto

theorem tri_of {a b c : V} {S : Finset V} (h1 : bb G a b = true) (h2 : bb G a c = true)
    (h3 : bb G b c = true) (ha : a ∈ S) (hb : b ∈ S) (hc : c ∈ S) : HasTri G S := by
  have n1 := (bb_iff.1 h1).1; have n2 := (bb_iff.1 h2).1; have n3 := (bb_iff.1 h3).1
  refine ⟨{a, b, c}, ?_, Finset.card_eq_three.2 ⟨a, b, c, n1, n2, n3, rfl⟩, ?_⟩
  · intro x hx; simp only [mem_insert, mem_singleton] at hx; rcases hx with rfl | rfl | rfl <;> assumption
  · rw [stable_triple n1 n2 n3, h1, h2, h3]; rfl

theorem hasTri_iff {a b c d : V} (h1 : bb G a b = true) (h2 : bb G c d = true) :
    HasTri G ({a, b} ∪ {c, d}) ↔ commB (bb G a c) (bb G a d) (bb G b c) (bb G b d) = true := by
  constructor
  · rintro ⟨T, hT, hc, hs⟩
    obtain ⟨p, q, r, hpq, hpr, hqr, rfl⟩ := Finset.card_eq_three.1 hc
    rw [stable_triple hpq hpr hqr] at hs
    simp only [Bool.and_eq_true] at hs
    obtain ⟨s1, s2, s3⟩ := hs
    have hp : p ∈ ({a, b} ∪ {c, d} : Finset V) := hT (by simp)
    have hq : q ∈ ({a, b} ∪ {c, d} : Finset V) := hT (by simp)
    have hr : r ∈ ({a, b} ∪ {c, d} : Finset V) := hT (by simp)
    simp only [mem_union, mem_insert, mem_singleton] at hp hq hr
    have t1 := bb_symm (G := G) p q
    have t2 := bb_symm (G := G) p r
    have t3 := bb_symm (G := G) q r
    rw [s1] at t1; rw [s2] at t2; rw [s3] at t3
    replace t1 := t1.symm; replace t2 := t2.symm; replace t3 := t3.symm
    unfold commB
    clear hT hc
    rcases hp with (rfl | rfl) | (rfl | rfl) <;> rcases hq with (rfl | rfl) | (rfl | rfl) <;>
      first
      | exact absurd rfl hpq
      | (rcases hr with (rfl | rfl) | (rfl | rfl) <;>
          first
          | exact absurd rfl hpr
          | exact absurd rfl hqr
          | simp [s1, s2, s3, t1, t2, t3])
  · intro h
    simp only [commB, Bool.or_eq_true, Bool.and_eq_true] at h
    rcases h with ⟨h3, h4⟩ | ⟨h3, h4⟩ | ⟨h3, h4⟩ | ⟨h3, h4⟩
    · exact tri_of h1 h3 h4 (by simp) (by simp) (by simp)
    · exact tri_of h1 h3 h4 (by simp) (by simp) (by simp)
    · exact tri_of h3 h4 h2 (by simp) (by simp) (by simp)
    · exact tri_of h3 h4 h2 (by simp) (by simp) (by simp)

variable {R : Type*} [CommRing R]

/-- indicator of a Boolean in a ring -/
def ind (b : Bool) : R := (b.toNat : R)

theorem ind_true : (ind true : R) = 1 := by simp [ind]
theorem ind_false : (ind false : R) = 0 := by simp [ind]
theorem ind_and (a b : Bool) : (ind (a && b) : R) = ind a * ind b := by
  cases a <;> simp [ind_true, ind_false]

theorem pair_sum (F : Finset V → R) :
    2 * ∑ e : Pr G, F e.1 = ∑ a, ∑ b, ind (bb G a b) * F {a, b} := by
  classical
  have h1 : ∑ e : Pr G, F e.1 = ∑ S : Finset V with S.card = 2,
      if Stable G.Adj S then F S else 0 := by
    rw [← Finset.sum_filter, Finset.filter_filter]
    symm
    exact Finset.sum_subtype _ (by simp) _
  have h2 := sum_card_eq 2 (fun S : Finset V => if Stable G.Adj S then F S else 0)
  rw [← h1] at h2
  simp only [Nat.factorial, Nat.succ_eq_add_one, zero_add, mul_one, Nat.reduceAdd] at h2
  push_cast at h2
  rw [show (2 : R) = 1 + 1 by norm_num]
  rw [show (2 : R) = 1 + 1 by norm_num] at h2
  rw [h2]
  rw [sum_cons]
  apply Finset.sum_congr rfl; intro a _
  rw [sum_cons]
  apply Finset.sum_congr rfl; intro b _
  rw [sum_nil]
  have him : univ.image ![a, b] = {a, b} := by
    ext x; simp [Fin.exists_fin_two, eq_comm]
  have hinj : Function.Injective ![a, b] ↔ a ≠ b := by
    constructor
    · intro h e
      have := @h 0 1 (by simpa using e)
      simp at this
    · intro h i j hij
      fin_cases i <;> fin_cases j <;> simp_all
  rw [him, if_congr hinj rfl rfl]
  by_cases hab : a = b
  · subst hab; simp [bb_irrefl, ind_false]
  · rw [if_pos hab, stable_pair hab]
    cases bb G a b <;> simp [ind_true, ind_false]

theorem triple_sum (F : Finset V → R) (s : R)
    (hs : s = ∑ S ∈ (by classical exact univ.filter fun S : Finset V => Stable G.Adj S ∧ S.card = 3), F S) :
    6 * s = ∑ a, ∑ b, ∑ c, ind (bb G a b && (bb G a c && bb G b c)) * F {a, b, c} := by
  classical
  have h1 : s = ∑ S : Finset V with S.card = 3, if Stable G.Adj S then F S else 0 := by
    rw [hs, ← Finset.sum_filter, Finset.filter_filter]
    apply Finset.sum_congr _ fun _ _ => rfl
    ext S; simp [and_comm]
  have h2 := sum_card_eq 3 (fun S : Finset V => if Stable G.Adj S then F S else 0)
  rw [← h1] at h2
  have h6 : ((Nat.factorial 3 : ℕ) : R) = 6 := by norm_num [Nat.factorial]
  rw [h6] at h2
  rw [h2, sum_cons]
  apply Finset.sum_congr rfl; intro a _
  rw [sum_cons]
  apply Finset.sum_congr rfl; intro b _
  rw [sum_cons]
  apply Finset.sum_congr rfl; intro c _
  rw [sum_nil]
  have him : univ.image ![a, b, c] = {a, b, c} := by
    ext x; simp [Fin.exists_fin_succ, eq_comm]
  have hinj : Function.Injective ![a, b, c] ↔ a ≠ b ∧ a ≠ c ∧ b ≠ c := by
    constructor
    · intro h
      refine ⟨fun e => ?_, fun e => ?_, fun e => ?_⟩
      · have := @h 0 1 (by simpa using e); simp at this
      · have := @h 0 2 (by simpa using e); simp at this
      · have := @h 1 2 (by simpa using e); simp at this
    · rintro ⟨h1, h2, h3⟩ i j hij
      fin_cases i <;> fin_cases j <;> simp_all
  rw [him, if_congr hinj rfl rfl]
  by_cases hab : a = b
  · subst hab; simp [bb_irrefl, ind_false]
  by_cases hac : a = c
  · subst hac; simp [bb_irrefl, ind_false]
  by_cases hbc : b = c
  · subst hbc; simp [bb_irrefl, ind_false]
  rw [if_pos ⟨hab, hac, hbc⟩, stable_triple hab hac hbc]
  cases (bb G a b && (bb G a c && bb G b c)) <;> simp [ind_true, ind_false]

end lemma4

end FHM
