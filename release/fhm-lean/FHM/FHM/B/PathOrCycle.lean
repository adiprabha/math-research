import FHM.B.Components
import FHM.B.Basics

/-!
# Component `PathOrCycle` (last sentence of Lemma B:lem:linking)

A connected graph with at least three vertices and all degrees at most two is a path or a cycle.
Proof by a path `p 0, …, p (k-1)` of maximum length.
-/

noncomputable section

namespace FHM

/-- `p 0, …, p (k-1)` is a path of `L`. -/
def PathSeq {S : Type*} (L : SimpleGraph S) (k : ℕ) (p : ℕ → S) : Prop :=
  (∀ i < k, ∀ j < k, p i = p j → i = j) ∧ ∀ i, i + 1 < k → L.Adj (p i) (p (i + 1))

theorem PathSeq.le_card {S : Type*} [Fintype S] {L : SimpleGraph S} {k : ℕ} {p : ℕ → S}
    (h : PathSeq L k p) : k ≤ Fintype.card S := by
  have := Fintype.card_le_of_injective (fun i : Fin k => p i)
    fun i j e => Fin.ext (h.1 i i.2 j j.2 e)
  simpa using this

theorem PathSeq.cons {S : Type*} {L : SimpleGraph S} {k : ℕ} {p : ℕ → S}
    (h : PathSeq L k p) {b : S} (hb : ∀ i < k, p i ≠ b) (hadj : L.Adj b (p 0)) :
    PathSeq L (k + 1) (fun i => if i = 0 then b else p (i - 1)) := by
  refine ⟨fun i hi j hj e => ?_, fun i hi => ?_⟩
  · by_cases i0 : i = 0 <;> by_cases j0 : j = 0 <;> simp only [i0, j0, ite_true, ite_false] at e
    · omega
    · exact absurd e.symm (hb _ (by omega))
    · exact absurd e (hb _ (by omega))
    · have := h.1 _ (by omega) _ (by omega) e; omega
  · by_cases i0 : i = 0
    · subst i0; simpa using hadj
    · have := h.2 (i - 1) (by omega)
      rw [show i - 1 + 1 = i by omega] at this
      simpa [i0] using this

theorem PathSeq.snoc {S : Type*} {L : SimpleGraph S} {k : ℕ} {p : ℕ → S}
    (h : PathSeq L k p) {b : S} (hb : ∀ i < k, p i ≠ b) (hadj : L.Adj (p (k - 1)) b) :
    PathSeq L (k + 1) (fun i => if i < k then p i else b) := by
  refine ⟨fun i hi j hj e => ?_, fun i hi => ?_⟩
  · by_cases i0 : i < k <;> by_cases j0 : j < k <;> simp only [i0, j0, ite_true, ite_false] at e
    · exact h.1 _ i0 _ j0 e
    · exact absurd e (hb _ i0)
    · exact absurd e.symm (hb _ j0)
    · omega
  · by_cases i0 : i + 1 < k
    · simpa [i0, show i < k by omega] using h.2 i i0
    · obtain rfl : i = k - 1 := by omega
      simpa [i0, show k - 1 < k by omega] using hadj

