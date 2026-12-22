import FHM.B.TraceTools

/-! # Lemma B:lem:compare, Step 1 -/

set_option linter.unusedSectionVars false
set_option linter.deprecated false

noncomputable section

open Finset

namespace FHM

/-- The claw `(v; u, w, w')` gives `w ∼ w'`; then the traces force `w`, `w'` into the classes next to
that of `v`, and there is a net or an undominated induced `C₅`. -/
theorem compareMixed : CompareMixed := by
  intro V _ G m s A u v w w' huv hne hw hvw hw' hvw' nuw nuw'
  have hm := A.four
  have hadj : G.Adj u v := A.clique u v huv hne
  -- distinctness and adjacency of `w`, `w'`
  have key : ¬SameTr G s w v → ¬SameTr G s w' v → w ≠ w' → G.Adj w w' := by
    intro a b c
    by_contra n
    exact A.claw.elim hadj.symm hvw hvw' (fun e => a (e ▸ huv)) (fun e => b (e ▸ huv)) c nuw nuw' n
  -- reindex: the class of `v` is `V_{k+1}` or `W_{k+1,k+2}`
  have hred : ∃ k, (TV G s (k + 1) v ∧ (TW G s (k + 1) w ∨ TV G s (k + 1 + 1) w) ∧
        (TW G s k w' ∨ TV G s k w')) ∨
      (TW G s (k + 1) v ∧ (TV G s (k + 1 + 1) w ∨ TW G s (k + 1 + 1) w) ∧
        (TV G s (k + 1) w' ∨ TW G s k w')) := by
    obtain ⟨i, ⟨a, b⟩ | ⟨a, b⟩⟩ := hw <;>
      obtain ⟨j, ⟨a', b' | b'⟩ | ⟨a', b' | b'⟩⟩ := hw'
    · exact (a.not_TW hm b').elim
    · have e := a.unique b'; subst e
      exact ⟨j, Or.inl ⟨a, b, Or.inr a'⟩⟩
    · have e := a.unique b'; subst e
      exact ⟨j, Or.inl ⟨a, b, Or.inl a'⟩⟩
    · exact (a.not_TW hm b').elim
    · have e := a.unique hm b'; subst e
      refine ⟨i - 1, Or.inr ?_⟩
      rw [sub_add_cancel]
      exact ⟨a, b, Or.inl a'⟩
    · exact (b'.not_TW hm a).elim
    · exact (b'.not_TW hm a).elim
    · have e := a.unique hm b'; subst e
      exact ⟨j, Or.inr ⟨a, b, Or.inr a'⟩⟩
  obtain ⟨k, hk⟩ := hred
  have h1 := add_one_ne hm k
  have h2 := add_one_ne hm (k + 1)
  have h3 := add_two_ne hm k
  have h4 := add_one_ne hm (k + 1 + 1)
  have h5 := add_two_ne hm (k + 1)
  have h6 := add_three_ne hm k
  have diff : ∀ {x y : V} (j : ZMod m), Near G x (s j) → ¬Near G y (s j) → ¬SameTr G s x y :=
    fun j a b c => b ((c j).1 a)
  have diff' : ∀ {x y : V} (j : ZMod m), ¬Near G x (s j) → Near G y (s j) → ¬SameTr G s x y :=
    fun j a b c => a ((c j).2 b)
  have nV : ∀ {i j : ZMod m} {x : V}, TV G s i x → j ≠ i → ¬Near G x (s j) :=
    fun h hj q => hj ((h _).1 q)
  have nW : ∀ {i j : ZMod m} {x : V}, TW G s i x → j ≠ i → j ≠ i + 1 → ¬Near G x (s j) :=
    fun h hj hj' q => ((h _).1 q).elim hj hj'
  rcases hk with ⟨hv, a, b⟩ | ⟨hv, a, b⟩
  · -- `K_c = V_{k+1}`
    have hu : TV G s (k + 1) u := fun j => (huv j).trans (hv j)
    have a' : Near G w (s (k + 1 + 1)) := a.elim TW.near' TV.near
    have b' : Near G w' (s k) := b.elim TW.near TV.near
    have na : ¬Near G w (s k) := a.elim (fun q => nW q h1.symm h3.symm) (fun q => nV q h3.symm)
    have hww : G.Adj w w' := key (diff _ a' (nV hv h2)) (diff _ b' (nV hv h1.symm))
      (fun e => na (e ▸ b'))
    rcases a with a | a
    · rcases b with b | b
      · -- the net `(v, w, w'; u, s (k+2), s k)`
        exact A.net.elim hvw hww hvw' hadj.symm (A.tw_adj a).2 (A.tw_adj b).1
          (hv.not_near h2).1 (hv.not_near h1.symm).1 (fun q => nuw q.symm)
          (a.not_near h1.symm h3.symm).1 (fun q => nuw' q.symm) (b.not_near h3 h2).1
          (hu.not_near h2).1 (hu.not_near h1.symm).1 (A.stable _ _)
      · rcases A.tw_meet a hww with q | q
        · exact nV b h1 q
        · exact nV b h3 q
    · rcases b with b | b
      · rcases A.tw_meet b hww.symm with q | q
        · exact nV a h3.symm q
        · exact nV a h2.symm q
      · rcases A.tv_link b a hww.symm with q | q | q
        · exact h3 q.symm
        · exact h2 q
        · exact h6 q.symm
  · -- `K_c = W_{k+1,k+2}`
    have hu : TW G s (k + 1) u := fun j => (huv j).trans (hv j)
    have na : ¬Near G w (s (k + 1)) := a.elim (fun q => nV q h2.symm) (fun q => nW q h2.symm h5.symm)
    have nb : ¬Near G w' (s (k + 1 + 1)) := b.elim (fun q => nV q h2) (fun q => nW q h3 h2)
    have hww : G.Adj w w' := key (diff' _ na hv.near) (diff' _ nb hv.near')
      (fun e => na (e ▸ b.elim TV.near TW.near'))
    rcases b with b | b
    · rcases a with a | a
      · -- the five-cycle `s (k+1), w', w, s (k+2), u`
        obtain ⟨ua, ub⟩ := A.tw_adj hu
        have w'a : G.Adj w' (s (k + 1)) := b.near.adj fun e => nuw' (e ▸ ua)
        have wb : G.Adj w (s (k + 1 + 1)) := a.near.adj fun e => nuw (e ▸ ub)
        rcases A.dom5 (s (k + 1)) w' w (s (k + 1 + 1)) u
          ⟨w'a.symm, hww.symm, wb, ub.symm, ua, (not_near na).2.1, (not_near nb).1,
            fun q => nuw q.symm, A.stable _ _, nuw'⟩ (s (k + 1 + 1 + 1)) with q | q | q | q | q
        · exact A.stable _ _ q
        · exact (b.not_near h5).2.1 q
        · exact (a.not_near h4).2.1 q
        · exact A.stable _ _ q
        · exact (hu.not_near h5 h4).2.1 q
      · rcases A.tw_meet a hww with q | q
        · exact nV b h2 q
        · exact nV b h5 q
    · rcases A.tw_meet b hww.symm with q | q
      · exact a.elim (fun a => nV a h3.symm q) (fun a => nW a h3.symm h6.symm q)
      · exact na q

end FHM
