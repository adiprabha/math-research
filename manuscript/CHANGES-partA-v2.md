# Change list for manuscript/part-A.tex

64 edits. Line numbers are those of the edited file (old line number in parentheses), at the first changed character.
check1 = reviews/check1/partA-hypothesis-audit.md, check3 = reviews/check3/round1-doc2.md, check6 = reviews/check6-citations.md.
Numbers such as 6.9 in the "Answers" lines are the compiled numbers used by check1. Replaying the list on the old file reproduces the new file exactly.

## 1. line 5 (was line 5)

Answers: macro for the via-attributions (task item 1; check1 D2)

Old:
```
\providecommand{\ALPHA}{\textbf{[ALPHA]}}
```
New:
```
\providecommand{\ALPHA}{\textbf{[ALPHA]}}
\providecommand{\Avia}[2]{(via #1: #2)}
```

## 2. line 25 (was line 24)

Answers: task item 3; check1 D2, D3; check6 items 7-8

Old:
```
Each use of a hypothesis is marked in the text: \CLAW\ marks a use of claw-freeness, \NET\ a use of
net-freeness, and \ALPHA\ a use of $\alpha(G)\le 3$. Section~\ref{A:sec:hyp} collects these uses. Every numbered
statement lists the hypotheses it needs.
```
New:
```
The three hypotheses are denoted by the tags \CLAW\ (no induced claw), \NET\ (no induced net) and \ALPHA\
($\alpha(G)\le3$). In the statements and proofs of Sections~\ref{A:sec:setup}--\ref{A:sec:proof} a tag standing alone marks a direct use of the
hypothesis. Tags in the form ``(via \dots:\ \dots)'' are attached to the quotation of an earlier statement, or of an earlier part of
the same statement, and name the hypotheses that the proof of the quoted part uses, directly or through its own quotations; if a step quotes the
same part several times, they are given once. If a proof or a definition quotes a lemma, proposition or theorem, or a part of one, and the same step contains no such
attribution for it, then no hypothesis is used in the proof of the quoted part. Where a step uses an earlier step of the same proof, the tags of the earlier step are not
repeated. Section~\ref{A:sec:hyp} collects the tags.

The lemmas, propositions and theorems of Sections~\ref{A:sec:setup}, \ref{A:sec:heaps} and~\ref{A:sec:pairs}, as well as Lemma~\ref{A:lem:choose} and
Theorem~\ref{A:thm:EK}, name in their statements those of the three hypotheses under which they are proved. The other definitions and statements that depend on
the hypotheses rely on standing assumptions:
\begin{itemize}
\item in the subsection ``Pair heaps'' of Section~\ref{A:sec:pairs}, and in Section~\ref{A:sec:insertion} from the subsection ``States, choices and peelable
pairs'' to the end of the section, $G$ is claw-free and net-free with $\alpha(G)\le3$;
\item in the subsection ``Starts, paths and targets'' of Section~\ref{A:sec:insertion}, in addition, $b,d\ge1$, $n=2b+d$ and $m=\min(b,d)$.
\end{itemize}
In Section~\ref{A:sec:insertion} the fact that $M$-heaps are defined is part of the first standing assumption and is not tagged again.

The coefficients $c_\lambda(G)$ are those of Definition~\ref{F:def:epos}, which rests on \EXT{Sym}. Apart from this definition, \EXT{Sym} is
used in Part~A only in Step~4 of the proof of Lemma~\ref{A:lem:coeff}.
```

## 3. line 196 (was line 178)

Answers: check1 D4; check6 item 8 and correction 3

Old:
```
$e_\lambda$ with $\lambda$ a partition of $n$ are linearly independent
```
New:
```
$e_\lambda$ with $\lambda$ a partition of $n$ are linearly independent \EXT{Sym}
```

## 4. line 223 (was line 205)

Answers: check1 step table 3.6, Step 4 (inherited A via 3.5)

Old:
```
Lemma~\ref{A:lem:coeff} applies to $G-T$ and gives
$\coef{z^{V\setminus T}}{\phi_G(m_\mu)}=c_\mu(G-T)$.
```
New:
```
Lemma~\ref{A:lem:coeff} applies to $G-T$ and gives
$\coef{z^{V\setminus T}}{\phi_G(m_\mu)}=c_\mu(G-T)$ \Avia{Lemma~\ref{A:lem:coeff}}{\ALPHA}.
```

## 5. line 243 (was line 225)

Answers: check1 (iii): 3.7 Steps 1-2 untagged

Old:
```
Lemma~\ref{A:lem:coeff} gives (a)
```
New:
```
Lemma~\ref{A:lem:coeff} gives (a) \Avia{Lemma~\ref{A:lem:coeff}}{\ALPHA}
```

## 6. line 247 (was line 229)

Answers: check1 (iii): 3.7 Steps 1-2 untagged

Old:
```
Lemma~\ref{A:lem:coeff} gives (b)
```
New:
```
Lemma~\ref{A:lem:coeff} gives (b) \Avia{Lemma~\ref{A:lem:coeff}}{\ALPHA}
```

## 7. line 400 (was line 382)

Answers: check1 (iii) item 3: 4.8 Step 3

Old:
```
Lemma~\ref{A:lem:coeff} and the first claim give the second
```
New:
```
Lemma~\ref{A:lem:coeff} and the first claim give the second \Avia{Lemma~\ref{A:lem:coeff}}{\ALPHA}
```

## 8. line 429 (was line 411)

Answers: check1 (iii): 5.2 Step 3 untagged

