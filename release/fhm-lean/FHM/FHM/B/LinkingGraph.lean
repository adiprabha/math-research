import FHM.B.C5Dom

/-! # Lemma B:lem:linking: the linking graph is connected with degrees at most two -/

set_option linter.unusedSectionVars false
set_option linter.deprecated false

noncomputable section

open Finset

namespace FHM

section
variable {V : Type*} [Fintype V] {G : SimpleGraph V} {S : Finset V}

/-- Lemma B:lem:classes (a), first half. -/
theorem MaxStable.exists_near (hS : MaxStable G S) (v : V) : ∃ r ∈ S, Near G v r := by
  classical
  by_contra hcon
  push Not at hcon
  have hvS : v ∉ S := fun hv => hcon v hv (near_self _)
  have hvn : ∀ r ∈ S, ¬G.Adj v r := fun r hr k => hcon r hr (Or.inr k)
  have := hS.2 (insert v S) (by
    intro a ha b hb
    rw [mem_insert] at ha hb
    rcases ha with rfl | ha <;> rcases hb with rfl | hb
    · exact G.loopless.irrefl _
    · exact hvn b hb
    · exact fun k => hvn a ha k.symm
    · exact hS.1 a ha b hb)
  rw [card_insert_of_notMem hvS] at this
  omega

/-- A vertex with two members of `S` in its closed neighbourhood is adjacent to them. -/
theorem MaxStable.adj_of_two (hS : MaxStable G S) {v r t : V} (hr : r ∈ S) (ht : t ∈ S)
    (hrt : r ≠ t) (h1 : Near G v r) (h2 : Near G v t) : G.Adj v r := by
  rcases h1 with e | e
  · subst e
    exact absurd (h2.resolve_left hrt.symm) (hS.1 _ hr _ ht)
  · exact e

/-- Lemma B:lem:classes (a), second half. -/
theorem MaxStable.near_two (hS : MaxStable G S) (hc : ClawFree G) {v r t x : V} (hr : r ∈ S)
    (ht : t ∈ S) (hx : x ∈ S) (hrt : r ≠ t) (h1 : Near G v r) (h2 : Near G v t)
    (h3 : Near G v x) : x = r ∨ x = t := by
  by_contra hcon
  rw [not_or] at hcon
  exact hc.elim (hS.adj_of_two hr ht hrt h1 h2) (hS.adj_of_two ht hr hrt.symm h2 h1)
    (hS.adj_of_two hx hr hcon.1 h3 h1) hrt (Ne.symm hcon.1) (Ne.symm hcon.2)
    (hS.1 _ hr _ ht) (hS.1 _ hr _ hx) (hS.1 _ ht _ hx)

/-- Lemma B:lem:classes (c), for the first vertex. -/
theorem MaxStable.trOne_of_disjoint (hS : MaxStable G S) (hc : ClawFree G) {v w s : V}
    (hvw : G.Adj v w) (hd : ∀ r ∈ S, ¬(Near G v r ∧ Near G w r)) (hs : s ∈ S)
    (h : Near G v s) : TrOne G S s v := by
  intro t ht
  refine ⟨fun k => ?_, fun e => e ▸ h⟩
  by_contra hne
  have n1 : ¬Near G w s := fun q => hd s hs ⟨h, q⟩
  have n2 : ¬Near G w t := fun q => hd t ht ⟨k, q⟩
  exact hc.elim (hS.adj_of_two hs ht (Ne.symm hne) h k) (hS.adj_of_two ht hs hne k h) hvw
    (Ne.symm hne) (fun q => n1 (Or.inl q)) (fun q => n2 (Or.inl q)) (hS.1 _ hs _ ht)
    (fun q => n1 (Or.inr q.symm)) (fun q => n2 (Or.inr q.symm))

