"""Exact checks for the Foley--Hoang--Merkel research note.
Run python fhm_check.py 10 with Python 3.10+ and pynauty.
Only the census needs pynauty. No downloaded graphs or tables.
A graph is a tuple of bit masks of open neighborhoods.
"""
from itertools import combinations, product
from collections import Counter
from functools import cache
from math import factorial, prod
import sys

def bits(m):
    while m:
        t = m & -m
        yield t.bit_length()-1
        m -= t

def graph(n, edges):
    G = [0]*n
    for i,j in edges:
        G[i] |= 1<<j
        G[j] |= 1<<i
    return tuple(G)

def full(G):
    return (1<<len(G))-1

def add(G, m):
    return tuple(v | ((m>>i&1)<<len(G)) for i,v in enumerate(G)) + (m,)

def forbidden(G):
    # Search independent triples. A common neighbor gives a claw.
    # A triangle of three private neighbors gives a net.
    F = full(G)
    for i,g in enumerate(G):
        for j in bits(F & ~g & (-2<<i)):
            h = G[j]
            for k in bits(F & ~(g|h) & (-2<<j)):
                l = G[k]
                if g&h&l:
                    return True
                A,B,C = g&~(h|l),h&~(g|l),l&~(g|h)
                if A and B and C:
                    for v in bits(A):
                        for u in bits(G[v]&B):
                            if G[u]&G[v]&C:
                                return True
    return False

def census(n):
    import pynauty
    def canon(G):
        adj = {i:list(bits(g)) for i,g in enumerate(G)}
        return pynauty.certificate(pynauty.Graph(len(G),adjacency_dict=adj))
    L = [(0,)]
    yield L
    for i in range(1,n):
        D = {}
        for G in L:
            for m in range(1,1<<i):
                H = add(G,m)
                if not forbidden(H):
                    D[canon(H)] = H
        L = list(D.values())
        yield L

def stable(G, F):
    return all(not G[i]&F for i in bits(F))

def clique(G,F):
    return all((G[i]|(1<<i))&F==F for i in bits(F))

def stable_partitions(G):
    # Block containing the lowest vertex, followed by the remaining blocks.
    @cache
    def count(F):
        if not F:
            return {():1}
        i = (F&-F).bit_length()-1
        C = F & ~(G[i]|(1<<i))
        A = C
        h = Counter()
        while True:
            if stable(G,A):
                size = 1+A.bit_count()
                for lam,c in count(F^A^(1<<i)).items():
                    h[tuple(sorted(lam+(size,),reverse=True))] += c
            if not A:
                break
            A = (A-1)&C
        return h
    answer = count(full(G))
    count.cache_clear()
    return answer

@cache
def multiplicity(lam):
    return prod(factorial(c) for c in Counter(lam).values())

@cache
def elementary(lam):
    # Disjoint cliques give (prod lam_i!) e_lam.
    rows = []
    for t in lam:
        mask = ((1<<t)-1)<<len(rows)
        rows += [mask^(1<<i) for i in range(len(rows),len(rows)+t)]
    factor = prod(map(factorial,lam))
    return {mu:c*multiplicity(mu)//factor
            for mu,c in stable_partitions(tuple(rows)).items()}

def expansion(G):
    h = {mu:c*multiplicity(mu) for mu,c in stable_partitions(G).items()}
    a = max(h)[0]
    result = {}
    while h:
        mu = max(h)
        lam = tuple(sum(t>=i for t in mu) for i in range(1,mu[0]+1))
        col = elementary(lam)
        assert max(col)==mu and col[mu]==1
        c = h[mu]
        result[lam] = c
        for nu,b in col.items():
            h[nu] = h.get(nu,0)-b*c
            if not h[nu]:
                del h[nu]
    assert sum(c*factorial(len(G))//prod(map(factorial,lam))
               for lam,c in result.items()) == factorial(len(G))
    return a,result

def neighbors(G,F):
    ans = 0
    for i in bits(F):
        ans |= G[i]
    return ans & ~F

def bad_squares(G):
    for t in combinations(range(len(G)),4):
        C = sum(1<<i for i in t)
        if all((G[i]&C).bit_count()==2 for i in t):
            N = neighbors(G,C)
            if C|N != full(G):
                yield C,N

def inc_component(G,side,other,seed):
    comp = seed
    todo = seed
    while todo:
        b = todo & -todo
        todo ^= b
        N = G[b.bit_length()-1]&other
        for j in bits(side&~comp):
            M = G[j]&other
            if N&~M and M&~N:
                comp |= 1<<j
                todo |= 1<<j
    return comp

def check_squares(G):
    count = 0
    for C,N in bad_squares(G):
        count += 1
        Z = full(G)&~(C|N)
        x = next(i for i in bits(N) if G[i]&Z)
        r = next(bits(G[x]&Z))
        L = G[x]&~(G[r]|(1<<r))
        R = neighbors(G,L)&~(G[x]|G[r]|(1<<x)|(1<<r))
        assert clique(G,L) and clique(G,R)
        assert (C&L).bit_count()==(C&R).bit_count()==2
        A = inc_component(G,L,R,C&L)
        B = inc_component(G,R,L,C&R)
        assert all(0 < (G[i]&B) < B for i in bits(A))
        assert all(0 < (G[i]&A) < A for i in bits(B))
        for j in bits(full(G)&~(A|B)):
            assert G[j]&A in (0,A) and G[j]&B in (0,B)
    return count