Old:
```
By (b), $e_1$ is not over $g$, so
```
New:
```
By (b), $e_1$ is not over $g$ \Avia{(b)}{\ALPHA}, so
```

## 9. line 444 (was line 426)

Answers: inherited use brought into the via form (task item 1; check1 step table 5.3 Step 4)

Old:
```
By Lemma~\ref{A:lem:translate}(b), $N_T(v)\ne\varnothing$ \CLAW.
```
New:
```
By Lemma~\ref{A:lem:translate}(b), $N_T(v)\ne\varnothing$ \Avia{Lemma~\ref{A:lem:translate}(b)}{\CLAW}.
```

## 10. line 459 (was line 441)

Answers: inherited use brought into the via form (task item 1; check1 step table 5.4 Step 2)

Old:
```
By Lemma~\ref{A:lem:arrows}(c) \ALPHA\ the endpoints
```
New:
```
By Lemma~\ref{A:lem:arrows}(c) \Avia{Lemma~\ref{A:lem:arrows}(c)}{\ALPHA} the endpoints
```

## 11. line 476 (was line 458)

Answers: inherited use brought into the via form (task item 1; check1 step table 5.4 Step 5)

Old:
```
$(f_1,g_1,e_1;\,e_2,f_2,g_2)$ is a sun, contradicting Lemma~\ref{A:lem:translate}(c) \NET.
```
New:
```
$(f_1,g_1,e_1;\,e_2,f_2,g_2)$ is a sun, contradicting Lemma~\ref{A:lem:translate}(c) \Avia{Lemma~\ref{A:lem:translate}(c)}{\NET}.
```

## 12. line 503 (was line 485)

Answers: inherited use brought into the via form (task item 1; check1 step table 5.5 Step 1)

Old:
```
has degree at least $1$ \CLAW\ and at most $2$ \ALPHA.
```
New:
```
has degree at least $1$ \Avia{Lemma~\ref{A:lem:translate}(b)}{\CLAW} and at most $2$ \Avia{Lemma~\ref{A:lem:translate}(a)}{\ALPHA}.
```

## 13. line 536 (was line 518)

Answers: check1 (iii): all of 5.6 untagged

Old:
```
Use the names of Lemma~\ref{A:lem:types}
```
New:
```
Use the names of Lemma~\ref{A:lem:types} \Avia{Lemma~\ref{A:lem:types}}{\CLAW\ \ALPHA}
```

## 14. line 544 (was line 526)

Answers: check1 step table 5.6 Step 2 (last sentence)

Old:
```
Both vertices then have degree $2$ in $H$
```
New:
```
Both vertices then have degree $2$ in $H$ \Avia{Lemma~\ref{A:lem:types}}{\CLAW\ \ALPHA}
```

## 15. line 546 (was line 528)

Answers: check1 step table 5.6 Step 3

Old:
```
\Step{3} \emph{Splittings, type by type
```
New:
```
\Step{3} \emph{Splittings, type by type \Avia{Lemma~\ref{A:lem:types}}{\CLAW\ \ALPHA}
```

## 16. line 567 (was line 549)

Answers: check1 step table 5.6 Step 6

Old:
```
\Step{6} \emph{Partitions of kind I into pairwise commuting pairs
```
New:
```
\Step{6} \emph{Partitions of kind I into pairwise commuting pairs \Avia{Lemma~\ref{A:lem:types}}{\CLAW\ \ALPHA}
```

## 17. line 580 (was line 562)

Answers: check1 step table 5.6 Step 7

Old:
```
\Step{7} \emph{Partitions of kind II into pairwise commuting pairs
```
New:
```
\Step{7} \emph{Partitions of kind II into pairwise commuting pairs \Avia{Lemma~\ref{A:lem:types}}{\CLAW\ \ALPHA}
```

## 18. line 626 (was line 608)

Answers: inherited use brought into the via form (task item 1; check1 step table 5.7 Step 2)

Old:
```
By Lemma~\ref{A:lem:split} \NET\ \ALPHA, $A$ is
```
New:
```
By Lemma~\ref{A:lem:split} \Avia{Lemma~\ref{A:lem:split}}{\NET\ \ALPHA}, $A$ is
```

## 19. line 626 (was line 608)

Answers: inherited use brought into the via form (task item 1; check1 step table 5.7 Step 2; check1 (iii): row 5.7 omits via 5.6)

Old:
```
by Lemma~\ref{A:lem:types} \CLAW\ \ALPHA\ and Lemma~\ref{A:lem:table}, $
```
New:
```
by Lemma~\ref{A:lem:types} \Avia{Lemma~\ref{A:lem:types}}{\CLAW\ \ALPHA} and Lemma~\ref{A:lem:table} \Avia{Lemma~\ref{A:lem:table}}{\CLAW\ \ALPHA}, $
```

## 20. line 654 (was line 636)

Answers: inherited use brought into the via form (task item 1; check1 step table 5.9 Step 1)

Old:
```
By Lemma~\ref{A:lem:arrows}(b) \ALPHA, one
```
New:
```
By Lemma~\ref{A:lem:arrows}(b) \Avia{Lemma~\ref{A:lem:arrows}(b)}{\ALPHA}, one
```

## 21. line 680 (was line 662)

Answers: inherited use brought into the via form (task item 1; check1 step table 5.9 Step 4)

