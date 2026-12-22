"""Concrete meaning test for chromSym / e-positivity (independent re-implementation of the
Challenge.lean definition).  chromSym(N,G) is computed literally as the sum over all maps
V -> {0..N-1}; the e-expansion is found by exact triangular elimination and then checked for
EVERY N = 0..n+2 (the 'for all N, one P' form)."""
from itertools import product, combinations
from collections import Counter

def chrom(N, n, E):
    c = Counter()
    for k in product(range(N), repeat=n):
        if all(k[u] != k[v] for u, v in E):
            m = [0]*N
            for x in k: m[x] += 1
            c[tuple(m)] += 1
    return c
def mul(p, q):
    r = Counter()
    for a, x in p.items():
        for b, y in q.items(): r[tuple(i+j for i, j in zip(a, b))] += x*y
    return r
def e(N, j):
    return Counter({tuple(int(i in S) for i in range(N)): 1 for S in combinations(range(N), j)})
def e_lam(N, lam):
    r = Counter({(0,)*N: 1})
    for j in lam: r = mul(r, e(N, j))
    return r
def conj(m):
    return tuple(sum(1 for x in m if x > i) for i in range(max(m, default=0)))
def expand(n, E):
    """leading (lex-largest) monomial x^mu of a symmetric poly is that of e_{mu'}"""
    p, out = chrom(n, n, E), {}
    while any(p.values()):
        m = max(k for k, v in p.items() if v); lam, a = conj([x for x in m if x]), p[m]
        out[lam] = a
        for k, v in e_lam(n, lam).items(): p[k] -= a*v
    return out
G = {
 "empty graph": (0, []), "K1": (1, []), "2K1": (2, []), "K2": (2, [(0,1)]),
 "K3 (twins)": (3, [(0,1),(1,2),(0,2)]), "K2+K1": (3, [(0,1)]),
 "C4": (4, [(0,1),(1,2),(2,3),(3,0)]), "C5": (5, [(i,(i+1)%5) for i in range(5)]),
 "C4 with a twin": (5, [(0,1),(1,2),(2,3),(3,0),(4,0),(4,1),(4,3)]),
 "claw (not PCA)": (4, [(0,1),(0,2),(0,3)]),
}
for name, (n, E) in G.items():
    x = expand(n, E)
    ok = True
    for N in range(n+3):
        r = Counter()
        for lam, a in x.items():
            for k, v in e_lam(N, lam).items(): r[k] += a*v
        ok &= {k: v for k, v in r.items() if v} == dict(chrom(N, n, E))
    print(f"{name:16s} n={n}", " + ".join(f"{a}*e{list(l)}" for l, a in sorted(x.items())),
          "| e-positive:", all(a >= 0 for a in x.values()), f"| one P for all N<={n+2}:", ok)
