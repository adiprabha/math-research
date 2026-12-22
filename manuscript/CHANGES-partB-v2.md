# Change list for manuscript/part-B.tex

Line numbers are those of the edited file (old line number in parentheses). check1 = reviews/check1/partB-hypothesis-audit.md,
check2 = reviews/check2/partB-bruteforce.md, check7 = reviews/check7-theoremB.md.
All attributions "(via X: ...)" use the new macro \hvia{X}{...}.

## 1. line 5 (was line 5)

Answers: tag macros needed for the edits below (check1 F3; check7 remark 3)

Old:
```
\providecommand{\hCONN}{\textbf{[CONN]}}
```
New:
```
\providecommand{\hCONN}{\textbf{[CONN]}}
\providecommand{\hDOM}{\textbf{[DOM]}}
\providecommand{\hMAX}{\textbf{[MAX]}}
\providecommand{\hvia}[2]{(via #1: #2)}
```

## 2. line 32 (was line 29)

Answers: check1 F1, F3 (sentence "marked at each place")

Old:
```
The four hypotheses of Theorem~\ref{B:thm:B} are marked at each place where they are used:
\hCLAW{} (no induced claw), \hNET{} (no induced net), \hALPHA{} ($\alpha(G)\ge4$), \hCONN{} ($G$ is connected).
```
New:
```
The four hypotheses of Theorem~\ref{B:thm:B} are denoted by the tags
\hCLAW{} (no induced claw), \hNET{} (no induced net), \hALPHA{} ($\alpha(G)\ge4$), \hCONN{} ($G$ is connected).
In a proof, a tag standing alone marks a direct use of the hypothesis. Tags in the form ``(via \dots:\ \dots)'' are attached to the
quotation of an earlier statement and name the hypotheses under which that statement was proved; if a step quotes the same statement
several times, they are given once. Where a step uses an earlier step of the same proof, the tags of the earlier step are not repeated.
The tags are collected in Section~\ref{B:sec:hyp}.
```

## 3. line 78 (was line 71)

Answers: check7 wording remark 2

Old:
```
and may have a smaller independence number. The proof is given in
```
New:
```
and may have a smaller independence number. The statement covers all blow-ups of $G$; it contains the Theorem~B of the front matter,
Theorem~\ref{F:thm:B}, as the case $\mu\equiv1$. The proof is given in
```

## 4. line 301 (was line 293)

Answers: check1 F5

Old:
```
Step~4, a contradiction \hALPHA.
```
New:
```
Step~4, a contradiction \hALPHA{} (only $\alpha(G)\ge3$ is needed here).
```

## 5. line 373 (was line 365)

Answers: check1 F3 (uniform form for quoted statements)

Old:
```
By Lemma~\ref{B:lem:C4} it is of type~I
\hCLAW{} \hNET{} \hALPHA{} \hCONN, so
```
New:
```
By Lemma~\ref{B:lem:C4} it is of type~I
\hvia{Lemma~\ref{B:lem:C4}}{\hCLAW{} \hNET{} \hALPHA{} \hCONN}, so
```

## 6. line 392 (was line 384)

Answers: check1 F3

Old:
```
by Lemma~\ref{B:lem:C4} \hCLAW{} \hNET{} \hALPHA{} \hCONN. By (J1) the
```
New:
```
by Lemma~\ref{B:lem:C4} \hvia{Lemma~\ref{B:lem:C4}}{\hCLAW{} \hNET{} \hALPHA{} \hCONN}. By (J1) the
```

## 7. line 452 (was line 444)

Answers: check7 wording remark 3

Old:
```
every induced $C_4$ of $G$ is dominating, and $S$ is a fixed stable set with $|S|=m$.
```
New:
```
every induced $C_4$ of $G$ is dominating, and $S$ is a fixed stable set with $|S|=m$.
In this section \hALPHA{} is also used for $m=|S|\ge4$. Two further tags are used in this section only: \hDOM{} marks the use of the assumption that every
induced $C_4$ of $G$ is dominating, and \hMAX{} marks the use of $|S|=\alpha(G)$ in the form that no stable set of $G$ has more elements than $S$.
```

## 8. line 463 (was line 453)

Answers: check1 table (ii), T1: direct use of |S|>=4; F3; check7 remark 3

