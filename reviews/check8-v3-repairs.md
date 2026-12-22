# Check 8: fresh blind review of the repaired and changed passages of manuscript version 3

Reviewer: a fresh-context agent (22 December 2026, about 16:36-16:55 UTC) working in an isolated folder that held only
fhm-proof.tex/.pdf (version 3 before items 13 and 15 of manuscript/CHANGES-v3.md); it had seen no earlier review, verdict or
referee report, and was not told which passages had been changed. Its scripts: reviews/code_check8/. Its report follows unchanged.
Director's note: its four points N1-N4 were then applied (CHANGES-v3.md item 15); the labels cited in item 15 were not re-reviewed.

---

# Referee report on fhm-proof.tex (version 3), nine passages

Result: no mathematical error found in the nine passages. Four small presentation/bookkeeping points (type b), N1-N4.
Scope: only these passages and what they quote. External results [EXT V], Macdonald, Stanley were not checked (no network).

## Type (b) points
- N1 (passage 9 / 7). Front part, "External results used": the examples use "the expansion of X_G in power sums ... and Newton's
  identities; this is said where it occurs". In B:ex:net Stanley's theorem is named, but the relation
  sum (-1)^{k-1} p_k t^k/k = log(1+e_3t^3+e_4t^4) is used without a name or a reason. Missing: the words
  "Newton's identities in the form log(sum e_k t^k) = sum (-1)^{k-1}p_k t^k/k". The relation is true.
- N2 (passage 7). B:ex:net: "It is not PCA, because the net net(p,q,r;x,y,z) is not." Needs B:lem:pca-sub, which is not cited
  (it is cited at the corresponding place for 2H).
- N3 (passage 4). A:lem:out Step 3 applies A:lem:localsum, whose hypothesis is "(M,D) a good state", to s_0 without saying that s_0
  is good. True at once from A:def:start (also A:lem:paths, Step 1), but not said; Step 2 does say it for s_i.
- N4 (passage 6). B:lem:compare Step 2 quotes B:lem:classes(a) twice (classes disjoint), but the row for B:lem:compare in the two
  tables of B:sec:hyp lists only B:lem:classes(b). No hypothesis is lost: (a) uses CLAW and MAX, both already in the row.

## Passage by passage
1. B:lem:reduction (d): nothing found. By hand: all cases of "v~w implies theta(v)=theta(w) or adjacent" (UU, AA, BB, AB, UA, UB and
   exchange); A,B non-empty so theta(V)=U+{a1,b1}, fixed pointwise; deletion of repeated terms; a2~a1; r=0. G'': the renaming
   (A,B,a1,a2,b1,b2)->(B,A,b1,b2,a1,a2) keeps the four crossing conditions and turns G' into G''.
   Computer (t1.py, t1_8.py): all connected graphs with 4<=n<=8, all ordered homogeneous pairs of cliques, all crossings: 116 graphs /
   3256 crossings (n<=7), 719 graphs / 20204 crossings (n=8). For each, for G' and G'': theta property, connectedness, fewer vertices,
   equal alpha. No failure. Part (e) checked exactly as an identity of e-coefficients on 740 + 42 random (crossing, mu) samples,
   300 + 19 of them with p>q. Mutation test (a2 in place of a1 as image of A) does fail, so the test has teeth.
