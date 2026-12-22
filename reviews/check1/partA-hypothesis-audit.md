# Hypothesis audit of Part A (alpha <= 3)

Numbers are those of the compiled doc.pdf. C = claw-free, N = net-free, A = alpha <= 3.
Method: every step read by hand; statements also evaluated with own code (audit.py, atlas.py, ablate2.py, p3b.py, i4ex.py; Python, exact).

## (i) Summary of defects

No mathematical gap was found: no step fails to follow under the three hypotheses. All three hypotheses are genuinely used.
Defects of record-keeping and presentation (none affects validity):

- D1. Lemma 6.9 (local sum), Step 2 (case D empty, M non-empty) uses A through Lemma 6.1(i). It has no [ALPHA] tag and the table lists only "Steps 3, 4, 7". 6.1(i) is false without A, so this is a real omission.
- D2. "Each use of a hypothesis is marked in the text" (Section 3) is false: many inherited uses are untagged (list in iii).
- D3. "Every numbered statement lists the hypotheses it needs" is false for 6.5, 6.7, 6.9, 6.11, 6.13, 6.14, 6.15. They rely on the standing sentence at the start of 6.2, and 6.11-6.15 also on "b,d >= 1, n = 2b+d" in 6.3.
- D4. The front matter says [EXT Sym] is used "where marked in Part A". Part A contains no [EXT Sym] mark, although Lemma 3.5 Step 4 uses linear independence of the e_lambda.
- D5. Table row 6.13 says A is used "via 6.7". The only part of (P4) that 6.13 uses, that (T_i\u_i, u_i) is peelable, follows from (H1) alone. Over-attribution.
- D6. Notation clashes that can mislead a checker: s_i is both the ring element (3.2) and the i-th state (6.3), with s_3 and s_0 both used in 6.3; e_i is an elementary symmetric function, an endpoint of a pair, and a pair (6.7); c is a coefficient, a part and a constant (6.10); H is a heap and a bipartite graph.
- D7. Lemma 6.14 uses Step 1 of the PROOF of 6.13 for initial segments; the statement of 6.13 covers only full paths. The argument is right; the statement should be about initial segments.
- D8. C is not needed for the CONCLUSION of Lemma 5.7 (i_3 <= s_3^2). Its proof uses C via 5.5, but over all 512 bipartite graphs H between two triples, every K4-free case with a claw gives (i_3, s_3^2) in {(0,2),(1,2),(2,2)}, and 5.4 does not need C. So 5.7 holds from N and A. The header hypothesis is superfluous there (harmless).

Task 5: none of C, N, A is idle.
- C is indispensable in 5.3 and in 5.9.
- N is indispensable in 5.4/5.7 and in 5.9.
- A is indispensable from 3.5 on.
- Necessity in 5.9 is separate from that in the smaller lemmas. There are 8-vertex graphs with four pairwise commuting pairs having (claw only), (net only) and (alpha >= 4 only, e.g. C_8). The claw-only one, edges of G {04,07,12,13,17,26,34,35,56,57}, violates exactly Step 8 (claw centre f_2=3, leaves e_2,g_1,g_2=1,4,5) and has c_(4,4) = -24.

## (ii) Step-by-step table

"-" = none. Inherited = through an earlier statement; internal dependence on earlier steps of the same proof is in brackets.

