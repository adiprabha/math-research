# general weighted insertion from definitions
from itertools import combinations, permutations, product
from fractions import Fraction
from collections import defaultdict
class S:
    def __init__(s,n,E):
        s.n=n; s.adj=[[False]*n for _ in range(n)]
        for u,v in E: s.adj[u][v]=s.adj[v][u]=True
        B=lambda u,v: u!=v and not s.adj[u][v]
        s.B=B
        s.pairs=[frozenset(p) for p in combinations(range(n),2) if B(*p)]
        s.trip=[frozenset(t) for t in combinations(range(n),3) if all(B(*p) for p in combinations(t,2))]
        s.T=set(s.trip)
        s.big=[]
        for A in combinations(range(n),6):
            A=frozenset(A)
            s32=sum(1 for t in s.trip if t<A and (A-t) in s.T)
            if s32==0: continue
            i3=0
            P=[p for p in s.pairs if p<A]
            for t in combinations(P,3):
                if len(t[0]|t[1]|t[2])==6 and all(s.comm(a,b) for a,b in combinations(t,2)): i3+=1
            assert s32>=i3
            s.big+=[('big',A,j) for j in range(s32-i3)]
    def comm(s,e,f): # disjoint pairs
        return not(e&f) and any(frozenset(t) in s.T for t in combinations(e|f,3))
    def supp(s,g): return g[1] if isinstance(g,tuple) else (g if isinstance(g,frozenset) else frozenset([g]))
    def w(s,g): return 3 if isinstance(g,tuple) else 1
    def N(s,g,h):
        if isinstance(g,int): return s.adj[g][h]
        if isinstance(g,tuple) or isinstance(h,tuple): return True
        return not s.comm(g,h)
    def heaps(s,A): # acyclic orientations of N[A], as frozenset of arcs
        A=list(A); ed=[(g,h) for g,h in combinations(A,2) if s.N(g,h)]
        out=set()
        for p in permutations(range(len(A))):
            pos=dict(zip(A,p)); out.add(frozenset((g,h) if pos[g]>pos[h] else (h,g) for g,h in ed))
        return out
    def sinks(s,A,o): 
        t={g for g,_ in o}; return [g for g in A if g not in t]
    def sources(s,A,o):
        t={h for _,h in o}; return [g for g in A if g not in t]
    def conn(s,U,deg,kind):
        """connected heaps on support U with given degree"""
        U=frozenset(U)
        sets=[]
        pcs=[g for g in (s.pairs+s.big) if s.supp(g)<=U] if kind=='M' else None
        def rec(rem,A):
            if not rem: sets.append(frozenset(A)); return
            v=min(rem)
            for g in pcs:
                if v in s.supp(g) and s.supp(g)<=rem: rec(rem-s.supp(g),A+[g])
        if kind=='M': rec(U,[])
        else: sets=[U]
        return [(A,o) for A in sets if sum(map(s.w,A))==deg for o in s.heaps(A) if len(s.sinks(A,o))==1]
    def put(s,H,g): A,o=H; return (A|{g}, o|{(g,h) for h in A if s.N(g,h)})
    def peel(s,M,D): return [(e,v) for e in s.sources(*M) if isinstance(e,frozenset) for v in s.sources(*D) if (e|{v}) in s.T]
def run(n,E,b,d,verbose=False):
    s=S(n,E); V=frozenset(range(n)); m=min(b,d); c=3 if b==d else 1
    tg={}
    for U in combinations(range(n),2*b):
        U=frozenset(U)
        Ds=s.conn(V-U,d,'D')
        if Ds:
            for M in s.conn(U,b,'M'):
                for D in Ds: tg[(M,D)]=s.w(s.sinks(*M)[0])
    EG=sum(tg.values()); KG=0; Phi=0; ns=0; inc=defaultdict(Fraction); minout=None
    empty=(frozenset(),frozenset())
    def lists(k,rem):
        if k==0: yield (),rem; return
        for t in s.trip:
            if t<=rem:
                for l,r in lists(k-1,rem-t): yield (t,)+l,r
    for Ts,rem in lists(m,V):
        if b>d: bases=[(M,empty) for M in s.conn(rem,b-d,'M')]
        elif b<d: bases=[(empty,D) for D in s.conn(rem,d-b,'D')]
        else: bases=[(empty,empty)]
        for M0,D0 in bases:
            om=s.w(s.sinks(*M0)[0]) if b>d else 1
            ns+=1; KG+=c*om; tot=Fraction(0)
            st=[(M0,D0,Fraction(1))]
            for j,T in enumerate(Ts):
                nx=[]
                for M,D,wt in st:
                    if j>=1:
                        assert M[0] and D[0] and len(s.sinks(*M))==1==len(s.sinks(*D)) and s.peel(M,D)
                    for u in T:
                        if (not D[0] or any(s.adj[u][x] for x in D[0])) and (not M[0] or any(s.N(T-{u},g) for g in M[0])):
                            M2=s.put(M,T-{u}); D2=s.put(D,u); nx.append((M2,D2,wt/len(s.peel(M2,D2))))
                st=nx
            for M,D,wt in st:
                assert (M,D) in tg and tg[(M,D)]==om
                tot+=wt; inc[(M,D)]+=wt
            assert tot>=c; Phi+=om*tot; minout=tot if minout is None else min(minout,tot)
    assert all(x<=1 for x in inc.values()); assert KG<=Phi<=EG
    return dict(starts=ns,targets=len(tg),K=KG,Phi=Phi,E=EG,big=len(s.big),minout=minout)
if __name__=='__main__':
    print('P5 (2,1)',run(5,[(i,i+1) for i in range(4)],2,1))
    import sys; sys.path.insert(0,'.')
    for name,n,E in [('P6',6,[(i,i+1) for i in range(5)]),('C6',6,[(i,(i+1)%6) for i in range(6)]),('3K2',6,[(0,1),(2,3),(4,5)]),('C7',7,[(i,(i+1)%7) for i in range(7)])]:
        for b in range(1,4):
            d=n-2*b
            if d>=1: print(name,(b,d),run(n,E,b,d))
