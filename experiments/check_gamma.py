"""Director's independent finite check of the three local lemmas of memos/cert (L-i, L-ii, L-iii).
For every CN-free graph W with alpha<=3 on n vertices (all graphs from `nauty-geng n`, own claw/net/alpha tests):
 n=4: Gamma_2(W) == #{stable triples in W}                (coefficient of z^W in e1*e3)
 n=6: Gamma_3(W) <= #{ordered pairs of disjoint stable triples partitioning W}   (coefficient in e3^2)
 n=8: Gamma_4(W) == 0
Gamma_k(W) = number of partitions of W into k non-adjacent pairs that are pairwise 'linked'
(two disjoint pairs f,g linked iff f u g contains a stable triple)."""
import sys, subprocess
from itertools import combinations
from collections import Counter

def parse_g6(s):
    n = ord(s[0]) - 63; bits = []
    for ch in s[1:]:
        v = ord(ch) - 63; bits += [(v >> i) & 1 for i in range(5, -1, -1)]
    adj = [[False]*n for _ in range(n)]; k = 0
    for j in range(1, n):
        for i in range(j):
            if bits[k]: adj[i][j] = adj[j][i] = True
            k += 1
    return n, adj

def claw(n, adj):
    for c in range(n):
        nb = [v for v in range(n) if adj[c][v]]
        for a, b, d in combinations(nb, 3):
            if not adj[a][b] and not adj[a][d] and not adj[b][d]: return True
    return False

def net(n, adj):
    for a, b, c in combinations(range(n), 3):
        if adj[a][b] and adj[a][c] and adj[b][c]:
            oth = [v for v in range(n) if v not in (a, b, c)]
            A = [v for v in oth if adj[v][a] and not adj[v][b] and not adj[v][c]]
            B = [v for v in oth if adj[v][b] and not adj[v][a] and not adj[v][c]]
            C = [v for v in oth if adj[v][c] and not adj[v][a] and not adj[v][b]]
            for x in A:
                for y in B:
                    if adj[x][y]: continue
                    for z in C:
                        if not adj[x][z] and not adj[y][z]: return True
    return False

def stable_sets(n, adj, k):
    return [S for S in combinations(range(n), k) if all(not adj[u][v] for u, v in combinations(S, 2))]

def pair_partitions(vs):
    if not vs: yield []; return
    a = vs[0]
    for i in range(1, len(vs)):
        for rest in pair_partitions(vs[1:i] + vs[i+1:]):
            yield [(a, vs[i])] + rest

def gamma_full(n, adj, triples):
    tset = set(triples); cnt = 0
    def linked(f, g):
        four = sorted(f + g)
        return any(t in tset for t in combinations(four, 3))
    for P in pair_partitions(list(range(n))):
        if any(adj[u][v] for u, v in P): continue
        if all(linked(f, g) for f, g in combinations(P, 2)): cnt += 1
    return cnt

def e33(tr):
    ts = set(tr)
    return sum(1 for t in tr if tuple(v for v in range(6) if v not in t) in ts)

def run(n):
    out = subprocess.run(["nauty-geng", "-q", str(n)], capture_output=True, text=True).stdout.split()
    stats = Counter(); profile = Counter()
    for s in out:
        m, adj = parse_g6(s)
        if stable_sets(m, adj, 4): continue          # alpha <= 3
        if claw(m, adj) or net(m, adj): continue
        stats["CN-free alpha<=3"] += 1
        tr = stable_sets(m, adj, 3); g = gamma_full(m, adj, tr)
        if n == 4:
            assert g == len(tr), (s, g, len(tr))
        elif n == 6:
            assert g <= e33(tr), (s, g, e33(tr))
            if g or e33(tr): profile[(g, e33(tr))] += 1
        elif n == 8:
            assert g == 0, (s, g)
    print("n=%d: all %d graphs from geng; %s; all assertions passed; (Gamma_3, e3^2) profile: %s" % (n, len(out), dict(stats), dict(profile)))

if __name__ == "__main__":
    for n in map(int, sys.argv[1:]): run(n)
    def mk(n, E):
        adj = [[False]*n for _ in range(n)]
        for u, v in E: adj[u][v] = adj[v][u] = True
        return n, adj
    n, adj = mk(4, [(0, 1), (0, 2), (0, 3)]); tr = stable_sets(n, adj, 3)
    print("control claw: Gamma_2", gamma_full(n, adj, tr), "vs e1e3", len(tr))
    n, adj = mk(6, [(0, 1), (0, 2), (1, 2), (0, 3), (1, 4), (2, 5)]); tr = stable_sets(n, adj, 3)
    print("control net: Gamma_3", gamma_full(n, adj, tr), "vs e3^2", e33(tr))
