import TheoremA.Main

/-!
# Part B: definitions

Everything the argument for independence number `≥ 4` needs, stated once.  The base definitions
(`chromSym`, `EPositive`, `IsPCA`, `ClawFree`, `NetFree`, `AlphaLeThree`, `ConditionalMain`) are
those of `TheoremA.Statement`.
-/

noncomputable section

open Finset

namespace FHM

/-! ## The class of base graphs -/

/-- The class `𝒞` of Theorem B: connected, claw-free, net-free, independence number `≥ 4`. -/
structure Cls {V : Type*} (G : SimpleGraph V) : Prop where
  conn : G.Connected
  claw : ClawFree G
  net : NetFree G
  alpha : ¬AlphaLeThree G

/-! ## Blow-ups along a map -/

/-- The clique blow-up of `G` along `π : W → V`: the vertex `v` of `G` is replaced by the clique
`π ⁻¹ {v}`.  The multiplicity vector of the manuscript is `μ v = #(π ⁻¹ {v})`. -/
def blow {V W : Type*} (G : SimpleGraph V) (π : W → V) : SimpleGraph W where
  Adj x y := x ≠ y ∧ (π x = π y ∨ G.Adj (π x) (π y))
  symm := ⟨fun _ _ h => ⟨h.1.symm, h.2.imp Eq.symm (fun k => k.symm)⟩⟩
  loopless := ⟨fun _ h => h.1 rfl⟩

/-! ## Homogeneous pairs of cliques -/

/-- `(A, B)` is a homogeneous pair of cliques of `G` (either side may be empty). -/
structure HomPair {V : Type*} (G : SimpleGraph V) (A B : Finset V) : Prop where
  disj : ∀ v, v ∈ A → v ∉ B
  cliqueA : ∀ a ∈ A, ∀ a' ∈ A, a ≠ a' → G.Adj a a'
  cliqueB : ∀ b ∈ B, ∀ b' ∈ B, b ≠ b' → G.Adj b b'
  homA : ∀ u, u ∉ A → u ∉ B → ∀ a ∈ A, ∀ a' ∈ A, G.Adj u a → G.Adj u a'
  homB : ∀ u, u ∉ A → u ∉ B → ∀ b ∈ B, ∀ b' ∈ B, G.Adj u b → G.Adj u b'

/-- `(a₁, a₂, b₁, b₂)` is a crossing of `(A, B)`. -/
structure Crossing {V : Type*} (G : SimpleGraph V) (A B : Finset V) (a₁ a₂ b₁ b₂ : V) : Prop where
  ha₁ : a₁ ∈ A
  ha₂ : a₂ ∈ A
  hb₁ : b₁ ∈ B
  hb₂ : b₂ ∈ B
  h11 : G.Adj a₁ b₁
  h22 : G.Adj a₂ b₂
  h12 : ¬G.Adj a₁ b₂
  h21 : ¬G.Adj a₂ b₁

/-- `J` with the edges between `A` and `B` replaced: `a ∈ A`, `b ∈ B` are adjacent iff `a ∉ s`.
For `s ⊆ A`, `#s = k`, this is the graph `J_k` of the averaging identity. -/
def splitPair {W : Type*} (J : SimpleGraph W) (A B s : Finset W) : SimpleGraph W where
  Adj x y := x ≠ y ∧ ((x ∈ A ∧ y ∈ B ∧ x ∉ s) ∨ (y ∈ A ∧ x ∈ B ∧ y ∉ s) ∨
    (¬(x ∈ A ∧ y ∈ B) ∧ ¬(y ∈ A ∧ x ∈ B) ∧ J.Adj x y))
  symm := ⟨fun _ _ h => ⟨h.1.symm, by
    rcases h.2 with h | h | ⟨h, k, l⟩
    · exact Or.inr (Or.inl h)
    · exact Or.inl h
    · exact Or.inr (Or.inr ⟨k, h, l.symm⟩)⟩⟩
  loopless := ⟨fun _ h => h.1 rfl⟩

/-- The vertex set `U ∪ {a₁, a₂, b₁}` of the reduced base graph `G'`. -/
def redSet {V : Type*} (A B : Finset V) (a₁ a₂ b₁ : V) : Set V :=
  {v | (v ∉ A ∧ v ∉ B) ∨ v = a₁ ∨ v = a₂ ∨ v = b₁}

/-! ## Induced four- and five-cycles -/

/-- `c₁c₂c₃c₄` is an induced `C₄` (adjacent vertices are automatically distinct). -/
structure IsC4 {V : Type*} (G : SimpleGraph V) (c₁ c₂ c₃ c₄ : V) : Prop where
  h12 : G.Adj c₁ c₂
  h23 : G.Adj c₂ c₃
  h34 : G.Adj c₃ c₄
  h41 : G.Adj c₄ c₁
  n13 : ¬G.Adj c₁ c₃
  n24 : ¬G.Adj c₂ c₄
  d13 : c₁ ≠ c₃
  d24 : c₂ ≠ c₄

