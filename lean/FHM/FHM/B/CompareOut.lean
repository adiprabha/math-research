import FHM.B.TraceTools

/-! # Lemma B:lem:compare, Step 2 -/

set_option linter.unusedSectionVars false
set_option linter.deprecated false

noncomputable section

open Finset

namespace FHM

section
variable {V : Type*} {G : SimpleGraph V} {m : ℕ} {s : ZMod m → V}

/-- Case `K_c = V_i`, `w ≁ w'`, `w ∈ W_{i,i+1}`, `w' ∈ V_{i+1}`: an induced `C₅` without neighbour
of `s (i+2)`. -/
theorem compareOut_V (A : Arrangement G m s) {i : ZMod m} {u v w w' : V} (hu : TV G s i u)
    (hv : TV G s i v) (huv : G.Adj u v) (hw : TW G s i w) (hw' : TV G s (i + 1) w')
    (vw : G.Adj v w) (uw' : G.Adj u w') (nuw : ¬G.Adj u w) (nvw' : ¬G.Adj v w')
    (n : ¬G.Adj w w') : False := by
  have hm := A.four
  have h1 := add_one_ne hm i
  have h2 := add_one_ne hm (i + 1)
  have h3 := add_two_ne hm i
  have wb := (A.tw_adj hw).2
  have w'b : G.Adj w' (s (i + 1)) := hw'.near.adj fun e => n (e ▸ wb)
  rcases A.dom5 u v w (s (i + 1)) w'
    ⟨huv, vw, wb, w'b.symm, uw'.symm, nuw, (hv.not_near h1).1, n, (hu.not_near h1).2.1,
      fun q => nvw' q.symm⟩ (s (i + 1 + 1)) with q | q | q | q | q
  · exact (hu.not_near h3).2.1 q
  · exact (hv.not_near h3).2.1 q
  · exact (hw.not_near h3 h2).2.1 q
  · exact A.stable _ _ q
  · exact (hw'.not_near h2).2.1 q

/-- Case `K_c = W_{i,i+1}`, `w ≁ w'`, `w ∈ V_{i+1}`, `w' ∈ W_{i+1,i+2}`: a net. -/
theorem compareOut_W (A : Arrangement G m s) {i : ZMod m} {u w w' : V} (hu : TW G s i u)
    (hw : TV G s (i + 1) w) (hw' : TW G s (i + 1) w')
    (uw' : G.Adj u w') (nuw : ¬G.Adj u w) (n : ¬G.Adj w w') : False := by
  have hm := A.four
  have h1 := add_one_ne hm i
  have h2 := add_one_ne hm (i + 1)
  have h3 := add_two_ne hm i
  obtain ⟨ua, ub⟩ := A.tw_adj hu
  obtain ⟨w'b, w'c⟩ := A.tw_adj hw'
  have wb : G.Adj w (s (i + 1)) := hw.near.adj fun e => nuw (e ▸ ub)
  exact A.net.elim ub.symm uw' w'b.symm wb.symm ua w'c (A.stable _ _) (A.stable _ _) nuw
    (hu.not_near h3 h2).1 (fun q => n q.symm) (hw'.not_near h1.symm h3.symm).1
    (hw.not_near h1.symm).1 (hw.not_near h2).1 (A.stable _ _)

end

theorem compareOut : CompareOut := by
  intro V _ G m s A u v w w' huv hne hw vw nuw hw' uw' nvw'
  have hm := A.four
  have hadj : G.Adj u v := A.clique u v huv hne
  have hww : w ≠ w' := fun e => nuw (e ▸ uw')
  have hred : ∃ i, (TV G s i u ∧ TV G s i v ∧ (TW G s i w ∨ TV G s (i + 1) w) ∧
        (TW G s i w' ∨ TV G s (i + 1) w')) ∨
      (TW G s i u ∧ TW G s i v ∧ (TV G s (i + 1) w ∨ TW G s (i + 1) w) ∧
        (TV G s (i + 1) w' ∨ TW G s (i + 1) w')) := by
    obtain ⟨i, ⟨a, b⟩ | ⟨a, b⟩⟩ := hw
    · have hu : TV G s i u := fun j => (huv j).trans (a j)
      obtain ⟨j, ⟨a', b'⟩ | ⟨a', _⟩⟩ := hw'
      · have e := hu.unique a'; subst e
        exact ⟨i, Or.inl ⟨hu, a, b, b'⟩⟩
      · exact (hu.not_TW hm a').elim
    · have hu : TW G s i u := fun j => (huv j).trans (a j)
      obtain ⟨j, ⟨a', _⟩ | ⟨a', b'⟩⟩ := hw'
      · exact (a'.not_TW hm hu).elim
      · have e := hu.unique hm a'; subst e
        exact ⟨i, Or.inr ⟨hu, a, b, b'⟩⟩
  obtain ⟨i, hi⟩ := hred
  have h2 := add_one_ne hm (i + 1 + 1)
  have h3 := add_two_ne hm (i + 1)
  have h4 := add_three_ne hm i
  by_cases k : G.Adj w w'
  · -- an induced `C₄` without neighbour of `s (i+3)`
    refine A.dom4 u v w w' ⟨hadj, vw, k, uw'.symm, nuw, nvw', ?_, ?_⟩ (s (i + 1 + 1 + 1)) ?_
    · -- `u = w`: then `w` would have the trace of `v`
      rintro rfl
      have h1 := add_one_ne hm i
      rcases hi with ⟨hu, _, a | a, _⟩ | ⟨hu, _, a | a, _⟩
      · exact hu.not_TW hm a
      · exact h1 (a.unique hu)
      · exact a.not_TW hm hu
      · exact h1 (a.unique hm hu)
    · rintro rfl
      have h1 := add_one_ne hm i
      rcases hi with ⟨_, hv, _, a | a⟩ | ⟨_, hv, _, a | a⟩
      · exact hv.not_TW hm a
      · exact h1 (a.unique hv)
      · exact a.not_TW hm hv
      · exact h1 (a.unique hm hv)
    · rcases hi with ⟨hu, hv, a, b⟩ | ⟨hu, hv, a, b⟩
      · exact ⟨(hu.not_near h4).2.1, (hv.not_near h4).2.1,
          a.elim (fun a => (a.not_near h4 h3).2.1) (fun a => (a.not_near h3).2.1),
          b.elim (fun a => (a.not_near h4 h3).2.1) (fun a => (a.not_near h3).2.1)⟩
      · exact ⟨(hu.not_near h4 h3).2.1, (hv.not_near h4 h3).2.1,
          a.elim (fun a => (a.not_near h3).2.1) (fun a => (a.not_near h3 h2).2.1),
          b.elim (fun a => (a.not_near h3).2.1) (fun a => (a.not_near h3 h2).2.1)⟩
  · have same : SameTr G s w w' → False := fun h => k (A.clique w w' h hww)
    have k' : ¬G.Adj w' w := fun q => k q.symm
    rcases hi with ⟨hu, hv, a | a, b | b⟩ | ⟨hu, hv, a | a, b | b⟩
    · exact same fun j => (a j).trans (b j).symm
    · exact compareOut_V A hu hv hadj a b vw uw' nuw nvw' k
    · exact compareOut_V A hv hu hadj.symm b a uw' vw nvw' nuw k'
    · exact same fun j => (a j).trans (b j).symm
    · exact same fun j => (a j).trans (b j).symm
    · exact compareOut_W A hu a b uw' nuw k
    · exact compareOut_W A hv b a vw nvw' k'
    · exact same fun j => (a j).trans (b j).symm

end FHM
