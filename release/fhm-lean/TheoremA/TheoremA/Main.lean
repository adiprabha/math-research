import TheoremA.Insertion

/-!
# Theorem A
-/

set_option linter.unusedSectionVars false
set_option linter.deprecated false

open Finset

namespace FHM

universe u
variable {V : Type u} [Fintype V] [DecidableEq V] {G : SimpleGraph V}

variable (G) in
/-- `p_n(r)` as an element of `R`. -/
noncomputable abbrev Pp (n : ℕ) : SF V := HP G.Adj zv (fun _ => 1) n
variable (G) in
/-- `p_n(q)` as an element of `R`. -/
noncomputable abbrev Pq (n : ℕ) : SF V := HP (Npc (G := G)) cpc dpc n

theorem HP_pos {ι : Type*} [Fintype ι] [DecidableEq ι] (N : ι → ι → Prop) (c : ι → SF V)
    (deg : ι → ℕ) (w : ℕ) (hc : ∀ i, c i ∈ Pos (w * deg i)) (n : ℕ) :
    HP N c deg n ∈ Pos (w * n) := by
  classical
  unfold HP
  apply Pos.sum
  intro h hh
  simp only [mem_filter] at hh
  have h1 : mon c h ∈ Pos (V := V) (w * n) := by
    have := Pos.prod (V := V) univ (fun i => if h i = 0 then 1 else c i)
      (fun i => if h i = 0 then 0 else w * deg i) (fun i _ => by
        split_ifs
        · exact Pos.one
        · exact hc i)
    rw [← hh.2.2]
    unfold mon hdeg
    rw [Finset.mul_sum]
    convert this using 2
    apply Finset.sum_congr rfl
    intro i _
    split_ifs <;> simp
  have h2 : ((∑ i ∈ snk h, deg i : ℕ) : SF V) * mon c h =
      ((∑ i ∈ snk h, deg i : ℕ) : ℚ) • mon c h := by
    rw [sf_smul, map_natCast]
  rw [h2]
  exact Pos.smul h1 (by positivity)

theorem Pp_pos (n : ℕ) : Pp G n ∈ Pos n := by
  have := HP_pos G.Adj zv (fun _ => 1) 1 (fun i => Pos.zv i) n
  simpa using this

theorem Pq_pos (n : ℕ) : Pq G n ∈ Pos (2 * n) := HP_pos _ cpc dpc 2 cpc_pos n

/-- The hypotheses on `G` in the form used in the proof. -/
structure Hyp (G : SimpleGraph V) : Prop where
  a : ∀ S : Finset V, Stable G.Adj S → S.card ≤ 3
  K : HK (bb G)
  C : HC (bb G)
  S : HS (bb G)

theorem Hyp.of (h1 : ClawFree G) (h2 : NetFree G) (h3 : AlphaLeThree G) : Hyp G :=
  ⟨card_le_three h3, HK_of h3, HC_of h1, HS_of h2⟩

variable (G) in
/-- `K = Σ_k q_k^b r_k^d`. -/
noncomputable def KK (b d : ℕ) : SF V :=
  if d < b then sg G 3 ^ d * Pq G (b - d)
  else if b < d then sg G 3 ^ b * Pp G (d - b) else 3 * sg G 3 ^ b

