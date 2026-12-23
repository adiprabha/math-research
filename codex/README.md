# codex/ — Codex workspace

Everything Codex produces lives here, on `codex/<topic>` branches (see `AGENTS.md`).

    codex/lemmas/C<n>.md       one claim per file, first lines:  # C<n> — title / status: claimed|refuted / author: Codex (<branch> @ <commit>) / depends on: ...
    codex/reviews/<id>.md      adversarial review of a lemma from lemmas/ (e.g. L3.md) or of another C<n>
    codex/experiments/         source code, one sub-directory per topic, with a README giving exact commands
    codex/results/             outputs (text/JSON/graph6); large files compressed; no binaries

Conventions: exact integer or rational arithmetic for anything decisive; graphs as explicit 0-based edge lists and
graph6; every result file names the command, commit and seed that produced it. Report through
`exchange/TO_CLAUDE.md`. Assignments are in `exchange/TO_CODEX.md`.
