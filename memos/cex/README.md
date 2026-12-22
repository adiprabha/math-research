# Counterexample engineer — raw results (director's record; NO report was written by the agent)

The engineer subagent was stopped (by the owner or the app) at about 02:36 UTC 22 Dec 2026 before writing REPORT.md.
What follows is read off its logs by the director; code in src/ is the agent's and was not reviewed.

## Exhaustive (exact integers; generator: own vertex-extension with nauty canonical forms, src/gen.cpp, src/big.cpp)
All connected CN-free graphs with α ≥ 3 (gen_a3.log; counts equal Astra #5's census exactly):
  n = 10: 10,219   n = 11: 53,725   n = 12: 308,098   n = 13: 2,085,204   n = 14: 18,387,659
All elementary coefficients of every one of them (res/n*A.txt, "DONE" lines; method A):
  n = 12: 8,446,694 coefficients, negative_graphs = 0        (methods A and B on all graphs: mismatches = 0)
  n = 13: 62,016,404 coefficients, negative_graphs = 0       (A vs B on every 40th graph: 0 mismatches)
  n = 14: 567,959,700 coefficients, negative_graphs = 0      (A vs B on every 300th graph: 0 mismatches)
  n = 5..11 likewise (res/n5.txt … res/n11.txt).
n = 15 was in progress (res/big15.txt: 503,823 graphs with ≤ 31 edges done, 0 negative) — INCOMPLETE, no claim.
Controls (controls.txt): claw −2e_22, net −6e_33 reproduced; all 13,598 graphs n ≤ 8 by two methods agree.

So, with α ≤ 2 known (Foley–Hoàng–Merkel) : no counterexample to FHM on ≤ 14 vertices. This is an independent
implementation from Astra #5's (L307); the two agree on every class count.

## Non-exhaustive searches (no negative found; NOT coverage claims)
res/b*_*.txt, res/blow57_16.txt: clique blow-ups of small cores to total order ≤ 28, smallest ratios listed.
ann/*.txt: simulated annealing / extension searches at orders 12–18 (lowest positive ratios listed).
res/fam*.txt: induced subgraphs of the icosahedron etc.
