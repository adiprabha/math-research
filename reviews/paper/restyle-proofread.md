# Proofreading report: fhm-paper.tex against fhm-proof.tex
Line numbers: fhm-paper.tex unless "ref". Scripts: work/cmp.py (task 1), work/drops.py (2), work/tags.py (3, 4), work/refs.py (5).

## 1. Mechanical equality: CONFIRMED, nothing else differs in the text
Both proof parts were compared twice: as character strings without white space, and word by word. 6 PROOF-ONLY blocks, 91 via-constructs (16 KEEP, 75 DROP, matching the decision files one for one), 85 standing-tag macros in the same order in both.
Remaining differences: the two section titles (intended); the ref's two comment lines "% Part A: ..." and "% Part B: ..." (absent, invisible); the \part* lines (deleted by the comparison; \emergencystretch follows Part B in both). The \providecommand lines are identical.

## 2. Dropped attributions (75 read in context)
73 are still named in the same sentence. Two lost a part:
- l.1272 (Lemma 8.5, Step 1): "Every vertex of H has degree at least 1 (by Lemma 6.3(b)) and at most 2." Lost: Lemma 6.3(a). The preceding sentence applies "(a),(b)", so it is recoverable, but only half is now cited.
- l.2341 (Lemma 15.4, Step 1): "Their traces are disjoint, so by Lemma 15.3(c) v' in V_{s'}, ..." Lost: part (a) of Lemma 15.3 (ref: "(a),(c)"). (c) alone gives this sentence; (a) is what gives "V is the disjoint union of V' and V''" two sentences earlier, which now has no citation.

## 3. Kept attributions (16)
Fine: 1313, 1515, 1554, 1562, 1740, 2374, 2440.
Awkward: 1272 (above); 1315, 1336, 1349 (inside italic headings); 1616, 1618 (duplicate "By (P1) and (P2) ... (by (P1), (P2))"); 2463 ("so (by Lemma) <display>"); 2637 ("By parts (a)-(d) of that lemma ... (by Lemma 16.2(b),(c),(d))"); 2711 ("Theorem A states ... (by Theorem A)").
Replacement text is in the reply.

## 4. Standing tags
No damage: no space before punctuation in prose, no empty parentheses, no doubled punctuation, no glued words (every tag is followed by punctuation, or by {} and a space), no sentence using a tag as a word. No "table of uses".
"(only ... is needed)" parentheticals:
- 2133 "a contradiction (only alpha(G)>=3 is needed here)" - clear, though alpha>=4 is not named
- 2371 "here L has m>=4 vertices (only m>=3 is needed)" - clear
- 2383 "Since m>=4, the pairs {i,i+1} are pairwise distinct (only m>=3 is needed)" - clear
- 2393 "Since 2m>=8 (only m>=3 is needed), the residues ..." - clear
- 2428 "because s_{i-1},s_i,s_{i+1} are distinct (only m>=3 is needed)" - clear
- 2432, 2445, 2497 "so s_{i+2} [s_{a+2}] is not one of them (only m>=3 is needed) and has no neighbour among them" - understandable, slightly interrupts
- 2448 "since s_i,s_{i+1},s_{i+2} are distinct (only m>=3 is needed)" - clear
- 2468 "gamma(i)+2m >= gamma(i)+8 (only m>=2 is needed)" - clear
- 2502 "The elements s_a,s_{a+1},s_{a+2} are distinct (only m>=3 is needed)." - clear
All concern m>=4, a standing assumption of Section 15, so all can stay.

## 5. Dangling references
No undefined \ref/\eqref, no duplicate label, no undefined \cite, no uncited or duplicate \bibitem.
Text about things the reader cannot see:
- l.2930 "concern hypothesis tags, tables, ..." and l.3131 "The text claimed that every use of a hypothesis was marked": the paper has no such tags.
- l.2920-2936, 3091-3099: versions 1-3 are described, but nowhere is it said that this paper is a further edited form of version 3 with tags removed. That also bears on what the reviews covered.
- l.734 "The preprint cited as (V)": (V) now names a statement.
- l.2667: raw citation "R. P. Stanley, Adv. Math. 111 (1995) ... arXiv:1703.05770v3" though both are in the bibliography. Unchanged from ref.
- l.2921, 3113 "manuscript": about the project's documents, acceptable.

## 6. Statements section
Theorems 4.1-4.3 are identical to the reference. (V) and (Sym) say nothing new and drop no mathematical restriction. Dropped: "Definition 3 there" for PCA graphs; the list of places using (Sym) (each is marked where it occurs); "we have not seen the book" for Macdonald (still disclosed in Sections 2.7 and 20). "The conclusion of Theorem 4.1 is the conjecture" is right up to contraposition, which Section 1 explains.

## 7. Layout (64 pages)
- \paragraph headings print as plain roman, unindented, no space above ("Nobili and Sassano. The paper [28] ...", "Heaps, acyclic orientations and sinks. Heaps were ..."). 20 places; they look like broken text.
- p.26: large vertical gaps around Steps 6 and 7 and the display, because the unbreakable table goes to p.27 and the page is stretched. Smaller gaps on pp.57, 58.
- Title breaks with "GRAPHS" alone on line 2. No author line (deliberate placeholder).
- Contents runs 3 lines onto p.2.
- Two contents entries, 11 and 17, are both "The role of the hypotheses".
- Appendix A table (pp.60-61): rows run together, no space between them.
- p.15 (Remark 5.6): path sticks out about 2.5pt; negligible.
- Theorem A, B and the main theorem each appear three times (Section 1; 4.x; 6.1, 12.4, 18.2). Section 1 cross-references 4.x, but 6.1 and 18.2 do not say they restate 4.2 and 4.1.
- No heading stranded at a page foot, no duplicated entry, no misnumbering seen; verbatim blocks and references fine. Pages were viewed at low resolution, about 16 of them larger.
