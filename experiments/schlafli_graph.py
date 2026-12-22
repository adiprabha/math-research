"""Schlafli graph G (27 vertices, 16-regular): complement of the intersection graph of the 27 lines on a cubic
surface (= collinearity graph of GQ(2,4)).  Writes edge list; checks CN-free and alpha with the baseline checker."""
from itertools import combinations
from csf_baseline import find_claw, find_net, alpha
L = [("a", i) for i in range(6)] + [("b", i) for i in range(6)] + [("c", i, j) for i, j in combinations(range(6), 2)]
def meets(x, y):
    if x[0] == "a" and y[0] == "b": return x[1] != y[1]
    if x[0] == "b" and y[0] == "a": return x[1] != y[1]
    if x[0] in "ab" and y[0] == "c": return x[1] in y[1:]
    if y[0] in "ab" and x[0] == "c": return y[1] in x[1:]
    if x[0] == "c" and y[0] == "c": return not set(x[1:]) & set(y[1:])
    return False
n = 27
E = [(i, j) for i, j in combinations(range(n), 2) if not meets(L[i], L[j])]
if __name__ == "__main__":
    deg = [sum(1 for e in E if v in e) for v in range(n)]
    print("n", n, "edges", len(E), "degrees", set(deg))
    print("claw", find_claw(n, E), "net", find_net(n, E), "alpha", alpha(n, E))
    tri = [t for t in combinations(range(n), 3) if all(meets(L[a], L[b]) for a, b in combinations(t, 2))]
    print("stable triples", len(tri), "stable pairs", n*(n-1)//2 - len(E))
    with open("schlafli.edges", "w") as f:
        f.write("%d %d\n" % (n, len(E))); f.writelines("%d %d\n" % e for e in E)
