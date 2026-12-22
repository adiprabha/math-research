# Provenance of the paper "Chromatic symmetric functions of claw-free, net-free graphs"

This file holds the material on how the work was produced that was taken out of `manuscript/fhm-paper.tex` in paper
version 3 (22 December 2026), on the owner's instruction that the paper discuss the use of AI systems in one place only,
its final section "Use of AI systems". Nothing here was deleted from the repository: the text below is Section 20 and
Appendix B of paper version 2 (commit `1f4c26d`), with unchanged wording (cross-references are printed as numbers and
citations as bibliography keys), followed by the shorter passages that were removed
from other sections. The LaTeX sources of the two sections are kept in `manuscript/paper/removed-v3/`.

How to read the numbers: section, theorem and lemma numbers below are those of paper version 2. Sections 1 to 19 and
Appendix A have the same numbers in version 3. "Section 20" and "Appendix B" mean Parts 1 and 2 of this file. Citation keys
in square brackets, such as [Vailaya26], are the keys of the paper's bibliography.

The text was written from the project's records (`LOG.md`, `reviews/`, `manuscript/verification-report.pdf`) as they stood
at that commit. It says what those records show. In particular, where it says that the records do not name who or what
produced a document, that is a statement about the records, not about the facts.

---

# Part 1. Section 20 of paper version 2

## How this work was produced

The proofs, the project’s own reviews of them, the computations and the formalization in this work were produced by large language model systems. This section says who did what, separates the kinds of checking that were done, and lists what has not been checked. Figures come from the project’s log and reports.

### Division of labour

A human owner chose the problem, set the rules and the phases of the work, and supplied documents from outside the repository. One of these was a starting archive of notes, which the archive itself described as unverified. It already contained the averaging identity for homogeneous pairs of cliques (Theorem 13.1), the reduction to two-part coefficients when the independence number is at most three, and a plan for independence number at least four: remove crossings of homogeneous pairs by averaging, rebuild the averaged graphs from fewer vertices by twins, show that the remaining graphs are proper circular arc graphs, and apply Vailaya’s theorem. It sketched the step from a crossing to a homogeneous pair, suggested acyclic orientations with one sink and heaps for the two-part coefficients, and pointed to the papers of Guay-Paquet, of Crew, Haithcock, Reynes and Spirkl, and of Nobili and Sassano. So the plan of Part B was given at the start. The project treated these notes as hypotheses; according to its records, the structural argument sketched there for the proper circular arc step was replaced by a different one (the proof of Theorem 16.1). The project records do not say who or what wrote that archive.

The records name two AI systems that contributed results; they do not say who or what produced the starting archive and the outside documents. (A third, “Codex”, was assigned a role in the collaboration rules; the records contain no result from it.)

- Anthropic’s Claude models, running as coding agents, did the work in the repository: the proofs given in this paper, the text, the programs, the internal reviews and our part of the Lean development. One agent acted as director and started the others.

- “ChatGPT Astra Pro”, operated by the owner, supplied five drafts, each proposing a full proof conditional on the theorem on proper circular arc graphs, and one report on our proof of Theorem 4.2. The drafts are kept as separate, unverified claims, and no proof in this paper depends on them. Their overall architecture is similar to ours. The project records do not contain the prompts that produced the five drafts, so we cannot say how independent the drafts are of the starting archive.

**The agents that wrote the proofs and the agents that made the project’s own reviews were instances of the same family of AI systems.** Their blind spots may coincide. These reviews are not independent in the sense in which a human referee is independent.

### What was checked, and how

*Machine-checked.* The statement that every finite graph with no induced claw and no induced net is $e$-positive is accepted by the Lean kernel and by a second kernel, nanoda (31,931 declarations, no errors). The proof has no `sorry` and uses only the axioms `propext`, `Classical.choice` and `Quot.sound`. It includes the theorem on proper circular arc graphs through Vailaya’s own formalization, which is not our work. The build was repeated once from a fresh checkout on a machine hosted by GitHub, after a first attempt had ended without a result, probably for lack of memory, in the re-checking step (Appendix A.1). The Lean proofs depart from the written proofs in several places, so they certify the theorems and not each sentence of Parts A and B.

