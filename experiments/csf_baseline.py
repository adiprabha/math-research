"""Director's baseline checker (independent of kit/).  Exact integer/rational arithmetic.

Method: X_G = sum over stable set partitions pi of augmented monomial  m~_{type(pi)}.
So [m_lambda] X_G = (#stable partitions of type lambda) * prod_i r_i(lambda)!.
e_mu = sum_lambda M(lambda,mu) m_lambda, M = #0-1 matrices with row sums lambda, col sums mu.
Solve the linear system exactly (Fractions) to get the e-expansion.
"""
from fractions import Fraction
from itertools import combinations
from functools import lru_cache
from math import factorial
from collections import Counter

def partitions(n, maxpart=None):
    if maxpart is None: maxpart = n
    if n == 0:
        yield (); return
    for k in range(min(n, maxpart), 0, -1):
        for rest in partitions(n-k, k):
            yield (k,)+rest

@lru_cache(None)
def M01(rows, cols):
    """# 0-1 matrices with row sums `rows` (sorted tuple, zeros allowed) and column sums `cols`."""
    if not cols:
        return 1 if not any(rows) else 0
    c, rest = cols[0], cols[1:]
    n = len(rows); tot = 0
    for S in combinations(range(n), c):
        if all(rows[i] > 0 for i in S):
            new = list(rows)
            for i in S: new[i] -= 1
            tot += M01(tuple(sorted(new, reverse=True)), rest)
    return tot

def adjmasks(n, edges):
    adj = [0]*n
    for u, v in edges:
        adj[u] |= 1 << v; adj[v] |= 1 << u
    return adj

def stable_partition_types(n, edges):
    """Counter: type (partition of n) -> number of partitions of V into nonempty stable sets."""
    adj = adjmasks(n, edges)
    out = Counter()
    full = (1 << n) - 1
    def rec(rem, sizes):
        if rem == 0:
            out[tuple(sorted(sizes, reverse=True))] += 1; return
        v = (rem & -rem).bit_length() - 1
        cand = rem & ~adj[v] & ~(1 << v)
        # enumerate stable subsets of cand, add v
        def sub(c, cur, size):
            rec(rem & ~cur, sizes + [size])
            while c:
                w = (c & -c).bit_length() - 1
                c &= c - 1
                sub(c & ~adj[w], cur | (1 << w), size + 1)
        sub(cand, 1 << v, 1)
    rec(full, [])
    return out

def m_expansion(n, edges):
    out = {}
    for lam, cnt in stable_partition_types(n, edges).items():
        mult = 1
        for r in Counter(lam).values(): mult *= factorial(r)
        out[lam] = cnt * mult
    return out

@lru_cache(None)
def e_to_m_inverse(n):
    """Return (parts, inverse matrix) so that coefficient vector in e = Minv * coefficient vector in m."""
    parts = list(partitions(n))
    N = len(parts)
    # A[i][j] = [m_{parts[i]}] e_{parts[j]}
    A = [[Fraction(M01(parts[i], parts[j])) for j in range(N)] for i in range(N)]
    # invert by Gauss-Jordan
    I = [[Fraction(int(i == j)) for j in range(N)] for i in range(N)]
    for col in range(N):
        piv = next(r for r in range(col, N) if A[r][col] != 0)
        A[col], A[piv] = A[piv], A[col]; I[col], I[piv] = I[piv], I[col]
        p = A[col][col]
        A[col] = [x / p for x in A[col]]; I[col] = [x / p for x in I[col]]
        for r in range(N):
            if r != col and A[r][col] != 0:
                f = A[r][col]
                A[r] = [x - f*y for x, y in zip(A[r], A[col])]
                I[r] = [x - f*y for x, y in zip(I[r], I[col])]
    return parts, I

def e_expansion(n, edges):
    """dict partition -> integer coefficient c_lambda(G)."""
    if n == 0: return {(): 1}
    parts, Minv = e_to_m_inverse(n)
    m = m_expansion(n, edges)
    vec = [m.get(p, 0) for p in parts]
    out = {}
    for i, p in enumerate(parts):
        c = sum(Minv[i][j]*vec[j] for j in range(len(parts)))
        assert c.denominator == 1
        if c != 0: out[p] = int(c)
    return out

