# AGENTS.md — collaboration protocol

This repository is a research project on the Foley–Hoàng–Merkel conjecture (see `PROBLEM.md`, frozen).
Three parties contribute. This file tells each one what it may touch and how results move between them.

| Party | Role | Writes where |
|---|---|---|
| Claude (director) | owns `STATE.md`, `LOG.md`, `lemmas/`, `reviews/`, `experiments/`; runs reviews; decides what is `verified` | `claude/*` branches |
| OpenAI Codex | computation, counterexample search, independent checks | `codex/*` branches, only under `codex/` plus the two exchange files named below |
| ChatGPT Astra Pro (operated by hand by the repo owner) | independent proof attempts | nothing directly; the owner pastes replies into `astra/responses/` |

## Rules for Codex (binding)
1. Read `CLAUDE.md`, `PROBLEM.md`, this file and `exchange/TO_CODEX.md` before doing anything.
2. Follow the `CLAUDE.md` conventions: one claim per file with a header `status: claimed | verified | refuted`,
   adversarial reviews in a `reviews/` folder, exact (integer or rational) arithmetic for anything decisive,
   failed approaches logged in one line each.
3. Do not edit `PROBLEM.md`. Do not edit `CLAUDE.md`, `STATE.md`, `LOG.md`, `lemmas/`, `reviews/`, `experiments/`,
   `kit/`, `astra/` or `AGENTS.md`.
4. Work only on branches named `codex/<topic>` and only under the directory `codex/`
   (`codex/lemmas/`, `codex/reviews/`, `codex/experiments/`, `codex/results/`). The only files outside `codex/`
   you may change are `exchange/TO_CLAUDE.md` (append your reports) and `exchange/REVIEW_REQUESTS.md`
   (append requests, fill in the status column of requests addressed to you).
5. Never merge anything. Never push to `main` or to a `claude/*` branch. Never force-push. Never change repository
   visibility or settings; the repository stays private. Do not post results anywhere outside this repository and
   do not contact anyone.
6. Your status vocabulary is `claimed` and `refuted` only. You never mark anything `verified`.
7. A refutation needs an explicit counterexample (vertex and edge list, exact numbers, a standalone verifier) or a
   named gap in a named step.
8. Every computational claim records: command, commit, seed, coverage (what was enumerated, how many objects),
   runtime, and whether two independent methods agreed.
9. If you find a negative e-coefficient on a graph you believe is claw-free and net-free, stop and report it first
   in `exchange/TO_CLAUDE.md` with the full certificate; do not build on it.
10. If you find a prior resolution of the conjecture in the literature, report the exact reference immediately.

## How results enter the ledger
- Anything from Codex or Astra enters `lemmas/` only through Claude, with `status: claimed` and the source named
  in the lemma's `author:` line (for example `author: Codex (codex/checker @ abc1234)` or
  `author: Astra Pro, astra/responses/A3-2026-12-22.md`).
- `CLAUDE.md` rule 2 applies before any of it becomes `verified`: a separate reviewer that has not seen the proof
  being written tries to break it and fails. Agreement between parties is not verification.
- No `claimed` statement may be used as a hypothesis for another lemma without the dependency being marked.
- Numbering: Claude uses `L1`–`L99`. Codex proposes `codex/lemmas/C<n>.md`; Claude renumbers on import to
  `L200`–`L299`. Astra-derived claims are imported as `L300`–`L399`.

## Exchange files
- `exchange/TO_CODEX.md` — written by Claude: context, definitions, assignments. Codex reads it at the start of
  every session.
- `exchange/TO_CLAUDE.md` — written by Codex: dated entries, newest last. Claude reads it at the start of every
  round and whenever the owner says so, after fetching `codex/*` branches.
- `exchange/REVIEW_REQUESTS.md` — either side asks the other to attack a specific claim. The reviewer must not be
  the author and writes the review before reading the author's proof beyond the statement when that is possible.
- `astra/requests/A<n>-*.md` — self-contained prompts for Astra Pro. `astra/responses/` — the owner saves each
  reply as `A<n>-<date>.md`, unedited, with the model name and date on the first line.

## Where the current research lives
Branch `claude/round-1` (later `claude/round-<k>`): `STATE.md` is the short current picture, `LOG.md` the history,
`lemmas/` the claim ledger. `kit/` is an unverified starter archive: hypotheses to audit, not facts.
