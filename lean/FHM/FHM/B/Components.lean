import FHM.B.Defs

/-!
# Part B: the components

Each `def … : Prop` below is a closed statement that is to be proved in its own file
(see `PLAN.md`).  Nothing here is an axiom.  `FHM.B.Assembly` proves `ConditionalMain` from them.
-/

noncomputable section

open Finset

namespace FHM

/-! ## Averaging and proper circular arc graphs -/

/-- The averaging identity (Theorem B:thm:avg); the weights do not depend on `N`. -/
def Averaging : Prop :=
  ∀ (W : Type) [Fintype W] [DecidableEq W] (J : SimpleGraph W) (A B : Finset W),
    HomPair J A B → A.card ≤ B.card →
    ∃ w : Finset W → ℚ, (∀ s, 0 ≤ w s) ∧ ∑ s ∈ A.powerset, w s = 1 ∧
      ∀ N, chromSym N J = ∑ s ∈ A.powerset, w s • chromSym N (splitPair J A B s)

/-- Blow-ups of proper circular arc graphs are proper circular arc graphs (Lemmas B:lem:pca-sub and
B:lem:pca-blow). -/
def PCABlow : Prop :=
  ∀ (V W : Type) [Fintype V] [Fintype W] (G : SimpleGraph V) (π : W → V),
    IsPCA G → IsPCA (blow G π)

/-! ## Reduction -/

/-- The reduced base graph `G'` stays in the class (Lemma B:lem:reduction (b), (c), (d)). -/
def ReductionClass : Prop :=
  ∀ (V : Type) [Fintype V] (G : SimpleGraph V) (A B : Finset V) (a₁ a₂ b₁ b₂ : V),
    Cls G → HomPair G A B → Crossing G A B a₁ a₂ b₁ b₂ → Cls (G.induce (redSet A B a₁ a₂ b₁))

/-! ## Induced four- and five-cycles -/

/-- Lemma B:lem:C4, Step 6: a stable set of four vertices, each with a neighbour on the cycle, has
exactly one vertex in each of `E₁, …, E₄`. -/
def C4Stable : Prop :=
  ∀ (V : Type) [Fintype V] (G : SimpleGraph V), ClawFree G →
    ∀ c₁ c₂ c₃ c₄, IsC4 G c₁ c₂ c₃ c₄ →
    ∀ f : Fin 4 → V, Function.Injective f → (∀ i j, ¬G.Adj (f i) (f j)) →
      (∀ k, ¬Far4 G c₁ c₂ c₃ c₄ (f k)) →
      (∃ k, Side G c₁ c₂ c₃ c₄ (f k)) ∧ (∃ k, Side G c₂ c₃ c₄ c₁ (f k)) ∧
      (∃ k, Side G c₃ c₄ c₁ c₂ (f k)) ∧ (∃ k, Side G c₄ c₁ c₂ c₃ (f k))

/-- Lemma B:lem:C4, Step 7: for a non-dominating induced `C₄`, two consecutive sets `E_i, E_{i+1}`
are not both non-empty. -/
def C4Sides : Prop :=
  ∀ (V : Type) [Fintype V] (G : SimpleGraph V), Cls G →
    ∀ c₁ c₂ c₃ c₄, IsC4 G c₁ c₂ c₃ c₄ → (∃ z, Far4 G c₁ c₂ c₃ c₄ z) →
      ∀ x y, Side G c₁ c₂ c₃ c₄ x → Side G c₂ c₃ c₄ c₁ y → False

/-- Lemma B:lem:closure (forced closure). -/
def ForcedClosure : Prop :=
  ∀ (V : Type) [Fintype V] (G : SimpleGraph V), Cls G →
    ∀ c₁ c₂ c₃ c₄, IsC4 G c₁ c₂ c₃ c₄ → (∃ z, Far4 G c₁ c₂ c₃ c₄ z) →
      ∃ (A B : Finset V) (a₁ a₂ b₁ b₂ : V), HomPair G A B ∧ Crossing G A B a₁ a₂ b₁ b₂

