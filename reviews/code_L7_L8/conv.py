# exact X_G (stable partition counts by type), averaging identity, LP test of L8(a) with G' FIXED
import itertools,random,sys
from fractions import Fraction as F
from collections import Counter
from math import comb
import numpy as np
from scipy.optimize import linprog
def X(adj):
    n=len(adj);R=Counter()
    def rec(v,bl):
        if v==n: R[tuple(sorted((bin(b).count('1') for b in bl),reverse=True))]+=1;return
        for i in range(len(bl)):
            if not bl[i]&adj[v]: bl[i]|=1<<v;rec(v+1,bl);bl[i]^=1<<v
        bl.append(1<<v);rec(v+1,bl);bl.pop()
    rec(0,[]);return R
def blow(adj,m):
    vs=[v for v in range(len(adj)) for _ in range(m[v])];N=len(vs)
    return [sum(1<<j for j in range(N) if j!=i and (vs[j]==vs[i] or adj[vs[i]]>>vs[j]&1)) for i in range(N)]
def ind(adj,S): return [sum(1<<j for j,w in enumerate(S) if adj[v]>>w&1) for v in S]
def hompairs(adj):
    n=len(adj);V=range(n);cl=[S for r in range(2,n) for S in itertools.combinations(V,r) if all(adj[a]>>b&1 for a,b in itertools.combinations(S,2))]
    for A in cl:
        for B in cl:
            if set(A)&set(B):continue
            if any(0<sum(adj[u]>>a&1 for a in T)<len(T) for u in V if u not in A and u not in B for T in(A,B)):continue
            cr=[(a1,a2,b1,b2) for a1 in A for a2 in A for b1 in B for b2 in B if adj[a1]>>b1&1 and adj[a2]>>b2&1 and not adj[a1]>>b2&1 and not adj[a2]>>b1&1]
            if cr: yield A,B,cr[0]
def avg(adj,A,B,cr,m):
    """predicted convex combo; returns True iff exact equality; splits smaller blown side"""
    a1,a2,b1,b2=cr;n=len(adj);p=sum(m[a] for a in A);q=sum(m[b] for b in B)
    if p<=q: S,T,s1,s2,t1=A,B,a1,a2,b1
    else: S,T,s1,s2,t1=B,A,b1,b2,a1
    sv=[s for s in S for _ in range(m[s])];tv=[t for t in T for _ in range(m[t])]
    d=Counter(sum(not adj[s]>>t&1 for s,t in zip(sv,f)) for f in itertools.permutations(tv,len(sv)));tot=sum(d.values())
    out=[v for v in range(n) if v not in A and v not in B];Gp=ind(adj,out+[s1,s2,t1]);R=Counter()
    for k,c in d.items():
        for ty,x in X(blow(Gp,[m[v] for v in out]+[len(sv)-k,k,len(tv)])).items(): R[ty]+=F(c,tot)*x
    return {k:v for k,v in R.items() if v}==dict(X(blow(adj,m))),p>q
def lp(adj,A,B,cr,m):
    """is X_{G[m]} in the convex hull of ALL X_{G'[m']}, G'=G-(A+B)+a1,a2,b1? returns integer separating functional or None"""
    a1,a2,b1,b2=cr;out=[v for v in range(len(adj)) if v not in A and v not in B];Gp=ind(adj,out+[a1,a2,b1]);N=sum(m);k=len(Gp)
    pts=set()
    for c in itertools.combinations(range(N+k-1),k-1):
        c=(-1,)+c+(N+k-1,);mm=[c[i+1]-c[i]-1 for i in range(k)];pts.add(frozenset(X(blow(Gp,mm)).items()))
    pts=[dict(p) for p in pts];t=X(blow(adj,m));ty=sorted({x for p in pts for x in p}|set(t))
    D=[[p.get(x,0)-t.get(x,0) for x in ty] for p in pts]  # want y.D>=1 for all points
    r=linprog([0]*len(ty),A_ub=-np.array(D,float),b_ub=-np.ones(len(D)),bounds=[(-1e4,1e4)]*len(ty),method='highs')
    if r.status!=0: return None,len(pts)
    for s in (1,2,6,12,60,840,10**6):
        y=[round(v*s) for v in r.x]
        if all(sum(a*b for a,b in zip(y,d))>0 for d in D): return dict((k,v) for k,v in zip(ty,y) if v),len(pts)
    return 'float only',len(pts)
if __name__=='__main__':
    def fromE(n,s):
        a=[0]*n
        for e in s.split(): i,j=int(e[0]),int(e[1]);a[i]|=1<<j;a[j]|=1<<i
        return a
    gs=[('n6',fromE(6,'03 13 04 24 05 25 35'))]
    for i,l in enumerate(open('cross.txt')):
        l=list(map(int,l.split()));gs.append(('a4_%d'%i,l[1:]))
    random.seed(1);ok=bad=sw=zero=0
    for name,g in gs[:20]:
        for A,B,cr in hompairs(g):
            for _ in range(4):
                m=[random.choice([0,1,1,2]) for _ in g]
                while sum(m)>10: m[random.randrange(len(m))]=random.choice([0,1])
                e,s=avg(g,A,B,cr,m);ok+=e;bad+=not e;sw+=s;zero+=0 in m
    print('averaging (smaller blown side split): ok',ok,'bad',bad,'with |A~|>|B~|:',sw,'with a zero:',zero)
    for name,g in gs[:4]:
        E=[(i,j) for i in range(len(g)) for j in range(i) if g[i]>>j&1]
        for A,B,cr in list(hompairs(g)):
            for (x1,x2,y1,y2) in [(1,1,1,1),(3,0,1,1),(2,1,1,1),(1,1,2,1)]:
                m=[1]*len(g);a1,a2,b1,b2=cr;m[a1],m[a2],m[b1],m[b2]=x1,x2,y1,y2
                if len(g)>6 and sum(m)>9: continue
                print(name,E,'A',A,'B',B,'(a1,a2,b1,b2)=',cr,'m=',m,'separating functional:',lp(g,A,B,cr,m),flush=True)
