r"""Rewordings made in the paper's copy of the proof text after the hypothesis tags are removed
(untag.py).  Each concerns how a statement is cited, never what is claimed.  Every left-hand side must
occur exactly once in the untagged text; the assembler stops otherwise."""
EDITS_DEFS = [
 (r"The preprint cited as \EXT{V} is accompanied", r"Vailaya's preprint \cite{Vailaya26} is accompanied"),
]
EDITS_A = [
 # the referee version attributes "at least 1" to part (b) and "at most 2" to part (a)
 (r"has degree at least $1$ (by Lemma~\ref{A:lem:translate}(b)) and at most $2$.",
  r"has degree at least $1$ by Lemma~\ref{A:lem:translate}(b) and at most $2$ by Lemma~\ref{A:lem:translate}(a)."),
 (r"\emph{Splittings, type by type (by Lemma~\ref{A:lem:types}).}",
  r"\emph{Splittings, type by type.} The types are those of Lemma~\ref{A:lem:types}."),
 (r"\emph{Partitions of kind I into pairwise commuting pairs (by Lemma~\ref{A:lem:types}).}",
  r"\emph{Partitions of kind I into pairwise commuting pairs.} The types are those of Lemma~\ref{A:lem:types}."),
 (r"\emph{Partitions of kind II into pairwise commuting pairs (by Lemma~\ref{A:lem:types}).}",
  r"\emph{Partitions of kind II into pairwise commuting pairs.} The types are those of Lemma~\ref{A:lem:types}."),
 # the sentences begin "By (P1) and (P2)"
 (r"distinct first components and distinct second components (by (P1), (P2)).",
  r"distinct first components and distinct second components."),
 (r"has first component $e$ or second component $u$ (by (P1), (P2)).",
  r"has first component $e$ or second component $u$."),
 (r"\begin{theorem}[Theorem A]\label{A:thm:main}", r"\begin{theorem}[Theorem~A; Theorem~\ref{F:thm:A}]\label{A:thm:main}"),
 (r"\section{Where the hypotheses are used}", r"\section{The role of the hypotheses in Part~A}"),
]
EDITS_B = [
 # the referee version attributes this sentence to parts (a) and (c)
 (r"Their traces are disjoint, so by Lemma~\ref{B:lem:classes}(c) $v'\in V_{s'}$",
  r"Their traces are disjoint, so by Lemma~\ref{B:lem:classes}(a),(c) $v'\in V_{s'}$"),
 (r"so (by Lemma~\ref{B:lem:classes}(b))", r"so by Lemma~\ref{B:lem:classes}(b)"),
 # the sentence begins "By parts (a)--(d) of that lemma"
 (r"and have fewer than $N$ vertices (by Lemma~\ref{B:lem:reduction}(b),(c),(d)).", r"and have fewer than $N$ vertices."),
 # the sentence before states Theorem A
 (r"So $G_i$ is $e$-positive (by Theorem~A).", r"So $G_i$ is $e$-positive."),
 (r"(R.~P.~Stanley, Adv.\ Math.\ 111 (1995), Theorem~2.5, as quoted in arXiv:1703.05770v3, Lemma~2.3; it is",
  r"(\cite[Theorem~2.5]{Stanley95}, as quoted in \cite[Lemma~2.3]{DFvW20}; it is"),
 (r"\begin{theorem}[main theorem]\label{B:thm:main}", r"\begin{theorem}[Main theorem; Theorem~\ref{F:thm:main}]\label{B:thm:main}"),
 (r"\section{Where the hypotheses are used}", r"\section{The role of the hypotheses in Part~B}"),
]
def apply(s, edits):
    for o, n in edits:
        assert s.count(o) == 1, (s.count(o), o)
        s = s.replace(o, n)
    return s

