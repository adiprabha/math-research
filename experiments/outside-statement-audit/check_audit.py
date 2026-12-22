#!/usr/bin/env python3
"""Independent exact check of the numerical claims in reviews/outside/FHM-Lean-Statement-Audit.md.
Method (different from the audit's edge-subset / Newton method): X_G(x_1..x_N) is computed as an explicit
polynomial by enumerating ALL colourings V -> [N] with N = |V| (so no e_k is lost), and compared, as a
polynomial with integer coefficients, with sum_lambda c_lambda e_lambda(x_1..x_N).  Equality of polynomials
in N = n variables determines the c_lambda uniquely (e_1..e_n are algebraically independent)."""
import itertools, sys
from collections import Counter

def XG(n, edges, N):
    adj = [[] for _ in range(n)]
    for a, b in edges:
        adj[max(a, b)].append(min(a, b))
    out = Counter()
    col = [0] * n
    def rec(v, mono):
        if v == n:
            out[tuple(mono)] += 1; return
        for c in range(N):
            if all(col[u] != c for u in adj[v]):
                col[v] = c; mono[c] += 1
                rec(v + 1, mono)
                mono[c] -= 1
    rec(0, [0] * N)
    return out

def mul(p, q):
    r = Counter()
    for a, x in p.items():
        for b, y in q.items():
            r[tuple(i + j for i, j in zip(a, b))] += x * y
    return r

def e(k, N):
    r = Counter()
    for t in itertools.combinations(range(N), k):
        m = [0] * N
        for i in t: m[i] = 1
        r[tuple(m)] = 1
    return r

def expand(coeffs, N):
    tot = Counter()
    for lam, c in coeffs.items():
        p = Counter({tuple([0] * N): 1})
        for k in lam:
            p = mul(p, e(k, N))
        for m, x in p.items():
            tot[m] += c * x
    return +tot

def check(name, n, edges, N, coeffs):
    lhs = +XG(n, edges, N); rhs = expand(coeffs, N)
    ok = lhs == rhs
    print(f"{name}: N={N}, monomials={len(lhs)}, equal={ok}")
    return ok

ok = True
claw = [(0, 1), (0, 2), (0, 3)]
net = [(0, 1), (1, 2), (0, 2), (0, 3), (1, 4), (2, 5)]
# audit section 6: two-variable claw, three-variable net (terms with a part > N vanish)
ok &= check("claw, N=2: e1^2 e2 - 2 e2^2", 4, claw, 2, {(2, 1, 1): 1, (2, 2): -2})
ok &= check("net,  N=3: 6 e1 e2 e3 - 6 e3^2", 6, net, 3, {(3, 2, 1): 6, (3, 3): -6})
# full expansions (N = n), to confirm that the displayed coefficients are those of the full X_G
ok &= check("claw, N=4: e211 - 2 e22 + 5 e31 + 4 e4", 4, claw, 4, {(2, 1, 1): 1, (2, 2): -2, (3, 1): 5, (4,): 4})
ok &= check("P3,   N=3: e21 + 3 e3", 3, [(0, 1), (1, 2)], 3, {(2, 1): 1, (3,): 3})
P7 = [(i, i + 1) for i in range(6)]
C8 = [(i, (i + 1) % 8) for i in range(8)]
ok &= check("P7,   N=7 (audit table)", 7, P7, 7, {(7,): 7, (6, 1): 5, (5, 2): 13, (4, 3): 17, (4, 2, 1): 6,
                                                  (3, 3, 1): 4, (3, 2, 2): 11, (2, 2, 2, 1): 1})
if len(sys.argv) > 1 and sys.argv[1] == "c8":
    ok &= check("C8,   N=8 (audit table)", 8, C8, 8, {(8,): 56, (6, 2): 40, (5, 3): 64, (4, 4): 36, (4, 2, 2): 24,
                                                      (3, 3, 2): 32, (2, 2, 2, 2): 2})
print("ALL OK" if ok else "MISMATCH")