/-- Step 1. -/
theorem linkGraph_connected (hG : G.Connected) (hc : ClawFree G) (hS : MaxStable G S)
    (hne : S.Nonempty) : (linkGraph G S).Connected := by
  obtain ⟨a, ha⟩ := hne
  have hnon : Nonempty {x // x ∈ S} := ⟨⟨a, ha⟩⟩
  refine ⟨?_⟩
  intro s t
  -- some member of the trace of `v` is reachable from `s`
  let P : V → Prop := fun v => ∃ r : {x // x ∈ S}, Near G v r ∧ (linkGraph G S).Reachable s r
  have hall : ∀ v, P v := by
    by_contra hcon
    push Not at hcon
    obtain ⟨b, hb⟩ := hcon
    obtain ⟨v, w, hvw, ⟨r, h1, h2⟩, hw⟩ := exists_cut_edge hG P (a := s.1)
      ⟨s, near_self _, SimpleGraph.Reachable.refl _⟩ hb
    apply hw
    by_cases hd : ∀ x ∈ S, ¬(Near G v x ∧ Near G w x)
    · obtain ⟨t, ht, htw⟩ := hS.exists_near w
      refine ⟨⟨t, ht⟩, htw, h2.trans (SimpleGraph.Adj.reachable ⟨?_, Or.inr ⟨v, w, hvw,
        hS.trOne_of_disjoint hc hvw hd r.2 h1,
        hS.trOne_of_disjoint hc hvw.symm (fun x hx q => hd x hx q.symm) ht htw⟩⟩)⟩
      rintro rfl
      exact hd _ ht ⟨h1, htw⟩
    · push Not at hd
      obtain ⟨x, hx, q1, q2⟩ := hd
      refine ⟨⟨x, hx⟩, q2, ?_⟩
      by_cases e : r = ⟨x, hx⟩
      · exact e ▸ h2
      · exact h2.trans (SimpleGraph.Adj.reachable ⟨e, Or.inl ⟨v, h1, q1⟩⟩)
  obtain ⟨r, h1, h2⟩ := hall t.1
  have : r = t := Subtype.ext (h1.resolve_right (hS.1 _ t.2 _ r.2))
  exact this ▸ h2

/-- Step 2: a vertex of `V_s` has neighbours in at most one other `V_t`. -/
theorem trOne_two (hc : ClawFree G) (hn : NetFree G) (hS : MaxStable G S) {s t t' v q q' : V}
    (hs : s ∈ S) (ht : t ∈ S) (ht' : t' ∈ S) (hst : s ≠ t) (hst' : s ≠ t') (htt : t ≠ t')
    (hv : TrOne G S s v) (hq : TrOne G S t q) (hq' : TrOne G S t' q') (vq : G.Adj v q)
    (vq' : G.Adj v q') : False := by
  have far : ∀ {a b x : V}, TrOne G S a x → b ∈ S → b ≠ a → ¬Near G x b :=
    fun h hb hne k => hne ((h _ hb).1 k)
  have near : ∀ {a x : V}, TrOne G S a x → a ∈ S → Near G x a := fun h ha => (h _ ha).2 rfl
  have vs : G.Adj v s := (near hv hs).resolve_left
    fun e => far hq hs hst (Or.inr (e ▸ vq.symm))
  have qt : G.Adj q t := (near hq ht).resolve_left
    fun e => far hv ht hst.symm (Or.inr (e ▸ vq))
  have qt' : G.Adj q' t' := (near hq' ht').resolve_left
    fun e => far hv ht' hst'.symm (Or.inr (e ▸ vq'))
  have qs := far hq hs hst
  have qs' := far hq' hs hst'
  have q1 := far hq ht' htt.symm
  have q2 := far hq' ht htt
  by_cases k : G.Adj q q'
  · exact hn.elim vq k vq' vs qt qt' (fun e => far hv ht hst.symm (Or.inr e))
      (fun e => far hv ht' hst'.symm (Or.inr e)) (fun e => qs (Or.inr e)) (fun e => q1 (Or.inr e))
      (fun e => qs' (Or.inr e)) (fun e => q2 (Or.inr e)) (hS.1 _ hs _ ht) (hS.1 _ hs _ ht')
      (hS.1 _ ht _ ht')
  · exact hc.elim vs vq vq' (fun e => qs (Or.inl e)) (fun e => qs' (Or.inl e))
      (fun e => q1 (Or.inr (e ▸ qt'))) (fun e => qs (Or.inr e.symm)) (fun e => qs' (Or.inr e.symm)) k

/-- Step 3: the pair `(p, q)` chosen for a link `s t`: first kind (`p ∈ W_{st}`, `q = t`) or second
kind (`p ∈ V_s`, `q ∈ V_t`). -/
structure LinkPair (G : SimpleGraph V) (S : Finset V) (s t p q : V) : Prop where
  pq : G.Adj p q
  ps : G.Adj p s
  hq : TrOne G S t q
  kind : (Near G p t ∧ q = t) ∨ TrOne G S s p

theorem exists_linkPair (hS : MaxStable G S) {s t : {x // x ∈ S}} (h : (linkGraph G S).Adj s t) :
    ∃ p q, LinkPair G S s.1 t.1 p q := by
  obtain ⟨hne, ⟨v, h1, h2⟩ | ⟨v, w, hvw, h1, h2⟩⟩ := h
  · have hne' : s.1 ≠ t.1 := fun e => hne (Subtype.ext e)
    refine ⟨v, t.1, hS.adj_of_two t.2 s.2 hne'.symm h2 h1, hS.adj_of_two s.2 t.2 hne' h1 h2, ?_,
      Or.inl ⟨h2, rfl⟩⟩
    intro r hr
    exact ⟨fun k => k.resolve_right (hS.1 _ t.2 _ hr), fun e => Or.inl e⟩
  · have hne' : s.1 ≠ t.1 := fun e => hne (Subtype.ext e)
    refine ⟨v, w, hvw, ((h1 _ s.2).2 rfl).resolve_left fun e => ?_, h2, Or.inr h1⟩
    exact hne' ((h2 _ s.2).1 (Or.inr (e ▸ hvw.symm)))

/-- Step 4: `p' ≁ q`. -/
theorem LinkPair.cross (hc : ClawFree G) (hn : NetFree G) (hS : MaxStable G S)
    {s t t' p q p' q' : V} (hs : s ∈ S) (ht : t ∈ S) (ht' : t' ∈ S) (hst : s ≠ t) (hst' : s ≠ t')
    (htt : t ≠ t') (h : LinkPair G S s t p q) (h' : LinkPair G S s t' p' q') : ¬G.Adj p' q := by
  intro k
  rcases h'.kind with ⟨a, _⟩ | a
  · have hd : ∀ r ∈ S, ¬(Near G p' r ∧ Near G q r) := by
      rintro r hr ⟨k1, k2⟩
      have e := (h.hq r hr).1 k2
      subst e
      rcases hS.near_two hc hs ht' hr hst' (Or.inr h'.ps) a k1 with e | e
      · exact hst e.symm
      · exact htt e
    exact hst' ((hS.trOne_of_disjoint hc k hd hs (Or.inr h'.ps) t' ht').1 a).symm
  · exact trOne_two hc hn hS hs ht ht' hst hst' htt a h.hq h'.hq k h'.pq

/-- Step 5: `q ≁ q'`. -/
theorem LinkPair.stable (hc : ClawFree G) (hn : NetFree G) (hS : MaxStable G S)
    {s t t' p q p' q' : V} (hs : s ∈ S) (ht : t ∈ S) (ht' : t' ∈ S) (hst : s ≠ t) (hst' : s ≠ t')
    (htt : t ≠ t') (h : LinkPair G S s t p q) (h' : LinkPair G S s t' p' q') : ¬G.Adj q q' := by
  intro k
  have n1 : ¬Near G q' t := fun e => htt ((h'.hq t ht).1 e)
  rcases h.kind with ⟨_, e⟩ | a
  · exact n1 (Or.inr (e ▸ k.symm))
  · have n2 : ¬Near G p t := fun e => hst ((a t ht).1 e).symm
    have qt : G.Adj q t := ((h.hq t ht).2 rfl).resolve_left fun e => n2 (Or.inr (e ▸ h.pq))
    have n3 := LinkPair.cross hc hn hS hs ht' ht hst' hst htt.symm h' h
    exact hc.elim qt h.pq.symm k (fun e => n2 (Or.inl e)) (fun e => n1 (Or.inl e))
      (fun e => hst' ((h'.hq s hs).1 (Or.inr (e ▸ h.ps))))
      (fun e => n2 (Or.inr e.symm)) (fun e => n1 (Or.inr e.symm)) n3

/-- Step 6. -/
theorem link_six (hc : ClawFree G) (hn : NetFree G) {s p₁ p₂ p₃ q₁ q₂ q₃ : V} (s1 : G.Adj s p₁)
    (s2 : G.Adj s p₂) (s3 : G.Adj s p₃) (e1 : G.Adj p₁ q₁) (e2 : G.Adj p₂ q₂) (e3 : G.Adj p₃ q₃)
    (n1 : ¬G.Adj s q₁) (n2 : ¬G.Adj s q₂) (n3 : ¬G.Adj s q₃)
    (c12 : ¬G.Adj p₁ q₂) (c13 : ¬G.Adj p₁ q₃) (c21 : ¬G.Adj p₂ q₁) (c23 : ¬G.Adj p₂ q₃)
    (c31 : ¬G.Adj p₃ q₁) (c32 : ¬G.Adj p₃ q₂) (q12 : ¬G.Adj q₁ q₂) (q13 : ¬G.Adj q₁ q₃)
    (q23 : ¬G.Adj q₂ q₃) : False := by
  have d12 : p₁ ≠ p₂ := fun e => c21 (e ▸ e1)
  have d13 : p₁ ≠ p₃ := fun e => c31 (e ▸ e1)
  have d23 : p₂ ≠ p₃ := fun e => c32 (e ▸ e2)
  -- the case of exactly two adjacent pairs, with middle `b`
  have two : ∀ {a b c q : V}, G.Adj s a → G.Adj s c → ¬G.Adj s q → G.Adj b a → G.Adj b c →
      G.Adj b q → a ≠ c → ¬G.Adj a c → ¬G.Adj a q → ¬G.Adj c q → False :=
    fun sa sc sq ba bc bq d ac aq cq =>
      hc.elim ba bc bq d (fun e => sq (e ▸ sa)) (fun e => sq (e ▸ sc)) ac aq cq
  -- the case of exactly one adjacent pair `a b`
  have one : ∀ {a b c q q' : V}, G.Adj s a → G.Adj s b → G.Adj s c → G.Adj a b → ¬G.Adj a c →
      ¬G.Adj b c → G.Adj a q → G.Adj b q' → ¬G.Adj s q → ¬G.Adj s q' → ¬G.Adj a q' →
      ¬G.Adj b q → ¬G.Adj c q → ¬G.Adj c q' → ¬G.Adj q q' → False :=
    fun sa sb sc ab ac bc aq bq' sq sq' aq' bq cq cq' qq' =>
      hn.elim sa ab sb sc aq bq' sq sq' ac aq' bc bq cq cq' qq'
  have y : ∀ {a b : V}, ¬G.Adj a b → ¬G.Adj b a := fun h k => h k.symm
  by_cases k12 : G.Adj p₁ p₂ <;> by_cases k13 : G.Adj p₁ p₃ <;> by_cases k23 : G.Adj p₂ p₃
  · exact hn.elim k12 k23 k13 e1 e2 e3 c12 c13 c21 c23 c31 c32 q12 q13 q23
  · exact two s2 s3 n1 k12 k13 e1 d23 k23 c21 c31
  · exact two s1 s3 n2 k12.symm k23 e2 d13 k13 c12 c32
  · exact one s1 s2 s3 k12 k13 k23 e1 e2 n1 n2 c12 c21 c31 c32 q12
  · exact two s1 s2 n3 k13.symm k23.symm e3 d12 k12 c13 c23
  · exact one s1 s3 s2 k13 k12 (y k23) e1 e3 n1 n3 c13 c31 c21 c23 q13
  · exact one s2 s3 s1 k23 (y k12) (y k13) e2 e3 n2 n3 c23 c32 c12 c13 q23
  · exact hc.elim s1 s2 s3 d12 d13 d23 k12 k13 k23

end

theorem linkingGraph : LinkingGraph := by
  intro V _ G S hG hc hn hS hcard
  refine ⟨linkGraph_connected hG hc hS (card_pos.1 (by omega)), ?_⟩
  intro s t₁ t₂ t₃ h1 h2 h3
  by_contra hcon
  rw [not_or, not_or] at hcon
  obtain ⟨d12, d13, d23⟩ := hcon
  have inj : ∀ {a b : {x // x ∈ S}}, a ≠ b → a.1 ≠ b.1 := fun h e => h (Subtype.ext e)
  have x1 := inj h1.1
  have x2 := inj h2.1
  have x3 := inj h3.1
  have y12 := inj d12
  have y13 := inj d13
  have y23 := inj d23
  obtain ⟨p₁, q₁, l1⟩ := exists_linkPair hS h1
  obtain ⟨p₂, q₂, l2⟩ := exists_linkPair hS h2
  obtain ⟨p₃, q₃, l3⟩ := exists_linkPair hS h3
  have sq : ∀ {t p q : V}, s.1 ≠ t → LinkPair G S s.1 t p q → ¬G.Adj s.1 q :=
    fun hst l k => hst ((l.hq _ s.2).1 (Or.inr k.symm))
  exact link_six hc hn l1.ps.symm l2.ps.symm l3.ps.symm l1.pq l2.pq l3.pq (sq x1 l1) (sq x2 l2)
    (sq x3 l3)
    (l2.cross hc hn hS s.2 t₂.2 t₁.2 x2 x1 y12.symm l1)
    (l3.cross hc hn hS s.2 t₃.2 t₁.2 x3 x1 y13.symm l1)
    (l1.cross hc hn hS s.2 t₁.2 t₂.2 x1 x2 y12 l2)
    (l3.cross hc hn hS s.2 t₃.2 t₂.2 x3 x2 y23.symm l2)
    (l1.cross hc hn hS s.2 t₁.2 t₃.2 x1 x3 y13 l3)
    (l2.cross hc hn hS s.2 t₂.2 t₃.2 x2 x3 y23 l3)
    (l1.stable hc hn hS s.2 t₁.2 t₂.2 x1 x2 y12 l2)
    (l1.stable hc hn hS s.2 t₁.2 t₃.2 x1 x3 y13 l3)
    (l2.stable hc hn hS s.2 t₂.2 t₃.2 x2 x3 y23 l3)

end FHM