*Computational checks.* These computations use exact arithmetic wherever an identity or an inequality is tested. They support the general statements but do not prove them. Each list of graphs contains one graph from each isomorphism class. Within the stated bounds the coverage is complete unless a reduction is named. “No output saved” means that the figures come from the report of the agent that ran the program; the program is in the repository.

- *Theorem 4.2.* All coefficients were computed directly for all claw-free, net-free graphs with independence number at most 3, connected or not, on at most 10 vertices (28,885 graphs).

- *The weighted insertion* (Section 9). Every pair $(b,d)$, every start, path and target for all graphs of the same class on at most 9 vertices (5,546 graphs). No state on a path in this range has three peelable pairs. Beyond it there are only partial checks, among them: every move of every path, with the local sums but without the comparison with the targets, on all 23,339 graphs with 10 vertices, where again no state has three peelable pairs; a search of all graphs of the class with 9 to 12 vertices, which found no good state with three peelable pairs (1,645,267 graphs at 12 vertices; fewer than 9 vertices cannot carry three peelable pairs); an enumeration of 92,199 labelled local configurations on 12 vertices (three peelable pairs and one further triple, not a whole state) for the local-sum lemma, complete for the model used by the program, which was not reviewed; a sample of 40 graphs on 13 vertices (637 moves that produce a state with three peelable pairs); and the computations of one reviewer on 2,809 graphs with 13 vertices, 27 graphs with 16 vertices and smaller samples at other sizes up to 20 vertices, for which no output was saved.

- *Structural statements of Part B* (the lemma on induced $4$-cycles, the forced closure, the lemmas on the arc model, Theorem 16.1 and parts (a)–(d) of Lemma 16.2), for connected claw-free, net-free graphs with independence number at least 4. From 7 to 11 vertices: all 10,226 graphs, complete. At 12 vertices (44,704 graphs): one starting point of the cyclic numbering only. At 13 and 14 vertices (227,839 and 1,141,044 graphs): complete, with all starting points. At 15 vertices (5,693,496 graphs): one starting point only, and the implication (a)$\Rightarrow$(c) of Theorem 16.1 was not tested, so that (a)$\Rightarrow$(b) was not tested directly either; (c)$\Rightarrow$(a) and (b)$\Leftrightarrow$(c) were. At 16 vertices: a sample of 252,807 graphs, not uniform, with the same two reductions as at 15 vertices. The program for 13 vertices and more is the earlier program with tests added, so an error of interpretation in it would carry over. The lists for 14 and 15 vertices rest on a lemma (a graph of the class with at least 11 vertices has a vertex whose deletion leaves a graph of the class) that is proved in the project’s records and was not reviewed separately.

- *The lemma on blow-ups of proper circular arc graphs* (Lemma 12.6). A sample of 1,500 random arc models with rational end points. No output saved.

- *Part (e) of Lemma 16.2.* All graphs with at most 7 vertices and all their crossings, with multiplicity $1$ and with three random multiplicity vectors each; graphs of the class with 8 to 11 vertices that are not proper circular arc graphs: with multiplicity $1$, all crossings for 8 and 9 vertices and one random crossing for 10 and 11; with random multiplicities of total at most 13, one random crossing each. A sample in the multiplicities and in the crossings. No output saved.

- *The recursion in the proof of Theorem 12.4.* All 2,949 graphs of the class with 8 to 11 vertices that are not proper circular arc graphs, with multiplicity $1$ and with random multiplicities of total at most 13, and with a random crossing at each step; the largest depth reached was 3. A sample in the multiplicities and in the crossings. No output saved, except for a separate run of a reviewer for 8 to 10 vertices.

- *The averaging identity* (Theorem 13.1). All graphs with at most 7 vertices and all homogeneous pairs of cliques $(A,B)$ in them with $|A|\le|B|$, empty sides included (75,581 instances). At 8 vertices only the pairs with $|A|\ge2$ (25,553 instances). No output saved.

- *The conjecture itself.* No negative coefficient for any connected claw-free, net-free graph with independence number at least 3 and at most 14 vertices (18,387,659 graphs on 14 vertices), by one method. A second method was applied to all graphs with at most 12 vertices, to every 40th graph with 13 vertices and to every 300th graph with 14 vertices, and agreed. The agent that ran this census was stopped before it wrote a report; the result was read from its logs, and its program was not reviewed.

