# Referee report

## First step that does not follow
Lemma B "reduction of a crossing homogeneous pair" (B:lem:reduction), part (d), Step 5, manuscript.tex line 2030.

Quote: "Define theta by ... theta(a)=a_2 for a in A, theta(b)=b_1 for b in B. ... If v in A and w in B, then theta(v)=a_2 ~ b_1=theta(w)."

By the definition of a crossing (line 1311; hypothesis of the lemma) a_2 is NOT adjacent to b_1. The manuscript itself uses
a_2 not~ b_1 in Step 4 (line 2027) and Step 7 (line 2042). So theta does not map edges between A and B to edges
(or equalities), and walks in G are not mapped to walks in G'. An A-B edge exists (a_1~b_1), so the failing case is never vacuous.
Connectedness of G' is not proved.

Consequence: Case 2 of the proof of Theorem B (line 2062) uses (d) to put G', G'' in the class C, so Theorem B and
the main theorem are unproved as written. Theorem A is unaffected.

Statement (d) is still true. Repair: put theta(a)=a_1 for a in A.
 - v in A, w in B: theta(v)=a_1 ~ b_1=theta(w), by the crossing.
 - v in U, w in A, v~w: v is complete to A by homogeneity, so v~a_1.
 - the other cases are unchanged.
Then U+{a_1,b_1} is joined by walks in G', and a_2~a_1, so G' is connected. G'' follows by the exchange in Step 1
(b_1~a_1 is again an edge of the crossing).

## Further steps that do not follow
None found.

## Coverage
Checked line by line by hand; no scripts were run and no computation was made.
