# Referee report (new.tex, Introduction to end of Part B, plus one item of Section 20)
Scripts: chk.py (X_G, net triples, S_3^-), heap.py (weighted insertion from definitions), thr.py (thresholds). diff.txt = full mechanical diff.

## 1. Changed passages (new.tex lines) and verdicts
- 38, 47, 49-53 preamble, authors, footnote: not mathematical.
- 61-65 abstract: CORRECT.
- 92-108 Figure 1; 108 cross reference: CORRECT (c_(2,2)(claw)=-2, c_(3,3)(net)=-6 recomputed; drawings match Def. 5.2).
- 112 expansion of X_net: formula CORRECT (recomputed); attribution to HHT17 and the name "3-sun" not checked.
- 148-149 axiom report: consistent with Section 19.3; not run.
- 192-194 contents list moved: not mathematical.
- 307-309 S_3^-: CORRECT.
- 461-465 E, K as polynomials: CORRECT (Lemma 6.7).
- 472 connected heaps: CORRECT.
- 486 arrows, tournaments: CORRECT (Lemmas 8.2, 8.8, 8.9).
- 493-527 weighted insertion: definitions, weights, c, chain CORRECT; the unchanged sentence right after the chain is now WRONG (see 2).
- 532-539 Example 3.1: CORRECT (1 start, K_G=1, E_G=8, outgoing weight 3, coefficient 7).
- 597 arc right end: CORRECT, equals R(i).
- 1146 remark after Def. 7.4: CORRECT, both assertions.
- 1733-1742 Lemma A:lem:paths, statement and proof: CORRECT.
- 1757, 1798 citations (a), (b): CORRECT.
- 1847 "at least two of the y_i": CORRECT.
- 2528-2543 Step 3 of B:lem:interval: CORRECT, pure renaming t -> w plus one reworded sentence.
Statement changes in Sections 4-5, Parts A, B: only A:lem:paths and the remark after A:def:heap.

## 2. Error: sentence after the final chain (new.tex lines 527-528, unchanged text, new context)
"each start sends out at least its share, and no target receives more than one unit." With paths counted with the sink weight, as the preceding new sentence says, a target can receive 3.
Example: blow-up of the path on six vertices with types 0,1,2,3,4,5,0,2,4 (9 vertices, claw-free, net-free, alpha=3), (b,d)=(4,1): base = the big piece on the first six vertices, one triple, one peelable pair in the target; it receives 3*1=3.

## 3. Section 20, thresholds
Bounds CORRECT, count in the parenthesis WRONG as stated.
Proof. Let (M,D) be good with peelable pairs (e_i,v_i), i=1,2,3. The e_i are distinct pairwise commuting sources of M; if M had no other piece it would have three sinks. So M has a further piece: a pair (degree >=4) or a big piece (degree >=6). So deg M>=4 and at least 8 vertices. The v_i are pairwise non-adjacent sources of D; D has one sink, so another vertex. If there is only one, z, every v_i must have an arrow to z, so z,v_1,v_2,v_3 is a claw. So |D|>=5, total >=13. Equality forces degrees (4,5), and the state must be the end of the path, so (b,d)=(4,5). A further move needs a disjoint triple (three new vertices), and it raises both degrees by 1: n>=16, equality only for (5,6).
Hypotheses used: good state, claw-free (only for D>=5), M-heaps defined. "On a path" is not needed for the bound. The sentence does not name claw-freeness.
"at least four pairs" is false: blow-up of C_10^2 with types 1,2,4,5,7,8,0,3,0,6,3,6,2,4,6,3,0 (17 vertices, in the class) has a good state with three pairs above one big piece and three peelable pairs.
Attainment: verified for both. n=13: blow-up of C_10^2 with types 1,8,0,3,0,6,3,6,2,4,6,3,0, path found; adding a triple of three new vertices gives n=16 in the class, and Step 7 of A:lem:localsum makes the next move valid.

## 4. Details
(b) Arrows both ways: G on x,x',y,y' with the single edge yy'; e={x,y}, f={x',y'}; x is over f and x' is over e.
(c) From each piece a directed walk ends at a sink; one sink => all pieces connected to it. Converse fails: path a-b-c oriented b->a, b->c has two sinks.
(d) i=0: only goodness of s_0 is claimed, true since each base heap is empty or connected. Lemma A:lem:out Step 2 uses 1<=i<m, exactly (a). (a) with i=m is the definition of a path.
(h) d=c_2, e=c_1, f=c_3, b=c_4, a=e_1, c=e_2. Any two consecutive e_i, e_{i+1} (4 choices) work; opposite ones do not; non-adjacency (same stable set) is needed.
(j) Two disjoint cliques contain an induced C_4 in their union iff the pair is crossing. So (b)=>(a) of the structure theorem gives the abstract's sentence.
4. No undefined or duplicate label, no undefined cite, no "??" in new.pdf. Literal numbers in range all refer to cited works.
5. Notation [z^V] is used in the overview before its definition (Section 6.2); n is used there without definition.