Old:
```
$(f_2,h_1,e_1;\,e_2,f_1,h_2)$ is a sun, contradicting Lemma~\ref{A:lem:translate}(c) \NET.
```
New:
```
$(f_2,h_1,e_1;\,e_2,f_1,h_2)$ is a sun, contradicting Lemma~\ref{A:lem:translate}(c) \Avia{Lemma~\ref{A:lem:translate}(c)}{\NET}.
```

## 22. line 706 (was line 688)

Answers: inherited use brought into the via form (task item 1; check1 step table 5.9 Step 7)

Old:
```
$(g_1,h_2,f_1;\,f_2,g_2,h_1)$ would be a sun, contradicting Lemma~\ref{A:lem:translate}(c) \NET.
```
New:
```
$(g_1,h_2,f_1;\,f_2,g_2,h_1)$ would be a sun, contradicting Lemma~\ref{A:lem:translate}(c) \Avia{Lemma~\ref{A:lem:translate}(c)}{\NET}.
```

## 23. line 709 (was line 691)

Answers: inherited use brought into the via form (task item 1; check1 step table 5.9 Step 8)

Old:
```
Lemma~\ref{A:lem:translate}(b) \CLAW, $f_2$
```
New:
```
Lemma~\ref{A:lem:translate}(b) \Avia{Lemma~\ref{A:lem:translate}(b)}{\CLAW}, $f_2$
```

## 24. line 714 (was line 696)

Answers: inherited use brought into the via form (task item 1; check1 step table 5.9 Step 10)

Old:
```
$(h_1,g_1,e_2;\,g_2,e_1,h_2)$ is a sun, contradicting Lemma~\ref{A:lem:translate}(c) \NET.
```
New:
```
$(h_1,g_1,e_2;\,g_2,e_1,h_2)$ is a sun, contradicting Lemma~\ref{A:lem:translate}(c) \Avia{Lemma~\ref{A:lem:translate}(c)}{\NET}.
```

## 25. line 725 (was line 707)

Answers: check1 (iii): Section 5.5 "By Lemma 5.7 ... non-negative" untagged; step table row Def 5.10

Old:
```
By Lemma~\ref{A:lem:i3}, all coefficients of $\Delta$ are non-negative integers,
```
New:
```
By Lemma~\ref{A:lem:i3}, all coefficients of $\Delta$ are non-negative integers \Avia{Lemma~\ref{A:lem:i3}}{\CLAW\ \NET\ \ALPHA},
```

## 26. line 746 (was line 728)

Answers: check1 step table 5.11 Step 1 (definition 5.10)

Old:
```
and the sets of $k\ge1$ pairwise disjoint, pairwise commuting pairs. Hence, for this system,
```
New:
```
and the sets of $k\ge1$ pairwise disjoint, pairwise commuting pairs \Avia{Definition~\ref{A:def:Mheap}}{\CLAW\ \NET\ \ALPHA}. Hence, for this system,
```

## 27. line 751 (was line 733)

Answers: inherited use brought into the via form (task item 1; check1 step table 5.11 Step 2)

Old:
```
by Lemma~\ref{A:lem:i2} \CLAW\ \ALPHA;
```
New:
```
by Lemma~\ref{A:lem:i2} \Avia{Lemma~\ref{A:lem:i2}}{\CLAW\ \ALPHA};
```

## 28. line 751 (was line 733)

Answers: inherited use brought into the via form (task item 1; check1 step table 5.11 Step 2)

Old:
```
by Lemma~\ref{A:lem:i4} \CLAW\ \NET\ \ALPHA; and
```
New:
```
by Lemma~\ref{A:lem:i4} \Avia{Lemma~\ref{A:lem:i4}}{\CLAW\ \NET\ \ALPHA}; and
```

## 29. line 759 (was line 741)

Answers: check1 (iii) item 2: 5.11 Step 4

Old:
```
by Lemma~\ref{A:lem:twoparts}(a)
```
New:
```
by Lemma~\ref{A:lem:twoparts}(a) \Avia{Lemma~\ref{A:lem:twoparts}(a)}{\ALPHA}
```

## 30. line 774 (was line 756)

Answers: inherited use brought into the via form (task item 1; check1 step table 6.1 Step 1)

Old:
```
By Lemma~\ref{A:lem:translate}(a), $|N_T(v)|\le2$ for all $v\notin T$ \ALPHA.
```
New:
```
By Lemma~\ref{A:lem:translate}(a), $|N_T(v)|\le2$ for all $v\notin T$ \Avia{Lemma~\ref{A:lem:translate}(a)}{\ALPHA}.
```

## 31. line 785 (was line 767)

Answers: inherited use brought into the via form (task item 1; check1 step table 6.1 Step 4)

Old:
```
For (ii), $|N_T(x)|\le2$ \ALPHA, so
```
New:
```
For (ii), $|N_T(x)|\le2$ \Avia{Lemma~\ref{A:lem:translate}(a)}{\ALPHA}, so
```

## 32. line 793 (was line 775)

Answers: check1 (ii), last sentence; D3

Old:
```
so that $M$-heaps are defined.
```
New:
```
so that $M$-heaps are defined \Avia{Lemma~\ref{A:lem:i3}}{\CLAW\ \NET\ \ALPHA}.
```

## 33. line 843 (was line 825)

Answers: inherited use brought into the via form (task item 1; check1 step table 6.7 Step 1)

Old:
```
This contradicts Lemma~\ref{A:lem:arrows}(b) \ALPHA.
```
New:
```
This contradicts Lemma~\ref{A:lem:arrows}(b) \Avia{Lemma~\ref{A:lem:arrows}(b)}{\ALPHA}.
```