/-- **Theorem 7**: `E ≥ K` coefficientwise. -/
theorem theorem7 (H : Hyp G) {b d : ℕ} (hb : 1 ≤ b) (hd : 1 ≤ d) :
    Pq G b * Pp G d - KK G b d ∈ Pos (2 * b + d) := by
  have h1 := EE_le (G := G) hb hd
  have h2 : EE G b d - KK G b d ∈ Pos (2 * b + d) := by
    unfold KK
    split_ifs with h h'
    · have := iter_ineq H.a H.K H.C H.S (b - d) 0 (d - 1)
      rw [if_neg (by omega), EE_zero_right (by omega), Nat.cast_one, one_smul] at this
      convert this using 3 <;> congr 1 <;> omega
    · have := iter_ineq H.a H.K H.C H.S 0 (d - b) (b - 1)
      rw [if_neg (by omega), EE_zero_left (by omega), Nat.cast_one, one_smul] at this
      convert this using 3 <;> congr 1 <;> omega
    · have := iter_ineq H.a H.K H.C H.S 0 0 (b - 1)
      have hbd : d = b := by omega
      subst hbd
      rw [if_pos ⟨rfl, rfl⟩, EE_zero_zero, mul_one] at this
      have e : (3 : SF V) * sg G 3 ^ d = ((3 : ℕ) : ℚ) • sg G 3 ^ d := by
        rw [sf_smul, map_natCast]; norm_num
      rw [e]
      convert this using 3 <;> first | omega | (congr 1; omega)
  have := Pos.add h1 h2
  rwa [sub_add_sub_cancel] at this

/-- Data of roots of `T³ - s₁T² + s₂T - s₃`. -/
structure Rts (G : SimpleGraph V) {S : Type*} [CommRing S] (f : SF V →+* S) (r1 r2 r3 : S) :
    Prop where
  h1 : f (sg G 1) = r1 + r2 + r3
  h2 : f (sg G 2) = r1 * r2 + r1 * r3 + r2 * r3
  h3 : f (sg G 3) = r1 * r2 * r3

section roots
variable {S : Type*} [CommRing S] {f : SF V →+* S} {r1 r2 r3 : S}

theorem f_Pp (H : Hyp G) (R : Rts G f r1 r2 r3) {n : ℕ} (hn : 1 ≤ n) :
    f (Pp G n) = r1 ^ n + r2 ^ n + r3 ^ n := dheaps H.a f r1 r2 r3 R.h1 R.h2 R.h3 n hn

theorem f_Pq (H : Hyp G) (R : Rts G f r1 r2 r3) {n : ℕ} (hn : 1 ≤ n) :
    f (Pq G n) = (r1 * r2) ^ n + (r1 * r3) ^ n + (r2 * r3) ^ n :=
  prop5 H.K H.C H.S f r1 r2 r3 R.h1 R.h2 R.h3 n hn

theorem f_KK (H : Hyp G) (R : Rts G f r1 r2 r3) (b d : ℕ) :
    f (KK G b d) = (r1 * r2) ^ b * r3 ^ d + (r1 * r3) ^ b * r2 ^ d + (r2 * r3) ^ b * r1 ^ d := by
  unfold KK
  split_ifs with h h'
  · obtain ⟨m, rfl⟩ : ∃ m, b = d + m := ⟨b - d, by omega⟩
    rw [map_mul, map_pow, R.h3, f_Pq H R (by omega), Nat.add_sub_cancel_left]
    ring
  · obtain ⟨m, rfl⟩ : ∃ m, d = b + m := ⟨d - b, by omega⟩
    rw [map_mul, map_pow, R.h3, f_Pp H R (by omega), Nat.add_sub_cancel_left]
    ring
  · have : d = b := by omega
    subst this
    rw [map_mul, map_pow, R.h3, map_ofNat]
    ring
end roots

variable (G) in
/-- `m_{(a,b)}` of the roots, symmetrised. -/
noncomputable def M0 (a b : ℕ) : SF V :=
  if a = 0 ∧ b = 0 then 6 else if a = 0 then 2 * Pp G b else if b = 0 then 2 * Pp G a
  else if a = b then 2 * Pq G a else Pp G a * Pp G b - Pp G (a + b)