2. A:lem:in: nothing found. The object after a removal is a state (restricted acyclic orientation, disjoint supports);
   A:def:peel is stated for all states; (P1)-(P4), A:def:cover, (H1)-(H3) never assume good; no later step of the lemma uses goodness.
   k_i counts the peelable pairs of s_i, which is the j of the process; injectivity correct for ordered T_i.
   Side remark: goodness is in fact preserved. Removing a source deletes no outgoing edge of another piece, so no new sink arises;
   if the source is the only sink the heap is a single piece. The manuscript's "plays no role" is correct as written.
   Computer (t2.py): all 348 claw-free net-free graphs with alpha<=3 and n<=7, all b,d>=1 with 2b+d=n, all starts, paths, targets, big pieces included:
   3392 starts, 66835 targets; in-weight <=1; every object reached by removal is a heap/state (9060 removals, 0 non-good);
   sum over targets minus weighted starts = c_(b+d,b) computed directly from colourings. No failure.
   (t2b.py): all 939 (n=8) and 4259 (n=9) graphs, all cases with m>=2, bases made of pairs only: 39962 starts, 131283 paths;
   out-weight >=c, in-weight <=1. A state with k=2 occurs 734 times (n=9); with unit weights the largest in-weight would be 2, with 1/k it is 1.
   Not reached: k=3 (does not occur for n<=9 in this run), so the case p=3 of A:lem:localsum was checked by hand only.
3. A:lem:tournaments: nothing found. By hand, and all 64 labelled tournaments: 32 have max out-degree <=2; 8 are type (A), 24 type (B),
   none both or neither. Out-degrees at e,f,g,h are (2,2,0,2) and (2,1,1,2), as stated.
4. A:lem:out Step 3: nothing found except N3. The sum named is sum over valid u of 1/k(u) for T_1 in s_0, exactly the sum in A:lem:localsum;
   b=d is case (a) (value 3=c), b!=d is "exactly one of M,D empty" in (b) (>=1=c); W(u)>=1 is Step 2 with i=1<=m. Computer: see 2.
5. Theorem A, partitions: nothing found. For n>=1: >3 parts, 1 part, 2 equal parts, 2 unequal parts, exactly 3 parts: exhaustive and disjoint.
   alpha<=3 enters for ">3 parts" and through the quoted lemmas; empty sum and n=3 (mu empty) are covered.
   Computer: all coefficients >=0 for the 348 graphs with n<=7.
6. B:lem:compare Step 2: nothing found except N4. All three cases by hand; the relabelling (u,v,w,w')->(v,u,w',w) preserves all five conditions.
   Computer (t6b.py): from the traces and stated relations every pair in each local configuration is determined, and the edge set is exactly
   the claimed C4 / C5 / net, with s_{i+3} resp. s_{i+2} isolated from it. (t6.py): all connected claw-free net-free graphs with alpha>=4,
   n<=9 (279; 237 satisfy the C4-domination assumption), all maximum stable sets (607), all admissible numberings up to rotation (1214),
   2612 same-class pairs: Step 2 and the lemma hold.
7. Examples: nothing found except N1, N2. Computer (t7.py, t7b.py): c_(2,2,1)(K_{1,4})=-3; c_(4,3)(extended net)=-2, from colourings and from
   the power-sum expansion (coefficient of p7 is 2, of p4p3 is -1). K_{1,4}, net, extended net, H are not PCA (exhaustive over cyclic
   orders and monotone reach functions; C7 is accepted as control). H: 12 edges, connected, claw-free, net-free, alpha 3; no induced C4 in
   any of the three. Paragraph after B:ex:alpha: every claim checked by hand. 6064 blow-ups of H (mult <=3, total <=9): claw-free,
   net-free, alpha<=3; the 1647 with mult <=2 and total <=8 are e-positive. 2H: product argument, by hand.
8. F:lem:bridge: nothing found. By hand, including n=0, constant terms, and parts <= n < N. The condition "m larger than every j+1 with y_j
   occurring" is not needed (harmless).
9. External inputs: all occurrences of c_lambda, "algebraically independent", "homomorphism", "linear" in Part B were listed by grep and read.
   Tagged: B:thm:avg (last sentence), proof of B:thm:B Case 2, B:lem:mult(b), B:ex:claw, B:ex:net. The rest is notation through F:def:epos,
   which the paragraph covers. The homomorphism in B:ex:net needs independence of all e_i; this follows from the quoted basis
   statement. Only N1 is open.

Sanity of the tool: e-coefficients were compared with brute-force chromatic polynomial values (208 graphs n<=6, k=1,2,3): 624 agreements.
