<!-- Director's header (22 Dec 2026, 17:0x UTC). Report of a fresh agent (Opus) on the DRAFT paper assembled at 16:56 UTC
     (before the corrections it lists were applied; line numbers refer to that draft, not to manuscript/fhm-paper.tex).
     Copied unchanged below. What was done with each item: reviews/paper/RESPONSE.md. -->

# Adversarial reading of fhm-paper (Sections 1 and 3 against Parts A/B; consistency)
Numbers refer to the PDF; l. = line of fhm-paper.tex. Scripts: chk.py (numbers), st.py (counterexamples).

## 1. Overview against proofs: mismatches

R1 (required, false as written). Sec. 3.2, "Outgoing weight", l.517-518: "a statement about one step (Lemma 9.9): the weights of
the valid choices sum to at least 1, and to 3 if both heaps are empty."
Lemma 9.9(b) assumes: good state; exactly one heap empty, OR both non-empty AND at least one peelable pair. The second
hypothesis is dropped, and the claim is then false. Counterexample: vertices 0..5, edges 03,05,14,35 (claw-free, net-free,
alpha=3), M={45}, D={3}, T={0,1,2}: good state, no peelable pair. Only u=0 is adjacent to 3, but {1,2} commutes with {4,5}
because {2,4,5} is stable. No valid choice, sum 0. (58 such configurations on 6 vertices.) Lemma 9.14 needs Lemma 9.13
(every s_i, i>=1, has a peelable pair) to exclude this; the overview does not say so.
Replace by: "This follows from a statement about one step (Lemma 9.9): the weights of the valid choices sum to 3 if both heaps
are empty, and to at least 1 if exactly one heap is empty or if the state has a peelable pair. One of these cases always holds
on a path, because the pair and the vertex put on top in one step form a peelable pair of the next state (Lemma 9.13)."

R2 (required, wrong list). Sec. 3.5, l.658: "all four hypotheses ... enter through the description of induced 4-cycles and the arc
model". Claw-freeness is also used directly in forced closure (Lemma 14.2, Steps 4a, 4b; table of Sec. 17).
Replace by: "... enter through the description of induced 4-cycles, the forced closure (where claw-freeness is also used
directly) and the arc model, ..."

R3 (required, true for one of two cases). Sec. 3.3, "Reduction", l.608-609: "copies of a_1 represent the vertices adjacent to the
whole other clique, and copies of a_2 those adjacent to none". True for G' (p<=q) only. For G'' (p>q) the split clique is B, the
copies are of b_1, b_2, and a_1 represents all of A (Lemma 16.2, Steps 1, 7).
Replace by: "in the first subgraph, copies of a_1 represent the vertices of A adjacent to the whole of B, copies of a_2 those
adjacent to none of it, and copies of b_1 all of B; in the second the roles of A and B are exchanged."

R4 (required, false). Sec. 3.2, l.513: peelable pairs "are the possible last moves". Every last move is a peelable pair, not
conversely: Lemma 9.15 Step 5 speaks of removal sequences that come from no path. Example: vertices 0..5, edges 03,05,14,25,
b=d=2, M = 13 over 04, D = 2 over 5. (13,2) is the only peelable pair of this target; after its removal ({04},{5}) has none,
since 0~5. No path ends at this target. (55 such on 6 vertices.)
Replace by: "The last move of a path is always one of these pairs, and there are at most three of them (Lemma 9.7)."

R5 (required, imprecise). Sec. 3.2, l.506: "Targets and starts also carry the weight of the lowest pair piece." The weight is that
of the sink of M (Lemma 9.11), which may be a big piece of weight 3; pairs all have weight 1. A start with b<=d has weight 1 and
no such piece (Def. 9.10).
Replace by: "(A target also carries the weight of the lowest piece of M, which is 3 for a big piece and 1 for a pair; a start
carries the weight of the lowest piece of its base if b>d, and 1 otherwise. This weight is the same at both ends of a path, and we
ignore it here.)"

R6 (required, ambiguous/wrong reading). Sec. 3.3, l.590: "an edge between their one-element classes". The classes V_s, V_t need not
have one element; their TRACES have one element.
Replace by: "or if there is an edge between the classes with traces {s} and {t}" (and "Join two elements s,t of S").

R7 (required, missing factor). Sec. 3.2, l.478: "Proposition 7.5 expresses the coefficients of the logarithm as sums over
connected heaps". It expresses b times the coefficient of t^b z^S.
Replace by: "expresses b times the coefficient of t^b in minus the logarithm as a sum over connected heaps of total weight b, each
counted with the weight of its lowest piece". Also "supports", "weight", "degree" of a piece/heap are used in Sec. 3.2 without
explanation: add "each piece has a support, a set of vertices, and a weight, which is 1 for vertices and pairs; the degree of a
heap is the sum of the weights".

R8 (minor). Sec. 3 opening, l.423-424: "Precise definitions are in Section 5". Blow-ups, homogeneous pairs, heaps, triples,
peelable pairs are defined in Parts A and B. Replace by "The basic definitions are in Section 5, the others in Parts A and B".
R9 (minor). Sec. 1 Method, l.151-153: blow-ups may delete vertices, and the induction works only for the stronger statement on all
blow-ups. Replace by "... by replacing vertices by cliques, possibly empty (Lemma 16.2). An induction on the number of vertices of
the graph before replacement, for the stronger statement of Theorem 12.4, ends at proper circular arc graphs."
Same in Results, l.108: "by replacing vertices by cliques (possibly empty)".
R10 (minor). Sec. 1 Method, l.135: "coefficient of a square-free monomial in the ring" -> "... in an element of the ring".
R11 (minor). Sec. 3.2 uses E, K both for polynomials in r (displayed formula) and for the numbers [z^V]phi(E), [z^V]phi(K) ("E>=K",
"E=8", "K=1"). Add: "we also write E and K for the coefficients of z^V in phi(E) and phi(K)".