Old:
```
$C$ is dominating, so it is of type II (Lemma~\ref{B:lem:C4}) \hCLAW{} \hNET{} \hALPHA{} \hCONN. As
$|S|\ge4$, $S=
```
New:
```
$C$ is dominating \hDOM, so it is of type II by Lemma~\ref{B:lem:C4} \hvia{Lemma~\ref{B:lem:C4}}{\hCLAW{} \hNET{} \hALPHA{} \hCONN}. As
$|S|\ge4$ \hALPHA, $S=
```

## 9. line 487 (was line 477)

Answers: check7 wording remark 3

Old:
```
is a stable set with $m+1$ elements, contrary to $|S|=\alpha(G)$.
```
New:
```
is a stable set with $m+1$ elements, contrary to $|S|=\alpha(G)$ \hMAX.
```

## 10. line 490 (was line 480)

Answers: check7 wording remark 3

Old:
```
is a stable set with $m+1$
elements, a contradiction.
```
New:
```
is a stable set with $m+1$
elements, a contradiction \hMAX.
```

## 11. line 494 (was line 484)

Answers: check1 (iii) item 6 / F3

Old:
```
$s\in S$, contrary to (T1).

\Step{4}
```
New:
```
$s\in S$, contrary to (T1) \hvia{(T1)}{\hCLAW{} \hNET{} \hALPHA{} \hCONN{} \hDOM}.

\Step{4}
```

## 12. line 510 (was line 500)

Answers: check1 (iii) item 6 / F3; check2 finding 2 (linking Step 1)

Old:
```
so by Lemma~\ref{B:lem:classes}(c) $v'\in V_{s'}$, $v''\in V_{s''}$ with $s'\in S'$,
$s''\in S''$, and
```
New:
```
so by Lemma~\ref{B:lem:classes}(c) $v'\in V_{s'}$, $v''\in V_{s''}$ with $s'\in S'$,
$s''\in S''$ \hvia{Lemma~\ref{B:lem:classes}(a),(c)}{\hCLAW{} \hMAX}, and
```

## 13. line 526 (was line 516)

Answers: check1 (iii) item 6 / F3; check2 finding 2 (linking Step 4)

Old:
```
are disjoint, contrary to Lemma~\ref{B:lem:classes}(c). If $p_k$
```
New:
```
are disjoint, contrary to Lemma~\ref{B:lem:classes}(c) \hvia{Lemma~\ref{B:lem:classes}(c)}{\hCLAW{} \hMAX}. If $p_k$
```

## 14. line 541 (was line 531)

Answers: check1 (iii) item 1; (vi) linking lemma

Old:
```
all degrees at most $2$ is a path or a cycle.
```
New:
```
all degrees at most $2$ is a path or a cycle; here $L$ has $m\ge4$ vertices \hALPHA{} (only $m\ge3$ is needed).
```

## 15. line 544 (was line 534)

Answers: check1 table (ii), arrangement; F3

Old:
```
along the path or cycle $L$, and read the indices modulo $m$. Then
```
New:
```
along the path or cycle $L$ \hvia{Lemma~\ref{B:lem:linking}}{\hCLAW{} \hNET{} \hALPHA{} \hCONN{} \hMAX}, and read the indices modulo $m$. Then
```

## 16. line 553 (was line 543)

Answers: check1 F5

Old:
```
the pairs $\{i,i+1\}$ are pairwise distinct \hALPHA. A
```
New:
```
the pairs $\{i,i+1\}$ are pairwise distinct \hALPHA{} (only $m\ge3$ is needed). A
```

## 17. line 554 (was line 544)

Answers: check1 table (ii), arrangement; check2 finding 2

Old:
```
cliques $K_1,\dots,K_{2m}$, some of which may be empty.
```
New:
```
cliques $K_1,\dots,K_{2m}$, some of which may be empty \hvia{Lemma~\ref{B:lem:classes}}{\hCLAW{} \hNET{} \hALPHA{} \hCONN{} \hDOM{} \hMAX}.
```

## 18. line 559 (was line 549)

Answers: check1 (iii) item 6 / F3; check2 finding 2 (distance bound)

Old:
```
$w\in V_j$ by Lemma~\ref{B:lem:classes}(c), $s_i$ and
```
New:
```
$w\in V_j$ by Lemma~\ref{B:lem:classes}(c) \hvia{Lemma~\ref{B:lem:classes}(c)}{\hCLAW{} \hMAX}, $s_i$ and
```

## 19. line 563 (was line 553)

Answers: check1 F5

Old:
```
Since $2m\ge8$ \hALPHA, the
```
New:
```
Since $2m\ge8$ \hALPHA{} (only $m\ge3$ is needed), the
```

