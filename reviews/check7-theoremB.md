# Referee report: front matter and Part B

## Verdict
No break found. No step in scope was found that does not follow. No repair is required.
Method: one complete line-by-line pass over the LaTeX source, re-deriving every claw, net, induced C4/C5
adjacency list, index inequality and case split, plus independent computation (below). Part A and the
external theorem (V) were taken as given.

## Per-statement table (all "follows")
| Statement (label) | What was re-derived |
|---|---|
| F:lem:bridge | homogeneous component of P; N > n and N >= all j+1; independence of e_lambda in N >= n variables; n=0 |
| B:lem:pca-sub, B:lem:pca-blow | mult. 0 = deletion (G_0), one twin at a time; thickening; shift with 0<eps<min(L,1-L) gives mutual non-containment of twins, zero-length arcs included |
| B:thm:avg | fibre count j!(p-j)!(q-j)!; m_j(D_k); double count of (matching, injection); p=0, p=q=0; arbitrary A-B edges |
| B:lem:C4 | trace list, Steps 4 and 6 incidence counts, all claws/nets in 7a-7e, I/II exclusive and exhaustive |
| B:lem:closure | J1, J2 at start and after each enlargement; (*); 4b/4c exhaustive; (4a) excludes u mixed on both |
| B:lem:tools, B:lem:classes, B:lem:linking | all configurations; vertices named really distinct; first/second kind split |
| cyclic arrangement, eq. (N), (dist), reflection K_c -> K_{-2-c} | path and cycle case, m=4 (2m=8), empty classes |
| B:lem:compare | Step 1 needs d+d'<=4<=2m-4: true at m=4; Step 2 both cases; Step 4 four combinations |
| B:lem:edges, B:lem:interval | lift to Z, classes possibly empty, 3a/3b |
| B:prop:arc | R1-R3, strict growth of g, g(i)<i+n, lift of arcs, LITERAL conditions (i),(ii) incl. true twins |
| B:thm:structure | all four implications |
| B:lem:reduction | (a)-(e); same number alpha; connectedness via theta; J_k = blow-up of G' with (p-k,k,q) |
| B:thm:B | induction on |V(base)|, hypothesis for all mu; base graphs stay in the class; mu may contain zeros because class membership is asked of the base graph only; no base case needed |
| Examples (claw, net, H, 2H) | arguments and values -3, -2 re-derived; values recomputed |
| B:lem:mult, B:thm:main | empty graph, components, alpha<=3 / >=4 |

Uses of (V): exactly one (Theorem B, Case 1), applied to a blow-up of a PCA graph, shown PCA in the literal sense.

## Wording remarks (none affects correctness)
1. After Example B:ex:alpha: "hence that the reduction ... cannot be carried out" says more than is shown; what is shown is
   that the dichotomy "PCA or crossing homogeneous pair" fails without alpha>=4 or connectedness.
2. F:thm:B is weaker than B:thm:B (no blow-ups) though both are called Theorem B; one sentence would help.
3. The hypothesis table does not record the standing hypothesis (c) or the use of |S|=alpha(G) in Lemma B:lem:classes(a),(b).

## Computations (new code in this directory: lib.py, gen.py, test1.py, test2.py)
- `python3 gen.py 11`: connected claw-free net-free graphs by vertex extension; counts with alpha>=4: n=7..11: 3, 34, 242, 1510, 8437.
  Counts for n=7,8,9 agree with a separate filter of `nauty-geng -cq n`.
- `python3 test1.py ex 7 8 9 10 11`: all 10226 graphs. Every induced C4: C4 lemma. Every non-dominating C4: closure run twice
  with random choices, J1/J2/4b checked at each stage, then crossing and Lemma reduction (a)-(d) on G' and G''.
  Otherwise, for every maximum stable set: classes, linking degree, comparability, interval property, arcs in exact
  rationals, literal test of (i) and (ii). No failure.
- `python3 test1.py rand 150 15`: 4343 random graphs of the class grown to at most 15 vertices, alpha 4-6, same tests on samples of
  C4s / stable sets. No failure.
- `python3 test2.py`: averaging identity, 37067 random instances (p<=3, q<=4, |U|<=3, p=0 included), exact; twin construction with
  exact rationals on 237 PCA graphs, multiplicities 0..3; e-coefficients nonnegative for all 1789 graphs n<=10 and 225
  blow-ups (<=11 vertices); 7456 of 8437 graphs at n=11 (inline script). Control: on H (alpha=3) the construction fails, at the comparison lemma.
  c_(2,2,1)(K_{1,4})=-3 and c_(4,3)(extended net)=-2 confirmed.

## Not checked
Part A (Theorem A); (V), its citation and the claim that the definitions match the Lean statement; the reference to
Macdonald; random tests are samples, not proofs. The combinatorial computations do not reach n>=12 exhaustively. The blow-up test
checked that arcs represent the graph built by repeated twinning; its isomorphism with the blow-up was checked by hand only.
