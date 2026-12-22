#!/bin/sh
# Builds the single-file paper fhm-paper.tex from the paper sections (paper/*.tex) and the proof text
# (front.tex, part-A.tex, part-B.tex -- the same sources as fhm-proof.tex), compiles it, and packs the
# arXiv source archive. Usage: sh assemble-paper.sh [output-directory]   (default: this directory)
cd "$(dirname "$0")"
OUT="${1:-.}"
{
  printf '%s\n' '\pdfoutput=1'
  cat preamble.tex
  cat <<'PRE'
\usepackage{url}
% hypothesis tags of Parts A and B, set in a lighter type than in the referee version
\newcommand{\CLAW}{{\footnotesize\textsf{[CLAW]}}}
\newcommand{\NET}{{\footnotesize\textsf{[NET]}}}
\newcommand{\ALPHA}{{\footnotesize\textsf{[ALPHA]}}}
\newcommand{\hCLAW}{{\footnotesize\textsf{[CLAW]}}}
\newcommand{\hNET}{{\footnotesize\textsf{[NET]}}}
\newcommand{\hALPHA}{{\footnotesize\textsf{[ALPHA$\ge$4]}}}
\newcommand{\hCONN}{{\footnotesize\textsf{[CONN]}}}
\newcommand{\hDOM}{{\footnotesize\textsf{[DOM]}}}
\newcommand{\hMAX}{{\footnotesize\textsf{[MAX]}}}
\hypersetup{pdftitle={Claw-free, net-free graphs are e-positive, given that proper circular arc graphs are}}
\title{Claw-free, net-free graphs are $e$-positive,\\ given that proper circular arc graphs are\\[4pt]
\large With a formalization in Lean~4}
\author{}
\date{22 December 2026}
\begin{document}
\maketitle
\begin{abstract}
PRE
  sed -n '/^%%% ABSTRACT/,/^%%% INTRODUCTION/p' paper/abstract-intro.tex | sed '1d;$d'
  printf '%s\n' '\end{abstract}' '\setcounter{tocdepth}{1}' '\tableofcontents' ''
  sed -n '/^%%% INTRODUCTION/,$p' paper/abstract-intro.tex | sed '1d'
  printf '\n'; cat paper/related.tex
  printf '\n'; cat paper/overview.tex
  printf '\n'; sed -n '/^\\section{Statements}/,$p' front.tex | sed '/^%%BEGIN-PROOF-ONLY/,/^%%END-PROOF-ONLY/d'
  printf '\n%s\n' '\part*{Part A. Independence number at most three}' '\addcontentsline{toc}{part}{Part A. Independence number at most three}'; cat part-A.tex
  printf '\n%s\n' '\part*{Part B. Independence number at least four, and the main theorem}' '\addcontentsline{toc}{part}{Part B. Independence number at least four, and the main theorem}'; cat part-B.tex
  printf '\n%s\n' '\part*{Formalization and provenance}' '\addcontentsline{toc}{part}{Formalization and provenance}'
  cat paper/lean.tex
  printf '\n'; cat paper/produced.tex
  printf '\n%s\n' '\section*{Acknowledgements}' '' ''
  cat paper/refs.tex
  printf '\n%s\n' '\end{document}'
} | grep -v '^[[:space:]]*%' > "$OUT/fhm-paper.tex"
cd "$OUT" || exit 1
pdflatex -interaction=nonstopmode -halt-on-error fhm-paper.tex >/dev/null && pdflatex -interaction=nonstopmode -halt-on-error fhm-paper.tex >/dev/null && pdflatex -interaction=nonstopmode -halt-on-error fhm-paper.tex | grep -E "Output written|undefined|multiply|Overfull" 
grep -c "Overfull" fhm-paper.log
rm -f fhm-paper.aux fhm-paper.out fhm-paper.toc
# arXiv source archive: the single TeX file (bibliography inline, no figures)
tar --sort=name --mtime='2026-12-22 00:00:00' --owner=0 --group=0 --numeric-owner -czf fhm-paper-arxiv.tar.gz fhm-paper.tex
rm -f fhm-paper.log