## 20. line 588 (was line 578)

Answers: check1 table (ii), compare preamble; F3

Old:
```
Then $u\sim v$ by Lemma~\ref{B:lem:classes}(b).
```
New:
```
Then $u\sim v$ by Lemma~\ref{B:lem:classes}(b) \hvia{Lemma~\ref{B:lem:classes}(b)}{\hCLAW{} \hNET{} \hALPHA{} \hCONN{} \hDOM{} \hMAX}.
```

## 21. line 591 (was line 581)

Answers: check1 table (ii), compare 1; F3

Old:
```
By \eqref{B:eq:dist}, $d+d'$ is
congruent to one of $-2,\dots,2$ modulo $2m$, and
```
New:
```
By \eqref{B:eq:dist}, $d+d'$ is
congruent to one of $-2,\dots,2$ modulo $2m$ \hvia{\eqref{B:eq:dist}}{\hCLAW{} \hNET{} \hALPHA{} \hCONN{} \hMAX}, and
```

## 22. line 598 (was line 588)

Answers: check1 (iii) item 2

Old:
```
because $s_{i-1},s_i,s_{i+1}$ are distinct; and
```
New:
```
because $s_{i-1},s_i,s_{i+1}$ are distinct \hALPHA{} (only $m\ge3$ is needed); and
```

## 23. line 602 (was line 592)

Answers: check1 (iii) items 2, 6

Old:
```
$s_{i+2}$ is not one of them and has no neighbour among them, contrary to (T2).

\Step{2}
```
New:
```
$s_{i+2}$ is not one of them \hALPHA{} (only $m\ge3$ is needed) and has no neighbour among them, contrary to (T2) \hvia{(T2)}{\hCLAW{} \hNET{} \hCONN}.

\Step{2}
```

## 24. line 608 (was line 598)

Answers: check1 F3 (formula quoted without tags)

Old:
```
and in $\{s_i,s_{i+1},s_{i+2}\}$ if $K_c=W_{i,i+1}$. Since
```
New:
```
and in $\{s_i,s_{i+1},s_{i+2}\}$ if $K_c=W_{i,i+1}$ \hvia{\eqref{B:eq:outin}}{\hCLAW{} \hNET{} \hALPHA{} \hCONN{} \hMAX}. Since
```

## 25. line 608 (was line 598)

Answers: check1 (iii) item 6 / F3

Old:
```
has no neighbour in $C$, contrary to (T1).
```
New:
```
has no neighbour in $C$, contrary to (T1) \hvia{(T1)}{\hCLAW{} \hNET{} \hALPHA{} \hCONN{} \hDOM}.
```

## 26. line 610 (was line 600)

Answers: check1 table (ii), compare 2; F3

Old:
```
Since classes are cliques, $w$ and
```
New:
```
Since classes are cliques \hvia{Lemma~\ref{B:lem:classes}(b)}{\hCLAW{} \hNET{} \hALPHA{} \hCONN{} \hDOM{} \hMAX}, $w$ and
```

## 27. line 615 (was line 605)

Answers: check1 (iii) items 3, 6

Old:
```
so $s_{i+2}$ is not one of them and has no neighbour among them, contrary to (T2).

If $K_c
```
New:
```
so $s_{i+2}$ is not one of them \hALPHA{} (only $m\ge3$ is needed) and has no neighbour among them, contrary to (T2) \hvia{(T2)}{\hCLAW{} \hNET{} \hCONN}.

If $K_c
```

## 28. line 618 (was line 608)

Answers: check1 (iii) item 3

Old:
```
since $s_i,s_{i+1},s_{i+2}$ are distinct; and
```
New:
```
since $s_i,s_{i+1},s_{i+2}$ are distinct \hALPHA{} (only $m\ge3$ is needed); and
```

## 29. line 630 (was line 620)

Answers: check1 (iii) table omissions (cyclic order)

Old:
```
the relation $\preceq$ is a total preorder on each class. So
```
New:
```
the relation $\preceq$ is a total preorder on each class \hvia{Lemma~\ref{B:lem:compare}}{\hCLAW{} \hNET{} \hALPHA{} \hCONN{} \hDOM{} \hMAX}. So
```

## 30. line 633 (was line 623)

Answers: check1 (iii) table omissions (cyclic order)

