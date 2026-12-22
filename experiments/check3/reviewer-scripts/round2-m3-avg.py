import random
from itertools import permutations
from fractions import Fraction as F
from collections import Counter
def X(n,adj): # monomial coefficients: multiset of stable-partition types
    r=Counter()
    def rec(i,bl):
        if i==n: r[tuple(sorted(map(len,bl)))]+=1; return
        for b in bl:
            if not any((i,j) in adj for j in b): b.append(i); rec(i+1,bl); b.pop()
        bl.append([i]); rec(i+1,bl); bl.pop()
    rec(0,[]); return r
for t in range(300):
    p=random.randint(0,3); q=random.randint(max(p,1),4); u=random.randint(0,3); n=p+q+u
    A=range(p);B=range(p,p+q);U=range(p+q,n); base=set()
    def add(s,x,y): s.add((x,y)); s.add((y,x))
    for S in (A,B):
        for x in S:
            for y in S:
                if x<y: add(base,x,y)
    for x in U:
        for y in U:
            if x<y and random.random()<.5: add(base,x,y)
        for S in(A,B):
            if random.random()<.5:
                for y in S: add(base,x,y)
    D={(x,y) for x in A for y in B if random.random()<.5}
    def g(D):
        s=set(base)
        for x in A:
            for y in B:
                if (x,y) not in D: add(s,x,y)
        return X(n,s)
    w=Counter(); N=0
    for f in permutations(B,p): N+=1; w[sum((x,f[x]) in D for x in A)]+=1
    tot=Counter()
    for k in range(p+1):
        for m,c in g({(x,y) for x in range(k) for y in B}).items(): tot[m]+=F(w[k],N)*c
    L=g(D); assert all(tot[m]==L[m] for m in set(tot)|set(L))
print("averaging ok")
