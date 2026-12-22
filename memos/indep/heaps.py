# Checks (A) c_(b,b) = sum_C b*t(C) over H+ configurations; (B) c_(b+d,b) = E - K with E,K heap counts;
# (C) the weighted insertion map itself: every start has total weight >=1 (>=3 if b=d), every target receives <=1.
import sys,pickle,random
from itertools import combinations
from collections import Counter,defaultdict
from fractions import Fraction as F
from functools import lru_cache
from local import comm,tri
from check import ecoef
def orientations(P,noncomm):
    """all acyclic orientations with a unique sink: (frozenset of (upper,lower)), sink"""
    P=list(P); res=set()
    def rec(done,rel,sink):          # build by adding pieces as sources on top; dedupe
        if len(done)==len(P): res.add((rel,sink)); return
        for x in P:
            if x in done: continue
            lo=[y for y in done if noncomm(x,y)]
            if done and not lo: continue
            rec(done|{x},rel|frozenset((x,y) for y in lo),sink if done else x)
    rec(frozenset(),frozenset(),None); return res
def run(n,A,b,d,do_map=True):
    adjB=lambda x,y:A[x]>>y&1
    T3=[t for t in combinations(range(n),3) if tri(A,t)]
    E2=[e for e in combinations(range(n),2) if adjB(*e)]
    big=[]
    for S in combinations(range(n),6):
        tt=sum(tri(A,(S[0],)+s) and tri(A,tuple(set(S[1:])-set(s))) for s in combinations(S[1:],2))
        i3=0; es=[e for e in E2 if set(e)<=set(S)]
        for M in combinations(es,3):
            if len(set(sum(M,())))==6 and all(comm(A,e,f) for e,f in combinations(M,2)): i3+=1
        assert 2*tt>=i3
        big+= [S+(k,) for k in range(2*tt-i3)]
    vs=lambda p:p[:6] if len(p)==7 else p
    w=lambda p:3 if len(p)==7 else 1
    def nc(p,q): return len(p)==7 or len(q)==7 or not comm(A,p,q)
    def nd(x,y): return not adjB(x,y)
    def covers(S,ps):
        if not S: yield (); return
        x=min(S)
        for p in ps:
            if x in vs(p) and set(vs(p))<=S:
                for r in covers(S-set(vs(p)),ps): yield (p,)+r
    allp=E2+big
    def Mheaps(S): return [(frozenset(C),)+o for C in covers(frozenset(S),allp) for o in orientations(C,nc)]
    def Dheaps(S): return [(frozenset(S),)+o for o in orientations(S,nd)]
    V=frozenset(range(n)); m=min(b,d)
    if d==0:
        return sum(w(h[2]) for h in Mheaps(V)),0
    E=sum(sum(w(h[2]) for h in Mheaps(V-set(D)))*len(Dheaps(D)) for D in combinations(range(n),d))
    empt=(frozenset(),frozenset(),None)
    recv=Counter(); K=0; mn=None
    def lists(S,m):
        if m==0: yield (),S; return
        for t in T3:
            if set(t)<=S:
                for l,R in lists(S-set(t),m-1): yield (t,)+l,R
    for L,R in lists(V,m):
        base=[(h,empt) for h in Mheaps(R)] if b>d else [(empt,h) for h in Dheaps(R)] if d>b else [(empt,empt)]
        for st in base:
            K+= 3 if b==d else (w(st[0][2]) if b>d else 1)
            if not do_map: continue
            cur={st:F(1)}
            for t in L:
                nx=defaultdict(F)
                for (Mh,Dh),wt in cur.items():
                    for u in t:
                        e=tuple(x for x in t if x!=u)
                        lm=[p for p in Mh[0] if nc(e,p)]; ld=[x for x in Dh[0] if nd(u,x)]
                        if (Mh[0] and not lm) or (Dh[0] and not ld): continue
                        M2=(Mh[0]|{e},Mh[1]|{(e,p) for p in lm},Mh[2] or e)
                        D2=(Dh[0]|{u},Dh[1]|{(u,x) for x in ld},Dh[2] if Dh[0] else u)
                        sM=M2[0]-{q for _,q in M2[1]}; sD=D2[0]-{q for _,q in D2[1]}
                        k=sum(1 for p in sM if len(p)==2 for x in sD if tri(A,p+(x,)))
                        nx[(M2,D2)]+=wt/k
                cur=nx
            tot=sum(cur.values()); assert tot>=(3 if b==d else 1),(A,b,d,L,st,tot)
            mn=tot if mn is None else min(mn,tot)
            for k,v in cur.items(): recv[k]+=v
    assert all(v<=1 for v in recv.values())
    return E-K,mn
if __name__=="__main__":
    G=pickle.load(open("graphs.pkl","rb")); random.seed(1)
    for n in range(3,int(sys.argv[1])+1):
        L=[A for A in G[n] if any(tri(A,t) for t in combinations(range(n),3))]
        tot=len(L)
        if len(sys.argv)>2 and n>=8: L=random.sample(L,min(tot,int(sys.argv[2])))
        mins={}
        for A in L:
            c=ecoef(n,A)
            for b in range(1,n//2+1):
                x,mn=run(n,A,b,n-2*b)
                assert x==c[(n-b,b)],(n,A,b,x,c)
                if mn is not None: mins[b]=min(mins.get(b,mn),mn)
        print("n",n,"alpha=3 graphs tested",len(L),"of",tot,"all two-part coefficients agree; min start weight by b",{k:str(v) for k,v in mins.items()},flush=True)
