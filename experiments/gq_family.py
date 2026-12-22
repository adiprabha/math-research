"""Two-part e-coefficients of ALL induced subgraphs of a graph with alpha<=3 via pyramid numbers
U(S) = |S|*T(G[S]) (L3/L4):  (1+[a=b]) c_(a,b)(G[S]) = sum_{S' subset S, |S'|=b} U(S')U(S-S') - U(S).
By L2, an alpha<=3 graph is e-positive iff all two-part coefficients of all induced subgraphs are >= 0.
Usage: python3 gq_family.py LK6      (line graph of K6, 15 vertices: complement of GQ(2,2) collinearity graph)
"""
import sys
from itertools import combinations

def line_graph_Kn(n):
    V = list(combinations(range(n), 2))
    E = [(i, j) for i in range(len(V)) for j in range(i+1, len(V)) if set(V[i]) & set(V[j])]
    return len(V), E

def pyramid_table(n, E):
    adj = [0]*n
    for u, v in E: adj[u] |= 1 << v; adj[v] |= 1 << u
    # stable sets as bitmasks (alpha small)
    stab = []
    def rec(start, mask, size, forb):
        for v in range(start, n):
            if not (forb >> v) & 1:
                m = mask | (1 << v); stab.append((m, size+1)); rec(v+1, m, size+1, forb | adj[v])
    rec(0, 0, 0, 0)
    alpha = max(s for _, s in stab)
    bylow = [[] for _ in range(n)]   # index stable sets by lowest vertex?  simpler: per vertex lists
    U = [0]*(1 << n)
    # U(S) = sum_{T stable nonempty subset S} (-1)^{|T|+1} (U(S-T) if S!=T else |T|)
    stabs_by_v = [[(m, s) for m, s in stab if (m >> v) & 1] for v in range(n)]
    for S in range(1, 1 << n):
        tot = 0
        # iterate all stable T subset of S
        for m, s in stab:
            if m & S == m:
                val = U[S ^ m] if m != S else s
                tot += val if s & 1 else -val
        U[S] = tot
    return U, alpha, len(stab)

def main(name):
    if name == "LK6": n, E = line_graph_Kn(6)
    elif name == "LK5": n, E = line_graph_Kn(5)
    U, alpha, ns = pyramid_table(n, E)
    print(name, "n", n, "edges", len(E), "alpha", alpha, "#stable sets", ns, "U(G)", U[-1], flush=True)
    pc = [bin(i).count("1") for i in range(1 << n)]
    worst = None; neg = 0; tested = 0; zero = 0
    for S in range(1, 1 << n):
        k = pc[S]
        if k < 2: continue
        sums = [0]*(k//2+1)
        low = S & -S
        # enumerate submasks S' of S; count each unordered split once via containing 'low' or not: do all, restrict |S'|<=k/2
        sub = (S - 1) & S
        while sub:
            b = pc[sub]
            if 2*b <= k:
                sums[b] += U[sub]*U[S ^ sub]
            sub = (sub - 1) & S
        for b in range(1, k//2+1):
            val = sums[b] - U[S]          # = c_(a,b) if a!=b ; for a==b the submask loop counted both S' and S-S': sum = sum_{|S'|=b} U U, val = 2c
            tested += 1
            if val < 0:
                neg += 1
                if worst is None or val < worst[0]: worst = (val, S, k-b, b)
                if neg <= 5: print("NEGATIVE", "S=%x" % S, (k-b, b), val, flush=True)
            elif val == 0: zero += 1
    print("tested two-part coefficients over all induced subgraphs:", tested, "negative:", neg, "zero:", zero, "worst:", worst)

if __name__ == '__main__':
    main(sys.argv[1])