/-- `v` has no neighbour among `c₁, …, c₄` (for a `C₄`, `v` is then not one of the `cᵢ`). -/
def Far4 {V : Type*} (G : SimpleGraph V) (c₁ c₂ c₃ c₄ v : V) : Prop :=
  ¬G.Adj v c₁ ∧ ¬G.Adj v c₂ ∧ ¬G.Adj v c₃ ∧ ¬G.Adj v c₄

/-- The neighbours of `v` among `c₁, …, c₄` are exactly `c₁, c₂`.  For an induced `C₄` this says
that `v` lies outside the cycle and belongs to the set `E₁`; `E₂, E₃, E₄` are obtained by rotating
the arguments. -/
def Side {V : Type*} (G : SimpleGraph V) (c₁ c₂ c₃ c₄ v : V) : Prop :=
  G.Adj v c₁ ∧ G.Adj v c₂ ∧ ¬G.Adj v c₃ ∧ ¬G.Adj v c₄

/-- Every induced `C₄` is dominating (condition (c) of the structure theorem).  The vertices of the
cycle itself have neighbours on it, so no exception for them is needed. -/
def DomC4 {V : Type*} (G : SimpleGraph V) : Prop :=
  ∀ c₁ c₂ c₃ c₄, IsC4 G c₁ c₂ c₃ c₄ → ∀ v, ¬Far4 G c₁ c₂ c₃ c₄ v

/-- `h₁h₂h₃h₄h₅` is an induced `C₅` (distinctness follows from the ten conditions). -/
structure IsC5 {V : Type*} (G : SimpleGraph V) (h₁ h₂ h₃ h₄ h₅ : V) : Prop where
  a12 : G.Adj h₁ h₂
  a23 : G.Adj h₂ h₃
  a34 : G.Adj h₃ h₄
  a45 : G.Adj h₄ h₅
  a51 : G.Adj h₅ h₁
  n13 : ¬G.Adj h₁ h₃
  n24 : ¬G.Adj h₂ h₄
  n35 : ¬G.Adj h₃ h₅
  n41 : ¬G.Adj h₄ h₁
  n52 : ¬G.Adj h₅ h₂

/-- Every induced `C₅` is dominating. -/
def DomC5 {V : Type*} (G : SimpleGraph V) : Prop :=
  ∀ h₁ h₂ h₃ h₄ h₅, IsC5 G h₁ h₂ h₃ h₄ h₅ →
    ∀ v, G.Adj v h₁ ∨ G.Adj v h₂ ∨ G.Adj v h₃ ∨ G.Adj v h₄ ∨ G.Adj v h₅

/-! ## Traces on a maximum stable set -/

/-- `x ∈ N[v]`. -/
def Near {V : Type*} (G : SimpleGraph V) (v x : V) : Prop := x = v ∨ G.Adj v x

/-- `S` is a stable set of maximum size. -/
def MaxStable {V : Type*} (G : SimpleGraph V) (S : Finset V) : Prop :=
  (∀ u ∈ S, ∀ v ∈ S, ¬G.Adj u v) ∧
    ∀ T : Finset V, (∀ u ∈ T, ∀ v ∈ T, ¬G.Adj u v) → T.card ≤ S.card

/-- `v ∈ V_s`: the trace of `v` on `S` is `{s}`. -/
def TrOne {V : Type*} (G : SimpleGraph V) (S : Finset V) (s v : V) : Prop :=
  ∀ r ∈ S, Near G v r ↔ r = s