Old:
```
block of $n$ consecutive integers $kn+1,\dots,kn+n$, so
```
New:
```
block of $n$ consecutive integers $kn+1,\dots,kn+n$, so \hvia{Lemma~\ref{B:lem:classes}(b)}{\hCLAW{} \hNET{} \hALPHA{} \hCONN{} \hDOM{} \hMAX}
```

## 31. line 638 (was line 628)

Answers: check1 (iii) item 5

Old:
```
\gamma(i)+2m\geq \gamma(i)+8$. Also
```
New:
```
\gamma(i)+2m\geq \gamma(i)+8$ \hALPHA{} (only $m\ge2$ is needed). Also
```

## 32. line 648 (was line 638)

Answers: check1 (iii) table omissions (edges 2)

Old:
```
one of $w\in\Nout(v)$, $v\in\Nout(w)$ holds. Let
```
New:
```
one of $w\in\Nout(v)$, $v\in\Nout(w)$ holds \hvia{\eqref{B:eq:dist}}{\hCLAW{} \hNET{} \hALPHA{} \hCONN{} \hMAX}. Let
```

## 33. line 658 (was line 648)

Answers: check1 (iii) table omissions (interval 1)

Old:
```
By \eqref{B:eq:order} $v_i\sim v_t$ and $v_i\preceq v_t$. If
```
New:
```
By \eqref{B:eq:order} $v_i\sim v_t$ and $v_i\preceq v_t$ \hvia{\eqref{B:eq:order}}{\hCLAW{} \hNET{} \hALPHA{} \hCONN{} \hDOM{} \hMAX}. If
```

## 34. line 660 (was line 650)

Answers: check1 (iii) table omissions (interval 2)

Old:
```
By \eqref{B:eq:order} $v_t\sim v_j$ and $v_t\preceq v_j$. So
```
New:
```
By \eqref{B:eq:order} $v_t\sim v_j$ and $v_t\preceq v_j$ \hvia{\eqref{B:eq:order}}{\hCLAW{} \hNET{} \hALPHA{} \hCONN{} \hDOM{} \hMAX}. So
```

## 35. line 666 (was line 656)

Answers: check1 (iii) item 6 / F3

Old:
```
containing $s_a\in S$, contrary to (T1). If
```
New:
```
containing $s_a\in S$, contrary to (T1) \hvia{(T1)}{\hCLAW{} \hNET{} \hALPHA{} \hCONN{} \hDOM}. If
```

## 36. line 667 (was line 657)

Answers: check1 (iii) items 4, 6

Old:
```
so $s_{a+2}$ is not one of them and has no neighbour among them,
contrary to (T2). So
```
New:
```
so $s_{a+2}$ is not one of them \hALPHA{} (only $m\ge3$ is needed) and has no neighbour among them,
contrary to (T2) \hvia{(T2)}{\hCLAW{} \hNET{} \hCONN}. So
```

## 37. line 672 (was line 662)

Answers: check1 (iii) item 4

Old:
```
The elements $s_a,s_{a+1},s_{a+2}$ are distinct.
```
New:
```
The elements $s_a,s_{a+1},s_{a+2}$ are distinct \hALPHA{} (only $m\ge3$ is needed).
```

## 38. line 689 (was line 679)

Answers: check1 (iii) table omissions (prop 1)

Old:
```
and Lemma~\ref{B:lem:interval} gives $i\to j$ (if
```
New:
```
and Lemma~\ref{B:lem:interval} gives $i\to j$ \hvia{Lemma~\ref{B:lem:interval}}{\hCLAW{} \hNET{} \hALPHA{} \hCONN{} \hDOM{} \hMAX} (if
```

## 39. line 710 (was line 700)

Answers: check1 (iii) table omissions (prop 5)

Old:
```
Lemma~\ref{B:lem:edges} this holds if and only if $v\sim w$.
```
New:
```
Lemma~\ref{B:lem:edges} this holds if and only if $v\sim w$ \hvia{Lemma~\ref{B:lem:edges}}{\hCLAW{} \hNET{} \hALPHA{} \hCONN{} \hDOM{} \hMAX}.
```

## 40. line 731 (was line 721)

Answers: check1 F3

Old:
```
so (b) fails \hCLAW{} \hNET{} \hALPHA{} \hCONN.
```
New:
```
so (b) fails \hvia{Lemma~\ref{B:lem:closure}}{\hCLAW{} \hNET{} \hALPHA{} \hCONN}.
```

## 41. line 733 (was line 723)

Answers: check1 F3

