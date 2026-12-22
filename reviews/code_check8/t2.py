# Part A sec 5: exhaustive starts/paths; out>=c, in<=1, removal process on all targets, coefficients
from lib import *
import itertools
from fractions import Fraction as F
from functools import lru_cache
import sys
NM=int(sys.argv[1])
st=dict(graphs=0,cases=0,starts=0,targets=0,eq1=0,rstates=0,badstates=0,slack=0,big=0)
def run(a):
    n=len(a);B=[((1<<n)-1)&~a[v]&~(1<<v) for v in range(n)]
    pairs=[1<<i|1<<j for i in range(n) for j in range(i) if B[i]>>j&1]
    trip=[1<<i|1<<j|1<<k for i,j,k in itertools.combinations(range(n),3) if B[i]>>j&1 and B[i]>>k&1 and B[j]>>k&1]
    ts=set(trip)
    def com(e,f): return e&f==0 and any((e|f)&~(1<<v) in ts for v in bits(e|f))
    # Delta
    D={}
    for S,T in itertools.product(trip,trip):
        if S&T==0: D[S|T]=D.get(S|T,0)+1
    for x,y,z in itertools.combinations(pairs,3):
        if x&y==0 and x&z==0 and y&z==0 and com(x,y) and com(x,z) and com(y,z): D[x|y|z]=D.get(x|y|z,0)-1
    assert all(v>=0 for v in D.values())
    pieces=[(e,0) for e in pairs]+[(A,j+1) for A,c in D.items() for j in range(c)]
    if any(D.values()): st['big']+=1
    mc=lambda g,h: g[1]==0 and h[1]==0 and com(g[0],h[0])
    dc=lambda u,v: bool(B[u]>>v&1)
    # heap = (frozenset pieces, frozenset arcs (g above h))
    def top(H,g,c): return (H[0]|{g},H[1]|{(g,h) for h in H[0] if not c(g,h)})
    def rem(H,g): return (H[0]-{g},frozenset(x for x in H[1] if g not in x))
    def src(H): t={y for x,y in H[1]};return [g for g in H[0] if g not in t]
    def snk(H): t={x for x,y in H[1]};return [g for g in H[0] if g not in t]
    E=(frozenset(),frozenset())
    @lru_cache(None)
    def heaps(kind,S): # all heaps with support S (built by adding sources; as set)
        if not S: return frozenset([E])
        r=set()
        for g in (pieces if kind else range(n)):
            s=g[0] if kind else 1<<g
            if s&~S==0:
                for H in heaps(kind,S&~s): r.add(top(H,g,mc if kind else dc))
        return frozenset(r)
    ch=lambda kind,S:[H for H in heaps(kind,S) if len(snk(H))==1]
    deg=lambda H:sum(3 if g[1] else 1 for g in H[0])
    peel=lambda M,Dd:[(e,v) for e in src(M) if e[1]==0 for v in src(Dd) if e[0]|1<<v in ts]
    full=(1<<n)-1
    cf=coeffs(a)
    assert all(x>=0 for x in cf.values())
    for b in range(1,n//2+1):
        d=n-2*b
        if d<1: continue
        m=min(b,d);c=3 if b==d else 1;st['cases']+=1
        inn={};K=0
        for Ts in itertools.permutations(trip,m):
            u=0;ok=1
            for T in Ts:
                if u&T: ok=0;break
                u|=T
            if not ok: continue
            R=full&~u
            bases=[(M,E) for M in ch(1,R) if deg(M)==b-d] if b>d else [(E,x) for x in ch(0,R)] if b<d else [(E,E)]
            for s0 in bases:
                st['starts']+=1
                w0=(3 if snk(s0[0])[0][1] else 1) if b>d else 1
                K+=c*w0;out=[F(0)]
                def rec(i,M,Dd,wt):
                    if i==m:
                        out[0]+=wt;assert len(snk(M))==1==len(snk(Dd))
                        inn[(M,Dd)]=inn.get((M,Dd),0)+wt;return
                    T=Ts[i]
                    for v in bits(T):
                        e=(T&~(1<<v),0)
                        if Dd[0] and not any(a[v]>>x&1 for x in Dd[0]): continue
                        if M[0] and all(mc(e,g) for g in M[0]): continue
                        M2,D2=top(M,e,mc),top(Dd,v,dc)
                        rec(i+1,M2,D2,wt/len(peel(M2,D2)))
                rec(0,s0[0],s0[1],F(1))
                assert out[0]>=c,(a,b,d)
                st['eq1']+=out[0]==c
        Ev=0
        for S in range(1<<n):
            if bin(S).count('1')!=2*b: continue
            for M in ch(1,S):
                for x in ch(0,full&~S):
                    Ev+=3 if snk(M)[0][1] else 1; st['targets']+=1
                    assert inn.get((M,x),0)<=1; st['slack']+=inn.get((M,x),0)<1
                    # removal process: every state reached is a state; goodness may fail
                    lay={(M,x)}
                    for _ in range(m):
                        nl=set()
                        for (P,Q) in lay:
                            for (e,v) in peel(P,Q):
                                P2,Q2=rem(P,e),rem(Q,v);nl.add((P2,Q2))
                                assert P2 in heaps(1,sum(g[0] for g in P2[0])) and Q2 in heaps(0,sum(1<<g for g in Q2[0]))
                                st['rstates']+=1
                                st['badstates']+= len(snk(P2))>1 or len(snk(Q2))>1
                        lay=nl
        assert all(k in inn or 1 for k in inn)
        assert Ev-K==cf.get((b+d,b),0),(a,b,d,Ev,K,cf)
for n in range(1,NM+1):
    for a in geng(n):
        if alpha(a)<=3 and clawfree(a) and netfree(a): st['graphs']+=1; run(a)
    print(n,st,flush=True)
