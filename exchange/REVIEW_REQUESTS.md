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
