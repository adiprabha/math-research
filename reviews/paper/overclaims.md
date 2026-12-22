<!-- Director's header (22 Dec 2026, 17:0x UTC). Report of a fresh agent (Opus) on the DRAFT paper assembled at 16:56 UTC
     (before the corrections it lists were applied; line numbers refer to that draft, not to manuscript/fhm-paper.tex).
     Copied unchanged below. What was done with each item: reviews/paper/RESPONSE.md. -->

# Over-claim review of fhm-paper.tex (r1)

Scope: title, abstract, Section 1, "What is new here", Part C. Parts A and B not reviewed. Line numbers: fhm-paper.tex.
Paths are relative to /home/user/math-research unless they begin with "l.". Numbers were compared with the filed logs; nothing was
rebuilt or re-run.

Verdict: no false claim about what is proved, and no CI outcome is stated. The items below need a change. The most
serious are about provenance (U1), what the reviews are worth (U2, U3, O1) and the limits of the priority search (U4).

## 1. Over-claims

**O1. "not checked line by line by a human" suggests that a looser human check took place.** Three places:
- abstract: "have not been checked line by line by a human";
- l. 126 ff.: "no human has checked them line by line";
- l. 3317: "no human has read the written proofs line by line, and none has read the Lean development".

Records: verification-report.tex sec. 0 "No human has checked any part of the manuscript"; sec. 2 "No human has read the manuscript or
any report"; STATE.md "not read by any human". (Only BRIEF.md uses "line by line".)
- Abstract: "The written proofs, the Lean development and their reviews were produced by AI systems. The project records show no check of any of them by a human."
- Section 1 and l. 3317: "As far as the project records show, no human has read or checked the written proofs or the Lean development."

**O2. l. 3250-3252: "nothing was reported against the unmodified copies."** One of the two reviews reported a table defect
(reviews/check3/round1-doc2.md, Class (B) item 1; verification report sec. 5 "one table remark").
Correct: "no error in a proof was reported in the unmodified copies; one reviewer noted an incomplete table entry." See also U2.

**O3. l. 3269: "The structural statements of Part B: all connected ... at most 15 vertices."** Too broad. The extension covers the C4 lemma, forced
closure, the arc-model lemmas, the structure theorem and reduction (a)-(d) only (LOG 08:07; reviews/check2/partB-extension.md). The blow-up lemma,
reduction (e) and the recursion of Theorem B were only sampled (verification report sec. 2). Name the covered statements and add:
"The blow-up lemma, part (e) of the reduction lemma and the recursion of Theorem B were tested on samples only."
Also missing: the checker is the earlier program with tests added, so an error of interpretation would carry over.

**O4. l. 3284: the review of version 3.** "covered the passages of version 3 that had been repaired or changed, without being told which they were, and reported no error."
Record (reviews/check8-v3-repairs.md header; vr-stage1.tex S4; CHANGES-v3.md items 13, 15):
- the reviewer was given nine passages and was not told that they had been changed;
- the text reviewed predates items 13 and 15;
- it raised four points of incomplete justification (N1-N4), and the additions made in response were not re-reviewed.

Correct: "A further review in a fresh context covered nine passages of version 3, without being told that they had been changed. It found no
mathematical error and noted four places where a justification was missing. The additions then made, and the new subsection on
earlier work, were not reviewed again."