/-- Component `PathOrCycle`. -/
theorem pathOrCycle : PathOrCycle := by
  classical
  intro S _ L hconn hcard hdeg
  obtain ⟨x⟩ := hconn.nonempty
  -- a path with the maximum number of vertices
  obtain ⟨k, hk1, ⟨p, hp⟩, hmax⟩ : ∃ k, 1 ≤ k ∧ (∃ p, PathSeq L k p) ∧
      ¬∃ p, PathSeq L (k + 1) p := by
    by_contra hcon
    push Not at hcon
    have : ∀ k, ∃ p, PathSeq L (k + 1) p := by
      intro k
      induction k with
      | zero => exact ⟨fun _ => x, fun i hi j hj _ => by omega, fun i hi => by omega⟩
      | succ k ih => exact hcon (k + 1) (by omega) ih
    obtain ⟨p, hp⟩ := this (Fintype.card S)
    have := hp.le_card
    omega
  -- it is spanning
  have hclosed : ∀ a b, L.Adj a b → (∃ i < k, p i = a) → ∃ i < k, p i = b := by
    rintro a b hab ⟨i, hi, rfl⟩
    by_contra hb
    push Not at hb
    rcases Nat.eq_zero_or_pos i with h0 | h0
    · subst h0; exact hmax ⟨_, hp.cons hb hab.symm⟩
    by_cases h1 : i + 1 < k
    · have e1 := hp.2 (i - 1) (by omega)
      rw [show i - 1 + 1 = i by omega] at e1
      rcases hdeg _ _ _ _ e1.symm (hp.2 i h1) hab with h | h | h
      · have := hp.1 _ (by omega) _ (by omega) h; omega
      · exact hb _ (by omega) h
      · exact hb _ h1 h
    · obtain rfl : i = k - 1 := by omega
      exact hmax ⟨_, hp.snoc hb hab⟩
  have hspan : ∀ y, ∃ i < k, p i = y := by
    intro y
    obtain ⟨w⟩ := hconn.preconnected (p 0) y
    have : ∀ a b, L.Walk a b → (∃ i < k, p i = a) → ∃ i < k, p i = b := by
      intro a b w
      induction w with
      | nil => exact id
      | cons h _ ih => exact fun q => ih (hclosed _ _ h q)
    exact this _ _ w ⟨0, by omega, rfl⟩
  have hkc : k = Fintype.card S := by
    refine le_antisymm hp.le_card ?_
    have := Fintype.card_le_of_surjective (fun i : Fin k => p i) fun y => by
      obtain ⟨i, hi, e⟩ := hspan y
      exact ⟨⟨i, hi⟩, e⟩
    simpa using this
  rw [← hkc] at hcard ⊢
  have : NeZero k := ⟨by omega⟩
  -- chords
  have chord : ∀ i j, i < j → j < k → L.Adj (p i) (p j) → j = i + 1 ∨ (i = 0 ∧ j + 1 = k) := by
    intro i j hij hj hadj
    by_contra hcon
    push Not at hcon
    obtain ⟨c1, c2⟩ := hcon
    rcases Nat.eq_zero_or_pos i with h0 | h0
    · have c3 := c2 h0
      have e1 := hp.2 (j - 1) (by omega)
      rw [show j - 1 + 1 = j by omega] at e1
      rcases hdeg _ _ _ _ e1.symm (hp.2 j (by omega)) hadj.symm with h | h | h
      · have := hp.1 _ (by omega) _ (by omega) h; omega
      · have := hp.1 _ (by omega) _ (by omega) h; omega
      · have := hp.1 _ (by omega) _ (by omega) h; omega
    · have e1 := hp.2 (i - 1) (by omega)
      rw [show i - 1 + 1 = i by omega] at e1
      rcases hdeg _ _ _ _ e1.symm (hp.2 i (by omega)) hadj with h | h | h
      · have := hp.1 _ (by omega) _ (by omega) h; omega
      · have := hp.1 _ (by omega) _ (by omega) h; omega
      · have := hp.1 _ (by omega) _ (by omega) h; omega
  have half : ∀ i j : ZMod k, i.val < j.val → L.Adj (p i.val) (p j.val) →
      j = i + 1 ∨ i = j + 1 := by
    intro i j hij hadj
    rcases chord _ _ hij (ZMod.val_lt j) hadj with h | ⟨h1, h2⟩
    · left
      rw [← ZMod.natCast_zmod_val j, h]
      push_cast
      rw [ZMod.natCast_zmod_val]
    · right
      have : ((j.val + 1 : ℕ) : ZMod k) = 0 := by rw [h2]; exact ZMod.natCast_self k
      push_cast at this
      rw [ZMod.natCast_zmod_val] at this
      rw [this]
      exact (ZMod.val_eq_zero i).1 h1
  refine ⟨fun i => p i.val, ⟨fun i j e => ?_, fun y => ?_⟩, fun i j hadj => ?_⟩
  · exact ZMod.val_injective k (hp.1 _ (ZMod.val_lt i) _ (ZMod.val_lt j) e)
  · obtain ⟨i, hi, e⟩ := hspan y
    exact ⟨(i : ZMod k), by simp only [ZMod.val_cast_of_lt hi]; exact e⟩
  · rcases lt_trichotomy i.val j.val with h | h | h
    · exact half i j h hadj
    · simp only [h] at hadj; exact absurd hadj (L.irrefl)
    · exact (half j i h hadj.symm).symm

end FHM

#print axioms FHM.pathOrCycle