Old:
```
This is Proposition~\ref{B:prop:arc} \hCLAW{} \hNET{} \hALPHA{} \hCONN.
```
New:
```
This is Proposition~\ref{B:prop:arc} \hvia{Proposition~\ref{B:prop:arc}}{\hCLAW{} \hNET{} \hALPHA{} \hCONN}.
```

## 42. line 739 (was line 729)

Answers: check1 F3

Old:
```
of type II by Lemma~\ref{B:lem:C4} \hCLAW{} \hNET{} \hALPHA{} \hCONN, and there is
```
New:
```
of type II by Lemma~\ref{B:lem:C4} \hvia{Lemma~\ref{B:lem:C4}}{\hCLAW{} \hNET{} \hALPHA{} \hCONN}, and there is
```

## 43. line 806 (was line 796)

Answers: check1 F3

Old:
```
with a crossing $(a_1,a_2,b_1,b_2)$ \hCLAW{} \hNET{} \hALPHA{} \hCONN. Let
```
New:
```
with a crossing $(a_1,a_2,b_1,b_2)$ \hvia{Theorem~\ref{B:thm:structure}}{\hCLAW{} \hNET{} \hALPHA{} \hCONN}. Let
```

## 44. line 807 (was line 797)

Answers: check1 F3

Old:
```
and have fewer than $N$ vertices \hCLAW{} \hNET{} \hALPHA{} \hCONN. Let
```
New:
```
and have fewer than $N$ vertices \hvia{Lemma~\ref{B:lem:reduction}(b),(c),(d)}{\hCLAW{} \hNET{} \hALPHA{} \hCONN}. Let
```

## 45. line 819 (was line 809)

Answers: check1 F1, F2, (iii) table omissions; check2 finding 2; check7 remark 3

