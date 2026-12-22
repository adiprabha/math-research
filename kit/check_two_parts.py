"""Exact two-part e coefficients for all bounded clique blowups of a small graph.
No external packages. Run with Python >= 3.10. See the research brief for scope.
"""
from itertools import combinations, product
from math import factorial, prod
from collections import Counter
import argparse

def edgeset(edges):
    return {tuple(sorted(x)) for x in edges}

def stable(n, edges):
    return [s for k in range(1, n+1) for s in combinations(range(n), k)
            if all(e not in edges for e in combinations(s, 2))]

def forbidden(n, edges):
    """Exact six-vertex net and four-vertex claw tests by degrees in induced sets."""
    for k, target in [(4,[1,1,1,3]),(6,[1,1,1,3,3,3])]:
        for s in combinations(range(n), k):
            inside = edgeset(combinations(s, 2)) & edges
            deg = sorted(sum(i in e for e in inside) for i in s)
            if deg == target:
                return (s, target)
    return None

def power_table(n, edges, bound):
    """P[w] = coefficient of z^w in -d log I_G(-tz)/d log t at t=1.
    w is represented by a base-(bound+1) index. Use exact integers.
    """
    steps = [(bound+1)**i for i in range(n)]
    independent = stable(n,edges)
    bymask = {}
    for support in range(1<<n):
        bymask[support] = [(sum(steps[i] for i in s), (-1)**(len(s)+1),len(s))
                           for s in independent if all(support>>i&1 for i in s)]
    P = [0]*(bound+1)**n
    digits = list(product(range(bound+1), repeat=n))
    for idx,w in enumerate(digits):
        if not idx: continue
        support = sum(1<<i for i,k in enumerate(reversed(w)) if k)
        P[idx] = sum(sgn*(P[idx-d] if d!=idx else size)
                     for d,sgn,size in bymask[support])
        if P[idx]<0: raise ArithmeticError("negative power sum")
    return P, digits

def splits(w, base):
    el = [(0,0)]
    for k in w:
        el=[(i*base+j,d+j) for i,d in el for j in range(k+1)]
    return el

def two_coefficients(n, edges, bound):
    """Each row yields (multiplicity vector, two parts, e coefficient)."""
    P, digits = power_table(n, edges, bound)
    for idx,w in enumerate(digits):
        size = sum(w)
        if size < 2: continue
        half = size//2
        sums = [0]*(half+1)
        for j,b in splits(w,bound+1):
            if 0<b<=half:
                sums[b] += P[j]*P[idx-j]
        fac = prod(factorial(i) for i in w)
        for b in range(1,half+1):
            a = size-b
            c,rem = divmod(fac*(sums[b]-P[idx]),1+(a==b))
            if rem: raise ArithmeticError("nonintegral coefficient")
            yield w[::-1],(a,b),c

def pilot(bound):
    # A claw and a net must fail. Complete graph two-part coefficients must vanish.
    controls = [(4, [(0,1),(0,2),(0,3)],(2,2),-2),
                (6, [(0,1),(0,2),(1,2),(0,3),(1,4),(2,5)],(3,3),-6)]
    for n,edges,parts,expect in controls:
        g=edgeset(edges)
        got=next(c for w,p,c in two_coefficients(n,g,1) if min(w) and p==parts)
        print('control:',n,parts,got,flush=True)
        if got!=expect or not forbidden(n,g): raise ArithmeticError("bad control")
    if any(c for _,_,c in two_coefficients(4,edgeset(combinations(range(4),2)),2)):
        raise ArithmeticError('complete graph control')
    # Wheel on C5 with hub 5 plus 6 adjacent only to rim vertices 0 and 1.
    g=edgeset([(i,(i+1)%5) for i in range(5)]+[(i,5) for i in range(5)]+[(0,6),(1,6)])
    if forbidden(7,g) or max(map(len,stable(7,g)))!=3: raise ValueError("seed graph")
    counts=Counter()
    for w,p,c in two_coefficients(7,g,bound):
        if c<0: raise ArithmeticError(('negative', w,p,c))
        counts['positive' if c else 'zero']+=1
        if min(w)>0: counts['full support tests']+=1
    print('seed bound',bound, 'nonempty multiplicity vectors',(bound+1)**7-1)
    print('coefficient tests',counts['positive']+counts['zero'],dict(counts))
    print('All two-part tests passed, no conclusion about unbounded multiplicity.')

if __name__=='__main__':
    parser=argparse.ArgumentParser()
    parser.add_argument('--bound',type=int,default=3,choices=(1,2,3,4))
    pilot(parser.parse_args().bound)