/-- The linking graph `L` on `S`: `s, t` are linked if some vertex has both in its closed
neighbourhood, or there is an edge between `V_s` and `V_t`. -/
def linkGraph {V : Type*} (G : SimpleGraph V) (S : Finset V) : SimpleGraph {x // x ∈ S} where
  Adj s t := s ≠ t ∧ ((∃ v, Near G v s ∧ Near G v t) ∨
    ∃ v w, G.Adj v w ∧ TrOne G S s v ∧ TrOne G S t w)
  symm := ⟨fun _ _ h => ⟨h.1.symm, h.2.imp (fun ⟨v, a, b⟩ => ⟨v, b, a⟩)
    (fun ⟨v, w, a, b, c⟩ => ⟨w, v, a.symm, c, b⟩)⟩⟩
  loopless := ⟨fun _ h => h.1 rfl⟩

/-- `v ∈ V_i`: among the `s j` exactly `s i` is in `N[v]`. -/
def TV {V : Type*} (G : SimpleGraph V) {m : ℕ} (s : ZMod m → V) (i : ZMod m) (v : V) : Prop :=
  ∀ j, Near G v (s j) ↔ j = i

/-- `v ∈ W_{i,i+1}`: among the `s j` exactly `s i, s (i+1)` are in `N[v]`. -/
def TW {V : Type*} (G : SimpleGraph V) {m : ℕ} (s : ZMod m → V) (i : ZMod m) (v : V) : Prop :=
  ∀ j, Near G v (s j) ↔ j = i ∨ j = i + 1

/-- The class of `w` is one or two steps after the class of `v` in the cyclic order
`V₁, W₁₂, V₂, W₂₃, …`.  So `N⁺(v) = {w | G.Adj v w ∧ Ahead v w}` and
`N⁻(v) = {w | G.Adj v w ∧ Ahead w v}`. -/
def Ahead {V : Type*} (G : SimpleGraph V) {m : ℕ} (s : ZMod m → V) (v w : V) : Prop :=
  ∃ i, (TV G s i v ∧ (TW G s i w ∨ TV G s (i + 1) w)) ∨
    (TW G s i v ∧ (TV G s (i + 1) w ∨ TW G s (i + 1) w))

/-- `u, v` have the same trace, i.e. lie in the same class. -/
def SameTr {V : Type*} (G : SimpleGraph V) {m : ℕ} (s : ZMod m → V) (u v : V) : Prop :=
  ∀ j, Near G u (s j) ↔ Near G v (s j)

/-- The cyclic clique arrangement: an admissible cyclic numbering `s` of a maximum stable set, with
all facts about it that the comparison and interval lemmas use. -/
structure Arrangement {V : Type*} (G : SimpleGraph V) (m : ℕ) (s : ZMod m → V) : Prop where
  claw : ClawFree G
  net : NetFree G
  four : 4 ≤ m
  inj : Function.Injective s
  stable : ∀ i j, ¬G.Adj (s i) (s j)
  /-- every induced `C₄` is dominating -/
  dom4 : DomC4 G
  /-- (T1): an induced `C₄` contains no `s i` (for the other three corners, rotate) -/
  avoid : ∀ c₁ c₂ c₃ c₄, IsC4 G c₁ c₂ c₃ c₄ → ∀ i, s i ≠ c₁
  /-- (T2) -/
  dom5 : DomC5 G
  /-- every trace is `{s i}` or `{s i, s (i+1)}` -/
  trace : ∀ v, ∃ i, TV G s i v ∨ TW G s i v
  /-- classes are cliques -/
  clique : ∀ u v, SameTr G s u v → u ≠ v → G.Adj u v
  /-- adjacent vertices with disjoint traces lie in consecutive `V_i, V_{i+1}` -/
  link : ∀ v w, G.Adj v w → (∀ j, ¬(Near G v (s j) ∧ Near G w (s j))) →
    ∃ i, (TV G s i v ∧ TV G s (i + 1) w) ∨ (TV G s i w ∧ TV G s (i + 1) v)

/-! ## The purely combinatorial models -/

/-- `u ⪯ v` for vertices of the same class, with respect to a class function `c : V → ℤ/M`:
`N⁺(u) ⊆ N⁺(v)` and `N⁻(v) ⊆ N⁻(u)`. -/
def Below {V : Type*} (G : SimpleGraph V) {M : ℕ} (c : V → ZMod M) (u v : V) : Prop :=
  (∀ w, G.Adj u w → (c w = c u + 1 ∨ c w = c u + 2) → G.Adj v w) ∧
    (∀ w, G.Adj v w → (c v = c w + 1 ∨ c v = c w + 2) → G.Adj u w)

/-- A cyclic arrangement of `V` into cliques `K_c`, `c ∈ ℤ/M`. -/
structure ClassModel {V : Type*} (G : SimpleGraph V) (M : ℕ) (c : V → ZMod M) : Prop where
  eight : 8 ≤ M
  clique : ∀ u v, c u = c v → u ≠ v → G.Adj u v
  dist : ∀ u v, G.Adj u v → c u = c v ∨ (c v = c u + 1 ∨ c v = c u + 2) ∨
    (c u = c v + 1 ∨ c u = c v + 2)
  compare : ∀ u v, c u = c v → Below G c u v ∨ Below G c v u
  between : ∀ v t y, G.Adj v y → c t = c v + 1 → c y = c v + 2 → G.Adj v t ∧ G.Adj t y

/-- `G` has a cyclic vertex order in which edges are "intervals": `v : ℤ → V` runs periodically
through the vertices, and `T i j` (`i → j` in the manuscript) is a periodic relation with
`i < j < i + n`, closed under passing to subintervals, that describes adjacency. -/
def HasCyclicOrder {V : Type*} (G : SimpleGraph V) : Prop :=
  ∃ (n : ℕ) (v : ℤ → V) (T : ℤ → ℤ → Prop), 0 < n ∧
    (∀ i j, v i = v j ↔ (n : ℤ) ∣ j - i) ∧ Function.Surjective v ∧
    (∀ i j, T i j → i < j ∧ j < i + n) ∧
    (∀ i j, T i j ↔ T (i + n) (j + n)) ∧
    (∀ i t j, i < t → t < j → T i j → T i t ∧ T t j) ∧
    (∀ x y, G.Adj x y ↔ ∃ i j, T i j ∧ ((v i = x ∧ v j = y) ∨ (v i = y ∧ v j = x)))

end FHM
