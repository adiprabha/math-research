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