def T(n, edges):
    """|[q] chromatic polynomial| via stable partitions: chi(q)=sum_k a_k q(q-1)..(q-k+1)."""
    if n == 0: return None
    a = Counter()
    for lam, cnt in stable_partition_types(n, edges).items():
        a[len(lam)] += cnt
    return abs(sum(c * (-1)**(k-1) * factorial(k-1) for k, c in a.items()))

def induced(vs, edges):
    idx = {v: i for i, v in enumerate(vs)}
    return len(vs), [(idx[u], idx[v]) for u, v in edges if u in idx and v in idx]

def is_stable(S, E):
    return not any((min(a, b), max(a, b)) in E for a, b in combinations(S, 2))

def alpha(n, edges):
    E = {(min(u, v), max(u, v)) for u, v in edges}
    best = 0
    for k in range(1, n+1):
        if any(is_stable(S, E) for S in combinations(range(n), k)): best = k
        else: break
    return best

def find_claw(n, edges):
    E = {(min(u, v), max(u, v)) for u, v in edges}
    adj = {v: {u for u in range(n) if (min(u, v), max(u, v)) in E} for v in range(n)}
    for c in range(n):
        for L in combinations(sorted(adj[c]), 3):
            if is_stable(L, E): return (c,)+L
    return None

def find_net(n, edges):
    E = {(min(u, v), max(u, v)) for u, v in edges}
    has = lambda a, b: (min(a, b), max(a, b)) in E
    for tri in combinations(range(n), 3):
        if not all(has(a, b) for a, b in combinations(tri, 2)): continue
        a, b, c = tri
        others = [v for v in range(n) if v not in tri]
        la = [v for v in others if has(v, a) and not has(v, b) and not has(v, c)]
        lb = [v for v in others if has(v, b) and not has(v, a) and not has(v, c)]
        lc = [v for v in others if has(v, c) and not has(v, a) and not has(v, b)]
        for x in la:
            for y in lb:
                if has(x, y): continue
                for z in lc:
                    if not has(x, z) and not has(y, z): return (a, b, c, x, y, z)
    return None

def two_part_formula(n, edges, b):
    """(1+[a=b]) c_(a,b) = a b sum_{|S|=a} T(G[S]) T(G[V-S]) - n T(G)   (claimed identity B)."""
    a = n - b
    tot = 0
    for S in combinations(range(n), a):
        Sc = [v for v in range(n) if v not in S]
        tot += T(*induced(list(S), edges)) * T(*induced(Sc, edges))
    return a*b*tot - n*T(n, edges)

if __name__ == "__main__":
    K = lambda n: [(i, j) for i in range(n) for j in range(i+1, n)]
    for n in range(1, 7):
        assert e_expansion(n, K(n)) == {(n,): factorial(n)}, n
    print("K_n controls ok")
    claw = [(0, 1), (0, 2), (0, 3)]
    net = [(0, 1), (0, 2), (1, 2), (0, 3), (1, 4), (2, 5)]
    print("claw", e_expansion(4, claw), find_claw(4, claw))
    print("net", e_expansion(6, net), find_net(6, net), find_claw(6, net))
    # disjoint union multiplicativity: P3 + K2
    P3 = [(0, 1), (1, 2)]
    print("P3", e_expansion(3, P3), "K2", e_expansion(2, [(0, 1)]), "P3+K2", e_expansion(5, P3+[(3, 4)]))
    H = [(i, (i+1) % 5) for i in range(5)] + [(i, 5) for i in range(5)] + [(0, 6), (1, 6)]
    print("seed H: claw", find_claw(7, H), "net", find_net(7, H), "alpha", alpha(7, H))
    eH = e_expansion(7, H)
    print("seed H e-expansion", eH, "min", min(eH.values()))
    for b in (1, 2, 3):
        print("  H two-part b=%d: formula" % b, two_part_formula(7, H, b), "direct", eH.get((7-b, b), 0))
