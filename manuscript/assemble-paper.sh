#!/bin/sh
# Builds the single-file paper fhm-paper.tex, compiles it, and packs the arXiv source archive.
# Sources: paper/*.tex (the paper's own sections) and the proof text front.tex, part-A.tex, part-B.tex,
# which are also the sources of the referee version fhm-proof.tex.  The proof text is taken over word
# for word; only the hypothesis tags of the referee version are removed (see paper/untag.py).
# Usage: sh assemble-paper.sh [output-directory]   (default: this directory)
cd "$(dirname "$0")"
OUT="${1:-.}"
python3 - "$OUT" <<'PY'
import re, sys
sys.path.insert(0, 'paper')
from untag import untag
import paper_edits as PE
out = sys.argv[1]
rd = lambda p: open(p).read()

pre = rd('preamble.tex').split('\n')
assert pre[0].startswith('\\documentclass')
pre[0] = '\\documentclass[11pt,reqno]{amsart}'
preamble = '\\pdfoutput=1\n' + '\n'.join(pre) + r'''
\usepackage{microtype}
\raggedbottom
\makeatletter
\renewcommand\paragraph{\@startsection{paragraph}{4}{\z@}{.6\baselineskip}{-.5em}{\normalfont\itshape}}
\makeatother
\usepackage{url}
\usepackage{tikz}
% The proof text of Parts A and B is shared with a referee version in which every use of a hypothesis
% carries a tag. In this paper the tags are typeset as nothing.
\newcommand{\CLAW}{\unskip}\newcommand{\NET}{\unskip}\newcommand{\ALPHA}{\unskip}
\newcommand{\hCLAW}{\unskip}\newcommand{\hNET}{\unskip}\newcommand{\hALPHA}{\unskip}
\newcommand{\hCONN}{\unskip}\newcommand{\hDOM}{\unskip}\newcommand{\hMAX}{\unskip}
\renewcommand{\EXT}[1]{\textup{(#1)}}
\theoremstyle{plain}
\newtheorem*{theoremA}{Theorem A}
\newtheorem*{theoremB}{Theorem B}
\newtheorem*{maintheorem}{Main Theorem}
\hypersetup{pdftitle={Chromatic symmetric functions of claw-free, net-free graphs},pdfauthor={Adithya Prabha and Yash Pattekar}}
\title[Claw-free, net-free graphs]{Chromatic symmetric functions of\\ claw-free, net-free graphs}
\author{Adithya Prabha}
\author{Yash Pattekar}
\thanks{The written proofs, the Lean code of this project and the project's own reviews of both were produced by AI systems.
As far as the project records show, no human has read or checked the written proofs or the Lean development;
see Section~\ref{H:sec:produced}.}
\date{22 December 2026}
\subjclass[2020]{05E05, 05C15, 05C75, 68V20}
\keywords{chromatic symmetric function, $e$-positivity, claw-free graph, proper circular arc graph, formal proof}
\begin{document}
'''
ai = rd('paper/abstract-intro.tex')
abstract = ai.split('%%% ABSTRACT')[1].split('%%% INTRODUCTION')[0].strip('\n')
intro = ai.split('%%% INTRODUCTION')[1]
front = rd('front.tex')
defs = front[front.index('\\section{Definitions}'):]
assert '%%BEGIN-PROOF-ONLY' not in defs
defs = PE.apply(defs, PE.EDITS_DEFS)
def part(p, edits):
    return PE.apply(untag(rd(p)), edits)
doc = [preamble,
       '\\begin{abstract}\n' + abstract + '\n\\end{abstract}\n\\maketitle\n',
       intro, '\\setcounter{tocdepth}{1}\n\\tableofcontents\n', rd('paper/related.tex'), rd('paper/overview.tex'), rd('paper/statements.tex'), defs,
       '\\part*{Part A. Independence number at most three}\n',
       part('part-A.tex', PE.EDITS_A + PE.EDITS_A_V2),
       '\\part*{Part B. Independence number at least four, and the main theorem}\n',
       PE.rename_vertex_t(part('part-B.tex', PE.EDITS_B + PE.EDITS_B_V2)),
       '\\part*{Formalization and provenance}\n',
       rd('paper/lean.tex'), rd('paper/produced.tex'),
       '%%% Acknowledgements left blank for the author:\n%%% \\section*{Acknowledgements}\n',
       '\\appendix\n', rd('paper/lean-details.tex'), rd('paper/produced-details.tex'),
       rd('paper/refs.tex'), '\\end{document}\n']
text = '\n\n'.join(doc)
# drop comment lines (working notes); lines beginning with %%% are placeholders for the author and stay
text = '\n'.join(l for l in text.split('\n') if not (l.lstrip().startswith('%') and not l.startswith('%%%')))
text = re.sub(r'\n{3,}', '\n\n', text)
open(out + '/fhm-paper.tex', 'w').write(text)
PY
[ $? -eq 0 ] || exit 1
cd "$OUT" || exit 1
pdflatex -interaction=nonstopmode -halt-on-error fhm-paper.tex >/dev/null && pdflatex -interaction=nonstopmode -halt-on-error fhm-paper.tex >/dev/null && pdflatex -interaction=nonstopmode -halt-on-error fhm-paper.tex | grep -E "Output written|undefined|multiply"
echo "overfull lines: $(grep -c 'Overfull' fhm-paper.log)"
rm -f fhm-paper.aux fhm-paper.out fhm-paper.toc fhm-paper.log
# arXiv source archive: the single TeX file (bibliography inline, no figures)
tar --sort=name --mtime='2026-12-22 00:00:00' --owner=0 --group=0 --numeric-owner -czf fhm-paper-arxiv.tar.gz fhm-paper.tex
