from itertools import combinations, permutations
from functools import lru_cache
from fractions import Fraction
class Fail(Exception): pass
def mk(n,edges):
    a=[0]*n
    for u,v in edges: a[u]|=1<<v; a[v]|=1<<u
    return a
def bits(x):
    while x:
        b=x&-x; yield b.bit_length()-1; x^=b
def adj(a,u,v): return a[u]>>v&1
def claw(a):
    for c in range(len(a)):
        for t in combinations(bits(a[c]),3):
            if not(adj(a,t[0],t[1]) or adj(a,t[0],t[2]) or adj(a,t[1],t[2])): return (c,)+t
def net(a):
    n=len(a)
    for p,q,r in combinations(range(n),3):
        if adj(a,p,q) and adj(a,p,r) and adj(a,q,r):
            for x in bits(a[p]&~(a[q]|a[r])&~(1<<q|1<<r)):
                for y in bits(a[q]&~(a[p]|a[r]|a[x])&~(1<<p|1<<r)):
                    for z in bits(a[r]&~(a[p]|a[q]|a[x]|a[y])&~(1<<p|1<<q)): return (p,q,r,x,y,z)
def comps(a):
    n=len(a); left=(1<<n)-1; out=[]
    while left:
        s=left&-left
        while True:
            t=s
            for v in bits(s): t|=a[v]
            if t==s: break
            s=t
        out.append(s); left&=~s
    return out
def conn(a): return len(comps(a))==1
def stables(a):
    out=[]
    def rec(cand,cur):
        out.append(cur)
        for v in bits(cand): rec(cand&~a[v]&~((2<<v)-1),cur+(v,))
    rec((1<<len(a))-1,())
    return out
def sub(a,vs):
    vs=list(vs); return [sum(1<<j for j,w in enumerate(vs) if adj(a,v,w)) for v in vs]
def c4s(a):
    n=len(a); out=[]
    for c1,c3 in combinations(range(n),2):
        if adj(a,c1,c3): continue
        for c2,c4 in combinations(list(bits(a[c1]&a[c3])),2):
            if not adj(a,c2,c4) : out.append((c1,c2,c3,c4))
    # each C4 occurs twice (either diagonal); keep one
    seen=set();o=[]
    for c in out:
        k=frozenset(c)
        if k not in seen: seen.add(k); o.append(c)
    return o
def c5s(a):
    o=[]
    for H in combinations(range(len(a)),5):
        m=sum(1<<v for v in H)
        if all(bin(a[v]&m).count('1')==2 for v in H):
            c=[H[0]]; 
            prev=None
            while len(c)<5:
                nx=[w for w in bits(a[c[-1]]&m) if w not in c]
                c.append(nx[0])
            if adj(a,c[-1],c[0]): o.append(tuple(c))
    return o
def dominating(a,C):
    m=sum(1<<c for c in C)
    return all(m>>v&1 or a[v]&m for v in range(len(a)))
def chordal(a):
    left=(1<<len(a))-1
    while left:
        for v in bits(left):
            N=a[v]&left
            if all((N&~a[u]&~(1<<u))==0 for u in bits(N)): left&=~(1<<v); break
        else: return False
    return True
def sun3(a):
    n=len(a)
    for S in combinations(range(n),6):
        m=sum(1<<v for v in S)
        d=sorted(bin(a[v]&m).count('1') for v in S)
        if d==[2,2,2,4,4,4]:
            hi=[v for v in S if bin(a[v]&m).count('1')==4]; lo=[v for v in S if v not in hi]
            if all(adj(a,x,y) for x,y in combinations(hi,2)) and not any(adj(a,x,y) for x,y in combinations(lo,2)): return S
def local_tournament(a):
    # XOR constraints: at v, nonadjacent neighbours u,w: exactly one is an out-neighbour
    n=len(a); par={}
    def find(x):
        p=0
        while par.setdefault(x,(x,0))[0]!=x:
            y,q=par[x]; p^=q; x=y
        return x,p
    def lit(v,u): return ((v,u),0) if v<u else ((u,v),1)
    for v in range(n):
        for u,w in combinations(list(bits(a[v])),2):
            if not adj(a,u,w):
                (e,s),(f,t)=lit(v,u),lit(v,w)
                r1,p1=find(e); r2,p2=find(f); need=1^s^t^p1^p2
                if r1==r2:
                    if need: return False
                else: par[r1]=(r2,need)
    return True
def pca(a):
    """Connected: PCA iff orientable as local tournament (Skrien; Deng-Hell-Huang). Disconnected: iff every component proper interval."""
    cs=comps(a)
    if len(cs)<=1: return local_tournament(a)
    return chordal(a) and not claw(a) and not net(a) and not sun3(a)
def crossing_pair(a):
    """Exhaustive: homogeneous pair of cliques with a crossing. Grow from each crossing by closure over all choices (disjoint cliques A,B)."""
    n=len(a); cl=[]
    def rec(cand,cur):
        if bin(cur).count('1')>=2: cl.append(cur)
        for v in bits(cand): rec(cand&a[v]&~((2<<v)-1),cur|1<<v)
    rec((1<<n)-1,0)
    mixed={A:sum(1<<v for v in range(n) if not A>>v&1 and a[v]&A and A&~a[v]) for A in cl}
    for A,B in combinations(cl,2):
        if A&B: continue
        if mixed[A]&~B or mixed[B]&~A: continue
        for x,y in combinations(list(bits(A)),2):
            if a[x]&B&~a[y] and a[y]&B&~a[x]: return list(bits(A)),list(bits(B))
def X_e(a):
    """chromatic symmetric function in e-basis: dict partition->int. exact"""
    n=len(a)
    # p_k in e: Newton
    P={}
    def add(d,k,c):
        d[k]=d.get(k,0)+c
        if d[k]==0: del d[k]
    def mul(x,y):
        o={}
        for k,c in x.items():
            for l,e in y.items(): add(o,tuple(sorted(k+l,reverse=True)),c*e)
        return o
    for k in range(1,n+1):
        d={(k,):(-1)**(k-1)*k}
        for i in range(1,k):
            for l,c in mul({(i,):1},P[k-i]).items(): add(d,l,(-1)**(i-1)*c)
        P[k]=d
    full=1<<n; edgeless=[0]*full; A=[0]*full
    edgeless[0]=1
    for S in range(1,full):
        v=S.bit_length()-1; T=S^(1<<v)
        edgeless[S]=edgeless[T] and not a[v]&T
        # A(S)=[edgeless]-sum over proper blocks containing v
        low=S&-S; R=S^low; tot=1 if edgeless[S] else 0
        sb=(R-1)&R if R else None
        if R:
            while True:
                B=sb|low
                if edgeless[S^B] and A[B]: tot-=A[B]
                if sb==0: break
                sb=(sb-1)&R
        A[S]=tot
    @lru_cache(None)
    def F(S):
        if not S: return {():1}
        low=S&-S; R=S^low; o={}; sb=R; bysize={}
        while True:
            B=sb|low
            if A[B]:
                k=bin(B).count('1'); d=bysize.setdefault(k,{})
                for l,c in F(S^B).items(): add(d,l,c*A[B])
            if sb==0: break
            sb=(sb-1)&R
        for k,d in bysize.items():
            for l,c in mul(d,P[k]).items(): add(o,l,c)
        return o
    return F(full-1)
def neg(a): return {k:v for k,v in X_e(a).items() if v<0}
