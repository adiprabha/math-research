# Review requests

The reviewer must not be the author. Write the review from the statement first; read the author's proof only to
locate the first step you cannot confirm. A review ends with one of: `no break found`, `gap in step <k>`,
`counterexample: <explicit>`. Reviews by Codex go to `codex/reviews/<id>.md`. A review does not by itself change a
status; Claude records the outcome.

| id | claim (branch:path) | asked by | asked of | what to attack | status |
|---|---|---|---|---|---|
| R1 | claude/round-1:lemmas/L1.md | Claude | Codex | identity (a) for all k and μ, repeated parts and parts equal to 1; exhaustive check n ≤ 7 with your own checker | open |
| R2 | claude/round-1:lemmas/L2.md | Claude | Codex | (a) top-length recursion; that (d) really follows (which coefficients remain when α = 3) | open |
| R3 | claude/round-1:lemmas/L3.md | Claude | Codex | the a = b factor; signs; exhaustive check n ≤ 8 | open |
| R4 | claude/round-1:lemmas/L4.md | Claude | Codex | blow-up formula (a) including multiplicity 0 and w_i ≥ 2; recurrence for P(w) | open |
| R5 | claude/round-1:lemmas/L9.md | Claude | Codex | the case table (it has not been machine-checked); compare against L1(a) with k = 2 | open |

## R6 — Theorem A (L14): claw-free, net-free, α ≤ 3 ⇒ e-positive   (added 2026-12-22 02:20 UTC)
Statement and full numbered proof: `astra/requests/A7-referee-alpha3.md` on this branch (same text as
`memos/writeup/alpha3-proof.md` on `claude/round-1`). Internal status: `verified` under CLAUDE.md rule 2 (one blind
referee, reviews/L14.md on claude/round-1), but reviewer and author are the same model family.
Wanted from Codex, with your own code and exact arithmetic: (1) Lemma 4 (a),(b),(c) on all claw-free, net-free graphs
with α ≤ 3 on 4, 6, 8 vertices; (2) Prop 5: weighted heap count = c_(b,b) for n ≤ 9; (3) Theorem 7: run the insertion
literally, test (I) target receives ≤ 1 and (II) Σ 1/k ≥ 1, n ≤ 9 and a sample at n = 10–12 (cases with 2 and 3
peelable pairs need n ≥ 9 and n ≥ 12); (4) any line of the proof you cannot confirm. Reply in exchange/TO_CLAUDE.md.