| Statement | Step | Direct | Inherited |
|---|---|---|---|
| 3.3 | 1 (a) | A | - |
| | 2 (b) | C | - |
| | 3 (c) | N | - |
| 3.2 text: s_i=0, i>=4 | | A | - |
| 3.4 | 1-4 | - | - |
| 3.5 | 1 | A | - |
| | 2 | - | - |
| | 3 | - | [A, Step 1] |
| | 4 | - | [A, Step 1]; external Sym |
| 3.6 | 1-3 | - | - |
| | 4 | A (alpha(G-T)<=3) | A: 3.5 |
| 3.7 | 1, 2 | - | A: 3.5 |
| | 3 | - | - |
| 4.1, 4.2, 4.3, 4.5 | all | - | - |
| 4.8 | 1 | A | - |
| | 2 | - | [A, Step 1] |
| | 3 | - | A: 3.5 |
| 5.2 | 1 (a) | - | - |
| | 2 (b) | A | - |
| | 3 (c) | - | A: (b) |
| 5.3 | 1-3 | - | - |
| | 4 | - | C: 3.3(b) |
| | 5 | A | - |
| 5.4 | 1 | - | - |
| | 2 | - | A: 5.2(c) |
| | 3 | - | - |
| | 4 | A | - |
| | 5 | - | N: 3.3(c); [A, Step 4] |
| | 6 | - | - |
| 5.5 | 1 | - | C: 3.3(b), A: 3.3(a) |
| | 2 | A | - |
| | 3 | - | [C, A] |
| | 4-8 | - | [C, A] |
| 5.6 | 1 | - | - |
| | 2 | - | A: 5.5 (max degree 2, last sentence only) |
| | 3, 6, 7, 8 | - | C, A: 5.5 (list of types) |
| | 4, 5 | - | - |
| 5.7 | 1 | - | - |
| | 2 | - | N, A: 5.4; C, A: 5.5, 5.6 |
| 5.8 | 1-3 | - | - |
| 5.9 | 1 | - | A: 5.2(b) |
| | 2, 5 | - | - |
| | 3, 6 | A | - |
| | 4 | - | N: 3.3(c); [A, Step 3] |
| | 7 | - | N: 3.3(c); [A, Step 6] |
| | 8 | A (e_2f_2) | C: 3.3(b); [N, Step 7] |
| | 9 | A | [C, Step 8] |
| | 10 | - | N: 3.3(c); [A, C] |
| | 11 | - | [C, N, A] |
| 5.5 text / Def 5.10 | Delta >= 0 | - | N, A (and C as proved): 5.7 |
| 5.11 | 1 | - | definition 5.10 |
| | 2 | - | C, A: 5.3; C, N, A: 5.9 |
| | 3 | - | [Step 2] |
| | 4 | - | A: 3.7(a) |
| 6.1 | 1 | - | A: 3.3(a) |
| | 2 | A | - |
| | 3 | A for (ii) | [A, Step 2 makes the case list complete] |
| | 4 | - | A: 3.3(a) for (ii); [A, Step 1] |
| | 5 | A for (ii) | [A, Step 1] |
| (H1)-(H3), 6.5 | all | - | only def. 5.10 |
| 6.7 | 1 (P1) | - | A: 5.2(b) |
| | 2 (P2) | A | - |
| | 3 (P3) | A | A: (P1),(P2) |
| | 4 (P4) | first two sentences: - | last sentence A: (P1),(P2) |
| | 5 (P4) | - | [A, Step 4] |
| Def 6.8 | "k(u) is the number of peelable pairs" | - | A: (P4) |
| 6.9 | 1 | - | - |
| | 2 | - | **A: 6.1(i)** (untagged) |
| | 3 | - | A: 3.3(a) |
| | 4 | - | A: (P3), 6.1(ii) |
| | 5, 6 | - | [A, Step 4] |
| | 7 | A | A: (P3); C, N, A: 5.9 |
| 6.11 | 1 | - | C, N, A: 5.11; A: 4.8 |
| | 2 | - | C, N, A: 5.11 |
| | 3 | - | A: 4.8 |
| | 4 | - | - |
| 6.13 | 1-3 | - | - (only the A-free half of P4) |
| 6.14 | 1 | - | - |
| | 2, 3 | - | C, N, A: 6.9(b); 6.9(a) uses nothing |
| 6.15 | 1, 2, 4, 5 | - | - |
| | 3 | - | A: (P4) via Def 6.8 (k_i = number of peelable pairs) |
| 6.16 | 1 | - | - |
| | 2 | - | C, N, A: 6.14, 6.11 |
| | 3 | - | C, N, A: 6.11; A: 6.15 |
| | 4 | - | A: 3.7(b) |
| Theorem 3.1 | 1 | - | - |
| | 2 | - | A: 3.5 |
| | 3 | - | A: 4.8 |
| | 4 | - | C, N, A: 5.11 |
| | 5 | - | C, N, A: 6.16 |
| | 6 | C, N, A (heredity) | A: 3.6 |

