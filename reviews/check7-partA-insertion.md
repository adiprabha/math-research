# Referee report: "The weighted insertion" (manuscript.tex l. 956-1194) and "Proof of Theorem A" (l. 1195-1211)

**Verdict: no break found.** Every step was re-derived by hand; no computation contradicted any statement.
Session 2026-12-22 05:34-06:30, about 56 minutes including compute time (less than the 60-75 requested).

## Remarks (none affects validity)
1. l. 1157 "it need not be good" is wrong as a description, though harmless. From a target every state of the removal process IS good:
   in a connected heap with >=2 pieces a source is not the sink, and removing a source changes no outgoing edge, so the unique sink
   stays (one piece: the heap becomes empty). Asserted in rev2.cpp, never violated.
2. Stronger fact: a target reached by at least one path has in-weight EXACTLY 1. Distinct peelable pairs commute, so one removal does
   not destroy another; a base has an empty heap, hence no peelable pair; so by a diamond argument every removal order from that target
   ends after m rounds at the same base, and by remark 1 the reversed choices are valid. So "removal sequences that do not come from a
   path" (l. 1172) only arise from targets that no path reaches. Observed: in-weight 1 for every reversed target. The slack in E>=K is
   in the outgoing weights and the unreached targets. Hence a search for in-weight >1 cannot succeed.
3. Sizes. Validity of u_2 forces P_1 covered, so k_2=1, k_3<=2. In a good state with p=3, |D|=4 would make the 4th vertex the centre of
   a claw, so |D|>=5, |M|>=4. So k=3 on a path needs n>=13 (first (b,d)=(4,5)), and a p=3 local sum in a good state needs n>=16
   ((5,6)), not 12. At 12 vertices only the local configuration (P_1,P_2,P_3,T) exists.

## Statements
| statement | by hand | computation | result |
|---|---|---|---|
| lem:choose (i),(ii) | yes | all K4-free B with 5-7 vertices (covers every configuration) | ok |
| H1-H3, lem:good, lem:peel P1-P4 | yes | asserted at each insertion in all path runs | ok |
| cover, k(u) = peelable pairs of next state | yes | k computed both ways at each insertion | ok |
| lem:localsum p=1,2,3 | yes | all labelled local configurations: 17 / 3640 / 686988, plus path states | ok, min exactly 1 |
| lem:EK | yes | starts vs K: n<=9 all (b,d), n=10 b=3,4; targets vs E: n<=9 all, n=10 sample | ok |
| lem:paths, lem:out, lem:in | yes | see coverage | ok |
| thm:EK | yes | E-K = c_(b+d,b) from stable partitions of G, n=4..9, all (b,d) | ok, 20764 of 20764 |
| Proof of Theorem A | yes | all c_lambda >= 0, n=4..9 | ok |
| lem:arrows, i2, split, prop:heaps, Dheaps, Mheaps | yes | through the E and K comparisons (split: no) | ok |
| i3<=s3^2 (types/table) | read; not redone row by row | all 6-vertex class graphs: pairs (0,0),(2,0),(2,1),(4,4),(8,8) | ok |
| lem:i4 | yes, every K4 and sun | all 8-vertex class graphs, 3820 perfect matchings, none all-commuting | ok |

## Questions pressed
- Same support: big pieces are symbols (A,j), at most one per heap position since supports are disjoint; multiplicity counted. ok
- Weight-3 pieces: only in the base (b>d), never sources of a peelable pair, N-adjacent to everything; the sink weight is carried unchanged. ok
- b>d, b=d, b<d: first step uses localsum (b) step 2, (a), (b) step 3; "both non-empty, no peelable pair" never occurs on a path. ok
- Two starts to one target: ordered triples plus base are recovered from the removal sequence; the events are disjoint. ok
- Factors b, d are absorbed as w(sink) and 1; triples are ordered on both sides (s_3^m). ok

## Coverage
- n=3..9: all 5543 class graphs, all (b,d), all starts, paths, targets (exh3-8.log, exh9.log). n=10: all 23339 class graphs, (3,4),(4,2); 389 also with
  literal target enumeration (exh10.log).
- p=3 local: 686988 labelled configurations (883 graphs up to isomorphism), complete; {3,3,3} attained 27084 times, so the bound is sharp.
- n=13, (4,5): 2809 graphs, the complete list up to isomorphism where k=3 occurs; all starts; 40.3M paths, 31.7M targets, 250872 choices with k=3.
- n=16, (5,6), all starts: 5 + 22 graphs, all with reachable p=3 (17580 + 31344 local sums).
- Partial or sampled: n=12 (883 graphs), 14, 15, 16, 17, 18, 20 with b<d, b=d, b>d: glob (g12.log, gbig.log), rev/rev2 (rev.log, rev2.log).
  k=3 occurs for b<d, b=d and b>d; reachable p=3 for (5,6),(5,7),(6,8) [b<d], (6,6) [b=d], (7,6) [b>d].
- Totals over runs (graphs overlap between runs): about 115000 reachable p=3 local sums, about 1.7M choices with k=3. No failure.
- Hill-climb (hill.log): about 1.8M graph evaluations, n=12,13,15,16,17, minimising out/c; lowest value 1.0000.
- Control: weights 1 instead of 1/k gives in-weight 2 at n=9 (367 violations), so the checker can fail.
- One earlier batch got a kernel out-of-memory notice; its four summaries had printed. The n=16 case was repeated on other graphs.

## Commands
g++ -O2 -std=c++17 -o X X.cpp for X in ins local small filt ext det glob rev rev2 hill table
nauty-geng -k -q N > BN.g6 ; ./ins 1 0 0 < BN.g6 ; control ./ins 0 0 1 < B9.g6 ; COEF=1 ./ins 0 0 0 < BN.g6 | python3 xg.py
nauty-geng -k -q 10 | ./filt > C10.g6 ; ./glob 3 1 0 360 < C10.g6 ; ./glob 4 1 0 170 < C10.g6 ; ./ins 1 0 0 2 < S10.g6 ; ./table < B6.g6 ; ./small < B8.g6
./local p Lp.g6 ; nauty-shortg -q L3.g6 L3u.g6 ; ./ext 1 0 1 0 < L3u.g6 | nauty-shortg -q > X13.g6 ; ./det < X13.g6 > K3_13.g6
./glob 4 1 0 420 x < K3_13.g6 ; ./glob 5 1 0 300 x < t16.g6 ; ./rev b mode seconds seed < file ; ./hill b n seconds seed < file

## Not checked
- n=10 with (1,8),(2,6), and literal target enumeration beyond the 389-graph sample there; graphs with 11 vertices.
- Exhaustiveness at n=12 and n>=14: those graphs all come from the p=3 configurations, partly random and time-limited.
- b>d with p=3 only by sampled starts (n=20). E, K against X_G directly only for n<=9.
- The type table (l. 715-812) row by row; Part B; the literature; the hypothesis-tag bookkeeping.