Old:
```
The following table lists the direct uses of the four hypotheses. Steps which only quote an earlier lemma inherit its hypotheses and are listed in the last rows.

\begin{small}
\begin{longtable}{>{\raggedright\arraybackslash}p{0.55\textwidth}cccc}
\toprule
Place & CLAW & NET & $\alpha\ge4$ & CONN\\
\midrule
\endhead
\bottomrule
\endfoot
Lemma~\ref{B:lem:pca-sub}, Lemma~\ref{B:lem:pca-blow}, Theorem~\ref{B:thm:avg} & -- & -- & -- & --\\
Lemma~\ref{B:lem:C4}, Steps 1, 2, 3, 4 & yes & -- & -- & --\\
Lemma~\ref{B:lem:C4}, Step 5 & -- & -- & yes & yes\\
Lemma~\ref{B:lem:C4}, Step 6 & yes & -- & -- & --\\
Lemma~\ref{B:lem:C4}, Step 7a & yes & yes & -- & --\\
Lemma~\ref{B:lem:C4}, Step 7c & yes & yes & -- & yes\\
Lemma~\ref{B:lem:C4}, Step 7d & yes & -- & -- & --\\
Lemma~\ref{B:lem:C4}, Step 7e & yes & -- & yes & --\\
Lemma~\ref{B:lem:C4}, Step 8 & -- & -- & yes & yes\\
Lemma~\ref{B:lem:closure}, Steps 4a, 4b & yes & -- & -- & --\\
Lemma~\ref{B:lem:tools}, (T2) & yes & yes & -- & yes\\
Lemma~\ref{B:lem:classes}, (a) and (c) & yes & -- & -- & --\\
Lemma~\ref{B:lem:linking}, Step 1 & -- & -- & -- & yes\\
Lemma~\ref{B:lem:linking}, Steps 2, 6 & yes & yes & -- & --\\
Lemma~\ref{B:lem:linking}, Step 5 & yes & -- & -- & --\\
Cyclic clique arrangement, separation of $\Nout$ and $\Nin$ & -- & -- & yes & --\\
Lemma~\ref{B:lem:compare}, Step 1 & yes & yes & yes & --\\
Lemma~\ref{B:lem:compare}, Step 2 & -- & yes & yes & --\\
Lemma~\ref{B:lem:interval}, Step 3b & yes & yes & -- & --\\
Lemma~\ref{B:lem:reduction}, (d) & -- & -- & -- & yes\\
\midrule
Quoting Lemma~\ref{B:lem:C4}: Lemma~\ref{B:lem:closure} Steps 1, 3; Lemma~\ref{B:lem:tools} (T1); Theorem~\ref{B:thm:structure} Step 4 & yes & yes & yes & yes\\
Quoting (T1): Lemma~\ref{B:lem:classes}(b) Step 3; Lemma~\ref{B:lem:compare} Step 2; Lemma~\ref{B:lem:interval} Step 3a & yes & yes & yes & yes\\
Quoting (T2): Lemma~\ref{B:lem:compare} Steps 1, 2; Lemma~\ref{B:lem:interval} Step 3a & yes & yes & -- & yes\\
Theorem~\ref{B:thm:structure} Steps 1, 2; Theorem~\ref{B:thm:B} Case 2 & yes & yes & yes & yes\\
\end{longtable}
\end{small}
```
New:
```
The following table collects the tags of the four hypotheses. It has one row for each theorem, lemma and proposition of Part~B, separate rows
for the parts of a lemma whose hypotheses differ, and two rows for the unnumbered paragraphs of Section~\ref{B:sec:arcs} which contain tags. The row of a theorem refers to its proof.
Numbers without the word ``via'' are the steps of the proof with a direct use; ``via'' is followed by the earlier statements or displayed formulas
through whose quotation the hypothesis is inherited. The word ``direct'' marks a direct use in one of the two paragraphs. A dash means that the hypothesis has no tag in the proof.

\begin{footnotesize}
\begin{longtable}{>{\raggedright\arraybackslash}p{0.21\textwidth}>{\raggedright\arraybackslash}p{0.155\textwidth}>{\raggedright\arraybackslash}p{0.155\textwidth}>{\raggedright\arraybackslash}p{0.155\textwidth}>{\raggedright\arraybackslash}p{0.155\textwidth}}
\toprule
Statement & CLAW & NET & $\alpha\ge4$ & CONN\\
\midrule
\endhead
\bottomrule
\endfoot
Lemma~\ref{B:lem:pca-sub} & -- & -- & -- & --\\
Lemma~\ref{B:lem:pca-blow} & -- & -- & -- & --\\
Theorem~\ref{B:thm:avg} & -- & -- & -- & --\\
Lemma~\ref{B:lem:C4} & 1, 2, 3, 4, 6, 7a, 7c, 7d, 7e & 7a, 7c & 5, 7e, 8 & 5, 7c, 8\\
Lemma~\ref{B:lem:closure} & 4a, 4b; via \ref{B:lem:C4} & via \ref{B:lem:C4} & via \ref{B:lem:C4} & via \ref{B:lem:C4}\\
Proposition~\ref{B:prop:arc} & via \ref{B:lem:edges}, \ref{B:lem:interval} & via \ref{B:lem:edges}, \ref{B:lem:interval} & via \ref{B:lem:edges}, \ref{B:lem:interval} & via \ref{B:lem:edges}, \ref{B:lem:interval}\\
Lemma~\ref{B:lem:tools} (T1) & via \ref{B:lem:C4} & via \ref{B:lem:C4} & 1; via \ref{B:lem:C4} & via \ref{B:lem:C4}\\
Lemma~\ref{B:lem:tools} (T2) & 2 & 2 & -- & 2\\
Lemma~\ref{B:lem:classes}(a) & 1 & -- & -- & --\\
Lemma~\ref{B:lem:classes}(b) & via (T1) & via (T1) & via (T1) & via (T1)\\
Lemma~\ref{B:lem:classes}(c) & 4 & -- & -- & --\\
Lemma~\ref{B:lem:linking} & 2, 5, 6; via \ref{B:lem:classes}(a),(c) & 2, 6 & 6 & 1\\
Paragraph ``Cyclic clique arrangement'' & via \ref{B:lem:classes}, \ref{B:lem:linking} & via \ref{B:lem:classes}, \ref{B:lem:linking} & direct; via \ref{B:lem:classes}, \ref{B:lem:linking} & via \ref{B:lem:classes}, \ref{B:lem:linking}\\
Lemma~\ref{B:lem:compare} & 1; via \ref{B:lem:classes}(b), \eqref{B:eq:dist}, \eqref{B:eq:outin}, (T1), (T2) & 1, 2; via \ref{B:lem:classes}(b), \eqref{B:eq:dist}, \eqref{B:eq:outin}, (T1), (T2) & 1, 2; via \ref{B:lem:classes}(b), \eqref{B:eq:dist}, \eqref{B:eq:outin}, (T1) & via \ref{B:lem:classes}(b), \eqref{B:eq:dist}, \eqref{B:eq:outin}, (T1), (T2)\\
Paragraph ``The cyclic order'' & via \ref{B:lem:classes}(b), \ref{B:lem:compare} & via \ref{B:lem:classes}(b), \ref{B:lem:compare} & direct; via \ref{B:lem:classes}(b), \ref{B:lem:compare} & via \ref{B:lem:classes}(b), \ref{B:lem:compare}\\
Lemma~\ref{B:lem:edges} & via \eqref{B:eq:dist} & via \eqref{B:eq:dist} & via \eqref{B:eq:dist} & via \eqref{B:eq:dist}\\
Lemma~\ref{B:lem:interval} & 3b; via \eqref{B:eq:order}, (T1), (T2) & 3b; via \eqref{B:eq:order}, (T1), (T2) & 3a, 3b; via \eqref{B:eq:order}, (T1) & via \eqref{B:eq:order}, (T1), (T2)\\
Theorem~\ref{B:thm:structure} & via \ref{B:lem:C4}, \ref{B:lem:closure}, \ref{B:prop:arc} & via \ref{B:lem:C4}, \ref{B:lem:closure}, \ref{B:prop:arc} & via \ref{B:lem:C4}, \ref{B:lem:closure}, \ref{B:prop:arc} & via \ref{B:lem:C4}, \ref{B:lem:closure}, \ref{B:prop:arc}\\
Lemma~\ref{B:lem:reduction} & -- & -- & -- & 5\\
Theorem~\ref{B:thm:B} & via \ref{B:thm:structure}, \ref{B:lem:reduction} & via \ref{B:thm:structure}, \ref{B:lem:reduction} & via \ref{B:thm:structure}, \ref{B:lem:reduction} & via \ref{B:thm:structure}, \ref{B:lem:reduction}\\
Lemma~\ref{B:lem:mult} & -- & -- & -- & --\\
Theorem~\ref{B:thm:main} & 1; via Theorem~A, \ref{B:thm:B} & 1; via Theorem~A, \ref{B:thm:B} & via \ref{B:thm:B} & via \ref{B:thm:B}\\
\end{longtable}
\end{footnotesize}

The two further tags of Section~\ref{B:sec:arcs}, \hDOM{} (every induced $C_4$ is dominating) and \hMAX{} ($|S|=\alpha(G)$), occur in the following places.

\begin{footnotesize}
\begin{longtable}{>{\raggedright\arraybackslash}p{0.3\textwidth}>{\raggedright\arraybackslash}p{0.3\textwidth}>{\raggedright\arraybackslash}p{0.3\textwidth}}
\toprule
Statement & DOM & MAX\\
\midrule
\endhead
\bottomrule
\endfoot
Lemma~\ref{B:lem:tools} (T1) & 1 & --\\
Lemma~\ref{B:lem:classes}(a) & -- & 1\\
Lemma~\ref{B:lem:classes}(b) & via (T1) & 2\\
Lemma~\ref{B:lem:linking} & -- & via \ref{B:lem:classes}(a),(c)\\
Paragraph ``Cyclic clique arrangement'' & via \ref{B:lem:classes} & via \ref{B:lem:classes}, \ref{B:lem:linking}\\
Lemma~\ref{B:lem:compare} & via \ref{B:lem:classes}(b), (T1) & via \ref{B:lem:classes}(b), \eqref{B:eq:dist}, \eqref{B:eq:outin}\\
Paragraph ``The cyclic order'' & via \ref{B:lem:classes}(b), \ref{B:lem:compare} & via \ref{B:lem:classes}(b), \ref{B:lem:compare}\\
Lemma~\ref{B:lem:edges} & -- & via \eqref{B:eq:dist}\\
Lemma~\ref{B:lem:interval} & via \eqref{B:eq:order}, (T1) & via \eqref{B:eq:order}\\
Proposition~\ref{B:prop:arc} & via \ref{B:lem:edges}, \ref{B:lem:interval} & via \ref{B:lem:edges}, \ref{B:lem:interval}\\
\end{longtable}
\end{footnotesize}

Four comments on the tables.
\begin{itemize}
\item The following steps carry no tag and depend on the hypotheses through earlier steps of the same proof: Steps 7b and 9 of Lemma~\ref{B:lem:C4}; Steps 4c and 5 of Lemma~\ref{B:lem:closure};
Steps 3 and 4 of Lemma~\ref{B:lem:compare}; Steps 2, 3 and 4 of the proof of Proposition~\ref{B:prop:arc}. The proof of Lemma~\ref{B:lem:classes}(c) uses part (a), and with it \hMAX.
\item Lemmas~\ref{B:lem:compare}, \ref{B:lem:edges} and~\ref{B:lem:interval} are formulated in the notation of the paragraphs ``Cyclic clique arrangement'' and ``The cyclic order''. This notation is
available under all the standing assumptions of Section~\ref{B:sec:arcs}. The use of the notation, and of the facts recorded in the running text of the two paragraphs, is not tagged; the quotation of a displayed formula is. For this reason all six tags are given where one of these three lemmas is quoted.
\item The implication (a)$\Rightarrow$(c) of Theorem~\ref{B:thm:structure} (Step~3) uses none of the hypotheses. In Steps~2 and~4 the assumption that every induced $C_4$ is dominating is condition (c).
\item Parts (b) and (c) of Lemma~\ref{B:lem:reduction} hold for every graph $G$ with a crossing homogeneous pair of cliques. In the proof of Theorem~\ref{B:thm:B} they pass \hCLAW, \hNET{} and \hALPHA{} from $G$ on to $G'$ and $G''$. In Step~3 of the
proof of Theorem~\ref{B:thm:main} the hypotheses \hALPHA{} and \hCONN{} are those of the component $G_i$.
\end{itemize}
```