# ---- paper version 2 (outside review of the paper, items 5, 6, 7) ----
EDITS_A_V2 = [
 # item 5: flag that "connected" means exactly one sink
 (r"An edge of a heap from $g$ to $h$ is pictured as $g$ lying above $h$; sinks are at the bottom and sources on top.",
  r"An edge of a heap from $g$ to $h$ is pictured as $g$ lying above $h$; sinks are at the bottom and sources on top. Note that ``connected'' is a condition on the orientation $o$, namely that it has exactly one sink. It implies that the graph $\mathcal N[A]$ is connected, because from every piece a directed path leads to a sink, but the converse fails: another orientation of the same graph may have several sinks."),
 # item 6: the claim about prefixes of paths is stated in the lemma
 (r"""Let $\pi$ be a path from a start $\sigma$, with states $s_0,\dots,s_m$. Every $s_i$ is good. For $i\ge1$ both heaps of $s_i$ are non-empty, and $s_i$ has at least one peelable pair. The state $s_m=(M,D)$ is a target, and $w(\operatorname{sink}(M))=\omega(\sigma)$.
\end{lemma}""",
  r"""Let $\sigma=(T_1,\dots,T_m;s_0)$ be a start.
\begin{enumerate}[label=(\alph*)]
\item Let $0\le i\le m$, and let $(u_1,\dots,u_i)$ be a sequence of successive valid choices from $s_0$ for $T_1,\dots,T_i$: for $j=1,\dots,i$ in this order, $u_j\in T_j$ is a valid choice for $T_j$ in the state $s_{j-1}$, and $s_j$ is the state it produces. Then every $s_j$, $0\le j\le i$, is good. For $1\le j\le i$ both heaps of $s_j$ are non-empty, and $s_j$ has at least one peelable pair.
\item Let $\pi$ be a path from $\sigma$, with states $s_0,\dots,s_m$. Then the state $s_m=(M,D)$ is a target, and $w(\operatorname{sink}(M))=\omega(\sigma)$.
\end{enumerate}
\end{lemma}"""),
 (r"""\Step{1} The base $s_0$ is good by definition. By Lemma~\ref{A:lem:good} and induction on $i$, every $s_i$ is good, and for $i\ge1$ both heaps are non-empty. For $i\ge1$, $(T_i\setminus\{u_i\},u_i)$ is a peelable pair of $s_i$ by (P4); this part of (P4) follows from (H1) and uses no hypothesis.""",
  r"""\Step{1} (a) The base $s_0$ is good by definition. By Lemma~\ref{A:lem:good} and induction on $j$, every $s_j$ is good, and for $j\ge1$ both heaps are non-empty. For $j\ge1$, $(T_j\setminus\{u_j\},u_j)$ is a peelable pair of $s_j$ by (P4); this part of (P4) follows from (H1) and uses no hypothesis. The argument does not use that the sequence can be continued to a path."""),
 (r"""\Step{2} The support of $s_m$ is $V$. Each step adds $1$ to the degree of the $M$-heap""",
  r"""\Step{2} (b) A path is a sequence as in (a) with $i=m$, so Step 1 applies to it. The support of $s_m$ is $V$. Each step adds $1$ to the degree of the $M$-heap"""),
 (r"By Lemma~\ref{A:lem:paths}, whose Step 1 applies to initial segments of paths, $s_i$ is good",
  r"By Lemma~\ref{A:lem:paths}(a), $s_i$ is good"),
 (r"\Step{3} By Lemma~\ref{A:lem:paths}, every path ends at a target",
  r"\Step{3} By Lemma~\ref{A:lem:paths}(b), every path ends at a target"),
 # item 7
 (r"Each of these complements contains two of the $y_i$, so none is a triple",
  r"Each of these complements contains at least two of the $y_i$, so none is a triple"),
]

# ---- paper version 2, item 8: in Step 3 of the proof of the interval lemma the letter t stood both for
# an index and for the vertex v_t; the vertex is now called w.  Only the letter changes.
import re as _re
# paper version 2, item 15: Stanley's article was read (22 Dec 2026); cite it directly
EDITS_B_V2 = [
 (r"(\cite[Theorem~2.5]{Stanley95}, as quoted in \cite[Lemma~2.3]{DFvW20}; it is",
  r"(\cite[Theorem~2.5]{Stanley95}; it is"),
]

# paper version 3, item 8: one spelling in the Definitions section, one stray space left by the removal of a tag
EDITS_DEFS_V3 = [
 (r"is accompanied by a formalisation in Lean~4", r"is accompanied by a formalization in Lean~4"),
]
EDITS_B_V3 = [
 ("it is of type~I\n, so there are", "it is of type~I, so there are"),
]

def rename_vertex_t(s):
    a = s.index(r"Write $v=v_i$, $y=v_j$, $t$ also for the vertex $v_t$.")
    b = s.index(r"Since the classes with odd index are the $V_a$ and those with even index are the $W_{a,a+1}$, (3a) and (3b) cover all cases.")
    block = s[a:b]
    assert not _re.search(r"(?<![A-Za-z\\])w(?![A-Za-z])", block), "the letter w is already in use"
    block = block.replace(r"Write $v=v_i$, $y=v_j$, $t$ also for the vertex $v_t$. We know $v\sim y$ and must show $v\sim t$ and $t\sim y$.",
                          r"Write $v=v_i$, $w=v_t$ and $y=v_j$. We know $v\sim y$ and must show $v\sim w$ and $w\sim y$.")
    assert "v_t" in block and block.count("v_t") == 1
    head, rest = block.split("\n", 1)     # the first line is done
    rest, k = _re.subn(r"(?<![A-Za-z\\])t(?![A-Za-z])", "w", rest)
    assert k == 42, k
    return s[:a] + head + "\n" + rest + s[b:]
