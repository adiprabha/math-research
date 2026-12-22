# Lemma 12.5 (B:lem:compare), Step 2 — review

**Verdict: no error found.** Every sentence was re-derived; the step is correct as written, including m = 4 and L a path.

Notation: "class" = K_c. Given: classes are disjoint cliques covering V, residues -2..2 mod 2m are distinct, (12.3), (T1), (T2).

| # | Sentence | Re-derivation | Uses |
|---|---|---|---|
| 1 | w in N+(v)\N+(u), w' in N+(u)\N+(v) gives w≁u, w'≁v | N+(u)=N(u)∩(K_{c+1}∪K_{c+2}) with the same c as for v; w lies in that union, so w∉N+(u) means w∉N(u). Same for w'. | u,v in one class |
| 2 | u~v, v~w, u~w', w≠w' | u~v: classes are cliques, u≠v. w~v but w'≁v, so w≠w'. w,w' differ from u,v since K_{c+1},K_{c+2} are disjoint from K_c. | 12.3(b), 2m≥5 |
| 3 | w~w': u v w w' induced C4 | Edges uv, vw, ww', w'u; non-edges uw, vw'. All 6 pairs, all from rows 1–2. | – |
| 4 | Traces in {s_i,s_{i+1}} (V_i), {s_i,s_{i+1},s_{i+2}} (W_{i,i+1}) | V_i: w,w' in W_{i,i+1}∪V_{i+1}. W_{i,i+1}: w,w' in V_{i+1}∪W_{i+1,i+2}. | (12.3) |
| 5 | s_i,…,s_{i+3} distinct; s_{i+3} has no neighbour in C, contradiction | Distinct iff m≥4. For m=4 s_{i+3}=s_{i-1}, still outside the trace set. Traces use closed neighbourhoods, so s_{i+3} is neither in C nor adjacent to it. (T1) says every s in S has a neighbour in C. | m≥4 (essential for the W case), (T1) |
| 6 | w≁w' puts w,w' in different classes | Else adjacent by 12.3(b). | 12.3(b) |
| 7 | WLOG w in K_{c+1}, w' in K_{c+2} | (u,v,w,w')->(v,u,w',w) sends the list {u~v, v~w, u~w', u≁w, v≁w', w≁w'} to itself and u,v lie in one class. No reflection used: both witnesses are ahead before and after. | – |
| 8 | V_i: w in W_{i,i+1}, w' in V_{i+1}, w'≠s_{i+1}, w'~s_{i+1} | w∉S and s_{i+1} in tr(w), so w~s_{i+1}; w'≁w. Then w'≠s_{i+1} has s_{i+1} in its trace. | – |
| 9 | u v w s_{i+1} w' induced C5 | Edges uv, vw, w s_{i+1}, s_{i+1}w', w'u. Non-edges uw, vw', ww' (rows 1, 6), u s_{i+1}, v s_{i+1} (traces {s_i}). All 10 pairs. Distinct: u,v in K_c; w in K_{c+1}; s_{i+1}≠w' in K_{c+2}. u or v may equal s_i; harmless. | – |
| 10 | s_{i+2} outside, no neighbour, contradiction | Traces in {s_i,s_{i+1}}, s_{i+2} different from both for m≥3. | (T2) |
| 11 | W_{i,i+1}: w in V_{i+1}, w' in W_{i+1,i+2}, w≠s_{i+1}, w~s_{i+1} | s_{i+1} in tr(u), u∉S, so u~s_{i+1}; u≁w. | – |
| 12 | net(s_{i+1},u,w'; w,s_i,s_{i+2}) | Edges: s_{i+1}u, s_{i+1}w', uw', s_{i+1}w, u s_i, w' s_{i+2}. Non-edges: uw, w'w, w s_i, w s_{i+2}, w' s_i, u s_{i+2}, and the three pairs in {s_i,s_{i+1},s_{i+2}}. 6+9=15 pairs, all listed in the text. Distinct: u,w' not in S and in different classes; w in V_{i+1}, w≠s_{i+1}, so w not in S. | m≥3, [NET] |

L a path: the argument never uses that two s_j are linked, only that indices mod m name distinct elements of S; wrap-around classes are then empty or anticomplete. Nothing changes.

Step 3 (checked because it depends on Step 2): the reflection sends K_c to K_{-2-c} (V'_i=V_{-i}, W'_{i,i+1}=W_{-i-1,-i}), is admissible and swaps N+ and N-. Step 2 is proved for any admissible numbering and any c, so this is valid. Steps 1 and 4 were also read and found correct.

## Correct but terse (optional additions; no gap)
1. "So u v w s_{i+1} w' is an induced C5" and "Then G contains net(...)": distinctness of the named vertices is not stated. Justification: rows 9 and 12.
2. "So s_{i+3} in S has no neighbour in C": it is also not in C, by the closed-neighbourhood trace (or by C∩S=∅ in (T1)).
3. In the V_i half of the C4 case s_{i+2} would do and m≥3 suffices; m≥4 is needed only for W_{i,i+1}.

## Computation (chk.cpp, cross.py; `g++ -O2 -march=native -o chk chk.cpp`)
Every maximum S, both orientations of the numbering, every c. In-class graphs: connected, claw-free, net-free, alpha≥4, every induced C4 dominating.

| Run | In-class graphs | (G,S) | Failures |
|---|---|---|---|
| `nauty-geng -cq n \| ./chk g6 none`, n=4..9, all connected graphs | 237 | 607 | 0 |
| same, n=10 (11,716,571 read) | 1,158 | 4,508 | 0 |
| same, n=11 (1,006,700,565 read, 400 slices) | 5,882 | 31,268 | 0 |
| `./chk ext none`: C_N^k in the class (N=8..16, k≤4), all 1-vertex extensions; for N≤12 all 2nd extensions of up to 40 random first ones | see ext.txt | 54,683 | 0 |
| `./chk rnd SEED 240 none`, seeds 1–3: random walk (edge flips, twins, near-twins, deletions) from random proper circular arc graphs, n=9..21; labelled graphs, not up to isomorphism | see rnd*.txt | 139,115,913 | 0 |

`cross.py` is an independent naive networkx implementation for n=7,8,9 over every admissible numbering; its graph and (G,S) counts agree (3/31/203 and 3/53/551) and all assertions pass.

In the class the supposition of Step 2 never occurs, so those runs test the statement only. The intermediate assertions were tested non-vacuously in two ways:
* `./chk abs none`: all local configurations on S∪{u,v,w,w'} for m=3..8, all c, all classes for w and w', all coincidences with S, w~w' and w≁w' (528 configurations). For m≥4 every assertion holds: C4, C5 and net induced, traces as stated, missing vertex outside and non-adjacent. For m=3 the checker reports exactly the expected failure of the C4 case.
* The runs with one hypothesis dropped, where the configurations do occur in real graphs, in all four branches. All intermediate assertions held.

Negative controls (n=10; number of pairs, over both orientations, violating Lemma 12.5): drop [DOM] 1,012; drop [NET] 2,220; drop [CLAW] 8,114. So the checker can fail.

## Not checked
Lemmas 11.1, 12.2–12.4 were taken as given (their hypotheses are met where used). No exhaustive search beyond 11 vertices. The larger tests are samples. The [tag] bookkeeping was only skimmed.
