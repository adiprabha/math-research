# Independent computational check of Part A

All code written from the definitions in part-A.tex (core.h, check.cpp, check2.cpp, local3.cpp, algebra.py, examples.py, ext13.py). Exact integer / Fraction / symbolic arithmetic only.
X_G is expanded in the e-basis directly from stable partitions (never through phi).

## Result
No false numbered statement and no ill-defined object was found on graphs satisfying the stated hypotheses.
Findings are about hypotheses that the table in Section "Where the hypotheses are used" lists but which the statements do not need (see below).

## Coverage
"Class" = claw-free, net-free, alpha<=3. Class sizes n=1..10: 1,2,4,9,23,71,238,939,4259,23339 (exhaustive up to isomorphism, via nauty-geng).

| statement | test | coverage | result |
|---|---|---|---|
| lem:translate, coeff, threeparts, twoparts, arrows, i2, split, types, table, i3, choose | literal test vs direct counts | class n<=9 exhaustive; all graphs n<=8 for the hypothesis study | hold |
| lem:i4 | all sets of >=4 disjoint commuting pairs | class n=8,9 exhaustive (n=8 settles it for all n: 8-vertex induced condition); plus 2*4096 completions of cases A,B; Steps 7-10 | holds |
| (locality) translate, arrows, i2, i3, split, types, table, choose concern <=6 vertices, hereditary | so n<=6 exhaustive settles them for all n | | hold |
| eq:qrelations, twoparts a,b,c, m_lambda=eps3 m_mu, coeff Step 2 | symbolic | b<=8; b,d<=7; a<=6; N=3,4 | hold |
| lem:roots | leading terms a,b,c<=3 symbolic; degree claim implicit in coeff tests | partial (general claim not finite) | holds |
| lem:ext, inverse, log | all graphs N, <=5 pieces, all subsets, all g, full power series; 152 graphs on 6 pieces (<=12 edges) for A=C | exhaustive there | hold |
| prop:heaps | 1500 random piece systems (895 equal supports, 663 overlapping, weights 1-4) + 1880 exhaustive tiny systems | sampled + tiny exhaustive | holds |
| lem:tournaments | 64 tournaments | complete | holds (A:8, B:24, disjoint) |
| six-vertex table | every row/witness/failure reason parsed from the TeX (22 rows) | complete | all correct |
| K4 bullet lists in split and i4 | parsed from the TeX | 3+6+7 items | all correct |
| lem:Dheaps, prop:Mheaps | every S subset of V, every d,b | class n<=9 | hold |
| H1-H3, lem:good, P1-P4, k(u) | every state (good or not) with support V (P1-P3), every (state,T,u) with support V\T (P4, H) | class n<=9: 276,079,516 states (n=8: 7,885,530; n=9: 268,193,986), 3,557,700 (state,T) pairs incl. n<=7 separately logged | hold |
| lem:localsum | all good (state,T): n=9 2,100,864, n=8 82,950; arbitrary states too | p=1,2: n<=9 exhaustive (p=2 only via non-good states, a good one needs 12 vertices); p=3: all 92,199 labelled 12-vertex configurations (exhaustive) | holds |
| lem:EK, paths, out, in, injectivity, thm:EK | all starts, all paths, all targets, all (b,d) | class n<=9: n=9 1,432,322 starts, 3,579,559 paths, 51,297,732 targets (3,579,192 hit); n=8 53,336 / 130,367 / 1,515,082 | hold, no collision |
| same, longer paths | n=13, (b,d)=(3,7),(4,5),(5,3), 40 graphs built to contain 3 peelable pairs; random starts with full out-sum; per start up to 3 reached targets with full in-sum | SAMPLED: 27,959 starts, 80,510 targets, 637 steps with k=3 | hold |
| Theorem A | direct expansion | class n<=10 exhaustive | no negative coefficient |
| claw and net examples | direct | complete | every number correct (-2; s3^2=0, i3=2, s2^3=12, s1s2s3=6, c33=-6) |

Exhaustive insertion runs (n<=9) never contain a path step with k=3; k=3 occurs only in the n=13 sample and in the local 12-vertex enumeration.

## Hypotheses (tested on graphs violating exactly one hypothesis, n<=8 exhaustive)
V = violated without it, s = survived, u = M-heap undefined there. Witness graph6.

