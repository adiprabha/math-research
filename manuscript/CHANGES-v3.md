# Changes from version 2 to version 3 of manuscript/fhm-proof (22 December 2026)

Source of the changes: the outside referee report filed in `reviews/outside/FHM-referee-report.pdf`
(each item checked against the source before it was changed; see `reviews/outside/referee-report-check.md`),
plus three clarifying sentences suggested by the blind review `reviews/check7-lemma12.5-step2.md`.
No statement of a theorem, lemma or definition was changed. Page numbers of version 2 in brackets.
Numbering of statements is unchanged; version 3 has 49 pages (version 2: 47).

## Repairs of proofs (two)

1. **Lemma 13.2 (reduction lemma), Step 5** [p. 43]. Old text: "So θ maps walks in G to walks (with possible
   repetitions) in G′, and any two vertices of θ(V) = U ∪ {a1, b1} are joined by a walk in G′. Since a2 ∼ a1, G′ is
   connected." The image of a walk is in general not a walk (the edge a2a1 is mapped to the pair (a1, a1)). New
   text: take x, y in U ∪ {a1, b1} (so θ fixes them), a walk from x to y in G, note that consecutive terms of the
   image sequence are equal or adjacent in G, hence (G′ is induced) equal or adjacent in G′, delete every term equal
   to its predecessor to get a walk in G′; then attach a2 by the edge a2a1.
2. **Lemma 6.15 (incoming weight), Step 1** [p. 24]. Old text: "…supports only shrink; it need not be good.
   Peelable pairs are defined for all states, so the next round is defined." The remark "it need not be good" was
   not used and is not accurate. New text: "Whether the new state is good plays no role in this proof: peelable
   pairs are defined for all states, so the next round is defined."

## Other changes (wording, references, layout)

3. **Abstract and [EXT V]** [pp. 1–2]. The external theorem is now cited as Lemma 6 together with Theorem 21 of
   arXiv:2609.33124v3 (Theorem 21 is stated for a graph presented as a trace; Lemma 6 supplies the presentation),
   with a pointer to Definition 3 there.
4. **Conjecture paragraph** [p. 1]. The sentence "The numbering of the journal version was not available to us"
   is replaced by the journal numbering: Conjecture 22 (the statement proved here) and Conjecture 21 (the
   "strongly e-positive" form), p. 17 of Electron. J. Combin. 26(3) (2019), P3.51.
5. **[EXT Sym]** [p. 2]. The sentence "Each of these uses is marked by the tag" was inaccurate. The item now lists
   every place where the tag stands, and the tag was added at four places in Part B that lacked it: the last
   sentence of the proof of Theorem 10.1, the coefficient comparison in the proof of Theorem 9.4 (Section 13),
   Example 14.1 (algebraic independence of e1, e2 in two variables) and Example 14.2 (existence of the
   homomorphism to Q[e3, e4]).
6. **Lemma 2.7, statement and Step 3** [p. 3]. Two formulas that ran into the right margin are now displayed.
7. **Lemma 5.8, (A) and (B), and its proof** [p. 16]. "(out-degrees 2,2,2,0)" and "(out-degrees 2,2,1,1)" listed
   the degrees in sorted order, not at e, f, g, h. Now: "2,2,0,2 at e,f,g,h; as a multiset {2,2,2,0}" and
   "2,1,1,2 at e,f,g,h; as a multiset {2,2,1,1}"; Steps 1–3 of the proof speak of the multiset of out-degrees.
8. **Lemma 6.14, Step 3** [p. 24]. "the sum is 3 = c" / "the sum is at least 1 = c": the sum is now named
   (the sum of 1/k(u) over the valid choices for T1).
9. **Section 7, proof of Theorem A, Step 5** [p. 25]. "If λ has two different parts" → "If λ has exactly two
   parts and λ1 > λ2".
10. **After Example 14.3** [p. 47]. The closing sentence now also treats blow-ups: a blow-up of H is claw-free,
    net-free and has α ≤ 3 (twins argument written out), so Theorem A applies; a blow-up of 2H is a disjoint
    union of two blow-ups of H (Lemma 15.1(b)).
11. **Lemma 12.5, Step 2** [p. 39]. Three clarifying sentences: s_{i+3} is not a vertex of the 4-cycle C; the
    five vertices of the 5-cycle are distinct; the six vertices of the net are distinct.
12. Title block: "(version 3)".
13. **New unnumbered subsection "Earlier work"** (end of Section 1). Credits that were missing in version 2 and
    were found by the citation check `literature/R3-verified-citations.md` and the check of the outside priority
    search `literature/R3-outside-search-check.md`: the averaging identity (Theorem 10.1) is known in substance
    (Guay-Paquet; Crew–Haithcock–Reynes–Spirkl); the plan of Part B is that of Crew et al.; the implication
    "no crossing homogeneous pair ⇒ proper circular arc" is to be compared with a theorem of Chudnovsky–Seymour as
    quoted by King–Reed, and with Hermelin et al., Oriolo–Pietropaoli–Stauffer, Brandstädt–Dragan, Nobili–Sassano.
    No proof uses these results; no statement changed.
14. **Lemma 2.7, Step 3.** A second formula that ran into the margin is displayed (not in the referee's list).
15. Four small additions suggested by the fresh review of version 3 (`reviews/check8-v3-repairs.md`), none changing a
    statement: Lemma 6.14 Step 3 says why the base state is good; Example 14.2 cites Lemma 9.5 (induced subgraphs of
    PCA graphs are PCA) and names Newton's identities; the two hypothesis tables of Section 14 list Lemma 12.3(a)
    in the rows of Lemma 12.5.
16. Front matter, conjecture paragraph: the quotation of Conjecture 4.3 begins with a capital "If", as in the source.
17. [EXT Sym]: the item number "(2.4)" of Macdonald's book, which could not be confirmed, is replaced by "Chapter I,
    Section 2; we have not seen the book and do not give an item number".
18. Stanley's Theorem 2.5 (power-sum expansion, used in two examples only) is now cited "as quoted in" Dahlberg–Foley–
    van Willigenburg, arXiv:1703.05770v3, Lemma 2.3 (front matter and Example 14.2); the original was not seen.
19. Remark on the formal statement of [EXT V]: "Its statement of Theorem 21" → "Its statement that every proper circular
    arc graph is e-positive"; the library theorem from which the repository derives it is named.
20. Section 9, after Theorem 9.4: "it contains the Theorem B of the front matter, Theorem 4.3," → "it contains
    Theorem 4.3".
Items 16–20 come from three fresh reviews of the paper draft (reviews/paper/); none changes a statement or a proof.