/-- Lemma B:lem:tools (T2): induced five-cycles are dominating. -/
def C5Dom : Prop :=
  ∀ (V : Type) [Fintype V] (G : SimpleGraph V), G.Connected → ClawFree G → NetFree G → DomC5 G

/-! ## The arc model -/

/-- Lemma B:lem:linking: the linking graph is connected with all degrees at most two. -/
def LinkingGraph : Prop :=
  ∀ (V : Type) [Fintype V] (G : SimpleGraph V) (S : Finset V), G.Connected → ClawFree G →
    NetFree G → MaxStable G S → 4 ≤ S.card →
    (linkGraph G S).Connected ∧
      ∀ s t₁ t₂ t₃, (linkGraph G S).Adj s t₁ → (linkGraph G S).Adj s t₂ →
        (linkGraph G S).Adj s t₃ → t₁ = t₂ ∨ t₁ = t₃ ∨ t₂ = t₃

/-- A connected graph with `m ≥ 3` vertices and all degrees at most two can be numbered by `ℤ/m`
so that adjacent vertices have consecutive numbers (it is a path or a cycle). -/
def PathOrCycle : Prop :=
  ∀ (S : Type) [Fintype S] (L : SimpleGraph S), L.Connected → 3 ≤ Fintype.card S →
    (∀ s t₁ t₂ t₃, L.Adj s t₁ → L.Adj s t₂ → L.Adj s t₃ → t₁ = t₂ ∨ t₁ = t₃ ∨ t₂ = t₃) →
    ∃ e : ZMod (Fintype.card S) → S, Function.Bijective e ∧
      ∀ i j, L.Adj (e i) (e j) → j = i + 1 ∨ i = j + 1

/-- Lemma B:lem:compare, Step 1. -/
def CompareMixed : Prop :=
  ∀ (V : Type) [Fintype V] (G : SimpleGraph V) (m : ℕ) (s : ZMod m → V), Arrangement G m s →
    ∀ u v w w', SameTr G s u v → u ≠ v → Ahead G s v w → G.Adj v w → Ahead G s w' v → G.Adj v w' →
      ¬G.Adj u w → ¬G.Adj u w' → False

/-- Lemma B:lem:compare, Step 2 (Step 3 is derived from it in `Assembly` by reflection). -/
def CompareOut : Prop :=
  ∀ (V : Type) [Fintype V] (G : SimpleGraph V) (m : ℕ) (s : ZMod m → V), Arrangement G m s →
    ∀ u v w w', SameTr G s u v → u ≠ v → Ahead G s v w → G.Adj v w → ¬G.Adj u w →
      Ahead G s u w' → G.Adj u w' → ¬G.Adj v w' → False

/-- Lemma B:lem:interval, Step 3, cases (3a) and (3b). -/
def Between : Prop :=
  ∀ (V : Type) [Fintype V] (G : SimpleGraph V) (m : ℕ) (s : ZMod m → V), Arrangement G m s →
    ∀ i v t y, G.Adj v y →
      (TV G s i v ∧ TW G s i t ∧ TV G s (i + 1) y) ∨
        (TW G s i v ∧ TV G s (i + 1) t ∧ TW G s (i + 1) y) →
      G.Adj v t ∧ G.Adj t y

/-- "The cyclic order", Lemmas B:lem:edges and B:lem:interval (Steps 1, 2): a class model yields a
cyclic order with interval adjacency.  Purely combinatorial. -/
def ClassesToOrder : Prop :=
  ∀ (V : Type) [Fintype V] [Nonempty V] (G : SimpleGraph V) (M : ℕ) (c : V → ZMod M),
    ClassModel G M c → HasCyclicOrder G

/-- Proof of Proposition B:prop:arc, Steps 1–5: a cyclic order with interval adjacency yields a
proper circular arc representation.  Purely combinatorial. -/
def OrderToPCA : Prop :=
  ∀ (V : Type) [Fintype V] (G : SimpleGraph V), HasCyclicOrder G → IsPCA G

end FHM
