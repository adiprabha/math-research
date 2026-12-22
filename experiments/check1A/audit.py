"""Own code: compute every object of Part A for a graph G and report which statements hold."""
import itertools as it, sys
from fractions import Fraction as F
from functools import lru_cache
from collections import defaultdict, Counter
import networkx as nx
def parts(n,m=None):
    if m is None:m=n
    if n==0: yield ();return
    for k in range(min(n,m),0,-1):
        for r in parts(n-k,k): yield (k,)+r
# ---- independent X_G in the e-basis: count stable set partitions, convert m->e
@lru_cache(None)
def e2m(n):
    P=list(parts(n)); 
    @lru_cache(None)
    def cnt(lam,mu): # 0-1 matrices rows lam, cols mu
        if not lam: return int(all(x==0 for x in mu))
        t=0
        for c in it.combinations([i for i,x in enumerate(mu) if x],lam[0]):
            m=list(mu)
            for i in c:m[i]-=1
            t+=cnt(lam[1:],tuple(sorted(m,reverse=True)))
        return t
    M=[[F(cnt(l,m)) for l in P]+[F(int(i==j)) for j in range(len(P))] for i,m in enumerate(P)]
    k=len(P)
    for c in range(k):
        p=next(r for r in range(c,k) if M[r][c]); M[c],M[p]=M[p],M[c]
        d=M[c][c]; M[c]=[x/d for x in M[c]]
        for r in range(k):
            if r!=c and M[r][c]:
                f=M[r][c]; M[r]=[a-f*b for a,b in zip(M[r],M[c])]
    return P,[r[k:] for r in M]
def true_c(G):
    V=list(G); n=len(V); cnt=Counter()
    def rec(rest,sizes):
        if not rest: cnt[tuple(sorted(sizes,reverse=True))]+=1;return
        v,rest=rest[0],rest[1:]
        for k in range(len(rest)+1):
            for c in it.combinations(rest,k):
                if all(not G.has_edge(a,b) for a,b in it.combinations((v,)+c,2)):
                    rec([x for x in rest if x not in c],sizes+[k+1])
    rec(V,[])
    P,I=e2m(n)
    from math import factorial as f,prod
    b=[cnt[p]*prod(f(m) for m in Counter(p).values()) for p in P]
    return {P[i]:int(sum(I[i][j]*b[j] for j in range(len(P)))) for i in range(len(P))}
# ---- square-zero ring: dict mask->int
def mul(a,b):
    r=defaultdict(int)
    for x,c in a.items():
        for y,d in b.items():
            if not x&y:r[x|y]+=c*d
    return {k:v for k,v in r.items() if v}
def lin(*ts):
    r=defaultdict(int)
    for c,a in ts:
        for k,v in a.items(): r[k]+=c*v
    return {k:v for k,v in r.items() if v}
ONE={0:1}
def psum(e1,e2,e3,k): # power sums by Newton
    if k==0:return {0:3}
    p=[None]
    for i in range(1,k+1):
        ts=[]
        E=[None,e1,e2,e3]
        for j in range(1,min(3,i-1)+1): ts.append(((-1)**(j-1),mul(E[j],p[i-j])))
        if i<=3: ts.append(((-1)**(i-1)*i,E[i]))
        p.append(lin(*ts))
    return p[k]