## 34. line 847 (was line 829)

Answers: check1 step table 6.7 Step 3

Old:
```
have distinct first components and distinct second components.
```
New:
```
have distinct first components and distinct second components \Avia{(P1), (P2)}{\ALPHA}.
```

## 35. line 849 (was line 831)

Answers: check1 (iii) item 4: 6.7 Step 4

Old:
```
has first component $e$ or second component $u$
```
New:
```
has first component $e$ or second component $u$ \Avia{(P1), (P2)}{\ALPHA}
```

## 36. line 860 (was line 842)

Answers: check1 (iii) item 4: Definition 6.8

Old:
```
By (P4), $k(u)$ is the number
```
New:
```
By (P4) \Avia{Lemma~\ref{A:lem:peel}(P4)}{\ALPHA}, $k(u)$ is the number
```

## 37. line 874 (was line 856)

Answers: check1 D1 and (iii) item 1; check3 round1-doc2 class (B) item 1

Old:
```
with $f=g$ gives $u\in T$ such that
$T\setminus\{u\}$ does not commute with $g$.
```
New:
```
with $f=g$ gives $u\in T$ such that
$T\setminus\{u\}$ does not commute with $g$ \Avia{Lemma~\ref{A:lem:choose}(i)}{\ALPHA}.
```

## 38. line 876 (was line 858)

Answers: inherited use brought into the via form (task item 1; check1 step table 6.9 Step 3)

Old:
```
$|N_T(x)|\le2$ by Lemma~\ref{A:lem:translate}(a) \ALPHA.
```
New:
```
$|N_T(x)|\le2$ by Lemma~\ref{A:lem:translate}(a) \Avia{Lemma~\ref{A:lem:translate}(a)}{\ALPHA}.
```

## 39. line 878 (was line 860)

Answers: inherited use brought into the via form (task item 1; check1 step table 6.9 Step 4)

Old:
```
by (P3) $p\le3$ \ALPHA. For each
```
New:
```
by (P3) $p\le3$ \Avia{Lemma~\ref{A:lem:peel}(P3)}{\ALPHA}. For each
```

## 40. line 878 (was line 860)

Answers: check1 (iii): 6.9 Step 4, tag not attached to the use of 6.1(ii)

Old:
```
apply Lemma~\ref{A:lem:choose}(ii) with $f=e_i$ and $x=v_i$;
```
New:
```
apply Lemma~\ref{A:lem:choose}(ii) with $f=e_i$ and $x=v_i$ \Avia{Lemma~\ref{A:lem:choose}(ii)}{\ALPHA};
```

## 41. line 885 (was line 867)

Answers: check1 step table 6.9 Step 7

Old:
```
By (P3), $v_1,v_2,v_3$ form a triple, and
```
New:
```
By (P3), $v_1,v_2,v_3$ form a triple \Avia{Lemma~\ref{A:lem:peel}(P3)}{\ALPHA}, and
```

## 42. line 886 (was line 868)

Answers: inherited use brought into the via form (task item 1; check1 step table 6.9 Step 7)

Old:
```
contradicting Lemma~\ref{A:lem:i4} \CLAW\ \NET\ \ALPHA.
```
New:
```
contradicting Lemma~\ref{A:lem:i4} \Avia{Lemma~\ref{A:lem:i4}}{\CLAW\ \NET\ \ALPHA}.
```

## 43. line 915 (was line 897)

Answers: check1 (iii): 6.11 Steps 1-3 untagged

Old:
```
over the connected $M$-heaps of degree $b$ and support $S$
```
New:
```
over the connected $M$-heaps of degree $b$ and support $S$ \Avia{Proposition~\ref{A:prop:Mheaps}}{\CLAW\ \NET\ \ALPHA}
```

## 44. line 915 (was line 897)

Answers: check1 (iii): 6.11 Steps 1-3 untagged

Old:
```
is the number of connected $D$-heaps of degree $d$ and support $S'$
```
New:
```
is the number of connected $D$-heaps of degree $d$ and support $S'$ \Avia{Lemma~\ref{A:lem:Dheaps}}{\ALPHA}
```

## 45. line 917 (was line 899)

Answers: check1 (iii): 6.11 Steps 1-3 untagged

Old:
```
this is the sum of $\omega(\sigma)$ over the starts
```
New:
```
this is the sum of $\omega(\sigma)$ over the starts \Avia{Proposition~\ref{A:prop:Mheaps}}{\CLAW\ \NET\ \ALPHA}
```

## 46. line 919 (was line 901)

Answers: check1 (iii): 6.11 Steps 1-3 untagged

Old:
```
this is the number of starts
```
New:
```
this is the number of starts \Avia{Lemma~\ref{A:lem:Dheaps}}{\ALPHA}
```

## 47. line 926 (was line 908)

Answers: check1 step table: k_i = number of peelable pairs (6.12, 6.15 Step 3)

Old:
```
by Definition~\ref{A:def:cover}, $k_i$ is the number of peelable pairs of $s_i$.
```
New:
```
by Definition~\ref{A:def:cover}, $k_i$ is the number of peelable pairs of $s_i$ \Avia{Definition~\ref{A:def:cover}}{\ALPHA}.
```

## 48. line 935 (was line 917)

Answers: check1 D5: over-attribution "via 6.7" for 6.13

Old:
```
is a peelable pair of $s_i$ by (P4).
```
New:
```
is a peelable pair of $s_i$ by (P4); this part of (P4) follows from (H1) and uses no hypothesis.
```

