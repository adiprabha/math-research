import TheoremA.Main
/-! check 5: the manuscript's Definitions F:def:X and F:def:epos stated literally (infinitely many
variables, formal power series, coefficients indexed by partitions of n), and the proof that
`FHM.EPositive` implies them. -/
open Finset
namespace Check5
open FHM
open scoped Classical in
/-- X_G: coefficient of x^d = number of proper colourings κ : V → ℕ with ∏ x_{κ v} = x^d. -/
noncomputable def XG {V : Type*} [Fintype V] (G : SimpleGraph V) : MvPowerSeries ℕ ℚ := fun d =>
  (Nat.card {κ : V → ℕ // (∀ u v, G.Adj u v → κ u ≠ κ v) ∧ ∑ v, Finsupp.single (κ v) 1 = d} : ℚ)
open scoped Classical in
/-- e_k = ∑_{i_1<…<i_k} x_{i_1}⋯x_{i_k}: coefficient 1 at squarefree monomials of degree k. -/
noncomputable def eInf (k : ℕ) : MvPowerSeries ℕ ℚ := fun d =>
  if ∃ t : Finset ℕ, t.card = k ∧ ∑ i ∈ t, Finsupp.single i 1 = d then 1 else 0
noncomputable def eLam {n : ℕ} (l : n.Partition) : MvPowerSeries ℕ ℚ := (l.parts.map eInf).prod
/-- `c` is a family of coefficients of X_G in the elementary basis. -/
def IsExpansion {V : Type*} [Fintype V] (G : SimpleGraph V)
    (c : (Fintype.card V).Partition → ℚ) : Prop := XG G = ∑ l, c l • eLam l

noncomputable abbrev kill (N : ℕ) : MvPowerSeries ℕ ℚ →ₐ[ℚ] MvPowerSeries (Fin N) ℚ :=
  MvPowerSeries.killCompl (Fin.valEmbedding (n := N))

theorem ext_kill {p q : MvPowerSeries ℕ ℚ} (h : ∀ N, kill N p = kill N q) : p = q := by
  ext d
  let N := d.support.sup id + 1
  have hd : (d.support : Set ℕ) ⊆ Set.range (Fin.valEmbedding (n := N)) := by
    intro x hx
    exact ⟨⟨x, Nat.lt_succ_of_le (Finset.le_sup (f := id) hx)⟩, rfl⟩
  have := congrArg (MvPowerSeries.coeff (Finsupp.comapDomain _ d
    (Fin.valEmbedding (n := N)).injective.injOn)) (h N)
  rwa [MvPowerSeries.coeff_killCompl, MvPowerSeries.coeff_killCompl,
    Finsupp.embDomain_comapDomain hd] at this

theorem emb_sum {α : Type*} {N : ℕ} (s : Finset α) (κ : α → Fin N) :
    Finsupp.embDomain Fin.valEmbedding (∑ v ∈ s, Finsupp.single (κ v) 1) =
      ∑ v ∈ s, Finsupp.single ((κ v : ℕ)) (1 : ℕ) := by
  rw [Finsupp.embDomain_eq_mapDomain, Finsupp.mapDomain_finset_sum]
  simp [Finsupp.mapDomain_single]

theorem lt_of_sum {α : Type*} {N : ℕ} {s : Finset α} {κ : α → ℕ} {d : Fin N →₀ ℕ}
    (h : ∑ v ∈ s, Finsupp.single (κ v) 1 = Finsupp.embDomain Fin.valEmbedding d) :
    ∀ v ∈ s, κ v < N := by
  intro v hv
  by_contra hc
  have h1 : (∑ v ∈ s, Finsupp.single (κ v) (1 : ℕ)) (κ v) = 0 := by
    rw [h, Finsupp.embDomain_notin_range]
    rintro ⟨x, hx⟩; exact hc (by rw [← hx]; exact x.2)
  rw [Finsupp.finset_sum_apply, Finset.sum_eq_zero_iff] at h1
  simpa using h1 v hv

theorem prod_X {α σ : Type*} (s : Finset α) (κ : α → σ) :
    ∏ v ∈ s, (MvPolynomial.X (κ v) : MvPolynomial σ ℚ) =
      MvPolynomial.monomial (∑ v ∈ s, Finsupp.single (κ v) 1) 1 := by
  rw [MvPolynomial.monomial_sum_one]; rfl

theorem kill_XG {V : Type*} [Fintype V] [DecidableEq V] (G : SimpleGraph V) (N : ℕ) :
    kill N (XG G) = (chromSym N G : MvPowerSeries (Fin N) ℚ) := by
  classical
  ext d
  rw [MvPowerSeries.coeff_killCompl, MvPolynomial.coeff_coe]
  have h1 : (chromSym N G).coeff d = ((univ.filter fun κ : V → Fin N =>
      (∀ u v, G.Adj u v → κ u ≠ κ v) ∧ ∑ v, Finsupp.single (κ v) 1 = d).card : ℚ) := by
    unfold chromSym
    rw [MvPolynomial.coeff_sum, Finset.card_filter]
    push_cast
    refine Finset.sum_congr rfl fun κ _ => ?_
    by_cases hp : ∀ u v, G.Adj u v → κ u ≠ κ v
    · rw [if_pos hp, prod_X, MvPolynomial.coeff_monomial]
      exact if_congr ⟨fun h => ⟨hp, h⟩, And.right⟩ rfl rfl
    · rw [if_neg hp]; simp [hp]
  rw [h1]
  change (Nat.card _ : ℚ) = _
  rw [← Fintype.card_subtype, ← Nat.card_eq_fintype_card]
  congr 1
  symm
  refine Nat.card_congr (Equiv.ofBijective (fun κ => ⟨fun v => (κ.1 v : ℕ), ?_, ?_⟩) ⟨?_, ?_⟩)
  · intro u v h e; exact κ.2.1 u v h (Fin.ext e)
  · rw [← emb_sum, κ.2.2]
  · intro κ κ' h
    apply Subtype.ext; funext v
    exact Fin.ext (congrFun (congrArg Subtype.val h) v)
  · rintro ⟨κ, h1, h2⟩
    have hlt := lt_of_sum h2
    refine ⟨⟨fun v => ⟨κ v, hlt v (mem_univ v)⟩, ?_, ?_⟩, ?_⟩
    · intro u v h e; exact h1 u v h (congrArg Fin.val e)
    · apply Finsupp.embDomain_injective Fin.valEmbedding
      rw [emb_sum]; exact h2
    · rfl

theorem kill_e (N k : ℕ) :
    kill N (eInf k) = (MvPolynomial.esymm (Fin N) ℚ k : MvPowerSeries (Fin N) ℚ) := by
  classical
  ext d
  rw [MvPowerSeries.coeff_killCompl, MvPolynomial.coeff_coe, MvPolynomial.esymm,
    MvPolynomial.coeff_sum]
  simp_rw [fun t : Finset (Fin N) => prod_X t (fun i => i), MvPolynomial.coeff_monomial]
  have supp : ∀ {σ : Type} [DecidableEq σ] (t : Finset σ),
      (∑ i ∈ t, Finsupp.single i (1 : ℕ)).support = t := by
    intro σ _ t; ext x
    simp [Finsupp.finset_sum_apply, Finsupp.single_apply]
  change (if _ then _ else _) = _
  by_cases h : ∃ t : Finset (Fin N), t.card = k ∧ ∑ i ∈ t, Finsupp.single i 1 = d
  · obtain ⟨t, ht, hd⟩ := h
    rw [if_pos, Finset.sum_eq_single t, if_pos hd]
    · intro t' _ hne
      rw [if_neg]; intro h'
      exact hne (by rw [← supp t', h', ← hd, supp])
    · intro h'; exact absurd (Finset.mem_powersetCard.2 ⟨subset_univ _, ht⟩) h'
    · refine ⟨t.map Fin.valEmbedding, by rw [card_map, ht], ?_⟩
      rw [sum_map, ← hd]; exact (emb_sum t fun i => i).symm
  · rw [if_neg, Finset.sum_eq_zero]
    · intro t ht
      rw [if_neg]; intro h'; exact h ⟨t, (Finset.mem_powersetCard.1 ht).2, h'⟩
    · rintro ⟨t, ht, hd⟩
      have hlt := lt_of_sum hd
      have hm : (t.attachFin hlt).map Fin.valEmbedding = t := by simp
      refine h ⟨t.attachFin hlt, by simpa using ht, ?_⟩
      apply Finsupp.embDomain_injective Fin.valEmbedding
      rw [emb_sum, ← hd]
      conv_rhs => rw [← hm, sum_map]
      rfl

noncomputable def eFin (N : ℕ) {n : ℕ} (l : n.Partition) : MvPolynomial (Fin N) ℚ :=
  (l.parts.map (MvPolynomial.esymm (Fin N) ℚ)).prod
theorem kill_eLam (N : ℕ) {n : ℕ} (l : n.Partition) :
    kill N (eLam l) = (eFin N l : MvPowerSeries (Fin N) ℚ) := by
  unfold eLam eFin
  rw [map_multiset_prod, Multiset.map_map, ← MvPolynomial.coeToMvPowerSeries.ringHom_apply,
    map_multiset_prod, Multiset.map_map]
  congr 1
  exact Multiset.map_congr rfl fun k _ => kill_e N k

/-- An expansion in infinitely many variables is the same as an expansion for every N. -/
theorem expansion_iff {V : Type*} [Fintype V] [DecidableEq V] (G : SimpleGraph V)
    (c : (Fintype.card V).Partition → ℚ) :
    IsExpansion G c ↔ ∀ N, chromSym N G = ∑ l, c l • eFin N l := by
  have e : ∀ N, kill N (∑ l, c l • eLam l) =
      ((∑ l, c l • eFin N l : MvPolynomial (Fin N) ℚ) : MvPowerSeries (Fin N) ℚ) := by
    intro N
    rw [map_sum, ← MvPolynomial.coeToMvPowerSeries.ringHom_apply, map_sum]
    refine Finset.sum_congr rfl fun l _ => ?_
    rw [map_smul, kill_eLam, MvPolynomial.coeToMvPowerSeries.ringHom_apply, MvPolynomial.coe_smul]
  constructor
  · intro h N
    apply MvPolynomial.coe_injective
    rw [← kill_XG, h, e]
  · intro h
    apply ext_kill; intro N
    rw [kill_XG, e, h N]

/-- exponent vector of e_λ in the variables y_j = e_{j+1} -/
noncomputable def expo {n : ℕ} (l : n.Partition) : ℕ →₀ ℕ :=
  (Multiset.toFinsupp (l.parts.map Nat.pred))

theorem expo_inj {n : ℕ} : Function.Injective (expo (n := n)) := by
  intro l l' h
  apply Nat.Partition.ext
  have h1 : l.parts.map Nat.pred = l'.parts.map Nat.pred := Multiset.toFinsupp.injective h
  have h2 : ∀ l : n.Partition, (l.parts.map Nat.pred).map Nat.succ = l.parts := by
    intro l
    rw [Multiset.map_map]
    conv_rhs => rw [← Multiset.map_id l.parts]
    exact Multiset.map_congr rfl fun k hk => Nat.succ_pred_eq_of_pos (l.parts_pos hk)
  rw [← h2 l, h1, h2]

/-- value of the monomial y^d at y_j = e_{j+1}(x_1..x_N) -/
noncomputable def ev (N : ℕ) (d : ℕ →₀ ℕ) : MvPolynomial (Fin N) ℚ :=
  d.prod fun j a => MvPolynomial.esymm (Fin N) ℚ (j + 1) ^ a
def wt (d : ℕ →₀ ℕ) : ℕ := d.sum fun j a => (j + 1) * a

theorem ev_expo (N : ℕ) {n : ℕ} (l : n.Partition) : ev N (expo l) = eFin N l := by
  unfold ev expo eFin
  have : ∀ s : Multiset ℕ, (Multiset.toFinsupp s).prod
      (fun j a => MvPolynomial.esymm (Fin N) ℚ (j + 1) ^ a) =
      (s.map fun j => MvPolynomial.esymm (Fin N) ℚ (j + 1)).prod := by
    intro s
    rw [Finset.prod_multiset_map_count]; simp [Finsupp.prod, Multiset.toFinsupp_support]
  rw [this, Multiset.map_map]
  congr 1
  refine Multiset.map_congr rfl fun k hk => ?_
  simp only [Function.comp]
  rw [Nat.pred_eq_sub_one, Nat.sub_add_cancel (l.parts_pos hk)]

theorem wt_toFinsupp (s : Multiset ℕ) : wt (Multiset.toFinsupp s) = (s.map fun j => j + 1).sum := by
  unfold wt
  rw [Finset.sum_multiset_map_count]; simp [Finsupp.sum, Multiset.toFinsupp_support, mul_comm]

theorem wt_expo_surj {n : ℕ} (d : ℕ →₀ ℕ) (h : wt d = n) : ∃ l : n.Partition, expo l = d := by
  refine ⟨⟨(Finsupp.toMultiset d).map Nat.succ, ?_, ?_⟩, ?_⟩
  · intro i hi; obtain ⟨j, _, rfl⟩ := Multiset.mem_map.1 hi; exact Nat.succ_pos j
  · have := wt_toFinsupp (Finsupp.toMultiset d)
    rw [Finsupp.toMultiset_toFinsupp, h] at this
    exact this.symm
  · unfold expo; simp

theorem wt_expo {n : ℕ} (l : n.Partition) : wt (expo l) = n := by
  unfold expo
  rw [wt_toFinsupp, Multiset.map_map]
  conv_rhs => rw [← l.parts_sum, ← Multiset.map_id l.parts]
  congr 1
  exact Multiset.map_congr rfl fun k hk => Nat.sub_add_cancel (l.parts_pos hk)

theorem ev_hom (N : ℕ) (d : ℕ →₀ ℕ) : (ev N d).IsHomogeneous (wt d) := by
  unfold ev wt Finsupp.prod Finsupp.sum
  refine MvPolynomial.IsHomogeneous.prod _ _ _ fun j _ => MvPolynomial.IsHomogeneous.pow ?_ _
  unfold MvPolynomial.esymm
  refine MvPolynomial.IsHomogeneous.sum _ _ _ fun t ht => ?_
  have := MvPolynomial.IsHomogeneous.prod t (fun v => MvPolynomial.X (R := ℚ) v)
      (fun _ => 1) fun v _ => MvPolynomial.isHomogeneous_X _ _
  simpa [(Finset.mem_powersetCard.1 ht).2] using this

theorem chrom_hom {V : Type*} [Fintype V] [DecidableEq V] (G : SimpleGraph V) (N : ℕ) :
    (chromSym N G).IsHomogeneous (Fintype.card V) := by
  unfold chromSym
  refine MvPolynomial.IsHomogeneous.sum _ _ _ fun κ _ => ?_
  split_ifs
  · simpa using MvPolynomial.IsHomogeneous.prod univ (fun v => MvPolynomial.X (R := ℚ) (κ v))
      (fun _ => 1) fun v _ => MvPolynomial.isHomogeneous_X _ _
  · exact MvPolynomial.isHomogeneous_zero _ _ _

/-- `EPositive` gives an expansion with non-negative coefficients. -/
theorem exists_expansion {V : Type*} [Fintype V] [DecidableEq V] {G : SimpleGraph V}
    (h : EPositive G) : ∃ c, IsExpansion G c ∧ ∀ l, 0 ≤ c l := by
  classical
  obtain ⟨P, hP, hN⟩ := h
  refine ⟨fun l => P.coeff (expo l), (expansion_iff _ _).2 fun N => ?_, fun l => hP _⟩
  have h1 : chromSym N G = ∑ d ∈ P.support, P.coeff d • ev N d := by
    rw [← hN N, MvPolynomial.aeval_def, MvPolynomial.eval₂_eq]
    refine Finset.sum_congr rfl fun d _ => ?_
    rw [Algebra.smul_def]; rfl
  have h2 := congrArg (MvPolynomial.homogeneousComponent (Fintype.card V)) h1
  rw [MvPolynomial.homogeneousComponent_of_mem (chrom_hom G N), if_pos rfl, map_sum] at h2
  rw [h2]
  have h3 : ∀ d, MvPolynomial.homogeneousComponent (Fintype.card V) (P.coeff d • ev N d) =
      if wt d = Fintype.card V then P.coeff d • ev N d else 0 := by
    intro d
    rw [map_smul, MvPolynomial.homogeneousComponent_of_mem (ev_hom N d)]
    by_cases hd : wt d = Fintype.card V
    · rw [if_pos hd, if_pos hd.symm]
    · rw [if_neg hd, if_neg (Ne.symm hd), smul_zero]
  simp_rw [h3]
  simp_rw [← ev_expo]
  rw [← Finset.sum_filter, ← Finset.sum_image (s := univ) (g := expo)
    (f := fun d => P.coeff d • ev N d) (expo_inj.injOn)]
  refine Finset.sum_subset ?_ ?_
  · intro d hd
    obtain ⟨l, hl⟩ := wt_expo_surj d (Finset.mem_filter.1 hd).2
    exact Finset.mem_image.2 ⟨l, mem_univ _, hl⟩
  · intro d hd hd'
    obtain ⟨l, _, rfl⟩ := Finset.mem_image.1 hd
    have : expo l ∉ P.support := fun h => hd' (Finset.mem_filter.2 ⟨h, wt_expo l⟩)
    rw [MvPolynomial.notMem_support_iff.1 this, zero_smul]

/-- The coefficients are unique (Mathlib: algebraic independence of e_1..e_n in n variables). -/
theorem expansion_unique {V : Type*} [Fintype V] [DecidableEq V] {G : SimpleGraph V}
    {c c' : (Fintype.card V).Partition → ℚ} (h : IsExpansion G c) (h' : IsExpansion G c') :
    c = c' := by
  classical
  let n := Fintype.card V
  let E : MvPolynomial (Fin n) ℚ →ₐ[ℚ] MvPolynomial (Fin n) ℚ :=
    MvPolynomial.aeval fun i : Fin n => MvPolynomial.esymm (Fin n) ℚ ((i : ℕ) + 1)
  have hinj : Function.Injective E := by
    have h0 := MvPolynomial.esymmAlgHom_injective (σ := Fin n) ℚ (n := n) (by simp)
    intro p q hpq
    apply h0; apply Subtype.ext
    simpa [E, MvPolynomial.esymmAlgHom_apply] using hpq
  have hlt : ∀ l : n.Partition, ((expo l).support : Set ℕ) ⊆
      Set.range (Fin.valEmbedding (n := n)) := by
    intro l x hx
    have hx' : x ∈ l.parts.map Nat.pred := by simpa [expo] using hx
    obtain ⟨k, hk, rfl⟩ := Multiset.mem_map.1 hx'
    have h1 := l.parts_pos hk
    have h2 : k ≤ n := (Multiset.le_sum_of_mem hk).trans l.parts_sum.le
    exact ⟨⟨k.pred, by rw [Nat.pred_eq_sub_one]; omega⟩, rfl⟩
  let f : n.Partition → (Fin n →₀ ℕ) := fun l =>
    Finsupp.comapDomain _ (expo l) (Fin.valEmbedding (n := n)).injective.injOn
  have hf : ∀ l, Finsupp.embDomain Fin.valEmbedding (f l) = expo l := fun l =>
    Finsupp.embDomain_comapDomain (hlt l)
  have finj : Function.Injective f := fun l l' e => expo_inj (by rw [← hf, ← hf, e])
  have hE : ∀ l, E (MvPolynomial.monomial (f l) 1) = eFin n l := by
    intro l
    rw [← ev_expo, ← hf l]
    unfold ev
    rw [Finsupp.prod_embDomain]
    change MvPolynomial.aeval _ _ = _
    rw [MvPolynomial.aeval_monomial, map_one, one_mul]; rfl
  have key : ∀ c, IsExpansion G c →
      E (∑ l, c l • MvPolynomial.monomial (f l) 1) = chromSym n G := by
    intro c hc
    rw [(expansion_iff G c).1 hc n, map_sum]
    exact Finset.sum_congr rfl fun l _ => by rw [map_smul, hE]
  have e := hinj ((key c h).trans (key c' h').symm)
  funext l
  have := congrArg (fun p : MvPolynomial (Fin n) ℚ => p.coeff (f l)) e
  simp only [MvPolynomial.coeff_sum, MvPolynomial.coeff_smul, MvPolynomial.coeff_monomial,
    finj.eq_iff] at this
  simpa using this

/-- **Lemma F:lem:bridge, machine-checked**: EPositive implies the manuscript's e-positivity:
the coefficients c_λ(G) exist, are unique, and are all ≥ 0. -/
theorem bridge {V : Type*} [Fintype V] [DecidableEq V] {G : SimpleGraph V} (h : EPositive G) :
    (∃! c, IsExpansion G c) ∧ ∀ c, IsExpansion G c → ∀ l, 0 ≤ c l := by
  obtain ⟨c, hc, h0⟩ := exists_expansion h
  exact ⟨⟨c, hc, fun c' h' => expansion_unique h' hc⟩,
    fun c' h' => expansion_unique hc h' ▸ h0⟩

/-- **Theorem A as in the manuscript.** -/
theorem theoremA_manuscript (V : Type) [Fintype V] (G : SimpleGraph V)
    (h1 : ¬∃ S : Set V, Nonempty (claw ≃g G.induce S))
    (h2 : ¬∃ S : Set V, Nonempty (net ≃g G.induce S)) (h3 : ∀ S : Finset V, G.IsIndepSet S → S.card ≤ 3) :
    (∃! c, IsExpansion G c) ∧ ∀ c, IsExpansion G c → ∀ l, 0 ≤ c l := by
  classical
  have ind : ∀ {W : Type} (H : SimpleGraph W), HasInduced H G →
      ∃ S : Set V, Nonempty (H ≃g G.induce S) := by
    rintro W H ⟨f, hf, h⟩
    refine ⟨Set.range f, ⟨⟨Equiv.ofInjective f hf, ?_⟩⟩⟩
    intro a b; simpa using (h a b).symm
  refine bridge (theoremA V G (fun h => h1 (ind _ h)) (fun h => h2 (ind _ h)) ?_)
  rintro ⟨f, hf, hi⟩
  have := h3 (univ.image f) (by
    intro a ha b hb _
    simp only [coe_image, coe_univ, Set.image_univ, Set.mem_range] at ha hb
    obtain ⟨i, rfl⟩ := ha; obtain ⟨j, rfl⟩ := hb; exact hi i j)
  rw [Finset.card_image_of_injective _ hf] at this
  simp at this

/-! ### the literal definitions XG, eInf are the intended power series -/
theorem eInf_zero : eInf 0 = 1 := by
  apply ext_kill; intro N; rw [kill_e, map_one]; simp
theorem coeff_eInf_one (i : ℕ) : MvPowerSeries.coeff (Finsupp.single i 1) (eInf 1) = 1 :=
  if_pos ⟨{i}, by simp, by simp⟩
theorem XG_empty : XG (⊥ : SimpleGraph (Fin 0)) = 1 := by
  apply ext_kill; intro N; rw [kill_XG, map_one]; simp [chromSym]
end Check5
#print axioms Check5.bridge
#print axioms Check5.theoremA_manuscript