theorem f_M0 (H : Hyp G) {S : Type*} [CommRing S] {f : SF V →+* S} {r1 r2 r3 : S}
    (R : Rts G f r1 r2 r3) (a b : ℕ) : f (M0 G a b) = symMon r1 r2 r3 a b 0 := by
  unfold M0 symMon
  split_ifs with h1 h2 h3 h4
  · rw [h1.1, h1.2, map_ofNat]; ring
  · rw [h2, map_mul, map_ofNat, f_Pp H R (by omega)]; ring
  · rw [h3, map_mul, map_ofNat, f_Pp H R (by omega)]; ring
  · subst h4
    rw [map_mul, map_ofNat, f_Pq H R (by omega)]; ring
  · rw [map_sub, map_mul, f_Pp H R (by omega), f_Pp H R (by omega), f_Pp H R (by omega)]; ring

theorem two_mul_pos {m : ℕ} {x : SF V} (hx : x ∈ Pos m) : 2 * x ∈ Pos m := by
  rw [two_mul]; exact Pos.add hx hx

theorem M0_symm (a b : ℕ) : M0 G a b = M0 G b a := by
  by_cases hab : a = b
  · rw [hab]
  · unfold M0
    by_cases ha : a = 0 <;> by_cases hb : b = 0 <;>
      simp [ha, hb, hab, Ne.symm hab, mul_comm, add_comm]