All other mathematical sentences of Sec. 3 and of "Results"/"Method" were matched with their statements and agree:
Lemmas 6.3-6.7, 7.8, 8.3, 8.4, 8.6-8.9, 8.11, 9.7, 9.11, 9.13-9.16, 12.6, 13.1, 14.1, 14.2, 15.3-15.7, 16.1, 16.2, 18.1.

## 2. Numbers (chk.py, computed from Definitions 5.3, 5.4, 6.2, 8.1, 12.1, 12.2) - all confirmed
- claw: e211-2e22+5e31+4e4; net: c33=-6; claw c22=-2.
- Example 3.1: X=e221+7e32+3e41+5e5; only triple 135; three valid splits of weight 1; divisions v=1:{24,35}, v=5:{13,24},
  v=3:{14,25},{15,24}; v=2:{14,35} and v=4:{13,25} commute; E=8, K=1, c32=7.
- Example 3.2: connected, claw-free, net-free, alpha=4; pair crossing and homogeneous; c44 = 48, 32, 64; X=(X_G0+X_G2)/2 for ALL
  coefficients; alpha(G0)=3; G2 disconnected; G-b2 has 7 vertices, connected, alpha=4; G0, G2 are blow-ups of it.
- Sec. 3.5: c221(K_{1,4})=-3; extended net c43=-2, alpha=4, claw-free, contains the net.
- Example 17.3: H has 7 vertices, 12 edges, alpha=3, claw-free, net-free, no induced C4, no crossing homogeneous pair, e-positive,
  contains C5. 4K_1: X=e1^4. Section 2: C7 has alpha=3, claw-free, net-free.

## 3. Table of Sec. 3.4
All labels resolve to the statements described. One dependency is missing: A5 also uses A3, because Prop. 8.11 Step 3 quotes the
additivity of the logarithm from the proof of Lemma 7.8, Step 2. Change A5 to "A1-A4", or move that remark to Section 7.
Rows "C1, C2" belong to Part B while "Part C" is the formalization: rename to M1, M2 (minor).

## 4. Hypotheses paragraph
R2 above. Everything else agrees with Sections 11 and 17 and the examples. Nit: Section 11 says "the step that fails", not
"the first step that fails", for claw and net; Lemma 6.3(b),(c) already fails there. Say "a step that fails".

## 5. Consistency, wording, typesetting
C1 Theorem A, Theorem B and the main theorem agree in abstract, Sec. 1, Sec. 4, Theorems 6.1, 12.4, 18.2, Sec. 19 (12.4 is stronger, as stated).
C2 (required) l.2039 "the Theorem B of the front matter" -> "it contains Theorem 4.3 as the case mu=1".
C3 (required) Remark 5.6: the formal "statement of Theorem 21" (pca_epositive) has no trace hypothesis, so it is not Theorem 21
   alone; Sec. 2.3 says it corresponds to Lemma 6 and Theorem 21 together. Write "Its statement that every proper circular arc
   graph is e-positive uses ...". Sec. 19.2 names another theorem, pca_graph_epositive_infinite; say how the two are related.
C4 (required) Sec. 19.4, l.3132-3142, "Two sentences of the text were repaired in the present version": version history, repeated
   in Sec. 20 "Errors found". Delete here or move to Sec. 20.
C5 (required) Source comments are public in an arXiv source: "NOTE TO DIRECTOR", "NEEDS-REF", "CI-RESULT: to be filled",
   "OWNER: confirm", "referee version", and all SOURCES blocks with internal paths. Strip them.
C6 (required) Empty \author{} and empty "Acknowledgements" heading (p. 69); "available from the author" with no author named.
C7 (required) Bibliography item [37] (Tom-Vailaya, TV26) is never cited: remove or cite.
C8 (minor) Parts A, B, C are not in the table of contents, but Sec. 1 and 3 refer to them; Sections 11 and 17 have the same title.
   Add \addcontentsline{toc}{part}{...}; titles "Where the hypotheses are used in Part A / Part B".
C9 (minor) Used before definition: alpha(G) and "crossing homogeneous pair", "dominating" (Sec. 2.4, before 3.3); the non-adjacency
   sign (Sec. 3.3). "Trace" is a graph construction in Sec. 2.3 and a set of vertices in Sec. 3.3. The graph F of Sec. 2.4 is
   the G of Example 3.2: cross-refer.
C10 (minor) "3-sun" (Sec. 2.1) is a name of the net, while "sun" (Def. 6.2) is a configuration in the complement. Add in Def. 6.2:
   "a sun in B is an induced net in G".
C11 (minor) Letter clashes: s_i = stable-set sums and states s_i (both Section 9); H = heap and bipartite graph (Section 8);
   B = complement and clique (announced in Sec. 3.3, not in Part B: add a line in Section 12); phi/varphi in Sec. 3;
   m = min(b,d), alpha(G), m_lambda, m_j.
C12 (minor) "What the present text adds" (l.348) -> "What this paper adds". Mixed spelling formalisation/formalization.
C13 (typesetting) Overfull: the line "theorem fhm ..." p. 62 (9pt), the Mathlib commit p. 63 (5pt). Table of Sec. 19.4 (p. 65):
   rows run together; add \addlinespace. PDF title/author metadata empty. No unresolved references; abstract, contents,
   other tables, verbatim blocks and bibliography render correctly.

Not checked: quotations from and claims about other papers; repository figures in Sections 19-20.
