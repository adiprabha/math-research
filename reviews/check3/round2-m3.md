# Referee report on manuscript.tex

**Verdict: no such step found.** Taking [EXT V] and [EXT Sym] as given, I found no step that does not follow.

## Checked line by line (by hand)
- Front matter: Lemma F:lem:bridge.
- Part A: ring set-up, three-roots lemma, coefficient formulas, K identities; acyclic-orientation / log J lemmas and the
  heap proposition (incl. signs, repeated supports); i2 = s1 s3; splitting lemma; the five types; every row of the i3 table;
  both tournament cases of the i4 lemma (every edge list, K4 and sun); pair heaps; Lemma choose; validity, peeling, P1-P4;
  local sum for p=1,2,3; E and K; outgoing and incoming weight bounds; final induction.
- Part B: twin lemma; averaging identity; C4 lemma (all substeps); forced closure (J1, J2, (*), 4a-4c); T1, T2; classes;
  linking graph; comparability; interval lemma; arcs; structure theorem; reduction (a)-(e); induction; assembly.
- Examples (claw, net, K_{1,4}, extended net, H, 2H): the coefficient arithmetic and the non-PCA arguments.

## Computed (chk.py, avg.py; all assertions passed)
All claw-free net-free graphs, n<=8, and connected ones for n=9:
- alpha<=3: i2=s1s3, i3<=s3^2, no four commuting pairs, Lemma choose (i),(ii).
- alpha>=4, connected: C4 dichotomy; existence of a crossing homogeneous pair when some induced C4 is non-dominating.
- Averaging identity: 300 random instances (p<=3, q<=4, |U|<=3), exact arithmetic.
Small sample caveat: only 6 type II 4-cycles and 45 graphs with non-dominating C4 occur in this range.

## Not checked by computation
Heap propositions, weighted insertion (local sum, in/out bounds), comparability/interval/arc construction, and
e-positivity itself were checked by reading and re-derivation only.
Not checked at all: Remark F:rem:formal (what the Lean statement says), bibliographic data. The PDF was not compared with the source.
The two "where the hypotheses are used" tables were only read, not audited entry by entry.
