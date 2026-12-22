"""Exact check of L5 (homogeneous-pair averaging): X_G = E_f X_{G_{r(f)}}.
A,B disjoint cliques, |A|=a<=|B|=b, every exterior vertex complete/anticomplete to A and to B (independently).
D = set of NON-edges in A x B.  f uniform injection A->B, r = #{x: (x,f(x)) in D}.
G_r: A x B non-edges are exactly {x_0..x_{r-1}} x B.  Random instances, exact arithmetic."""
import random, sys
from itertools import permutations, combinations
from collections import Counter
from fractions import Fraction
from csf_baseline import e_expansion

def build(a, b, ext_n, ext_edges, extA, extB, D):
    A = list(range(a)); B = list(range(a, a+b)); X = list(range(a+b, a+b+ext_n))
    E = set()
    E |= {(i, j) for i, j in combinations(A, 2)} | {(i, j) for i, j in combinations(B, 2)}
    E |= {(x, y) for x in A for y in B if (x, y - a) not in D}
    E |= {(a+b+u, a+b+v) for u, v in ext_edges}
    for k in range(ext_n):
        if extA[k]: E |= {(x, a+b+k) for x in A}
        if extB[k]: E |= {(y, a+b+k) for y in B}
    return a+b+ext_n, sorted(E)

def run(trials, seed):
    rng = random.Random(seed); done = 0; nonconst = 0
    for _ in range(trials):
        a = rng.randint(1, 3); b = rng.randint(a, 4); ext_n = rng.randint(0, 9 - a - b if a + b < 9 else 0)
        ext_n = min(ext_n, 3)
        ext_edges = [e for e in combinations(range(ext_n), 2) if rng.random() < .5]
        extA = [rng.random() < .5 for _ in range(ext_n)]; extB = [rng.random() < .5 for _ in range(ext_n)]
        D = {(x, y) for x in range(a) for y in range(b) if rng.random() < .5}
        lhs = e_expansion(*build(a, b, ext_n, ext_edges, extA, extB, D))
        dist = Counter()
        for img in permutations(range(b), a):
            dist[sum((x, img[x]) in D for x in range(a))] += 1
        tot = sum(dist.values()); rhs = Counter()
        for r, cnt in dist.items():
            Dr = {(x, y) for x in range(r) for y in range(b)}
            for lam, c in e_expansion(*build(a, b, ext_n, ext_edges, extA, extB, Dr)).items():
                rhs[lam] += Fraction(cnt, tot) * c
        rhs = {l: v for l, v in rhs.items() if v}
        assert {l: Fraction(v) for l, v in lhs.items()} == rhs, (a, b, ext_n, ext_edges, extA, extB, D)
        done += 1; nonconst += len(dist) > 1
    print("L5 averaging identity verified on", done, "random instances (seed %d);" % seed, nonconst, "with non-constant r")

run(int(sys.argv[1]), 20261222)