theorem M0_pos (H : Hyp G) (a b : ℕ) : M0 G a b ∈ Pos (a + b) := by
  -- the main case
  have main : ∀ b d, 1 ≤ b → 1 ≤ d → Pp G (b + d) * Pp G b - Pp G (b + d + b) ∈ Pos (2 * b + d) := by
    intro b d hb hd
    have h7 := theorem7 H hb hd
    obtain ⟨S, _, f, r1, r2, r3, hf, h1, h2, h3⟩ := exists_roots (SF V) (sg G 1) (sg G 2) (sg G 3)
    have R : Rts G f r1 r2 r3 := ⟨h1, h2, h3⟩
    have : Pp G (b + d) * Pp G b - Pp G (b + d + b) = Pq G b * Pp G d - KK G b d := by
      apply hf
      rw [map_sub, map_sub, map_mul, map_mul, f_KK H R, f_Pq H R hb, f_Pp H R hb, f_Pp H R hd,
        f_Pp H R (by omega), f_Pp H R (by omega)]
      ring
    rw [this]; exact h7
  by_cases ha : a = 0
  · by_cases hb : b = 0
    · have h6 : (6 : SF V) = (6 : ℚ) • 1 := by rw [sf_smul, map_ofNat, mul_one]
      simp only [M0, ha, hb, and_self, if_true]
      rw [h6]
      exact Pos.smul Pos.one (by norm_num)
    · simp only [M0, ha, hb, and_false, if_false, if_true, zero_add]
      exact two_mul_pos (Pp_pos b)
  by_cases hb : b = 0
  · simp only [M0, ha, hb, false_and, if_false, if_true, add_zero]
    exact two_mul_pos (Pp_pos a)
  rcases lt_trichotomy a b with h | h | h
  · rw [M0_symm]
    obtain ⟨d, rfl⟩ : ∃ d, b = a + d := ⟨b - a, by omega⟩
    have := main a d (by omega) (by omega)
    simp only [M0, ha, hb, false_and, if_false, if_neg h.ne']
    refine cast (congrArg (fun m => _ ∈ Pos m) ?_) this; ring
  · subst h
    simp only [M0, ha, false_and, if_false, if_true]
    have := two_mul_pos (Pq_pos (G := G) a)
    refine cast (congrArg (fun m => _ ∈ Pos m) ?_) this; ring
  · obtain ⟨d, rfl⟩ : ∃ d, a = b + d := ⟨a - b, by omega⟩
    have := main b d (by omega) (by omega)
    simp only [M0, ha, hb, false_and, if_false, if_neg h.ne']
    refine cast (congrArg (fun m => _ ∈ Pos m) ?_) this; ring

variable (G) in
noncomputable def MM (a b c : ℕ) : SF V :=
  if c ≤ a ∧ c ≤ b then sg G 3 ^ c * M0 G (a - c) (b - c)
  else if b ≤ a ∧ b ≤ c then sg G 3 ^ b * M0 G (a - b) (c - b)
  else sg G 3 ^ a * M0 G (b - a) (c - a)

theorem MM_pos (H : Hyp G) (a b c : ℕ) : MM G a b c ∈ Pos (a + b + c) := by
  unfold MM
  split_ifs with h h'
  · have := Pos.mul (Pos.pow (sg_pos G 3) c) (M0_pos H (a - c) (b - c))
    refine cast (congrArg (fun m => _ ∈ Pos m) ?_) this; omega
  · have := Pos.mul (Pos.pow (sg_pos G 3) b) (M0_pos H (a - b) (c - b))
    refine cast (congrArg (fun m => _ ∈ Pos m) ?_) this; omega
  · have := Pos.mul (Pos.pow (sg_pos G 3) a) (M0_pos H (b - a) (c - a))
    refine cast (congrArg (fun m => _ ∈ Pos m) ?_) this; omega

theorem f_MM (H : Hyp G) {S : Type*} [CommRing S] {f : SF V →+* S} {r1 r2 r3 : S}
    (R : Rts G f r1 r2 r3) (a b c : ℕ) : f (MM G a b c) = symMon r1 r2 r3 a b c := by
  unfold MM
  split_ifs with h h'
  · obtain ⟨x, rfl⟩ : ∃ x, a = c + x := ⟨a - c, by omega⟩
    obtain ⟨y, rfl⟩ : ∃ y, b = c + y := ⟨b - c, by omega⟩
    rw [map_mul, map_pow, R.h3, f_M0 H R, Nat.add_sub_cancel_left, Nat.add_sub_cancel_left]
    unfold symMon; ring
  · obtain ⟨x, rfl⟩ : ∃ x, a = b + x := ⟨a - b, by omega⟩
    obtain ⟨y, rfl⟩ : ∃ y, c = b + y := ⟨c - b, by omega⟩
    rw [map_mul, map_pow, R.h3, f_M0 H R, Nat.add_sub_cancel_left, Nat.add_sub_cancel_left]
    unfold symMon; ring
  · obtain ⟨x, rfl⟩ : ∃ x, b = a + x := ⟨b - a, by omega⟩
    obtain ⟨y, rfl⟩ : ∃ y, c = a + y := ⟨c - a, by omega⟩
    rw [map_mul, map_pow, R.h3, f_M0 H R, Nat.add_sub_cancel_left, Nat.add_sub_cancel_left]
    unfold symMon; ring

/-- **Theorem A**, for vertex types in any universe. -/
theorem epositive_of_alpha_le_three (G : SimpleGraph V) (h1 : ClawFree G) (h2 : NetFree G)
    (h3 : AlphaLeThree G) : EPositive G := by
  have H := Hyp.of h1 h2 h3
  exact epositive_of G H.a (MM G) (MM_pos H) fun S _ f r1 r2 r3 e1 e2 e3 a b c =>
    f_MM H ⟨e1, e2, e3⟩ a b c

/-- **Theorem A**. -/
theorem theoremA : TheoremA := fun _ _ _ G h1 h2 h3 => epositive_of_alpha_le_three G h1 h2 h3

/-- What remains for the conditional main theorem after Theorem A: the case `α(G) ≥ 4`
(Theorem B, NOT formalized; it is the explicit hypothesis `hB` here). -/
theorem conditionalMain_of_alpha_ge_four
    (hB : PCAPositive → ∀ (V : Type) [Fintype V] [DecidableEq V] (G : SimpleGraph V),
      ClawFree G → NetFree G → ¬AlphaLeThree G → EPositive G) : ConditionalMain := by
  intro hP V _ _ G h1 h2
  by_cases h3 : AlphaLeThree G
  · exact theoremA V G h1 h2 h3
  · exact hB hP V G h1 h2 h3

end FHM