All statements from Def 5.10 on that mention M-heaps additionally presuppose Delta >= 0.

## (iii) Discrepancies with the manuscript's tags and table

Used, but missing from both the text tags and the table:
1. 6.9 Step 2: A via 6.1(i).
2. 5.11 Step 4: A via 3.7(a). The table lists only 5.3, 5.7, 5.9.
3. 4.8 Step 3: A via 3.5. The table lists only Step 1.
4. 6.7 Steps 4-5 and Def 6.8: A via (P1), (P2). The table lists only Steps 1-3.

Used and in the table, but untagged in the text: 3.7 Steps 1-2; 5.2 Step 3; all of 5.6; Section 5.5 "By Lemma 5.7 ... non-negative"; 6.11 Steps 1-3; 6.14 Steps 2-3; 6.15 Step 3; 6.16 Steps 2-4.

Tagged in the text but missing from the table: the sentence "s_i = 0 for i >= 4" (3.2); Theorem 3.1 Steps 2-5 (the table has only Step 6). 6.9 Step 4 is in the table, but the text attaches its tag to p <= 3 and not to the use of 6.1(ii).

Listed although not genuinely used: 6.13 "via 6.7" (D5). C in 5.7 is used by the proof but not needed for the conclusion (D8).

Loose: 6.16 "via all of the above" (3.4, 3.6, 4.1-4.5, 5.8 and 6.5 are not sources of A). Row 5.7 omits "via 5.6".

No text tag was found on a step that does not use the hypothesis. The headers of 3.3, 3.5-3.7, 4.8, 5.2-5.6, 5.9, 5.11, 6.1 and 6.16 are correct; 5.7 has a superfluous C.

## (iv) Claw: centre 0, leaves 1,2,3; X = e_211 - 2e_22 + 5e_31 + 4e_4

Objects: B = triangle 123 plus isolated 0. Pairs 12,13,23; one triple 123; no K4. s_1 = z0+..+z3, s_2 = z12+z13+z23, s_3 = z123. i_2 = 0, i_3 = 0, Delta = 0, so M-heaps are defined.

- Theorem 3.1 Step 2: c_(1111) = 0, correct. Step 3: 4 connected D-heaps, c_(4) = 4, correct.
- Step 4, lambda = (2,2) -> Prop 5.11 -> Lemma 5.3. **First failing step: Lemma 5.3, Step 4, sentence "By Lemma 3.3(b), N_T(v) is non-empty [CLAW]"**, at A = V, T = 123, v = 0: N_T(0) is empty. Coefficients at z^V: i_2 = 0, s_1s_3 = 1. In document order the cited Lemma 3.3(b), Step 2, is the first false statement (|N_T(0)| = 0, not >= 1). The manuscript's Section 8.2 names the same step as I do.
- Also failing: 5.11 Step 2 (t^2 coefficient of J(t) is 0 at z^V, should be 1); 5.11's formula at b=2 (heap sum 0, phi(p_2(q)) = -2); 5.11 "in particular"; Theorem 3.1 Step 4.
- Not failing: 5.7, 5.9 (vacuous, n = 4). 6.x with (b,d) = (1,2): E = 6 targets; one start T=123, D_0={0}; all three choices valid with k=1, outgoing sum 3 >= 1; K = 1; c_(3,1) = 6-1 = 5, correct. Step 6: c_(2,1,1) = c_(1)(K_1) = 1, correct.
- Source of -2: 3.7(a) needs only A. p_2(q) = s_2^2 - 2 s_1 s_3 has coefficient 0 - 2*1 = -2. Equivalently, -log of 1 - s_2t + s_1s_3t^2 - ... differs from the heap generating function by b*(i_2 - s_1s_3) = 2*(0-1) = -2, while the heap sum is 0. The negative coefficient is exactly b times the defect of 5.3.

## (v) Net: X = 6e_321 - 6e_33 + 6e_411 + 12e_42 + 18e_51 + 12e_6