def check_simultaneous(G, X):
    # Construct the pairs by the reachable-square procedure of Lemma 2.3.
    # Merge intersecting pairs side by side. Unrelated pairs can be omitted.
    pairs = []
    for C,N in bad_squares(G):
        Z = full(G)&~(C|N)
        x = next(i for i in bits(N) if G[i]&Z)
        r = next(bits(G[x]&Z))
        L = G[x]&~(G[r]|(1<<r))
        R = neighbors(G,L)&~(G[x]|G[r]|(1<<x)|(1<<r))
        A,B = C&L,C&R
        # Reachable squares in a union of two cliques have two vertices per side.
        seen = set()
        for i,j in combinations(bits(L),2):
            for k in bits(R&G[i]&~G[j]):
                for l in bits(R&G[j]&~G[i]):
                    seen.add(((1<<i)|(1<<j),(1<<k)|(1<<l)))
        old = None
        while old!=(A,B):
            old = A,B
            for D,E in seen:
                if A&D and B&E:
                    A,B = A|D,B|E
        keep = []
        for D,E in pairs:
            if (A|B)&(D|E):
                if A&E or B&D:
                    D,E = E,D
                assert A&D and B&E and not (A&E or B&D)
                A,B = A|D,B|E
            else:
                keep.append((D,E))
        pairs = keep+[(A,B)]
    if not pairs:
        return
    from itertools import permutations
    def branches(H,i):
        if i==len(pairs):
            assert not forbidden(H) and not list(bad_squares(H))
            return expansion(H)[1]
        A,B = pairs[i]
        assert clique(H,A) and clique(H,B)
        assert all((H[j]&A) in (0,A) and (H[j]&B) in (0,B)
                   for j in bits(full(H)&~(A|B)))
        if A.bit_count()>B.bit_count():
            A,B = B,A
        rows,cols = list(bits(A)),list(bits(B))
        hits = Counter(sum(1 for a,b in zip(rows,f) if not H[a]&(1<<b))
                       for f in permutations(cols,len(rows)))
        totals = Counter()
        for k,h in hits.items():
            M = list(H)
            for j,a in enumerate(rows):
                M[a] = (M[a]&~B) if j<k else M[a]|B
                for b in cols:
                    M[b] = M[b]&~(1<<a) if j<k else M[b]|(1<<a)
            for lam,c in branches(tuple(M),i+1).items():
                totals[lam] += h*c
        assert all(c%sum(hits.values())==0 for c in totals.values())
        return {lam:c//sum(hits.values()) for lam,c in totals.items()}
    assert branches(G,0)==X

def six_vertex_check():
    # All independent-pair partitions of six vertices.
    def pairings(F):
        if not F:
            yield ()
            return
        v = F & -F
        for j in bits(F^v):
            for q in pairings(F^v^(1<<j)):
                yield (v|(1<<j),)+q
    P = list(pairings(63))
    assert len(P)==15
    edges = list(combinations(range(6),2))
    sub = [s for s in range(64) if s.bit_count()==3]
    table = Counter()
    for m in range(1<<len(edges)):
        G = graph(6,(edges[i] for i in bits(m)))
        if forbidden(G) or any(stable(G,63^p) for p in range(1,64) if p.bit_count()==2):
            continue
        T = [s for s in sub if stable(G,s)]
        corp = sum((63^s) in T for s in T)
        def okay(q):
            return all(stable(G,s) for s in q) and all(
                any(t&~(a|b)==0 for t in T) for a,b in combinations(q,2))
        c = sum(map(okay,P))
        assert c<=corp
        if c or corp:
            table[c,corp] += 1
    print("labeled six-vertex counts (compatible pairings, ordered triples):",dict(table))

def examples():
    net = graph(6,[(0,1),(1,2),(2,0),(0,3),(1,4),(2,5)])
    claw = graph(4,[(0,1),(0,2),(0,3)])
    H = graph(7,[(i,(i+1)%6) for i in range(6)]+[(6,j) for j in (0,1,3,4)])
    assert not forbidden(H) and expansion(H)[0]==3
    print("seven-vertex example",expansion(H))
    print("net",expansion(net),"claw",expansion(claw))
    base = [(0,1),(2,3),(4,0),(4,1),(4,5),(5,6),(6,7)]
    G = graph(8,base+[(0,2),(1,3)])
    U = graph(8,base+list(product((0,1),(2,3))))
    V = graph(8,base)
    a,X = expansion(G)
    Y,Z = expansion(U)[1],expansion(V)[1]
    assert not forbidden(G) and a==4 and check_squares(G)>0
    assert all(2*X.get(k,0)==Y.get(k,0)+Z.get(k,0) for k in X.keys()|Y.keys()|Z.keys())
    print("eight-vertex example",a,X)

def report(seq):
    print("n  total  alpha<=2  alpha=3  alpha>=4  with_nondominating_C4_among_last  squares_checked")
    for n,L in enumerate(seq,1):
        c = Counter()
        for G in L:
            a,X = expansion(G)
            assert min(X.values())>=0
            c[max(2,min(4,a))] += 1
            if a>=4:
                k = check_squares(G)
                if k:
                    check_simultaneous(G,X)
                c[5] += int(k>0)
                c[6] += k
        print(n,len(L),*(c[i] for i in range(2,7)),flush=True)

if __name__=="__main__":
    six_vertex_check()
    examples()
    report(census(int(sys.argv[1]) if len(sys.argv)>1 else 9))