*AI-reviewed.* All parts of the written proof were read by AI reviewers in fresh contexts, and none reported a gap in the manuscript. The proof text went through three versions, in which every use of a hypothesis was marked by a tag; the proofs printed here are those of version 3 without the tags, with twelve citations reworded and with four later clarifications, one of them in the statement of Lemma 9.13 (Appendix B). Almost all of these reviews were made on version 1. Only two of them covered the complete text without a planted error, and each of these took a few minutes. A longer review (about 55 minutes) covered the weighted insertion in version 2, and another (12 minutes) covered Step 2 of Lemma 15.5. An AI agent also read the steps of Vailaya’s preprint that lead to the theorem we use and reported no gap; we do not regard this as refereeing.

A further review in a fresh context (about 19 minutes) covered nine passages of version 3, without being told that they had been changed. It found no mathematical error and noted four places where a justification was incomplete. The sentences then added, and the new remarks on earlier work, were not reviewed again.

*Unchecked.* The records contain no blind review of the complete text of version 2 or version 3. The changes from version 1 to version 2 were compared mechanically and concern hypothesis tags, tables, citations and wording. The passages of this paper that were changed after an outside review, four of them in the proof text, were read by AI agents only (Appendix B). The remaining gaps are listed at the end of this section.

### What has not been checked by a human

As far as the project records show, no human has read or checked the written proofs or the Lean development. Four outside documents, namely a referee report on version 2 with a test archive, a priority search, an audit of the Lean statement and a review of an earlier version of this paper, were supplied by the owner, and the records do not say who or what produced them. They are therefore not counted here as human checks. The referee report found no fatal gap and requested corrections. Its 12 test programs were re-run and gave identical output; what these programs cover was not reviewed.

The following points are also open.

- *The external theorem.* Vailaya’s preprint \[Vailaya26\] has not been refereed by this project and, as far as we know, has not yet been published in a journal.

- *The literature search.* MathOverflow, citation indexes (Google Scholar, Semantic Scholar, OpenAlex) and several publisher sites could not be reached from the project’s environment. The originals of the following works were not seen and are known to us only through other sources: \[Stanley98\], \[StanleyEC2\], \[StanleyStembridge93\], \[Macdonald95\], \[Viennot86\], \[GZ83\], \[CS08III\]. Of \[Stanley95\] only the following places were read, on 22 December 2026, in the scanned copy on its author’s web page: Theorem 2.5 on p. 171, Conjecture 5.1 on p. 186, and the example of the net on p. 187 with Fig. 5 on p. 188. The journal versions of \[Hikita25\] and \[Hwang24\] were not seen: their data are taken from the bibliography of \[Vailaya26\], and the two DOIs were only checked to lead to the journals named. An earlier resolution of the conjecture may have been missed.

A reader who wants to test the result should begin with the following items.

1.  *The definitions behind the Lean statement.* No kernel can check that the formal statement is the conjecture. The definitions to read are those of the claw, the net, induced containment, the chromatic symmetric function as a sum over proper colourings, and $e$-positivity. They are in `lean/TheoremA/TheoremA/Statement.lean`; a textbook form is derived in `experiments/lean-full/audit/FinalStatement.lean`.

2.  *The external theorem*, on which the written proof of the main theorem depends.

3.  *The weighted insertion* (Section 9), in particular the steps that involve three peelable pairs. Two cases must be distinguished. A move of a path first produces a state with three peelable pairs at 13 vertices, with $(b,d)=(4,5)$. A move is first made from such a state at 16 vertices, with $(b,d)=(5,6)$; this is the case $p=3$ in Step 7 of the proof of Lemma 9.9. Both thresholds follow from a count of the pieces of a good state $(M,D)$ with three peelable pairs $(e_i,v_i)$ (the heap $M$ has at least four pieces, since the three pairwise commuting pairs $e_i$ alone would be three lowest pieces, so it uses at least eight vertices; the heap $D$ has at least five vertices, since the three pairwise non-adjacent vertices $v_i$ alone would be three lowest pieces, and with only one further vertex this vertex would be adjacent to all three $v_i$ and so the centre of a claw; and a further move needs a triple of three more vertices), and each is attained by an explicit graph; an AI agent checked the count and the two graphs. Both are beyond the range of the complete computation for the insertion, which ends at 9 vertices. The project’s records describe this as the part of Theorem 4.2 least covered by computation.

