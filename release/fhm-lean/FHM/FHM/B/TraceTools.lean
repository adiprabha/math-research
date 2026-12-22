import FHM.B.Components
import FHM.B.Basics

/-!
# Part B: tools on traces in an arrangement

Used by `Between`, `CompareMixed`, `CompareOut`.
-/

set_option linter.unusedSectionVars false
set_option linter.deprecated false

noncomputable section

open Finset

namespace FHM

variable {V : Type*} {G : SimpleGraph V}

/-- `x ∉ N[v]`, unpacked. -/
theorem not_near {v x : V} (h : ¬Near G v x) : ¬G.Adj v x ∧ ¬G.Adj x v ∧ v ≠ x ∧ x ≠ v :=
  ⟨fun k => h (Or.inr k), fun k => h (Or.inr k.symm), fun k => h (Or.inl k.symm),
    fun k => h (Or.inl k)⟩

theorem Near.adj {v x : V} (h : Near G v x) (hne : v ≠ x) : G.Adj v x :=
  h.resolve_left hne.symm

section traces
variable {m : ℕ} {s : ZMod m → V}

theorem TV.not_near {i j : ZMod m} {v : V} (h : TV G s i v) (hj : j ≠ i) :
    ¬G.Adj v (s j) ∧ ¬G.Adj (s j) v ∧ v ≠ s j ∧ s j ≠ v :=
  FHM.not_near fun k => hj ((h j).1 k)

theorem TW.not_near {i j : ZMod m} {v : V} (h : TW G s i v) (hj : j ≠ i) (hj' : j ≠ i + 1) :
    ¬G.Adj v (s j) ∧ ¬G.Adj (s j) v ∧ v ≠ s j ∧ s j ≠ v :=
  FHM.not_near fun k => ((h j).1 k).elim hj hj'

theorem Arrangement.ne (A : Arrangement G m s) {i j : ZMod m} (h : i ≠ j) : s i ≠ s j :=
  fun k => h (A.inj k)

theorem Arrangement.tw_adj (A : Arrangement G m s) {i : ZMod m} {v : V} (h : TW G s i v) :
    G.Adj v (s i) ∧ G.Adj v (s (i + 1)) := by
  constructor
  · refine h.near.adj fun e => ?_
    subst e
    exact (A.tv_self i).not_TW A.four h
  · refine h.near'.adj fun e => ?_
    subst e
    exact (A.tv_self _).not_TW A.four h

/-- Lemma B:lem:classes (c): a neighbour of a vertex of `W_{i,i+1}` meets its trace. -/
theorem Arrangement.tw_meet (A : Arrangement G m s) {i : ZMod m} {v w : V} (h : TW G s i v)
    (hvw : G.Adj v w) : Near G w (s i) ∨ Near G w (s (i + 1)) := by
  by_contra hcon
  rw [not_or] at hcon
  obtain ⟨j, ⟨a, _⟩ | ⟨_, a⟩⟩ := A.link v w hvw (by
    rintro j ⟨h1, h2⟩
    rcases (h j).1 h1 with rfl | rfl
    · exact hcon.1 h2
    · exact hcon.2 h2)
  · exact a.not_TW A.four h
  · exact a.not_TW A.four h

/-- Adjacent vertices of `V_i` and `V_j`: `j - i ∈ {-1, 0, 1}`. -/
theorem Arrangement.tv_link (A : Arrangement G m s) {i j : ZMod m} {v w : V} (h : TV G s i v)
    (h' : TV G s j w) (hvw : G.Adj v w) : i = j ∨ j = i + 1 ∨ i = j + 1 := by
  by_cases hij : i = j
  · exact Or.inl hij
  obtain ⟨k, ⟨a, b⟩ | ⟨a, b⟩⟩ := A.link v w hvw (by
    rintro k ⟨h1, h2⟩
    exact hij (((h k).1 h1).symm.trans ((h' k).1 h2)))
  · have e1 := h.unique a; have e2 := h'.unique b
    subst e1; exact Or.inr (Or.inl e2)
  · have e1 := h.unique b; have e2 := h'.unique a
    subst e2; exact Or.inr (Or.inr e1)

end traces

end FHM