class Part:
    def __init__(s,G):
        s.V=sorted(G);n=s.n=len(s.V);ix={v:i for i,v in enumerate(s.V)}
        s.B=[[i!=j and not G.has_edge(s.V[i],s.V[j]) for j in range(n)] for i in range(n)]
        B=s.B;s.full=(1<<n)-1
        def st(k):return [c for c in it.combinations(range(n),k) if all(B[a][b] for a,b in it.combinations(c,2))]
        m=lambda c:sum(1<<i for i in c)
        s.pairs=[m(c) for c in st(2)];s.tr=[m(c) for c in st(3)];s.k4=[m(c) for c in st(4)]
        s.trs=set(s.tr)
        s.s1={1<<i:1 for i in range(n)};s.s2={p:1 for p in s.pairs};s.s3={t:1 for t in s.tr}
        s.pq=lambda b:psum(s.s2,mul(s.s1,s.s3),mul(s.s3,s.s3),b)
        s.pr=lambda d:psum(s.s1,s.s2,s.s3,d)
        s.ik={0:{0:1}}
        for k in range(1,n//2+1):
            d=defaultdict(int)
            def rec(i,ch,u):
                if len(ch)==k: d[u]+=1;return
                for j in range(i,len(s.pairs)):
                    e=s.pairs[j]
                    if not e&u and all(s.com(e,f) for f in ch): rec(j+1,ch+[e],u|e)
            rec(0,[],0);s.ik[k]=dict(d)
        s.Delta=lin((1,mul(s.s3,s.s3)),(-1,s.ik.get(3,{})))
        s.M=[('p',p,0) for p in s.pairs]+[('b',a,j) for a,c in sorted(s.Delta.items()) for j in range(max(c,0))]
    def com(s,e,f):
        u=e|f
        return not e&f and any(t&~u==0 for t in s.trs)
    def nadjM(s,g,h): return not(g[0]=='p' and h[0]=='p' and s.com(g[1],h[1]))
    def nadjD(s,g,h): return not s.B[g][h]
    def cof(s,lam):  # [z^V] phi(m_lam) for <=3 parts
        n=s.n
        if len(lam)==0:return 1
        if len(lam)==3: return sum(Part(nx.Graph()).cof(()) if s.n==3 else s.sub(t).cof(tuple(x-1 for x in lam if x>1)) for t in s.tr)
        if len(lam)==1:return s.pr(n).get(s.full,0)
        a,b=lam
        if a==b:return s.pq(b).get(s.full,0)
        E,K=s.EK(b,a-b);return E-K
    def EK(s,b,d):
        E=mul(s.pq(b),s.pr(d)).get(s.full,0)
        x=dict(ONE)
        for _ in range(min(b,d)):x=mul(x,s.s3)
        K=mul(x,s.pq(b-d) if b>d else s.pr(d-b)) if b!=d else {k:3*v for k,v in x.items()}
        return E,K.get(s.full,0)
    def sub(s,t):
        k=[i for i in range(s.n) if not t>>i&1];H=nx.Graph();H.add_nodes_from(k)
        H.add_edges_from((a,b) for a,b in it.combinations(k,2) if not s.B[a][b]);return Part(H)
    # heaps: (frozenset pieces, frozenset arcs)
    def orient(s,A,adj,conn=True):
        # unique layer decomposition: layer 0 = sinks; each element of layer i+1 has an edge to layer i
        A=list(A);N={a:{b for b in A if b!=a and adj(a,b)} for a in A}
        def rec(rest,prev,lev):
            if not rest:
                yield (frozenset(A),frozenset((a,b) for a in A for b in N[a] if lev[a]>lev[b]));return
            i=0 if prev is None else lev[next(iter(prev))]+1
            c=[a for a in rest if prev is None or N[a]&prev]
            for k in ((1,) if conn and prev is None else range(1,len(c)+1)):
                for L in it.combinations(c,k):
                    if any(b in N[a] for a,b in it.combinations(L,2)):continue
                    yield from rec([x for x in rest if x not in L],set(L),{**lev,**{x:i for x in L}})
        yield from rec(A,None,{})
    def sinks(s,H):o={a for a,b in H[1]};return [g for g in H[0] if g not in o]
    def sources(s,H):o={b for a,b in H[1]};return [g for g in H[0] if g not in o]
    def heapsM(s,S,b): # connected
        r=[]
        P=[g for g in s.M if g[1]&~S==0]
        def rec(rest,A):
            if not rest:
                if sum(1 if g[0]=='p' else 3 for g in A)==b: r.extend(H for H in s.orient(A,s.nadjM) if len(s.sinks(H))==1)
                return
            low=rest&-rest
            for g in P:
                if g[1]&low and g[1]&~rest==0: rec(rest&~g[1],A+[g])
        if S: rec(S,[])
        return r
    def heapsD(s,S):
        A=[i for i in range(s.n) if S>>i&1]
        return [H for H in s.orient(A,s.nadjD) if len(s.sinks(H))==1] if A else []
    def put(s,H,g,adj): return (H[0]|{g},H[1]|{(g,h) for h in H[0] if adj(g,h)})
    def peel(s,st):
        M,D=st
        return [(e,v) for e in s.sources(M) if e[0]=='p' for v in s.sources(D) if e[1]|1<<v in s.trs and not e[1]>>v&1]
w=lambda g:1 if g[0]=='p' else 3
EH=(frozenset(),frozenset())
def check(G,verbose=False,insertion=True):
    s=Part(G);bad={};full=s.full
    def B(k,m): bad.setdefault(k,m)
    n=s.n;tc=true_c(G);pop=lambda x:bin(x).count('1')
    NT=lambda T,v:[u for u in range(n) if T>>u&1 and s.B[u][v]]
    for T in s.tr:
        for v in range(n):
            if not T>>v&1:
                k=len(NT(T,v))
                if k==3:B('translate(a)',(T,v))
                if k==0:B('translate(b)',(T,v))
    for T in s.tr:
        x=[i for i in range(n) if T>>i&1]
        ys=[[y for y in range(n) if not T>>y&1 and not s.B[y][x[i]] and all(s.B[y][x[j]] for j in range(3) if j!=i)] for i in range(3)]
        for y in it.product(*ys):
            if not any(s.B[a][b] for a,b in it.combinations(y,2)):B('translate(c)',(x,y))
    for l,c in tc.items():
        if len(l)>3:
            if c:B('coeff >3 parts',(l,c))
        else:
            q=s.cof(l)
            if q!=c:B('coeff <=3 parts',(l,'true',c,'formula',q))
    if n>=4 and s.ik[2]!=mul(s.s1,s.s3):
        a=s.ik[2];b=mul(s.s1,s.s3);k=next(k for k in sorted(set(a)|set(b)) if a.get(k,0)!=b.get(k,0));B('i2=s1s3',(bin(k),a.get(k,0),b.get(k,0)))
    if n>=6:
        q=mul(s.s3,s.s3)
        for k,v in s.ik[3].items():
            if v and not q.get(k):B('split',(bin(k),v))
            if v>q.get(k,0):B('i3<=s3^2',(bin(k),v,q.get(k,0)))
        for k,v in q.items():
            if (s.ik[3].get(k,0),v) not in ((0,2),(1,2),(4,4),(8,8)): B('table values',(bin(k),s.ik[3].get(k,0),v))
    for k in range(4,n//2+1):
        if s.ik[k]:B('i4=0',k)
    for T in s.tr:
        for f in s.pairs:
            if f&T:continue
            ok=[u for u in range(n) if T>>u&1 and not s.com(T&~(1<<u),f)]
            if not ok:B('choose(i)',(T,f))
            for x in range(n):
                if not (T|f)>>x&1 and f|1<<x in s.trs and not any(not s.B[u][x] for u in ok):B('choose(ii)',(T,f,x))
    neg=any(v<0 for v in s.Delta.values())
    if insertion:
        for d in range(1,n+1):
            t=len(s.heapsD(full)) if d==n else None
            if d==n and t!=s.pr(n).get(full,0):B('Dheaps',(t,s.pr(n).get(full,0)))
        if n%2==0 and n:
            H=s.heapsM(full,n//2);t=sum(w(s.sinks(h)[0]) for h in H)
            if t!=s.pq(n//2).get(full,0):B('Mheaps b=%d'%(n//2),('heap sum',t,'phi(p_b(q))',s.pq(n//2).get(full,0)))
        for b in range(1,(n-1)//2+1): insertion_check(s,b,n-2*b,B)
    return bad,s,tc
STAT=Counter()
def insertion_check(s,b,d,B,targets=True):
    n=s.n;m=min(b,d);full=s.full;tag=(b,d)
    E,K=s.EK(b,d);c=3 if b==d else 1
    starts=[]
    def rec(ts,rest):
        if len(ts)==m:
            if b>d: starts.extend((ts,(M,EH),w(s.sinks(M)[0])) for M in s.heapsM(rest,b-d))
            elif b<d: starts.extend((ts,(EH,D),1) for D in s.heapsD(rest))
            else: starts.append((ts,(EH,EH),1))
            return
        for T in s.tr:
            if T&~rest==0:rec(ts+(T,),rest&~T)
    rec((),full)
    k=c*sum(x[2] for x in starts)
    if k!=K:B('EK: K',(tag,'starts',k,'phi',K))
    if targets:
        e=0
        for S in it.combinations(range(n),2*b):
            S=sum(1<<i for i in S)
            hm=s.heapsM(S,b)
            if hm: e+=sum(w(s.sinks(h)[0]) for h in hm)*len(s.heapsD(full&~S))
        if e!=E:B('EK: E',(tag,'targets',e,'phi',E))
        STAT['E',tag]=e;STAT['K',tag]=k
    inc=defaultdict(F);seen=set()
    for ts,st,om in starts:
        def walk(i,st,wt,path):
            if i==m:
                inc[st]+=wt; key=(st,path)
                if key in seen:B('injectivity',tag)
                seen.add(key)
                if len(s.sinks(st[0]))!=1 or len(s.sinks(st[1]))!=1 or w(s.sinks(st[0])[0])!=om:B('paths',tag)
                return wt
            M,D=st;T=ts[i];P=s.peel(st)
            if len(P)>3 or len({p[0] for p in P})<len(P) or len({p[1] for p in P})<len(P):B('peel P1-P3',(tag,P))
            STAT['p',len(P)]+=1
            tot=F(0);loc=F(0)
            for u in range(n):
                if not T>>u&1:continue
                e=('p',T&~(1<<u),0)
                if D[0] and not any(s.nadjD(u,v) for v in D[0]):continue
                if M[0] and not any(s.nadjM(e,g) for g in M[0]):continue
                ns=(s.put(M,e,s.nadjM),s.put(D,u,s.nadjD))
                kk=1+sum(s.com(p[0][1],e[1]) and s.B[p[1]][u] for p in P)
                if kk!=len(s.peel(ns)):B('peel P4',tag)
                loc+=F(1,kk);tot+=walk(i+1,ns,wt/kk,path+((e,u),))
            if loc<(3 if not M[0] and not D[0] else 1):B('localsum',(tag,'T',T,'sum',str(loc)))
            return tot
        o=walk(0,st,F(1),())
        if o<c:B('out',(tag,str(o),c))
    if any(v>1 for v in inc.values()):B('in',(tag,str(max(inc.values()))))
    if E<K:B('E>=K',(tag,E,K))
def feats(G):
    s=Part(G)
    claw=any(G.has_edge(v,a) and G.has_edge(v,b) and G.has_edge(v,c) and not(G.has_edge(a,b) or G.has_edge(a,c) or G.has_edge(b,c)) for v in G for a,b,c in it.combinations(G[v],3))
    net=nx.Graph([(0,1),(1,2),(0,2),(0,3),(1,4),(2,5)])
    hasnet=any(nx.is_isomorphic(G.subgraph(c),net) for c in it.combinations(G,6) if G.subgraph(c).number_of_edges()==6)
    return claw,hasnet,bool(s.k4)
if __name__=='__main__':
    ex={'claw':nx.star_graph(3),'net':nx.Graph([(0,1),(1,2),(0,2),(0,3),(1,4),(2,5)]),'4K1':nx.empty_graph(4),'P7':nx.path_graph(7),'C8':nx.cycle_graph(8),
        '5K1':nx.empty_graph(5),'6K1':nx.empty_graph(6)}
    for k,G in ex.items():
        STAT.clear()
        bad,s,tc=check(G,insertion=k!='C8')
        print('==',k,'has(claw,net,K4)=',feats(G));print(' true c:',{l:c for l,c in tc.items() if c});
        print(' formula c:',{l:s.cof(l) for l in tc if len(l)<=3 and s.cof(l)})
        print(' pairs',len(s.pairs),'triples',len(s.tr),'K4s',len(s.k4),'i_k[V]',{j:v.get(s.full,0) for j,v in s.ik.items()},'Delta',s.Delta)
        print(' E,K',{x:v for x,v in STAT.items()})
        for a,b in bad.items():print('   FAIL',a,b)