## 49. line 952 (was line 934)

Answers: check1 (iii): 6.14 Steps 2-3 untagged

Old:
```
Lemma~\ref{A:lem:localsum}(b) gives $\sum_u1/k(u)\ge1$, so
```
New:
```
Lemma~\ref{A:lem:localsum}(b) gives $\sum_u1/k(u)\ge1$ \Avia{Lemma~\ref{A:lem:localsum}(b)}{\CLAW\ \NET\ \ALPHA}, so
```

## 50. line 955 (was line 937)

Answers: check1 (iii): 6.14 Steps 2-3 untagged

Old:
```
at least $1=c$ by Lemma~\ref{A:lem:localsum}(b)
```
New:
```
at least $1=c$ by Lemma~\ref{A:lem:localsum}(b) \Avia{Lemma~\ref{A:lem:localsum}(b)}{\CLAW\ \NET\ \ALPHA}
```

## 51. line 971 (was line 953)

Answers: check1 D5, step table 6.7 Step 4 (first two sentences) and 6.15 Step 3

Old:
```
By (P4), $(e_i,u_i)$ is a peelable pair of $s_i$, and by (H3), removing it from $s_i$ yields $s_{i-1}$.
```
New:
```
By (P4), $(e_i,u_i)$ is a peelable pair of $s_i$ (this part of (P4) follows from (H1) and uses no hypothesis), and by (H3), removing it from $s_i$ yields $s_{i-1}$.
```

## 52. line 971 (was line 953)

Answers: check1 (iii): 6.15 Step 3 untagged

Old:
```
because $k_i$ is the number of peelable pairs of $s_i$
```
New:
```
because $k_i$ is the number of peelable pairs of $s_i$ \Avia{Definition~\ref{A:def:path}}{\ALPHA}
```

## 53. line 991 (was line 973)

Answers: check1 (iii): 6.16 Steps 2-4 untagged

Old:
```
By Lemma~\ref{A:lem:out} and Lemma~\ref{A:lem:EK}, $\Phi
```
New:
```
By Lemma~\ref{A:lem:out} \Avia{Lemma~\ref{A:lem:out}}{\CLAW\ \NET\ \ALPHA} and Lemma~\ref{A:lem:EK} \Avia{Lemma~\ref{A:lem:EK}}{\CLAW\ \NET\ \ALPHA}, $\Phi
```

## 54. line 993 (was line 975)

Answers: check1 (iii): 6.16 Steps 2-4 untagged

Old:
```
and then using Lemma~\ref{A:lem:in} and Lemma~\ref{A:lem:EK},
```
New:
```
and then using Lemma~\ref{A:lem:in} \Avia{Lemma~\ref{A:lem:in}}{\ALPHA} and Lemma~\ref{A:lem:EK} \Avia{Lemma~\ref{A:lem:EK}}{\CLAW\ \NET\ \ALPHA},
```

## 55. line 998 (was line 980)

Answers: check1 (iii): 6.16 Steps 2-4 untagged

Old:
```
is Lemma~\ref{A:lem:twoparts}(b)
```
New:
```
is Lemma~\ref{A:lem:twoparts}(b) \Avia{Lemma~\ref{A:lem:twoparts}(b)}{\ALPHA}
```

## 56. line 1008 (was line 990)

Answers: inherited uses in the proof of Theorem A brought into the via form (check1 step table, Theorem 3.1 Step 2)

Old:
```
by Lemma~\ref{A:lem:coeff} \ALPHA.
```
New:
```
by Lemma~\ref{A:lem:coeff} \Avia{Lemma~\ref{A:lem:coeff}}{\ALPHA}.
```

## 57. line 1010 (was line 992)

Answers: inherited uses in the proof of Theorem A brought into the via form (check1 step table, Theorem 3.1 Step 3)

Old:
```
by Lemma~\ref{A:lem:Dheaps} \ALPHA.
```
New:
```
by Lemma~\ref{A:lem:Dheaps} \Avia{Lemma~\ref{A:lem:Dheaps}}{\ALPHA}.
```

## 58. line 1012 (was line 994)

Answers: inherited uses in the proof of Theorem A brought into the via form (check1 step table, Theorem 3.1 Step 4)

Old:
```
by Proposition~\ref{A:prop:Mheaps} \CLAW\ \NET\ \ALPHA.
```
New:
```
by Proposition~\ref{A:prop:Mheaps} \Avia{Proposition~\ref{A:prop:Mheaps}}{\CLAW\ \NET\ \ALPHA}.
```

## 59. line 1014 (was line 996)

Answers: inherited uses in the proof of Theorem A brought into the via form (check1 step table, Theorem 3.1 Step 5)

Old:
```
by Theorem~\ref{A:thm:EK} \CLAW\ \NET\ \ALPHA.
```
New:
```
by Theorem~\ref{A:thm:EK} \Avia{Theorem~\ref{A:thm:EK}}{\CLAW\ \NET\ \ALPHA}.
```

## 60. line 1016 (was line 998)

Answers: inherited uses in the proof of Theorem A brought into the via form (check1 step table, Theorem 3.1 Step 6)

Old:
```
then Lemma~\ref{A:lem:threeparts} \ALPHA\ gives
```
New:
```
then Lemma~\ref{A:lem:threeparts} \Avia{Lemma~\ref{A:lem:threeparts}}{\ALPHA} gives
```

## 61. line 1023 (was line 1005)

Answers: task items 2, 3