| statement | CLAW dropped | NET dropped | ALPHA dropped (alpha=4) |
|---|---|---|---|
| translate a / b / c | s / V CF / s | s / s / V ECqg | V C? / s / s |
| coeff, threeparts, twoparts a,b, Dheaps | s | s | V C? |
| twoparts c, arrows a, H1-H3, lem:good | s | s | s |
| arrows b, c | s | s | V D?_, E?b? |
| i2 | V CF | s | V C? |
| split | s | V ECqg | V E?aG |
| types | V ECR_ | s | V E?`? |
| table rows (given a type) | s | s | s |
| i3 | **s** | V ECqg | V E?b? |
| i4 | V GCQb`o | V GCp`eg | V G?`@?_ |
| prop:Mheaps | V CF | u ECqg | V C? |
| choose i, ii | s | s | V D?_, E?`? |
| P1 | s | s* | V D?? (alpha=5; s for alpha=4 with M-heaps defined) |
| P2, P3 | s | s* | V G?`@`_ |
| P4 | s | s* | V C? |
| localsum | **s** | **s*** | V C?, E?`? |
| EK (E) / (K) | V DCw / FCOf_ | u | V D?_ / F?`@? |
| paths | s | s* | **s** |
| out | **s** | **s*** | V C? |
| in | s | s* | V D?o |
| thm:EK | V DC{ | V FCQeW (c_(4,3)=-4) | V C? as E>=K |
| Theorem A | V CF | V ECqg | s (as conjectured) |

s* : M-heaps are undefined for every net-containing graph with alpha<=3 (Delta=-2 on the net); tested with M-heaps built from the pairs and the positive part of Delta, 328 claw-free net-containing graphs, n<=9. This is my interpretation.

### Listed in the table but not needed
1. lem:i3: CLAW is listed (via types). i3<=s3^2 holds for every net-free graph with alpha<=3; exhaustive on 6 vertices, hence for all n.
2. lem:localsum (and so lem:out): CLAW and NET are listed (Step 7 via i4). The statement holds with alpha<=3 alone. A failure at p=3 would need a T\u commuting with e1,e2,e3; all such 12-vertex configurations with claws and nets both allowed (14,202,678) have sum >=1. Step 7's assertion "every u is valid" does need them. For p=1,2 the manuscript's own Steps 4-6 use alpha only; tested on claw graphs (n<=8 all; every 8th line of one9.g6 at n=9) and net graphs (n<=9). "Good" is not needed either.
3. lem:paths: ALPHA is listed via peel; the proof uses only that (T_i\u_i,u_i) is peelable, which follows from (H1).

## Ambiguities (none affects correctness)
- P1-P4 say "Let (M,D) be a state" and rely on the standing assumption for alpha<=3; the section says every numbered statement lists its hypotheses.
- "k(u)" is defined as 1+#survivors and also described as the number of peelable pairs; these agree by P4 (they differ when alpha>=4).
- The local sum is not claimed for states with both heaps non-empty and no peelable pair, and it is false there (smallest: ECQO, T={0,1,2}); the manuscript avoids this by the peelable pair in lem:paths.

## Reproduce (in this folder)
    g++ -O2 -std=c++20 -o classcount classcount.cpp; g++ -O2 -std=c++20 -o check check.cpp; g++ -O2 -std=c++20 -o check2 check2.cpp; g++ -O2 -std=c++20 -o local3 local3.cpp
    for n in $(seq 1 10); do nauty-geng -q $n | ./classcount in > in$n.g6; nauty-geng -q $n | ./classcount one > one$n.g6; done   # one: n<=9 suffices
    cat all1.g6 ... all7.g6 | ./check 63            # log_all_le7 (all$n.g6 = nauty-geng -q $n)
    ./check 63 < in8.g6; ./check 1 < in9.g6; ./check 62 < in9.g6   # the last was run in two halves
    cat one4.g6 ... one8.g6 | ./check 39; ./check 1 < all8.g6; ./check2 0 < in10.g6
    ./check2 16 < in9.g6; NOBIG=1 NODIRECT=1 ./check2 28 < net9.g6
    ./local3 0 0 0 0; ./local3 1 1 0 0 1            # args: dropClaw dropNet dropAlpha stopAtFirst onlyInvalid
    python3 ext13.py; NODIRECT=1 ONLYB=4 NST=400 ./check2 128 < p3_13.g6   # also ONLYB=5 NST=200, ONLYB=3 NST=100
    python3 algebra.py; python3 examples.py
    awk 'NR%8==1' one9.g6 | NODIRECT=1 ./check2 16   # log_one9_sample
    g++ -O2 -std=c++20 -o filt filt.cpp; cat one[4-9].g6 | ./filt > net9.g6
Mode bits: see top of check.cpp (64, 128 only in check2). With NODIRECT=1 the "thm:A" lines are vacuous. core.h was sped up (same enumeration of stable partitions) after the logs of `check` were made.
