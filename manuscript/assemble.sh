#!/bin/sh
# Builds the single-file manuscript fhm-proof.tex from its parts and compiles it.
cd "$(dirname "$0")"
{ cat preamble.tex; printf '%s\n' '\begin{document}'; cat front.tex
  printf '\n%s\n' '\part*{Part A. Independence number at most three}'; cat part-A.tex
  printf '\n%s\n' '\part*{Part B. Independence number at least four, and the main theorem}'; cat part-B.tex
  printf '\n%s\n' '\end{document}'; } > fhm-proof.tex
pdflatex -interaction=nonstopmode -halt-on-error fhm-proof.tex >/dev/null && pdflatex -interaction=nonstopmode -halt-on-error fhm-proof.tex >/dev/null && pdflatex -interaction=nonstopmode -halt-on-error fhm-proof.tex | grep -E "Output written|undefined|multiply"
rm -f fhm-proof.aux fhm-proof.log fhm-proof.out