Old:
```
For each statement the table gives the proof steps in which a hypothesis is used, or, after the word ``via'', the earlier statements through which it is used. A dash means that the hypothesis is not used.
```
New:
```
The table lists the tags of Sections~\ref{A:sec:setup}--\ref{A:sec:proof}. ``Step'' without further words gives the steps with a direct use of the hypothesis. After the word ``via'' stand the numbers of the earlier statements, or the parts of the same statement, through which it is used, each with the steps in which they are quoted. A dash means that there is no tag for the hypothesis. Uses through an earlier step of the same proof are not listed.
```

## 62. line 1027 (was line 1009)

Answers: task item 2; check1 D1, D5, (iii) items 1-4 and "Loose"; check3 round1-doc2 class (B) item 1

Old:
```
\begin{longtable}{@{}>{\raggedright\arraybackslash}p{0.40\textwidth}>{\raggedright\arraybackslash}p{0.15\textwidth}>{\raggedright\arraybackslash}p{0.13\textwidth}>{\raggedright\arraybackslash}p{0.22\textwidth}@{}}
\toprule
statement & \CLAW & \NET & \ALPHA\\
\midrule
\endhead
\bottomrule
\endfoot
Lemma~\ref{A:lem:translate} (neighbours in a triple; suns) & (b), Step 2 & (c), Step 3 & (a), Step 1\\
Lemma~\ref{A:lem:roots} (homomorphism $\phi$) & --- & --- & ---\\
Lemma~\ref{A:lem:coeff} (coefficient formula) & --- & --- & Step 1\\
Lemma~\ref{A:lem:threeparts} (three parts) & --- & --- & Step 4\\
Lemma~\ref{A:lem:twoparts} (two parts) & --- & --- & via \ref{A:lem:coeff}\\
Lemmas~\ref{A:lem:ext}--\ref{A:lem:log}, Proposition~\ref{A:prop:heaps} (heaps) & --- & --- & ---\\
Lemma~\ref{A:lem:Dheaps} (vertex heaps) & --- & --- & Step 1\\
Lemma~\ref{A:lem:arrows} (arrows) & --- & --- & (b), Step 2; (c)\\
Lemma~\ref{A:lem:i2} ($i_2=s_1s_3$) & Step 4 & --- & Step 5\\
Lemma~\ref{A:lem:split} (splitting into triples) & --- & Step 5 & Steps 2, 4\\
Lemma~\ref{A:lem:types} (five types) & Step 1 & --- & Steps 1, 2\\
Lemma~\ref{A:lem:table} (table) & via \ref{A:lem:types} & --- & via \ref{A:lem:types}\\
Lemma~\ref{A:lem:i3} ($i_3\le s_3^2$) & via \ref{A:lem:types} & via \ref{A:lem:split} & via \ref{A:lem:split}, \ref{A:lem:types}\\
Lemma~\ref{A:lem:tournaments} (tournaments) & --- & --- & ---\\
Lemma~\ref{A:lem:i4} ($i_k=0$, $k\ge4$) & Step 8 & Steps 4, 7, 10 & Steps 1, 3, 6, 8, 9\\
Proposition~\ref{A:prop:Mheaps} (pair heaps) & via \ref{A:lem:i2}, \ref{A:lem:i3}, \ref{A:lem:i4} & via \ref{A:lem:i3}, \ref{A:lem:i4} & via \ref{A:lem:i2}, \ref{A:lem:i3}, \ref{A:lem:i4}\\
Lemma~\ref{A:lem:choose} (splitting a triple) & --- & --- & Steps 1--5\\
Lemma~\ref{A:lem:good} (good states) & --- & --- & ---\\
Lemma~\ref{A:lem:peel} (peelable pairs) & --- & --- & Steps 1, 2, 3\\
Lemma~\ref{A:lem:localsum} (local sum) & Step 7, via \ref{A:lem:i4} & Step 7, via \ref{A:lem:i4} & Steps 3, 4, 7\\
Lemma~\ref{A:lem:EK} ($E$ and $K$ as heap sums) & via \ref{A:prop:Mheaps} & via \ref{A:prop:Mheaps} & via \ref{A:lem:Dheaps}, \ref{A:prop:Mheaps}\\
Lemma~\ref{A:lem:paths} (paths) & --- & --- & via \ref{A:lem:peel}\\
Lemma~\ref{A:lem:out} (outgoing weight) & via \ref{A:lem:localsum} & via \ref{A:lem:localsum} & via \ref{A:lem:localsum}\\
Lemma~\ref{A:lem:in} (incoming weight) & --- & --- & via \ref{A:lem:peel}\\
Theorem~\ref{A:thm:EK} & via \ref{A:lem:EK}, \ref{A:lem:out} & via \ref{A:lem:EK}, \ref{A:lem:out} & via all of the above\\
Theorem~\ref{A:thm:main}, Step 6 (induced subgraphs) & Step 6 & Step 6 & Step 6\\
\end{longtable}
```
New:
```
\begin{longtable}{@{}>{\raggedright\arraybackslash}p{0.25\textwidth}>{\raggedright\arraybackslash}p{0.20\textwidth}>{\raggedright\arraybackslash}p{0.20\textwidth}>{\raggedright\arraybackslash}p{0.26\textwidth}@{}}
\toprule
statement & \CLAW & \NET & \ALPHA\\
\midrule
\endhead
\bottomrule
\endfoot
Lemma~\ref{A:lem:translate} (neighbours in a triple; suns) & Step 2 & Step 3 & Step 1\\
The sentence on $s_i=0$ for $i\ge4$ before Lemma~\ref{A:lem:roots} & --- & --- & direct\\
Lemma~\ref{A:lem:roots} (homomorphism $\phi$) & --- & --- & ---\\
Lemma~\ref{A:lem:coeff} (coefficient formula) & --- & --- & Step 1\\
Lemma~\ref{A:lem:threeparts} (three parts) & --- & --- & Step 4; via \ref{A:lem:coeff} (Step 4)\\
Lemma~\ref{A:lem:twoparts} (two parts) & --- & --- & via \ref{A:lem:coeff} (Steps 1, 2)\\
Lemma~\ref{A:lem:ext} (prescribed sinks) & --- & --- & ---\\
Lemma~\ref{A:lem:inverse} (coefficients of $1/J$) & --- & --- & ---\\
Lemma~\ref{A:lem:log} (coefficients of $-\log J$) & --- & --- & ---\\
Proposition~\ref{A:prop:heaps} (heap sums) & --- & --- & ---\\
Lemma~\ref{A:lem:Dheaps} (vertex heaps) & --- & --- & Step 1; via \ref{A:lem:coeff} (Step 3)\\
Lemma~\ref{A:lem:arrows} (arrows) & --- & --- & Step 2; via (b) (Step 3)\\
Lemma~\ref{A:lem:i2} ($i_2=s_1s_3$) & via \ref{A:lem:translate} (Step 4) & --- & Step 5\\
Lemma~\ref{A:lem:split} (splitting into triples) & --- & via \ref{A:lem:translate} (Step 5) & Step 4; via \ref{A:lem:arrows} (Step 2)\\
Lemma~\ref{A:lem:types} (five types) & via \ref{A:lem:translate} (Step 1) & --- & Step 2; via \ref{A:lem:translate} (Step 1)\\
Lemma~\ref{A:lem:table} (table) & via \ref{A:lem:types} (opening sentence, Steps 2, 3, 6, 7) & --- & via \ref{A:lem:types} (opening sentence, Steps 2, 3, 6, 7)\\
Lemma~\ref{A:lem:i3} ($i_3\le s_3^2$) & via \ref{A:lem:types} (Step 2), \ref{A:lem:table} (Step 2) & via \ref{A:lem:split} (Step 2) & via \ref{A:lem:split} (Step 2), \ref{A:lem:types} (Step 2), \ref{A:lem:table} (Step 2)\\
Lemma~\ref{A:lem:tournaments} (tournaments) & --- & --- & ---\\
Lemma~\ref{A:lem:i4} ($i_k=0$, $k\ge4$) & via \ref{A:lem:translate} (Step 8) & via \ref{A:lem:translate} (Steps 4, 7, 10) & Steps 3, 6, 8, 9; via \ref{A:lem:arrows} (Step 1)\\
Definition~\ref{A:def:Mheap} ($M$-heaps; with the sentence on $\Delta$ before it and the first sentence after Lemma~\ref{A:lem:choose}) & via \ref{A:lem:i3} & via \ref{A:lem:i3} & via \ref{A:lem:i3}\\
Proposition~\ref{A:prop:Mheaps} (pair heaps) & via \ref{A:def:Mheap} (Step 1), \ref{A:lem:i2} (Step 2), \ref{A:lem:i4} (Step 2) & via \ref{A:def:Mheap} (Step 1), \ref{A:lem:i4} (Step 2) & via \ref{A:def:Mheap} (Step 1), \ref{A:lem:i2} (Step 2), \ref{A:lem:i4} (Step 2), \ref{A:lem:twoparts} (Step 4)\\
Lemma~\ref{A:lem:choose} (splitting a triple) & --- & --- & Steps 2, 3, 5; via \ref{A:lem:translate} (Steps 1, 4)\\
Lemma~\ref{A:lem:good} (good states) & --- & --- & ---\\
Lemma~\ref{A:lem:peel} (peelable pairs) & --- & --- & Steps 2, 3; via \ref{A:lem:arrows} (Step 1), (P1), (P2) (Steps 3, 4)\\
Definition~\ref{A:def:cover} ($k(u)$) & --- & --- & via \ref{A:lem:peel}\\
Lemma~\ref{A:lem:localsum} (local sum) & via \ref{A:lem:i4} (Step 7) & via \ref{A:lem:i4} (Step 7) & Step 7; via \ref{A:lem:choose} (Steps 2, 4), \ref{A:lem:translate} (Step 3), \ref{A:lem:peel} (Steps 4, 7), \ref{A:lem:i4} (Step 7)\\
Lemma~\ref{A:lem:EK} ($E$ and $K$ as heap sums) & via \ref{A:prop:Mheaps} (Steps 1, 2) & via \ref{A:prop:Mheaps} (Steps 1, 2) & via \ref{A:prop:Mheaps} (Steps 1, 2), \ref{A:lem:Dheaps} (Steps 1, 3)\\
Definition~\ref{A:def:path} (paths and weights) & --- & --- & via \ref{A:def:cover}\\
Lemma~\ref{A:lem:paths} (paths) & --- & --- & ---\\
Lemma~\ref{A:lem:out} (outgoing weight) & via \ref{A:lem:localsum} (Steps 2, 3) & via \ref{A:lem:localsum} (Steps 2, 3) & via \ref{A:lem:localsum} (Steps 2, 3)\\
Lemma~\ref{A:lem:in} (incoming weight) & --- & --- & via \ref{A:def:path} (Step 3)\\
Theorem~\ref{A:thm:EK} (two different parts) & via \ref{A:lem:out} (Step 2), \ref{A:lem:EK} (Steps 2, 3) & via \ref{A:lem:out} (Step 2), \ref{A:lem:EK} (Steps 2, 3) & via \ref{A:lem:out} (Step 2), \ref{A:lem:EK} (Steps 2, 3), \ref{A:lem:in} (Step 3), \ref{A:lem:twoparts} (Step 4)\\
Theorem~\ref{A:thm:main} (Theorem A) & Step 6; via \ref{A:prop:Mheaps} (Step 4), \ref{A:thm:EK} (Step 5) & Step 6; via \ref{A:prop:Mheaps} (Step 4), \ref{A:thm:EK} (Step 5) & Step 6; via \ref{A:lem:coeff} (Step 2), \ref{A:lem:Dheaps} (Step 3), \ref{A:prop:Mheaps} (Step 4), \ref{A:thm:EK} (Step 5), \ref{A:lem:threeparts} (Step 6)\\
\end{longtable}
```