Notation y1y2y3 = G-triangle, x_i pendant at y_i. 9 pairs; 4 triples x1x2x3, y1x2x3, y2x1x3, y3x1x2; no K4; claw-free. i_2 = s_1s_3 holds. At z^V: s_3^2 = 0, i_3 = 2, Delta = -2.

- Theorem 3.1 Steps 2, 3: c = 0 for more than three parts; c_(6) = 12, both correct.
- Step 4, lambda = (3,3) -> 5.11 -> Def 5.10 needs 5.7 -> 5.7 Step 2 -> Lemma 5.4. **First failing step: Lemma 5.4, Step 5: "At least one of e_2f_2, f_2g_2, g_2e_2 is a B-edge" / "is a sun, contradicting Lemma 3.3(c) [NET]"**, on the commuting pairs {y1x2, y2x3, y3x1} (also {y1x3, y2x1, y3x2}). The three elements e_2, f_2, g_2 are the y's, pairwise G-adjacent, so none is a B-edge. In document order the cited 3.3(c), Step 3, is the first false statement. Section 8.3 names the same step.
- Also failing: 5.7 (2 <= 0 is false); Def 5.10 ("exactly -2 big pieces"); 5.11's formula at b=3 (pair-heap sum 0, because in both partitions all three pairs commute and there are three sinks; phi(p_3(q)) = -6); Theorem 3.1 Step 4.
- Taken literally, everything in 6.2-6.3 is undefined for the net since M-heaps are. For b <= 2 no big piece can occur, and the formulas then hold: (b,d)=(1,4): 24-6 = 18; (2,2): 12-0 = 12. Step 6: c_(4,1,1) = 6, c_(3,2,1) = 6, c_(2,2,2) = 0, correct.
- Source of -6: p_3(q) = s_2^3 - 3s_1s_2s_3 + 3s_3^2, coefficients 12 - 3*6 + 3*0 = -6. Equivalently b*Delta = 3*(-2) = -6 with heap sum 0.

## (vi) alpha = 4, claw-free and net-free (hypothesis A dropped)

The manuscript contains no such run (Section 8 treats only the claw and the net).

**4K_1** (smallest; X = e_1^4): first failing step on the path of Theorem 3.1 is Step 2 -> Lemma 3.5, Step 1, "Each S_i has at most three elements". Here S = V has four; with N = 1 the left side is x_1^4 and the right side is 0. The claim c_lambda = 0 for more than three parts fails: c_(1111) = 1. In document order 3.3(a) is first (|N_T(v)| = 3).
Truncated formulas give c_(4)=4, c_(31)=-4, c_(22)=-2, c_(211)=4; the true values are 0. Further failures:
- 5.3 Step 5: i_2 = 3, s_1s_3 = 4.
- 4.8: 0 heaps against 4.
- 5.11 at b=2: 0 against -2.
- 6.9 Step 3, D={v}, T the other three vertices: no valid choice, sum 0.
- 6.14: 0 >= 1 is false. 6.16 at (1,2): E = 0 < K = 4.

**P_7** (connected; stable set 1357): same first step. True c_(2,2,2,1) = 1; with N = 2 the left side is x_1^4x_2^3 + x_1^3x_2^4 and the formula gives 0. c_(7): 14 against true 7. Also failing: 5.3 at 1357 (3 against 4), 6.1(i) and (ii), 4.8 (7 against 14), 6.9 and 6.14 at (b,d) = (2,3) (sum 0), and the count in (P4).
**C_8**: additionally 5.9 fails (i_4 at z^V = 8), at the non-edge Steps 3/6; 6.11-6.16 were not run for it.
All of these graphs are e-positive; only the proof stops applying.

Census over all graphs with at most 7 vertices having at most one of the three defects, evaluating 3.3, 3.5, 4.8, 5.3, 5.4, 5.6 (values), 5.7, 5.9, 5.11, 6.1, 6.7, 6.9, 6.11, 6.13-6.16:
- no defect: 349 graphs (95 disconnected, empty graph included): 0 failures.
- claw only (489): 5.3 fails for all; 5.11, 6.11, 6.16 and the 5.6 values fail for some; 5.7 never.
- net only (6): 5.4 and 5.7 fail for all.
- alpha >= 4 only (73): 3.5, 4.8, 5.3 fail for all; most others for some.

