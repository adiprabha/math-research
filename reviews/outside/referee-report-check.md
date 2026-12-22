# Check of the outside referee report (FHM-referee-report.pdf) against the manuscript

Checked by the director on 2026-12-22 16:51 UTC against the sources of manuscript version 2
(`manuscript/front.tex`, `part-A.tex`, `part-B.tex` at commit b1aa543) and the Lean sources.
The report was treated as unverified. Result: **every reported defect is real as a defect of wording or
presentation; none is an error in a statement; both "repairable" items have correct local repairs; the Lean
proof uses neither faulty sentence.** No lemma is downgraded. Repairs are in manuscript version 3
(`manuscript/CHANGES-v3.md`); a fresh-context review of the repaired passages is in
`reviews/check8-v3-repairs.md` (written when that review returns).

## Repairable items

### R1. Lemma 13.2 (B:lem:reduction), Step 5, penultimate sentence (p. 43 of v2) — REAL; repair correct
- Text (v2): "So θ maps walks in G to walks (with possible repetitions) in G′, and any two vertices of
  θ(V) = U ∪ {a1, b1} are joined by a walk in G′. Since a2 ∼ a1, G′ is connected."
- Defect: θ sends every vertex of A to a1 and every vertex of B to b1. The edge a2a1 of G (A is a clique) has image
  (a1, a1); G′ is a simple graph, so the image of a walk is in general not a walk. "(with possible repetitions)"
  does not repair this: a walk may repeat vertices but consecutive vertices must be adjacent.
- The statement (d) is true, and the preceding case analysis is what is needed: it shows that adjacent v, w have
  θ(v) = θ(w) or θ(v) ∼ θ(w) in G. Referee's repair: delete every term of the image sequence equal to its
  predecessor; consecutive remaining terms are adjacent in G and lie in V(G′), and G′ is an induced subgraph, so
  they are adjacent in G′; endpoints in U ∪ {a1, b1} are fixed by θ; a2 is attached by the edge a2a1. Correct.
  For G″ the lemma's Step 1 exchanges the roles (as the referee says); nothing else is needed.
- Lean: `lean/FHM/FHM/B/ReductionClass.lean`, theorem `redSet_connected` (l. 49–): proves
  `hθ : ∀ v w, G.Reachable v w → H.Reachable (θ v) (θ w)` by induction on a walk, using `coll_adj`
  ("images equal or adjacent"), `Reachable.refl` in the equal case and `Reachable.trans`. Reachability is
  reflexive, so the formal proof never claims that the image of a walk is a walk. It does not rely on the sentence.

### R2. Lemma 6.15 (A:lem:in), Step 1, second line (p. 24 of v2) — REAL (inaccurate remark, unused); repair correct
- Text (v2): "It is again a state …, since restricting an orientation keeps it acyclic and supports only shrink;
  it need not be good. Peelable pairs are defined for all states, so the next round is defined."
- Definitions (part-A.tex): a heap is connected if it has exactly one sink (the empty heap is not connected);
  a state is good if each of M, D is empty or connected. Removing a source of a heap: a source has no incoming
  arrow, so no other piece loses an outgoing arrow and no new sink appears; if the removed source was itself the
  unique sink it has no arrow at all, and a heap with a unique sink in which some piece is isolated consists of that
  piece only (every piece has a directed path to a sink), so the heap becomes empty. Hence goodness is preserved
  along the removal process, as the referee says, and "it need not be good" is false if read as "goodness can fail".
- The proof does not use the remark: Steps 2–4 use only that peelable pairs are defined for every state. Repair
  adopted: "Whether the new state is good plays no role in this proof: peelable pairs are defined for all states".
  (The deep review `reviews/check7-partA-insertion.md` had flagged the same sentence independently.)
- Lean: `lean/TheoremA/TheoremA/Step.lean`, `Insertion.lean`: `Peel` is defined for every state; the formal
  proof (`step_ineq`) bounds one insertion at a time and contains no removal process and no statement about
  goodness after a removal (`lean/TheoremA/REPORT.md`, row "Theorem 7 (I)"). It does not rely on the sentence.

## Presentation items (all confirmed in the source; all changed in v3)

| # | Location (v2) | Reported | Check | v3 |
|---|---|---|---|---|
| C1 | p. 2, [EXT Sym], last sentence | "Each of these uses is marked" is not true: untagged uses at Thm 10.1 (last sentence), coefficient comparison p. 44, Examples 14.1–14.2 | confirmed: four untagged places in part-B.tex | sentence rewritten; four tags added |
| C2 | p. 3, Lemma 2.7, line 2 | formula runs into the margin | confirmed (overfull by 83.6pt in the v2 log) | displayed; a second overfull line (Step 3, 15.2pt) also displayed; v3 log has no overfull line |
| C3 | p. 16, Lemma 5.8 (A), (B) | out-degrees listed are not in the order e, f, g, h | confirmed: true values (2,2,0,2) and (2,1,1,2); the proof already said "2,1,1,2 at e,f,g,h" | both orders given; proof speaks of multisets |
| C4 | p. 25, §7, Step 5 | "two different parts" is ambiguous ((2,1,1) has two different part sizes) | confirmed; the case meant is λ = (b+d, b), b, d ≥ 1 | "exactly two parts and λ1 > λ2" |
| C5 | p. 1–2, citation of Vailaya | Theorem 21 has a trace hypothesis supplied by Lemma 6 | confirmed in `literature/src/2609.33124/ProperCircularArcGraph_2_.tex` (Lemma 6 = `lem:pca`, l. 217; Theorem 21 = `thm:pca`, l. 898: "Let Γ = tr G be a proper circular arc graph …, as in Lemma 6") | "Lemma 6 and Theorem 21" in abstract and [EXT V] |
| C6 | p. 1, conjecture paragraph | journal numbers are 21 and 22 | confirmed from the journal PDF (www.combinatorics.org, read 22 Dec 2026): Conjecture 21 (strongly e-positive iff (claw, net)-free) and Conjecture 22, p. 17 | numbering inserted; "not available to us" removed |
| C7 | p. 24, Lemma 6.14, Step 3 | "the sum is 3": referent unclear | confirmed | sum named (Σ 1/k(u) over valid choices) |
| C8 | p. 47, after Example 14.3 | blow-ups not addressed in the last sentence | confirmed: Theorem B speaks of all blow-ups; the sentence covered only H and 2H | argument for blow-ups written out |

Further statements of the report that were checked: its remark that no obstruction (claw, net) has adjacent twins
(true: checked on the two edge lists); its bibliographic remarks on Macdonald (2.4), pp. 20–21, and Stanley 1995,
Theorem 2.5, p. 170, could NOT be checked here (books/journal not reachable) and were not used.

## The report's verdict
"No fatal gap in the stated conditional theorem"; 36 lemmas "fully verified", 13.2 and 6.15 "partially verified".
This is recorded as the outside referee's statement. It is not a verification in the sense of CLAUDE.md rule 2 and
changes no lemma status in this repository.