## 63. line 1070 (was line 1045)

Answers: task item 3; check1 (ii), last sentence; D3

Old:
```
The definition of an $M$-heap itself requires $\Delta\ge0$, which is Lemma~\ref{A:lem:i3}. So in all statements about states the standing assumption is that $G$ is claw-free and net-free with $\alpha(G)\le3$; the table records where the arguments use the hypotheses beyond that definition. Connectivity of $G$ is used nowhere.
```
New:
```
The definitions that do not appear in the table carry no tag. The definition of an $M$-heap requires $\Delta\ge0$, which is Lemma~\ref{A:lem:i3}. So, from the subsection ``States, choices and peelable pairs'' to the end of Section~\ref{A:sec:insertion}, the standing assumption is that $G$ is claw-free and net-free with $\alpha(G)\le3$. For the statements proved under it, the table records where the proofs use the hypotheses beyond the fact that $M$-heaps are defined; a row with three dashes there means that the proof uses nothing beyond this fact. Connectivity of $G$ is used nowhere.
```

## 64. line 1108 (was line 1083)

Answers: task item 5; check1 (vi)

Old:
```
So the count is
$3\cdot2=6$. Therefore $c_{(3,3)}(G)=12-3\cdot6+3\cdot0=-6$.
\end{enumerate}
```
New:
```
So the count is
$3\cdot2=6$. Therefore $c_{(3,3)}(G)=12-3\cdot6+3\cdot0=-6$.
\end{enumerate}

\subsection{Independence number four}

Let $G$ be the graph with vertex set $V=\{1,2,3,4\}$ and no edges. It has no induced claw and no induced net, and $\alpha(G)=4$. Every map from $V$ to the set of colours is a proper colouring, so $X_G=e_1^4$. Hence
$c_{(1,1,1,1)}(G)=1$, and all other coefficients are $0$.

In the proof of Theorem~A the first step that fails is Step 2, where Lemma~\ref{A:lem:coeff} is quoted. For this $G$ the first claim of that lemma, $c_\lambda(G)=0$ for every $\lambda$ with more than three parts, is false for $\lambda=(1,1,1,1)$. In the proof of the lemma, Step 1 fails
at the sentence that each $S_i$ has at most three elements, since $V$ itself is a stable set with four elements. For $N=1$ the left-hand side of the formula in that step is $x_1^4$, and the right-hand side is $\coef{z^V}{(1+s_1x_1+s_2x_1^2+s_3x_1^3)}=0$, because the monomial $z^V$ does not occur in $s_1$, $s_2$ or $s_3$.

Theorem~A is not contradicted: its hypothesis $\alpha(G)\le3$ does not hold for this $G$, and its conclusion does, because no coefficient of $X_G=e_1^4$ is negative. So the example shows that the hypothesis is needed for Lemma~\ref{A:lem:coeff}; it does not show that it is needed for the conclusion of Theorem~A.
```