4.  *Step 2 of Lemma 15.5*, which the outside referee report names as the step it trusts least, although it found no error there.

A record of the process, with the timeline, the rules for reviews, the errors found along the way and the contents of the repository, is given in Appendix B.

---

# Part 2. Appendix B of paper version 2

## Record of the process

This appendix supplements Section 20. Dates and figures come from the project’s log and reports. All times are UTC.

## Timeline

The project files were created on 21 December 2026 (local time of the owner), and the work started on 22 December 2026 at 01:16. Apart from the starting archive and five outside drafts, dated 21 December, everything described here was done on that one day.

- *Round 1* (01:16 to about 02:40). First proofs of Theorems 4.2 and 4.3, first reviews, and two literature searches.

- *Hardening phase* (from 04:48). The proof text was assembled at 04:58 (version 1) and went through seven checks, completed by 06:30; version 2 dates from 05:33. Theorem 4.2 was formalized in Lean by 05:41. Theorem 4.3 and the full statement followed between 06:12 and 06:36 and were audited by 07:10. The computations for Part B were extended until 08:05.

- *Outside documents* (from 16:15). A referee report on version 2 with a test archive, a priority search and an audit of the Lean statement were filed and checked. Version 3 of the proof text, which corrects the defects reported by the referee, was completed at about 17:00. A review of an earlier version of this paper was filed at 18:43; the paper was revised after it.

The interval from the start of the work to version 3 is about sixteen hours. It contains two periods without logged work, from about 02:40 to 04:48 and from about 08:07 to 16:14, so the logged work amounts to about six hours. This is short for a proof of this length, and the reader should take it into account.

## Rules for reviews, and a calibration

The following rules were meant to limit self-confirmation.

- A statement counts as “verified” only after a separate agent, which has not seen the proof being written, has tried to break it and failed. A refutation needs an explicit counterexample or a named gap in a named step.

- Agreement between agents is not verification, and confidence votes are not used.

- Reviewers start with a fresh context and are not shown earlier verdicts. In round 1 they wrote down what a proof would have to establish before opening it.

- The log is append-only and records failed approaches.

The reviewing procedure was calibrated once. Eight copies of the manuscript, each with one planted error, and two unmodified copies were given to ten fresh reviewers in two rounds. All eight errors were found. In the unmodified copies no error in a proof was reported; one reviewer noted an incomplete table entry. This is weak evidence. The unmodified copies contained the two faulty sentences that the outside report later identified (see below), and neither of their reviewers reported them; a separate review of Part B had also passed the step containing the first of them. Six of the ten reviews ran no computation. The planted errors were local slips, each review took between 1.5 and 4 minutes, and in the first round the instructions contained a checklist naming the kinds of slip that had been planted.

## Errors found along the way

- *A gap in the reduction (round 1).* The first version used one smaller graph for all multiplicities. A reviewer found an explicit counterexample to that step. The corrected version uses one of two smaller graphs, depending on which side of the pair is smaller.

- *A gap in the blow-up argument.* An internal note argued that blow-ups of proper circular arc graphs are again of this kind by copying an arc and shifting it. This fails for arcs of length zero and for arcs that meet in one point. Lemma 12.6 contains the repaired proof.

- *False intermediate statements.* Two claims in the internal write-up of Theorem 4.2 were false as written: a counting formula, and a remark following a lemma on heaps. Neither was needed in that form, and both were corrected.

- *Abandoned approaches.* These include the claim that every connected graph in the class with independence number at least 4 is a proper circular arc graph (false, with an 8-vertex example), a rooted cut inequality, a monotonicity statement for two-part coefficients, and an insertion with unit weights.

- *Version 1 to version 2.* The text claimed that every use of a hypothesis was marked, which was false. The initial of a cited author and the number of a cited conjecture were wrong. Three sentences in Part B were imprecise.

