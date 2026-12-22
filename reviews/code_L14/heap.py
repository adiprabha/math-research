# literal weighted insertion with exact fractions
from lib import *
# heap = (frozenset pieces, frozenset arcs (p,q) p above q)
def unique_sink_orients(ps,edge):
    ps=list(ps)
    if not ps: return []
    out=set()
    # build by linear orders bottom->top; first element = sink, each later must meet an earlier
    def rec(done,arcs,rem):
        if not rem: out.add((frozenset(done),frozenset(arcs))); return
        for p in rem:
            na=[(p,q) for q in done if edge(p,q)]
            if na or not done: rec(done+[p],arcs+na,[r for r in rem if r!=p])
    rec([],[],ps); return list(out)
def sources(h): 
    nb={q for _,q in h[1]}; return [p for p in h[0] if p not in nb]
def sink(h):
    na={p for p,_ in h[1]}; s=[p for p in h[0] if p not in na]; assert len(s)==1; return s[0]
class Eng:
    def __init__(s,a):
        s.a=a; s.n=len(a); s.V=frozenset(range(s.n)); s.pr=pairs(a,s.V); s.tr=triples(a,s.V)
        s.big={A:s3sq(a,A)-i_k(a,A,3) for A in combinations(range(s.n),6)}
        assert all(v>=0 for v in s.big.values()),'Delta<0'
        s.bp=[(A,c) for A,v in s.big.items() for c in range(v)]
        s.stat={}
    def vs(s,p): return p[0] if isinstance(p[0],tuple) else p
    def w(s,p): return 3 if isinstance(p[0],tuple) else 1
    def me(s,p,q): 
        if s.w(p)==3 or s.w(q)==3: return True
        return not commute(s.a,p,q)
    def de(s,p,q): return bool(adj(s.a,p,q))
    def Mheaps(s,S):
        S=frozenset(S); out=[]
        def cov(rem,ch):
            if not rem: out.extend(unique_sink_orients(ch,s.me)); return
            x=min(rem)
            for p in s.pr+s.bp:
                v=s.vs(p)
                if x in v and set(v)<=rem: cov(rem-set(v),ch+[p])
        if S: cov(S,[])
        return out
    def Dheaps(s,S): return unique_sink_orients(S,s.de)
    def peel(s,M,D):
        sd=sources(D); return [(e,v) for e in sources(M) if s.w(e)==1 for v in sd if stable(s.a,e+(v,))]
    def valid(s,M,D,T):
        r=[]
        for u in T:
            e=tuple(x for x in T if x!=u)
            na=[(u,q) for q in D[0] if s.de(u,q)]; ma=[(e,q) for q in M[0] if s.me(e,q)]
            if (D[0] and not na) or (M[0] and not ma): continue
            M2=(M[0]|{e},M[1]|set(ma)); D2=(D[0]|{u},D[1]|set(na))
            r.append((u,M2,D2,len(s.peel(M2,D2))))
        return r
    def run(s,b,d):
        m=min(b,d); recv={}; K=0; E0=(frozenset(),frozenset())
        def go(rem,M,D,left,wt,step):
            if left==0:
                recv[M,D]=recv.get((M,D),0)+wt; return wt
            tot=0
            raise_=0
            for T in s.tr:
                if not set(T)<=rem: continue
            return tot
        # lists of triples then base
        def lists(rem,k):
            if k==0: yield (),rem; return
            for T in s.tr:
                if set(T)<=rem:
                    for l,r in lists(rem-set(T),k-1): yield (T,)+l,r
        cache={}
        for L,rem in lists(s.V,m):
            if rem not in cache:
                if b>d: cache[rem]=[(M0,E0,s.w(sink(M0))) for M0 in s.Mheaps(rem)]
                elif d>b: cache[rem]=[(E0,D0,1) for D0 in s.Dheaps(rem)]
                else: cache[rem]=[(E0,E0,3)] if not rem else []
            for M0,D0,w0 in cache[rem]:
                K+=w0; st=[(M0,D0,F(w0) if b!=d else F(1))]
                for i,T in enumerate(L):
                    ns=[]
                    for M,D,wt in st:
                        p=len(s.peel(M,D)); ch=s.valid(M,D,T); tot=sum(F(1,k) for *_,k in ch)
                        need=3 if (b==d and i==0) else 1
                        assert tot>=need,('II fails',M,D,T,tot)
                        key=(i>0,p,tuple(sorted(k for *_,k in ch))); s.stat[key]=s.stat.get(key,0)+1
                        ns+=[(M2,D2,wt/k) for _,M2,D2,k in ch]
                    st=ns
                assert sum(x[2] for x in st)>=w0
                for M,D,wt in st: recv[M,D]=recv.get((M,D),0)+wt
        E=0; T=set()
        for S in combinations(range(s.n),2*b):
            Ms=s.Mheaps(S)
            if not Ms: continue
            for D in s.Dheaps(s.V-set(S)):
                for M in Ms: E+=s.w(sink(M)); T.add((M,D))
        for (M,D),r in recv.items():
            assert (M,D) in T and r<=s.w(sink(M)),('I fails',M,D,r)
        return E,K,len(T),len(recv),sum(recv.values())