# Report items not acted on

- check1 D5, second half of (P4): acted on in the table (row 6.13 now has dashes) and by two attributions in the text; nothing further.
- check1 D6 (clashes s_i, e_i, c, H): renaming of notation is excluded by the task.
- check1 D7 (6.14 quotes Step 1 of the proof of 6.13 for initial segments): would change a statement. The text of 6.14, Step 2, already says that the quoted step applies to initial segments.
- check1 D8 (claw-freeness superfluous for the conclusion of 5.7): the proof does use it through 5.5 and 5.6; the statement was not to be changed. Tags and table record the proof as written.
- check1 step table, uses only through an earlier step of the same proof (bracketed entries; also 6.7 Step 5, 5.6 Step 8): not tagged. The convention sentence and the text before the table say so.
- check1 (vii), starred implicit assumptions (4.2 Step 2; 6.11, b-d>=1; 5.9 Steps 1-2; 5.6 Step 5(i)): wording inside proof steps, excluded by the task. The assumption b,d>=1, n=2b+d of 6.3 is now named among the standing assumptions.
- check1 (viii): order of out-degrees in 5.8, further failing statements for the claw and the net: not hypothesis book-keeping of the kind requested.
- check1 (vi), P_7 and C_8, truncated formulas for 4K_1: the task asks for the graph with four isolated vertices only, in a few sentences.
- check6 items 1-6, 9-12 and the uses of [EXT Sym] outside Part A: front matter and Part B, not in this file.
- check6 correction 6 (log(FG) = log F + log G): already in the file (4.8, Step 2).