- *Version 2 to version 3.* The outside referee report identified two faulty sentences. In Lemma 16.2, Step 5, the image of a walk under the collapsing map was called a walk, although two consecutive vertices of the walk may have the same image; each run of consecutive equal images is now collapsed to one term. In Lemma 9.15, Step 1, an unused remark was inaccurate. An internal reviewer had already reported the second sentence, and it had been left in place. The internal reviews had not reported the first.

- *Version 3 to this paper.* In versions 1 to 3 each use of a hypothesis was marked by a tag in the text, and tables collected the tags. For this paper a program removed the tags, the tables and the passages explaining them. It turned each attribution of the form “(via Lemma X: tags)” into “(by Lemma X)”, or removed it where the same sentence already cited Lemma X. An AI proofreader compared the result with version 3 by program and found no other difference in Section 5 and Parts A and B at that time. It reported two places where one part of a cited lemma was no longer named, and several attributions that read badly. These were then reworded by hand: twelve citations, two theorem headings and two section titles. The rewordings were checked only by comparing the files line by line. Section 4 was shortened, and the proofreader found its three theorems identical to those of version 3. Sections 19 and 20 were divided between the main text and these appendices; the summary in Section 19.3 is new and was not reviewed. Version 3, with all tags, is kept in the repository as `manuscript/fhm-proof.pdf`.

- *Revision of this paper after an outside review.* A review of an earlier version of this paper led to changes in the opening, in Sections 3 and 20 and in these appendices, and to four clarifications in the proof text that change no argument: a remark after Definition 7.4 that “connected” means exactly one sink; the statement of Lemma 9.13, which now names the case of initial segments of paths that its proof already covered, with the two places that cite it; “at least two” for “two” in item (1) for the net in Section 11; and a new name for a vertex in Step 3 of the proof of Lemma 15.7. A program confirmed that Section 5 and Parts A and B differ from the previous version of the paper at these four places only. Three AI agents that had not seen the earlier checks then read the changed passages, one for the mathematics, one against the project’s records and one for the typesetting. They reported no error in a proof or statement. They reported one sentence of Section 3 that had become wrong by the revision, a wrong justification of the thresholds in item (3) of the list in Section 20, and several descriptions of computations that claimed more than the programs do; these were corrected. One more agent checked the corrections; it confirmed the mathematical ones and found four further inaccuracies in descriptions of records, which were corrected and not checked again. Last, Stanley’s article of 1995, which had been cited through other papers, was obtained; its Theorem 2.5 and its example of the net were read and are now cited directly, in Sections 1, 2 and 4 and in Example 17.2. No human has read the revised passages.

- *Process slips.* Several log entries carried estimated times, up to about 12 minutes ahead of the clock, and were corrected by later entries. Up to 14 agents ran at once, more than planned. Each of the four agents that proved the components of Theorem 4.3 in Lean finished within about five minutes. The evidence for those proofs is their acceptance by the kernels, not the agents’ reports.

## Reproducibility

The repository contains the log (`LOG.md`), the statements and their reviews (`lemmas/`, `reviews/`), the programs and their outputs (`experiments/`), the Lean sources (`lean/TheoremA/`, `lean/FHM/`, `lean/FHM/final/`) and a verification report with the commands to repeat each check (`manuscript/verification-report.pdf`). The repository is private at the time of writing, so a reader cannot at present consult these files.

---

# Part 3. Shorter passages removed or reworded in paper version 3

Removed:

1. First-page footnote: "The written proofs, the Lean code of this project and the project's own reviews of both were
   produced by AI systems. As far as the project records show, no human has read or checked the written proofs or the Lean
   development; see Section 20."
2. Section 1, last paragraph of "What has been checked, and how" (the passage is now titled "Formalization"): "The written
   proofs in this paper, the Lean development and the project's own reviews of both were produced by AI systems. As far as
   the records of the project show, no human has read or checked the written proofs or the Lean development. Section 20
   describes how the work was produced and which checks were made. A reader should take the written proofs as not yet
   refereed."
