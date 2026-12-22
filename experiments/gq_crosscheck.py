import random
from gq_family import line_graph_Kn, pyramid_table
from csf_baseline import e_expansion, induced, T, find_claw, find_net, alpha
n, E = line_graph_Kn(6)
print("L(K6): claw", find_claw(n, E), "net", find_net(n, E))
U, al, ns = pyramid_table(n, E)
rng = random.Random(1); ok = 0
for _ in range(40):
    k = rng.randint(4, 9); vs = sorted(rng.sample(range(n), k)); S = sum(1 << v for v in vs)
    m, ed = induced(vs, E); ee = e_expansion(m, ed)
    assert U[S] == m*T(m, ed) == ee.get((m,), 0)
    for b in range(1, k//2+1):
        tot = 0; sub = (S-1) & S
        while sub:
            if bin(sub).count("1") == b: tot += U[sub]*U[S ^ sub]
            sub = (sub-1) & S
        assert tot - U[S] == (1 + (k == 2*b))*ee.get((k-b, b), 0), (vs, b)
        ok += 1
    assert min(ee.values()) >= 0
print("cross-checks ok:", ok)