## (vii) Implicit assumptions

All are satisfied; those marked * are not stated where used.
- Connectivity: never used. V non-empty: never needed (n = 0 handled in 3.5 and in Theorem Step 1; 4.8 states n >= 1). No bound n >= n_0; when no 6-set or 8-set exists, 5.7 and 5.9 are vacuous.
- 3.6: G-T may be empty; this needs c_empty = 1 (stated).
- 3.7(b): b, d >= 1 makes b+d, b, 0 distinct (stated).
- * 4.2 Step 2: the sums over "S stable" mean S inside A.
- * 6.11: uses b-d >= 1 (resp. d-b >= 1) so that 5.11 (resp. 4.8) applies. It also uses that an M-heap of degree b has 2b vertices; the condition n = 2b+d comes only from 6.3.
- * 5.9 Step 1-2: g_1, g_2 in case (A), and the second endpoint of any pair of out-degree 1, are named arbitrarily.
- * 5.6 Step 5(i): i != j, p != q (from "disjoint").
- 6.9 Steps 2, 3: "Let g be a piece / x a vertex" uses M (resp. D) non-empty, which is the case assumption. The hypothesis "(M,D) good" in 6.9 is never used.
- 6.10-6.15: m >= 1 is needed for "both heaps of s_m are non-empty" (stated).
- 6.15 Step 4: the pair and the vertex in each entry are distinguishable, and T_i = e_i + u_i keeps the order of the list (true).
- 6.16 Step 1: the sum may be empty ("all its terms are positive" is then vacuous).
- "the common value t(A)", "sink(H)", "the homomorphism phi": existence and uniqueness are proved or part of the definition.
- 6.9 Step 7 (p = 3) is not vacuous. Good states with p = 3 were found for alpha = 3 circular graphs on 18-22 vertices (local sums between 4/3 and 3). It never occurs for n <= 7, where only p = 0, 1 occur, so small-graph testing does not exercise that step.

## (viii) Steps that do not follow / ambiguities

None fails to follow. No "clearly", "obviously" or "similarly" occurs. Remarks:
- 5.2 Step 1: "Exchanging the names e and f covers the case f->e" is a symmetry argument, but it is spelled out and valid. The same holds for "Rename the pairs" in 5.4 Steps 2-3.
- 5.8: the out-degree lists "(2,2,2,0)" and "(2,2,1,1)" are multisets, not in the order e,f,g,h (which would be 2,2,0,2 and 2,1,1,2).
- 6.3 mixes ring elements s_i and states s_i (D6); in 6.11 "s_3^d" is the ring element.
- 6.14 Step 2 cites part of a proof (D7).
- 8.2/8.3 name one failing step each. Correct, but 5.11's formula and Theorem Step 4 fail as well, and the identity "negative coefficient = b x defect" is not mentioned.

All K4 lists (5.4 Step 4; 5.9 Steps 3, 6, 8, 9), all four sun incidences (5.4 Step 5; 5.9 Steps 4, 7, 10) and the tournament cases were checked edge by edge by hand and are correct. The totals of table 5.6 were confirmed by computing all 512 bipartite graphs H; the individual witness entries were read, not machine-checked.

## (ix) Not checked

- Part B, the external theorem, and Lemma 2.7.
- The Macdonald citation itself.
- The census stops at n = 7. For n >= 8 only 5.9 (the forced configurations, all 4096 completions of each of cases A and B) and sampled p = 3 local sums were computed; 6.13-6.16 were not run there.
- Whether C or N could be avoided in the p = 3 case of 6.9 by another argument.
- One reader; no formal proof checking. Reproduce with `python3 audit.py`, `atlas.py`, `ablate2.py`, `p3b.py`, `i4ex.py`; saved outputs are examples.txt and atlas.txt.