## 46. line 930 (was line 886)

Answers: check7 wording remark 1

Old:
```
These two graphs show that the structure theorem fails, and hence that the reduction in the proof of Theorem~\ref{B:thm:B} cannot be carried out, without \hALPHA{} or without \hCONN. They do
```
New:
```
These two graphs show that the dichotomy on which the proof of Theorem~\ref{B:thm:B} rests, namely that $G$ is a proper circular arc graph or has a crossing homogeneous pair of cliques, fails if the hypothesis $\alpha(G)\ge4$ is omitted ($H$) and fails if connectedness is omitted ($2H$). They do
```

## 47. line 951 (was line 907)

Answers: check1 (iii) table omissions (Main 1)

Old:
```
is an induced subgraph of $G$, so it has no induced claw and no induced net. By Lemma
```
New:
```
is an induced subgraph of $G$, so it has no induced claw and no induced net \hCLAW{} \hNET. By Lemma
```

## 48. line 953 (was line 909)

Answers: check1 (iii) table omissions (Main 2)

Old:
```
So $G_i$ is $e$-positive. This case does not
```
New:
```
So $G_i$ is $e$-positive \hvia{Theorem~A}{\hCLAW{} \hNET}. This case does not
```

## 49. line 955 (was line 911)

Answers: check1 (iii) table omissions (Main 3)

