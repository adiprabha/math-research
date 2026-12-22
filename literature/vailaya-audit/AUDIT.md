# Referee audit: (V) "every proper circular arc graph is e-positive" (Vailaya, arXiv:2609.33124v3)

Audit date 2026-12-22, 02:03-02:20 UTC. Own scripts and logs: `/tmp/claude-0/s/469761105518/scratchpad/vailaya/mine/`. Clone: `.../vailaya/dl/repo`.

Labels: **[Q]** quoted from source; **[H]** confirmed by me by hand; **[C: scope]** confirmed by exact computation in that scope;
**[R]** reported by the repository/author, not reproduced; **[NC]** not checked.

## 1. Proof audit

Audited file: the project's TeX source; byte-identical to `paper/ProperCircularArcGraphs.tex` in the clone, which the README calls v3. The project's Challenge.lean is also identical to the clone's.
Result: every step used for (V) was confirmed. **No step was found that I cannot confirm.** The terse places are filled in below.

| # | Step | Depends on | Status |
|---|---|---|---|
| 1 | Lemma `color`: M^(G+H) = M^G M^H; tr M^G = X_{tr G} for disjoint clique inputs/outputs | definitions | [H] |
| 2 | Lemma `pca`: cutting the circle | definitions | [H] with details below; [C: all models n<=8, 20000 sampled at n=9] |
| 3 | Lemma `word`: marked NUIG = word in M^_j, D^_j | 1, NUIG property | [H] |
| 4 | Eq. (ratio), Eq. (R), Prop. `identities` | definition of A | [H], including the "remaining cases are similar"; [C: 4228 instances, k<=4, one random rational choice of the e_j] |
| 5 | Theorem `main`: U_k with (M),(D),(R),(S) | 4 | [H]; [C: U_k built by the paper's recursion for k<=4 at x=(2,3,5,7,11), entries <=6; M, D, S and vanishing hold] |
| 6 | Specialization to N colours; Lemma `vanish` | 5 | [H]; vanishing also [C: same scope] |
| 7 | Prop. `finite`: U_k^(N) invertible for k<=N | 5, 6 | [H] |
| 8 | Theorem `pca`: X = tr M^(N); positivity | 1, 2, 3, 7 | [H]; trace identity [C: all models n<=5 with N in {n,n-1,n-2} (N>=1), and 40 random models n=6 with N=6] |

### Details supplied where the text is terse (all [H])
**Lemma `pca`.** Lift arcs to [s_i,t_i] with 0 < t_i-s_i < 1 circumference, cut point p not an endpoint. Closed/open conventions and coincident endpoints do not matter (a finite family can be perturbed). Starts are distinct, since two arcs with a common start are nested.
- *Order.* Lifts sorted by start also have increasing ends, otherwise one arc contains another. So arcs through p+1 are exactly the last k by start: a later-starting arc that stopped before p+1 would lie inside a wrapping one. Using full lifts (the paper's "extending the terminal intervals"), take the k wrapping arcs shifted by -1, then all n arcs. Both endpoint sequences strictly increase, so the graph on [n+k] is a NUIG, and n+r is the shift of r.
- *Cliques.* The first k intervals all contain p, the last k all contain p+1.
- *n+r not adjacent to r.* They are translates by 1 of an arc of length <1, hence disjoint. The paper does not say this; it is needed, since otherwise the quotient has a loop.
- *k>n* is impossible (k counts distinct arcs), so inputs and outputs are disjoint, which Lemma `color` needs. *k=n* is allowed, and still disjoint.
- *Edges preserved.* Two arcs meet iff some lifts meet at a point of [p,p+1), and every lift meeting that window is in the list. Arcs meeting in two components, or together covering the circle, only yield two parallel edges after identification; these do not change colourings.
- *k=0* (uncovered point): the graph is itself a NUIG and U_0=1. Disconnected graphs, twins (near-equal arcs) and complete graphs need no extra treatment. A single full-circle arc (n=1) is K_1 and can be shortened.

**Lemma `word`.** After adding v the marked set is {v-r,...,v}. The smaller neighbours of v+1 other than v are adjacent to v by the NUIG property, so they are still marked. The last b vertices form a clique, so they are marked at the end.

**Prop. `identities`, first identity of (last-swap).** I checked the generic case and, separately, (y,z) with z=y+1; y=a, z=a+1; z=a+1; y=a+1; y=a+1, z=a+2; and the mirror cases y=z+1. In (swap-delete), y=a+1 and y=b+1 (including b=a+1 and a=b+1) were checked separately; the paper's display covers them without comment.

**Theorem `main`.** (i) |T(w)|=|Z(w)|+1 by counting maximal runs of w. (ii) A(y|w) != 0 for y in T(w). (iii) (R) at b_{a,w} is used in the block when a+1 is in w, and in (free-R) when it is not, so each equation is used once. (iv) Rank drops: for (z-1,w) and (y-1,w) the largest entry moves right or disappears; for tau_1(a,w), every changed index above a decreases and index a+1 does change. When a+1=w_1 the swap coefficient is 0. (v) Finitely many tuples lie below each rank. (vi) The S- and D-inductions use only lower rank or lower k, so there is no circularity.

**Positivity.** A(y|sigma)>=0 because each factor is (d+1)/d with d a nonzero integer, or (t-1)/t. The Laurent-to-polynomial step follows from algebraic independence of e_1..e_N. N>=n captures every coefficient.

### External results
None is a hypothesis for (V).
- *Hikita's tableau rule* (JAMS, electronic 28 Aug 2026 [Q]): source of the formula for A; the q=1 theorem is re-proved.
- *Guay-Paquet* (arXiv preprint 2013 [Q]): used only for the Stanley-Stembridge corollary, not for (V).
- *Tom-Vailaya single gluing* (EJC 33(2) P2.9, 2026 [Q]; journal page also appeared in my web search): motivation only.
- *Mancinska-Roberson* (FOCS 2020 [Q]): cited for Lemma `color`, which is proved in the text.
- *Roberts 1969* (NUIG = proper interval): the direction needed is elementary and shown above.

The author acknowledges AI tools for exploration, checking and prose, and says he verified all arguments himself [Q].

## 2. Independent computation
Own exact integer code: stable partitions -> m -> e; no code from the repository.
- Controls [C]: claw = e_211 - 2e_22 + 5e_31 + 4e_4; K_n = n! e_n for n<=8; the net gives -6 e_33, so negative coefficients are detected.
- Enumeration: with starts in cyclic order, models correspond to f: Z_n -> {0..n-1}, f(i+1) >= f(i)-1, where f(i) is the number of later starts inside arc i [H]. Every such f was realized by literal arcs and compared with the definition for n<=7 [C]. Random literal arcs gave no class outside the list; they reached all classes for n<=5, 74/75 at n=6 and 227/230 at n=7 (sampling shortfall).

| n | models | isomorphism classes | connected | with (closed) twins | with a negative coefficient |
|---|---|---|---|---|---|
| 1 | 1 | 1 | 1 | 0 | 0 |
| 2 | 4 | 2 | 1 | 1 | 0 |
| 3 | 18 | 4 | 2 | 2 | 0 |
| 4 | 82 | 10 | 5 | 6 | 0 |
| 5 | 370 | 25 | 14 | 16 | 0 |
| 6 | 1648 | 75 | 46 | 53 | 0 |
| 7 | 7252 | 230 | 155 | 181 | 0 |
| 8 | 31582 | 789 | 574 | 662 | 0 |
| 9 | 136338 | 2805 | 2166 | 2483 | 0 |
| 10 | 584248 | 10453 | 8445 | 9569 | 0 |

- (V) holds for all proper circular arc graphs with n<=10: 14394 classes, **no negative coefficient** [C].
- Cycle powers C_n^k, 3<=n<=12, 1<=k<=floor(n/2): 35 graphs, none negative [C].
- Example `ex:pca` (C_6 plus chords 13 and 26): 16e_1e_5+20e_2e_4+12e_3^2+84e_6, reproduced by colouring count and by tableau trace [C].
- Example `ex:stanstem`: 8e_1e_3^2+88e_3e_4+24e_2e_5+40e_1e_6+56e_7, reproduced both ways [C].

## 3. Lean formalization
- Commit `9c0f9ab3b479150f811577d9d851c03d122e938f`, 2026-10-26T10:53:44-04:00 (shallow clone).
- Final theorem, `Comparator.pca_epositive` in `comparator/Solution.lean` [Q]:
  `theorem pca_epositive {V} [Fintype V] [DecidableEq V] (G : SimpleGraph V) (hG : IsPCA G) : ∃ P : MvPolynomial ℕ ℚ, (∀ d, 0 ≤ P.coeff d) ∧ ∀ N, aeval (fun j => esymm (Fin N) ℚ (j+1)) P = chromSym N G`
  The definitions are textually identical to Challenge.lean (diff), the statement is the same by reading, and it says (V) for closed arcs of length in [0,1). It is derived from `ProperCircularArc.pca_graph_epositive_infinite`, which has no hypothesis beyond `IsPCA G`.
- Grep of Lean, toml, sh, py, json and md files: `sorry` as a proof only at the 3 intended places in Challenge.lean (elsewhere only in prose). No `admit`, `axiom` declaration, `native_decide`, `unsafe`, `implemented_by`, `opaque`, `extern`, `csimp`, macro, elab, syntax or notation. `decide +kernel` occurs in Examples.lean only. `set_option` lines are maxRecDepth, maxHeartbeats and `backward.isDefEq.respectTransparency false`; none disables kernel checking. Both lakefiles are plain toml. No invisible or bidirectional Unicode characters in any .lean file.
- I read Arcs.lean, PCATrace.lean, and parts of Positivity, Invertible, Infinite and Intertwine. They follow the paper; Arcs.lean proves k<=n and the non-adjacency of n+r and r explicitly. This is reading, not checking. Other files were not read [NC].
- Pins: Lean v4.34.0; Mathlib `5ed2965256430c3649e86755f9576b54eca72435`.
- CI: `lean_action_ci.yml` runs the standard Lean build; `comparator.yml` builds the library and runs comparator (Challenge vs Solution, three permitted axioms, Lean kernel plus nanoda). **Pass/fail status not checked**: api.github.com returned 403 for this repository (session proxy policy).
- Build attempt: **FAILED, the project was not built.** 02:04:10 UTC start, on 2 cores. The Lean 4.34.0 tarball came from GitHub (sha256 equals the repository's pin) and Mathlib source was fetched at the pinned revision. `lake exe cache get` compiled its helper and requested 8908 files from `cache.mathlib.org`, which the proxy refuses (403). `reservoir.lean-lang.org` was refused too. No cache file arrived. I stopped my processes about 2-3 minutes in. Mathlib was not compiled from source, as instructed.
- **`#print axioms` was not run.** That the proofs compile with only `propext`, `Classical.choice`, `Quot.sound` is [R]. Retrying needs `cache.mathlib.org` allowed.

## 4. Literature
- arXiv abstract page fetched 02:03:36 UTC: v1 27 Sep 2026, v2 22 Oct, v3 26 Oct (current). No comments field, journal reference or withdrawal notice shown. Diffing the repository's v1 and v3 TeX, Sections 2-7 (definitions, all proofs, tableau section) are unchanged; edits are confined to the abstract, introduction, further directions, acknowledgments and references [C: diff].
- arXiv API queries that returned 200 (UTC):
  - 02:06:47 `all:"chromatic quasisymmetric" AND all:circular`: 4
  - 02:07:06 `au:Vailaya`: 4
  - 02:07:22 `abs:"chromatic symmetric"`, submitted since 2026-09-27: 12
  - 02:07:35 `all:"2609.33124"`: 0
  - 02:08:04 `abs:"e-positive"`, submitted since 2026-09-27: 8
  - 02:12:32 `all:"circular indifference"`: 1
  - 02:12:50 `all:"chromatic symmetric function" AND all:circular`: 4
  - 02:13:42 `all:"circular arc" AND all:"chromatic symmetric"`: 3
  - 02:13:57 `all:"proper circular arc" AND cat:math.CO`: 14
  - Earlier tries of four of these gave 429 (02:06) and two timed out (02:11); all were repeated successfully, the second-to-last kind narrowed to math.CO.
- By title, no other proof of (V), and no criticism, erratum or counterexample. Two web searches found none either. They did list an FPSAC 2026 abstract by Vailaya (sites.math.washington.edu/fpsac2026/public/abstracts/vailaya.pdf), which I did not open.
- Text search of arXiv HTML pages of 2612.27462, 2611.25505, 2610.39481, 2611.18940, 2610.31785, 2610.26294, 2610.26303 for this paper: only 2610.39481 matched, citing earlier Tom-Vailaya work. Weak evidence: I did not confirm that each page was the full text.
- [NC]: Google Scholar, MathSciNet, zbMATH, Semantic Scholar, citation indexes, referee status at any journal.

## Verdict
**(V): `usable as stated`**

**Trust level:** not known to be peer-reviewed (arXiv preprint). Formalized by the author, **not built by us**. The verdict rests on my line-by-line hand check of the paper proof plus the exact computations above, not on the Lean code.
