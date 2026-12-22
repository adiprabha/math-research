# Research conventions

This repo is an autonomous mathematical research project on an open problem (see PROBLEM.md).

## Files
- `PROBLEM.md` — frozen statement, definitions, what counts as done. Do not edit.
- `STATE.md` — short: verified results, open gaps in priority order, current round. Rewrite it at the end of every session.
- `LOG.md` — append-only. One entry per session: date, what was tried, outcome. Failed approaches go here, one line each, so they are never retried blindly.
- `lemmas/L<n>.md` — one file per claim, header `status: claimed | verified | refuted`.
- `reviews/L<n>.md` — adversarial review of a lemma, written by a different agent than the author.
- `experiments/` — scripts and their outputs. Exact arithmetic for anything decisive.

## Rules
1. Read PROBLEM.md, STATE.md, and the last 10 lines of LOG.md before doing anything.
2. A lemma is `verified` only after a separate subagent, which has not seen the proof being written, tries to break it and fails. Agreement is not verification.
3. A refutation needs an explicit counterexample or a named gap in a named step.
4. Never let a `claimed` lemma be used as a hypothesis for another lemma without marking the dependency.
5. Before announcing a solution, re-check the literature for a prior resolution (arXiv, recent preprints, alternative terminology).
6. Work on a branch, commit incremental progress, open a PR; do not merge, do not make the repo public.
