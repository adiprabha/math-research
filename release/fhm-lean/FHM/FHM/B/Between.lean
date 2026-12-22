import FHM.B.TraceTools

/-! # Lemma B:lem:interval, Step 3 -/

set_option linter.unusedSectionVars false
set_option linter.deprecated false

noncomputable section

open Finset

namespace FHM

theorem between : Between := by
  intro V _ G m s A i v t y hvy h
  have hm := A.four
  have h1 := add_one_ne hm i
  have h2 := add_one_ne hm (i + 1)
  have h3 := add_two_ne hm i
  have ab := A.ne h1.symm
  have ac := A.ne h3.symm
  have bc := A.ne h2.symm
  rcases h with ⟨hv, ht, hy⟩ | ⟨hv, ht, hy⟩
  · -- (3a)
    obtain ⟨vb1, vb2, vb3, vb4⟩ := hv.not_near h1
    obtain ⟨ya1, ya2, ya3, ya4⟩ := hy.not_near h1.symm
    obtain ⟨ta, tb⟩ := A.tw_adj ht
    have va : G.Adj v (s i) := hv.near.adj fun e => ya1 (e ▸ hvy.symm)
    have yb : G.Adj y (s (i + 1)) := hy.near.adj fun e => vb1 (e ▸ hvy)
    have vt : v ≠ t := fun e => vb1 (e ▸ tb)
    have yt : y ≠ t := fun e => ya1 (e ▸ ta)
    have hvt : G.Adj v t := by
      by_contra n
      by_cases k : G.Adj t y
      · exact A.avoid (s i) v y t ⟨va.symm, hvy, k.symm, ta, ya2, n, ya4, vt⟩ i rfl
      · have hd := A.dom5 (s i) v y (s (i + 1)) t
          ⟨va.symm, hvy, yb, tb.symm, ta, ya2, vb1, fun q => k q.symm, A.stable _ _,
            fun q => n q.symm⟩ (s (i + 1 + 1))
        rcases hd with q | q | q | q | q
        · exact A.stable _ _ q
        · exact (hv.not_near h3).2.1 q
        · exact (hy.not_near h2).2.1 q
        · exact A.stable _ _ q
        · exact (ht.not_near h3 h2).2.1 q
    refine ⟨hvt, ?_⟩
    by_contra n
    exact A.avoid (s (i + 1)) y v t
      ⟨yb.symm, hvy.symm, hvt, tb, vb2, fun q => n q.symm, vb4, yt⟩ (i + 1) rfl
  · -- (3b)
    obtain ⟨va, vb⟩ := A.tw_adj hv
    obtain ⟨yb, yc⟩ := A.tw_adj hy
    obtain ⟨vc1, vc2, vc3, vc4⟩ := hv.not_near h3 h2
    obtain ⟨ya1, ya2, ya3, ya4⟩ := hy.not_near h1.symm h3.symm
    obtain ⟨tc1, tc2, tc3, tc4⟩ := ht.not_near h2
    obtain ⟨ta1, ta2, ta3, ta4⟩ := ht.not_near h1.symm
    have tv : t ≠ v := fun e => ta1 (e ▸ va)
    have ty : t ≠ y := fun e => tc1 (e ▸ yc)
    have hvt : G.Adj v t := by
      by_contra n
      by_cases k : G.Adj t y
      · exact A.claw.elim k.symm hvy.symm yc tv tc3 vc3 (fun q => n q.symm) tc1 vc1
      · have tb : G.Adj t (s (i + 1)) := ht.near.adj fun e => n (e ▸ vb)
        exact A.net.elim vb.symm hvy yb.symm tb.symm va yc (A.stable _ _) (A.stable _ _) n vc1
          (fun q => k q.symm) ya1 ta1 tc1 (A.stable _ _)
    refine ⟨hvt, ?_⟩
    by_contra n
    exact A.claw.elim hvt hvy va ty ta3 ya3 n ta1 ya1

end FHM