**O5. l. 3089: "It proves the same theorems with the same strategy".** The structure theorem (three equivalent conditions) is formalized in one direction
only, and the C4 alternative is not formalized as stated (the paper's own table; vr-leanfull.tex). Correct: "It proves Theorems A and B and the main theorem
with the same strategy". (`theoremB` in lean/FHM/FHM/B/Assembly.lean does cover all blow-ups.)

**O6. Abstract: "Together these results give the conjecture."** Read alone, this is unconditional. Correct: "Given that theorem, the conjecture follows."
The main title line is also unconditional; the condition is only in the small subtitle, which listings and citations may drop. Version 2's title carried
the condition. Suggest one line: "Claw-free, net-free graphs are e-positive, given that proper circular arc graphs are".

**O7. l. 3067: "#print axioms then reports no axioms at all".** Stated as an observed fact, but no log of that output is filed. It rests on the audit
report alone (vr-stage1.tex errata; the paper's own source comment says so). The rejection by nanoda is logged (nanoda-bad.log).
Add: "according to the audit report; this output was not logged".

**O8. l. 3079: "All checks listed here were made ... on one machine, by automated agents."** The list includes the outside audit, whose origin and
machine are unknown. Say "All checks listed here, except the outside audit, ...".

## 2. Errors of fact

- **E1.** l. 3284 "about 15 minutes". Record: "about 16:36-16:55 UTC", about 19 minutes (reviews/check8-v3-repairs.md).
- **E2.** Lists of works not seen. R3-verified-citations.md, "Not verifiable here" and Group 2, name Stanley 1995 and 1998, EC2, Macdonald, Viennot, Greene-Zaslavsky,
  Chudnovsky-Seymour III and Stanley-Stembridge 1993. l. 3327 omits EC2 and Stanley-Stembridge; "What is new" omits Stanley-Stembridge,
  which Section 2 cites. (vr-stage1.tex S7 counts 6; it also omits these two.)
- **E3.** Stale source comments: l. 3383 "version 3: no review file in reviews/" contradicts reviews/check8-v3-repairs.md and the paper's own text.

Numbers that match the records: 18 modules / 5,010 lines; 1,208 generated lines; 22 / 3,803; 59; 36 / 10,479 (local clone); 14 components; 8,965 and 9,003 jobs;
55 hashes; 31,931 and 55,089 declarations; 77 modules; ten recompiled Mathlib modules; Lean 4.34.0 and both commits; 5,693,496 graphs;
times 01:16, 04:48, 04:58, 05:33, 05:41, 06:12-06:36, 07:10, 08:05. The verbatim Lean blocks agree with Statement.lean and FHMFinal.lean.

## 3. Unsupported

- **S1.** l. 3353 "The materials are available from the author." No record; the author field is blank and the source has "OWNER: confirm". The sentence before it says the
  repository is private. Remove it until the owner confirms. A reader cannot now check any of the cited files; say so.

## 4. Under-disclosure

**U1. The starting archive is described too narrowly (l. 3222-3225).** The paper says it contained the averaging identity and the two-part reduction. It also
contained (kit/Structural-Route.md, kit/Claude-FHM-Prompt.md sec. 5):
- the plan of Part B: exclude crossings of homogeneous pairs by averaging, show that independence number at least 4 then forces a proper circular arc
  graph, and apply Vailaya's Theorem 21 (secs. 1, 3-5, 7);
- the rebuilding of the averaged graphs from fewer representatives by true twins (sec. 1);
- a sketch of the forced-closure step, from a crossing to a homogeneous pair through a component of incomparable rows (sec. 2);
- the suggestion to use unique-sink orientations and heaps for the two-part coefficients (prompt secs. 3, 5B);
- pointers to Guay-Paquet, Crew et al. and Nobili-Sassano.

It called these unverified. The log says the first workers were blind to it, and lemmas/L8.md says the kit's bridge was superseded by a different argument.
Proposed: "It already contained the averaging identity, the reduction to two-part coefficients, and an unverified plan for independence number at
least four: averaging over homogeneous pairs, a sketch of the closure step, and the use of Vailaya's theorem. It also suggested heaps. According to the log, the agents that
wrote the first proofs were not shown it. The structural argument given here differs from the one sketched there."
"What is new" should point to this: it now says only that no earlier derivation from proper circular arc graphs is known.

**U2. The reviewers missed a faulty sentence that was in front of them.** Both reviews of the unmodified copies say they re-derived the reduction lemma step by step
and found no gap (round1-doc2.md, round2-m3.md). The dedicated Part B review lists "connectedness via theta" as following, "No repair is required"
(check7-theoremB.md). The outside referee later found that sentence wrong. So the unmodified copies were not clean, and the calibration produced misses as well as catches.
The paper reports these facts in separate places (l. 3250, l. 3309) and does not connect them. Add to the calibration paragraph: "The unmodified copies
contained the two faulty sentences that the outside report later identified. Neither reviewer of these copies reported them."
(Basis: CHANGES-partB-v2.md and LOG 05:28, 05:33 say no proof step changed from version 1 to 2; I did not open version 1.)

**U3. How thin the review of the complete text was.** Only two blind reviews covered the complete manuscript without a planted error, each of a few minutes,
both on version 1. Six of the ten calibration reviews ran no computation (verification report sec. 5). l. 3278 "All parts ... were read by AI reviewers" should say this.

**U4. The priority search (l. 391 ff.).** The reader is not told:
- that the search was supplied by the owner and that its author is unknown (said only in Part C, not here);
- that it left the closest earlier structure theory (Chudnovsky-Seymour via King-Reed; Hermelin et al.; Oriolo et al.) out of its findings
  (R3-outside-search-check.md secs. 0 and 4; vr-stage1.tex S6, "Omission found").

"confirmed, with minor corrections" is therefore too favourable. Add: "It did not list the closest earlier structure theory, which was found when it was checked."
The project's own searches (LOG 01:17, 02:05-02:36, 07:11) are not mentioned here.

**U5. A void negative control.** The audit's control "HasInduced without injectivity" failed only through syntax errors (neg3.log; vr-stage1.tex errata).
The paper silently leaves it out. Add one sentence. Also, for the control with edge 25 deleted, two sanity lemmas had to be changed before the proof
itself failed (lean-fhm-audit.md).

**U6. Second kernel: one run.** The nanoda run on FHM.fhm was made once, by the auditing agent; the director read the log (LOG 07:11).
The later additions about IsExpansion, C8 and P7 were checked by the first kernel only (statement-audit-check.md, Limits). Not stated.

**U7. The census to 14 vertices (l. 3274).** The agent that ran it was stopped before writing a report. The result was read off its logs, and its code was not
reviewed (memos/cex/README.md). At 14 vertices the second method ran on every 300th graph only.

**U8. The referee's test programs (l. 3319).** The project did not review what they cover (vr-stage1.tex S2). Add this after "gave identical output".

**U9. Working time (l. 3218).** The sixteen hours include two gaps with no logged work, 02:40-04:48 and about 08:07-16:14. Logged work is about six hours.

## 5. Inconsistencies within the paper

- **I1.** Proofs produced "with AI systems" (abstract, Section 1) but "by large language model systems" (l. 3199). Use "by" throughout.
- **I2.** The abstract says this of the written proofs only; Section 1 and Part C include the Lean development.
- **I3.** The two lists of works not seen differ (E2).
- **I4.** Internal comments remain in the source: "NOTE TO DIRECTOR", "CI-RESULT: to be filled by the director", "OWNER: confirm",
  "NEEDS-REF", and the SOURCES blocks. arXiv publishes the source. Strip them from the archive.

## Checks requested, with result

- Written result presented as conditional: yes in Section 1, Section 4 and Part C; abstract and title need O6.
- Human verification implied: only through the "line by line" wording (O1).
- "Verified" used merely because an AI reviewer found no gap: no. The word is used once in this sense, in quotation marks and defined (l. 3242).
- Vailaya's preprint: neutral and accurate (Lemma 6 with Theorem 21, preprint, not refereed by this project, formalization not ours).
- CI: no outcome stated. The placeholder at l. 3085 is a comment and does not print.
