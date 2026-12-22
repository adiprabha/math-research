# Check of the outside audit of the Lean statement (FHM-Lean-Statement-Audit.md)

Checked by the director on 2026-12-22 16:51 UTC. The audit was treated as unverified. Files it reviewed, by its SHA-256 digests:
`lean/TheoremA/TheoremA/Statement.lean` (209bee66…, 128 lines) and
`experiments/lean-full/audit/FinalStatement.lean` (b5b4f75a…, 138 lines) — both digests equal those of the committed
files. Checks: `experiments/outside-statement-audit/` (check_audit.py + log: exact enumeration of all colourings;
StatementAuditExtra.lean + log: compiled with Lean 4.34.0 against the audited build, no error).

**Result: every finding is confirmed; two statements of the audit are corrected (they concern what was supplied to
the auditor, not the mathematics); the three objects it could not inspect are located and mean what it assumed.
No error in the formalization was found.**

| Audit section | Finding | Check | Result |
|---|---|---|---|
| 1 chromSym | finite-variable specialization of X_G; line refs 16–20 | lines match; definition read | confirmed |
| 2 EPositive | equivalent to e-positivity; witness unique | the same equivalence and uniqueness are proved in Lean: `Check5.expansion_iff`, `epositive_iff`, `fhm_textbook` (∃! c) in Bridge5.lean / FinalStatement.lean | confirmed |
| 2 | X_{P3} = e1e2 + 3e3 | enumeration, N = 3 | confirmed |
| 3 claw, net | edge lists exact | `claw_adj_iff`, `net_adj_iff` (Statement.lean 83–86, by decide) | confirmed |
| 4 HasInduced | induced containment | `hasInduced_iff_mathlib`, `hasInduced_iff_set` in the audit files | confirmed |
| 5 scope | fhm_unfolded has exactly two graph hypotheses; Type 0 loses nothing | read lines 12–22; `fhm_textbook`, `fhm_manuscript` are stated for `Type u` (finalstatement.log) | confirmed |
| 6 vacuity | X_claw(x,y) = e1²e2 − 2e2²; X_net(x,y,z) = 6e1e2e3 − 6e3² | enumeration N = 2, 3; also full claw expansion e211 − 2e22 + 5e31 + 4e4 (N = 4) | confirmed |
| 7 sanity theorems | assessments of each theorem; line refs | lines match | confirmed |
| 7 | "no request for the axioms of P7_epos" | true | added: `P7_epos'` depends on [propext, Classical.choice, Quot.sound] (StatementAuditExtra.log) |
| 7 | tables of e-coefficients of C8 and P7 | enumeration of all colourings with N = 8, 7 variables (5,475 and 1,520 monomials compared) | confirmed, all entries |
| 8 gap | IsExpansion, C8, P7 not inspectable | see below | located; mean what was assumed |

## The three objects the audit could not inspect
- **`IsExpansion`**: `experiments/lean-full/audit/Bridge5.lean` l. 18, namespace `Check5` (first written for
  check 5: `experiments/check5/Bridge5.lean`; the two files agree up to line 335, the audit copy has additions after
  it). `IsExpansion G c : Prop := XG G = ∑ l, c l • eLam l` with `c : (Fintype.card V).Partition → ℚ`.
  - index type: Mathlib's `Nat.Partition n` (a multiset of positive integers with sum n), n = number of vertices —
    exactly the partitions of n;
  - `eLam l = (l.parts.map eInf).prod`, `eInf k` = the power series in the variables x_0, x_1, … with coefficient 1
    at the squarefree monomials of degree k and 0 elsewhere — the elementary symmetric function e_k, and e_λ;
  - `XG G` = the power series whose coefficient at a monomial d is the number of proper colourings κ : V → ℕ with
    ∏ x_{κ(v)} = x^d (`Nat.card`; finiteness of the set is `XG_finite`) — the chromatic symmetric function in
    infinitely many variables (colours numbered from 0).
  So `IsExpansion` is the intended statement "c is a family of coefficients of X_G in the basis (e_λ)".
- **`P7`, `C8`**: `experiments/lean-full/audit/DefTests.lean` l. 75–76, namespace `AuditFHM`:
  `mk 7 [(0,1),…,(5,6)]`, `mk 8 [(0,1),…,(6,7),(7,0)]` with `mk n l = SimpleGraph.fromRel (fun i j => (i,j) ∈ l)`
  (l. 73). Proved in Lean in the follow-up file: `P7.Adj i j ↔ i+1 = j ∨ j+1 = i` and
  `C8.Adj i j ↔ (i+1) % 8 = j ∨ (j+1) % 8 = i`. They are the path on 7 vertices and the cycle on 8 vertices.

## Corrections to the audit
1. "The attachments do not specify a pinned Mathlib revision": the revision is pinned in the Lake manifests
   (Mathlib 5ed2965, toolchain Lean 4.34.0); the manifests were not among the two files given to the auditor.
2. "The source declaration and printed type of the imported FHM.fhm are unavailable": it is
   `lean/FHM/final/FHMFinal.lean`; printed type in StatementAuditExtra.log:
   `fhm : ∀ (V : Type) [Fintype V] [DecidableEq V] (G : SimpleGraph V), ClawFree G → NetFree G → EPositive G`.
3. (Not an error) The audit's remark that C8_epos and P7_epos are direct applications of `fhm` and "supply no
   independent coefficient calculation" is right; the independent calculation is now in check_audit.py.

Limits: StatementAuditExtra.lean was compiled by `lean` only (not re-checked by the second kernel); it adds
nothing to the trust base of `FHM.fhm`. The audit's verdict ("faithful with caveats") is recorded as the outside
auditor's statement.
