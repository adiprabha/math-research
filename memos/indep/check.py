# Independent checks. e-coeffs from stable partition counts via direct e->m inversion (no roots), vs heap formulas.
import sys,pickle
from functools import lru_cache
from itertools import combinations,permutations
from fractions import Fraction as F
from math import factorial
from collections import Counter,defaultdict
from local import tri,comm,pms,ok
import sympy as sp
def parts(n,m,k):
    if n==0: yield (); return
    if k==0: return
    for a in range(min(n,m),0,-1):
        for r in parts(n-a,a,k-1): yield (a,)+r
@lru_cache(None)
def e2m(n):
    """matrix e_lam -> m_mu for l(lam)<=3, mu_1<=3 : M=#0-1 matrices; inverse, exact"""
    lam=list(parts(n,n,3)); 
    def conj(l): return tuple(sum(1 for x in l if x>i) for i in range(l[0]))
    mu=[conj(l) for l in lam]
    @lru_cache(None)
    def cnt(l,m):
        if not m: return int(all(x==0 for x in l))
        return sum(cnt(tuple(x-(i in S) for i,x in enumerate(l)),m[1:]) for S in combinations(range(len(l)),m[0]) if all(l[i]>0 for i in S))
    M=sp.Matrix(len(mu),len(lam),lambda i,j:cnt(lam[j],mu[i]))
    return lam,mu,M.inv()
def stabparts(n,A):
    """numbers of partitions of V into triangles, edges, singles of B"""
    @lru_cache(None)
    def f(S):
        if not S: return {():1}
        v=S.bit_length()-1; S^=1<<v; r=Counter()
        for k,c in f(S).items(): r[tuple(sorted(k+(1,),reverse=True))]+=c
        nb=[u for u in range(v) if S>>u&1 and A[v]>>u&1]
        for u in nb:
            for k,c in f(S^1<<u).items(): r[tuple(sorted(k+(2,),reverse=True))]+=c
        for u,w in combinations(nb,2):
            if A[u]>>w&1:
                for k,c in f(S^1<<u^1<<w).items(): r[tuple(sorted(k+(3,),reverse=True))]+=c
        return dict(r)
    return f((1<<n)-1)
def ecoef(n,A):
    lam,mu,I=e2m(n); N=stabparts(n,A)
    vec=[]
    for m in mu:
        c=N.get(m,0)
        for x in set(m): c*=factorial(m.count(x))
        vec.append(c)
    R=I*sp.Matrix(vec)
    return {l:int(R[i]) for i,l in enumerate(lam)}
def usinkAO(n,adj):
    """list of source-insertion orders classes: return dict sink->count of acyclic orientations with unique sink; adj function"""
    c=Counter()
    ed=[(i,j) for i,j in combinations(range(n),2) if adj(i,j)]
    seen=set()
    for p in permutations(range(n)):
        pos={x:i for i,x in enumerate(p)}
        o=tuple(pos[i]<pos[j] for i,j in ed)
        if o in seen: continue
        seen.add(o)
        out=[0]*n
        for (i,j),b in zip(ed,o): out[j if b else i]+=1   # edge points to the earlier (lower) piece
        s=[i for i in range(n) if out[i]==0]
        if len(s)==1: c[s[0]]+=1
    return c
if __name__=="__main__":
    G=pickle.load(open("graphs.pkl","rb")); mx=int(sys.argv[1])
    # controls
    def co(n,E):
        A=[(1<<n)-1^(1<<i) for i in range(n)]
        for a,b in E: A[a]^=1<<b;A[b]^=1<<a
        return A
    print("claw",ecoef(4,co(4,[(0,1),(0,2),(0,3)]))); print("net",ecoef(6,co(6,[(0,1),(0,2),(1,2),(0,3),(1,4),(2,5)])))
    for n in range(2,mx+1):
        neg=0; zero=0
        for A in G[n]:
            c=ecoef(n,A)
            if min(c.values())<0: neg+=1
        print("n",n,"graphs",len(G[n]),"with negative coefficient",neg,flush=True)
