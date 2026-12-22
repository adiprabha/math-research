"""Exhaustive exact check of candidate identities L1-L3 on ALL labeled graphs with n<=6 vertices.
L1: c_lambda(G)=0 when len(lambda)>alpha(G).
L2: for len(lambda)=alpha(G)=k: c_lambda(G)=sum_{S stable,|S|=k} c_{lambda-1^k}(G-S).
L2': general t^k coefficient identity: for every k and every mu |- n-k,
     sum_{S stable,|S|=k} c_mu(G-S) = sum_{lambda} c_lambda(G) * #{ways to subtract 1 from k distinct parts of lambda giving mu (zeros dropped)}.
L3: (1+[a=b]) c_(a,b)(G) = a b sum_{|S|=a} T(G[S])T(G[V-S]) - n T(G).
"""
import sys
from itertools import combinations
from collections import Counter
from csf_baseline import *

def sub_ways(lam, k):
    """Counter mu -> number of k-subsets of positions of lam; subtract 1 there; drop zeros."""
    out = Counter()
    for pos in combinations(range(len(lam)), k):
        mu = list(lam)
        for i in pos: mu[i] -= 1
        out[tuple(sorted((x for x in mu if x > 0), reverse=True))] += 1
    return out

def check(n):
    pairs = list(combinations(range(n), 2))
    cnt = Counter()
    cache = {}
    def eexp(vs, edges):
        m, ed = induced(vs, edges)
        key = (m, tuple(sorted(ed)))
        if key not in cache: cache[key] = e_expansion(m, ed)
        return cache[key]
    for bits in range(1 << len(pairs)):
        edges = [p for i, p in enumerate(pairs) if bits >> i & 1]
        E = set(edges)
        c = e_expansion(n, edges)
        al = alpha(n, edges)
        # L1
        assert all(len(l) <= al for l in c), ("L1", edges, c); cnt["L1"] += 1
        # L2'
        for k in range(1, al+2):
            lhs = Counter()
            for S in combinations(range(n), k):
                if is_stable(S, E):
                    rest = [v for v in range(n) if v not in S]
                    for mu, val in eexp(rest, edges).items(): lhs[mu] += val
            rhs = Counter()
            for lam, val in c.items():
                for mu, w in sub_ways(lam, k).items(): rhs[mu] += val*w
            lhs = {m: v for m, v in lhs.items() if v}; rhs = {m: v for m, v in rhs.items() if v}
            assert lhs == rhs, ("L2'", edges, k, lhs, rhs); cnt["L2'"] += 1
        # L3
        for b in range(1, n//2+1):
            a = n-b
            assert (1+(a == b))*c.get((a, b), 0) == two_part_formula(n, edges, b), ("L3", edges, b)
            cnt["L3"] += 1
    return cnt

for n in range(1, int(sys.argv[1])+1):
    print(n, dict(check(n)), flush=True)