Old:
```
with $\mu\equiv1$ shows that $G_i$ is $e$-positive. This
```
New:
```
with $\mu\equiv1$ shows that $G_i$ is $e$-positive \hvia{Theorem~\ref{B:thm:B}}{\hCLAW{} \hNET{} \hALPHA{} \hCONN}. This
```

# Report items not acted on (or acted on differently)

1. check1 (iii) item 6, closure Step 4c (uses Step 4a), and the table omissions C4 7b, C4 9, closure 4c and 5, compare 3 and 4, prop 2-4: these steps use earlier steps of
   the same proof, not an earlier statement. No tag was added in the text; the introduction states this convention, and the first comment after the tables lists the steps.
2. check1 F4 (the [NET] uses in compare Step 2 and interval Step 3b are redundant given compare Step 1): the reduction is correct, but the text uses the net directly there, so the tags stay. No remark added.
3. check2 finding 1 (T1, classes(b) for W, "(II) iff dominating" and (c)=>(b) need fewer hypotheses): correct, but the text proves them by quoting the C4 lemma or (T1). The tags record the
   proof as written; changing them would require changing the proof.
4. check2 finding 2, linking Step 3: that step does not quote Lemma classes; it uses only the definition of the traces. No tag. (Steps 1 and 4 and the distance bound are tagged.)
5. check1 table (ii), edges Step 2 "classes b": the text does not use that classes are cliques there; only the quotation of the distance formula is tagged. The dependence through the notation is stated in the second comment.
6. check1 table (ii), T1 "maxS": the text uses only |S| >= 4, tagged [ALPHA>=4]; [MAX] is reserved for the use that no stable set is larger than S (classes Steps 1, 2, as in check7).
7. check2 finding 3 (5-wheel, C5 + 2K1): examples left as they are. Both graphs do have the stated properties.
8. check2 finding 4 and check1 section (v), implicit assumptions: no change requested there.
