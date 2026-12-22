import subprocess,sys
from collections import Counter
from itertools import combinations
from brute import *
from functools import lru_cache
N=int(sys.argv[1])
def induced(adj,vs):
    return tuple(sum(1<<j for j,w in enumerate(vs) if adj[v]>>w&1) for v in vs)
@lru_cache(None)
def E(adj): return ecoef(len(adj),list(adj))
def conn(adj,S):
    if not S: return False
    r=S&-S
    while 1:
        q=r
        for i in range(len(adj)):
            if r>>i&1: q|=adj[i]&S
        if q==r: return r==S
        r=q
@lru_cache(None)
def Tdc(n,edges):
    # |[q^1] chromatic polynomial| by deletion-contraction (independent of sinks)
    if not edges: return 1 if n==1 else 0
    (a,b)=min(edges); rest=edges-{(a,b)}
    m=lambda v: a if v==b else (v-1 if v>b else v)
    con=frozenset(tuple(sorted((m(x),m(y)))) for x,y in rest)
    return Tdc(n,rest)+Tdc(n-1,con)
def T(adj,vs):
    a=induced(adj,vs)
    return Tdc(len(vs),frozenset((i,j) for i in range(len(vs)) for j in range(i+1,len(vs)) if a[i]>>j&1))
stat=Counter()
for n in range(1,N+1):
    gs=subprocess.run(['./geng','-q',str(n)],capture_output=True,text=True).stdout.split()
    for s in gs:
        n,adj=g6(s); c=E(tuple(adj)); stat['graphs']+=1
        V=range(n)
        stab=[[t for t in combinations(V,j) if all(not adj[x]>>y&1 for x,y in combinations(t,2))] for j in range(n+4)]
        al=max(j for j in range(n+1) if stab[j])
        assert c[(n,)]==n*T(adj,list(V)); stat['c_n']+=1
        # two part
        for b in range(1,n//2+1):
            a=n-b
            s2=sum(T(adj,t)*T(adj,[v for v in V if v not in t]) for t in combinations(V,a))
            f=a*b*s2-n*T(adj,list(V))
            if a==b: assert f%2==0; f//=2
            assert f==c[(a,b)],(s,a,b,f,c[(a,b)]); stat['twopart']+=1
        # lemma 1,2
        for lam,v in c.items():
            if len(lam)>al: assert v==0; stat['vanish']+=1
        # general identity: for all j, mu |- n-j :  sum_{|S|=j} c_mu(G-S)=sum_lam N c_lam
        for j in range(0,n+1):
            L=Counter()
            for t in stab[j]:
                for mu,v in (E(induced(adj,[x for x in V if x not in t])) if j<n else {():1}).items(): L[mu]+=v
            R=Counter()
            for lam,v in c.items():
                if v:
                    for I in combinations(range(len(lam)),j):
                        mu=tuple(sorted((x for x in (lam[i]-(i in I) for i in range(len(lam))) if x),reverse=True)); R[mu]+=v
            for mu in parts(n-j): assert L[mu]==R[mu],(s,j,mu); stat['ident']+=1
        # alpha<=3 recursion
        if al<=3:
            def cc(t,p):
                r=[v for v in V if v not in t]; p=tuple(sorted((x for x in p if x>0),reverse=True))
                return E(induced(adj,r))[p] if r else 1
            def F(t,p,q):   # F(p,q)=c_(p,q) p!=q, 2c_(p,p), F(p,0)=2c_(p), F(.,-1) unused
                if min(p,q)==0: return 2*cc(t,(p,q)) if p+q else None
                return cc(t,(p,q))*(2 if p==q else 1)
            for b in range(1,n//2+1):
                a=n-b
                if b>=2:
                    f=sum(F(t,a-1,b-1) for t in stab[2])-sum(F(t,a-2,b-1)+F(t,a-1,b-2) for t in stab[3])
                    assert f==F((),a,b),(s,a,b); stat['rec3']+=1
                elif a>=3 or a==1:
                    f=sum(cc(t,(a-1,)) for t in stab[2])-(sum(cc(t,(a-2,)) for t in stab[3]) if a>1 else 0)
                    assert f==c[(a,1)],(s,a,b); stat['rec3']+=1
    print(n,dict(stat),flush=True)
print('claw',[ (l,v) for l,v in ecoef(4,[14,1,1,1]).items() if v])