3. Section 2.3, last paragraph: "The acknowledgements of the preprint contain the following statement on the use of AI
   systems: ``During the preparation of this manuscript, the author used Claude Opus 5.0, Opus 5.5, and GPT-6-Sol for
   exploratory discussion, computationally checking conjectures, and improving prose. All arguments presented above were
   independently verified by the author who assumes full responsibility for the mathematics in the paper.'' The
   corresponding statement for the present paper is in Section 20." (The quotation is from arXiv:2609.33124v3.)
4. Section 2.7: "The plan of Part B, including the use of Vailaya's theorem, was moreover contained in notes of unknown
   authorship that were given to the project at its start (Section 20)."
5. Section 2.7: in "A priority search dated 22 December 2026, supplied by the owner of the project and of unknown
   authorship, found …" the words "supplied by the owner of the project and of unknown authorship"; the sentence before it
   began "The project's own searches".
6. Section 19.3: "All of these checks were made by automated agents."
7. Section 1, "Organization of the paper": "Section 20 describes how this work was produced. Two appendices give the
   details of the formal verification and a record of the process."

Reworded in Appendix A (old wording → new wording; every number and every limit is unchanged):

8. Builds: "built … twice, once by the agent directing the work and once by a separate auditing agent … The auditor also
   built" → "built … twice, the second time in a separate audit of the development, called the build audit below … The
   build audit also built"; "according to the audit report" → "according to the report of the build audit".
9. "An outside audit of the statement. A separate document supplied by the project owner examines …" → "An audit of the
   statement. A separate document examines …"; "that the document states" → "that this document states".
10. Limits: "All checks listed here, except the outside audit, whose origin is not on record, were made on one day
    (22 December 2026) by automated agents, on one machine apart from …" → "All checks listed here, except the audit of the
    statement, whose circumstances are not documented, were made on one day (22 December 2026), on one machine apart from
    …"; "made once, by the auditing agent" → "made once, in the build audit".
11. Second machine: "According to the project's log, the same call exhausts the memory of our own machine" → "The same call
    also exhausted the memory of our own machine"; "This run did not use nanoda, and it was started and read by the same
    automated agents." → "This run did not use nanoda. It was not started or evaluated by a second party, so it is a build
    on a second machine and not an independent check."
12. Departures: "a faulty sentence, which an outside report pointed out (Appendix B)" → "a faulty sentence, which has been
    corrected".

13. Part heading before Section 19: "Formalization and provenance" → "Formalization".
14. Section 2.7: "A priority search dated 22 December 2026, supplied by …, found" → "A separate priority search dated
    22 December 2026 found".

Kept in the paper although they stood in Section 20: two limits of the literature search were moved to Section 2.7 (the
journal versions of [Hikita25] and [Hwang24] were not seen; [Stanley95] is cited only for Theorem 2.5, Conjecture 5.1 and
the example of the net).

Also: the word "refereed" was replaced by "verified" in two sentences about Vailaya's preprint (Sections 1 and 19.4), and
the sentence "The repository is private at the time of writing, so a reader cannot at present consult these files"
(Appendix B, in Part 2 above) was represented in paper version 3 by the placeholder "[CODE AVAILABILITY LINK]" in Section 19.3; in version 4 the paper refers
instead to "the accompanying archive [ZENODO DOI]", and from version 5 to the public archive with DOI 10.5281/zenodo.25544627
(Apache 2.0 license), using the file names of that archive. The archive is the directory `release/fhm-lean/` of branch
`claude/release-bundle`; its `.lean` files equal those of `lean/` and `experiments/lean-full/audit/` of this branch except
for one comment in `FHM/FHM/B/Components.lean`. Two Lean proofs that the paper mentions are not in the archive:
`manuscriptPCA_iff` (`experiments/check4/Fidelity.lean`) and the proofs that `C8` and `P7` are the cycle and the path
(`experiments/outside-statement-audit/StatementAuditExtra.lean`). The checks described in the paper were made on the Lean sources of
commit `a49f69021dd3cbd0b444d3400643da72cf5abe94` of this repository, which version 4 no longer names. The bold placeholder
"[AUTHORS: STATE WHAT YOU HAVE READ AND CHECKED]" of version 3 was deleted in version 4 on the owner's instruction.
