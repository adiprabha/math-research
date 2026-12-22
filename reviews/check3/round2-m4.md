# Referee report on manuscript.tex

## First (and only) step found that does not follow

Proposition "prop:heaps" (Section "Pieces with supports and weights"), proof, Step 2 (lines 526-527),
and the display in Step 3 that depends on it (lines 529-533).

Quoted, Step 2: "If some m_g>=2, then psi(x)=0, because (z^{supp(g)})^2=0, the support being non-empty. So psi(x)!=0 only
if x=x^A for a set A of pieces, and then psi(x^A)=t^{w(A)}z^{supp(A)}".
Quoted, Step 3: "-log J(t)=sum_A t(A) t^{w(A)} z^{supp(A)}, summed over all non-empty sets A of pieces."

Why it fails: if two different pieces of A have intersecting supports, then psi(x^A)=0 (a square z_v^2 occurs), not
t^{w(A)}z^{supp(A)}. The proof only treats repeated pieces, not distinct pieces with overlapping supports.
Overlaps do occur in the system to which the proposition is applied (M-heaps, intersecting pairs).

Counterexample to the Step 3 display: V={1,2,3}, G with the single edge 13, so B is the path 1-2-3 and G is claw-free,
net-free, alpha=2. The pieces are e={1,2}, f={2,3}, N-adjacent, no big pieces. Then J(t)=1-t(z1z2+z2z3) and
-log J(t)=t(z1z2+z2z3), since (z1z2+z2z3)^2=0. The display gives an extra term t^2 z1z2z3 from A={e,f}, t(A)=1.

Step 4 (lines 535-539) then fails too: it identifies the pairs (A,o), for all A of weight b and support S, with connected
heaps, but a heap (Definition "def:heap") requires pairwise disjoint supports. {e,f} above is not a heap.

Statement: still true. The two slips cancel.
Repair: in Step 2 add "if two distinct pieces g,h with m_g,m_h>=1 have a common support vertex v, then psi(x)=0 because
z_v^2=0"; so psi(x)!=0 exactly for x=x^A with A having pairwise disjoint supports. In Steps 3 and 4 sum over non-empty
sets A of pieces with pairwise disjoint supports. These are exactly the sets underlying heaps. Nothing downstream changes,
since later sections use only the statement.

## Further steps

No other step that does not follow was found.

## Coverage

Checked line by line by hand, no computer verification. See the final message for detail.
