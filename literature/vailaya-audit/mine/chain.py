"""Exact tests of the paper's chain: Lemma pca, Lemma word, tableau trace = X, Prop identities, U_k construction."""
import sys,random,itertools,time; sys.path.insert(0,sys.argv[1])
from fractions import Fraction as F
from csf import *
from math import inf
def A(y,s):
    r=F(1)
    if y==1:
        for t in s: r*=F(t-1,t)
        return r
    if y-1 in s and y not in s:
        r=F(y,y-1)
        for t in s:
            if t!=y-1: r*=F(y-t,y-1-t)
        return r
    return F(0)
def T(s): return [y for y in sorted({1}|{t+1 for t in s}) if y not in s]
def seqs(n):
    def rec(p):
        if len(p)==n:
            if p[0]>=p[-1]-1: yield tuple(p)
            return
        for x in range(max(0,p[-1]-1),n): yield from rec(p+[x])
    for a in range(n): yield from rec([a])
def unroll(f):
    n=len(f); k=sum(i+f[i]>=n for i in range(n))
    assert all(i+f[i]>=n for i in range(n-k,n))      # wrapping arcs are the last k
    m=n+k; E={(u,v) for u in range(m) for v in range(u+1,m) if v-u<=f[(u-k)%n]}
    return n,k,E
def check_lemma(f):
    n,k,E=unroll(f); assert k<=n
    for (i,j) in E:
        for l in range(i+1,j): assert (i,l) in E and (l,j) in E   # NUIG
    for a in (0,n): assert all((a+i,a+j) in E for i in range(k) for j in range(i+1,k))
    assert all((r,n+r) not in E for r in range(k))
    tr={frozenset((u%n,v%n)) for u,v in E}; assert all(len(e)==2 for e in tr)
    orig={frozenset(((i+k)%n,(i+j+k)%n)) for i in range(n) for j in range(1,f[i]+1)}
    assert tr==orig; return n,k,E
def tab_trace(n,k,E,N):
    """trace of word in M_j^(N), D_j with Laurent-monomial dicts"""
    tot={}
    for j in itertools.permutations(range(1,N+1),k):
        st={(j,(0,)*(N+1)):F(1)}
        def dele(st,cnt):
            for _ in range(cnt):
                o={}
                for (s,x),c in st.items():
                    x=list(x); a=s[0]; x[a]+=1; x[a-1]-=1; x[0]=0; key=(s[1:],tuple(x)); o[key]=o.get(key,0)+c
                st=o
            return st
        mk=k
        for v in range(k,n+k):
            r=sum((u,v) in E for u in range(v)); st=dele(st,mk-r); mk=r+1; o={}
            for (s,x),c in st.items():
                for y in T(s):
                    if y<=N:
                        key=(s+(y,),x); a=A(y,s)
                        assert a>0; o[key]=o.get(key,0)+c*a
            st=o
        st=dele(st,mk-k)
        for (s,x),c in st.items():
            if s==j: tot[x]=tot.get(x,0)+c
    return {x:c for x,c in tot.items() if c}
def as_e(d,N): # partition dict -> exponent dict
    o={}
    for l,c in d.items():
        if c and max(l)<=N:
            x=[0]*(N+1)
            for p in l: x[p]+=1
            o[tuple(x)]=F(c)
    return o
def X(n,k,E): return e_exp(n,graph(n,[(u%n,v%n) for u,v in E]))
t=time.time(); random.seed(5)
for n in range(1,10):
    L=list(seqs(n)); 
    if n>8: L=random.sample(L,20000)
    ks=Counter(check_lemma(f)[1] for f in L); print('Lemma pca exact check n',n,'models',len(L),'k dist',dict(sorted(ks.items())),flush=True)
for n in range(1,7):
    L=list(seqs(n)); 
    if n==6: L=random.sample(L,40)
    c=0
    for f in L:
        a=unroll(f)
        for N in ({n,n-1,max(1,n-2)} if n<=5 else {n}):
            if N>=1: assert tab_trace(*a,N)==as_e(X(*a),N),(f,N); c+=1
    print('tr M^(N) == X_Gamma: n',n,'models',len(L),'(f,N) pairs',c,f'{time.time()-t:.0f}s',flush=True)
# paper word for ex:pca:  k=2, C6 + 2 chords
for f in [(1,1,1,1,2,2)]:
    a=unroll(f); print('ex pca via tableau trace N=6',a[1],tab_trace(*a,6))
g={(0,1),(0,2),(1,2),(2,3),(3,4),(3,5),(4,5),(4,6),(5,6)}
print('ex stanstem via k=0 word N=7',tab_trace(7,0,g,7))
# Prop identities with random rational e_j
ev=[F(1)]+[F(random.randrange(1,99),random.randrange(1,99)) for _ in range(20)]
def lin(op,v):
    o={}
    for s,c in v.items():
        for u,d in op(s).items(): o[u]=o.get(u,0)+c*d
    return {u:c for u,c in o.items() if c}
def M(s): return {s+(y,):A(y,s) for y in T(s)}
def D(s): return {s[1:]:ev[s[0]]/ev[s[0]-1]}
def add(a,b,m=1):
    o=dict(a)
    for u,c in b.items(): o[u]=o.get(u,0)+m*c
    return {u:c for u,c in o.items() if c}
def R(s): b={s:F(1)}; return add(lin(M,lin(D,b)),lin(D,lin(M,b)),-1)
def S(i):
    def op(s):
        d=s[i]-s[i-1]; t=list(s); t[i-1],t[i]=t[i],t[i-1]; return add({s:F(1,d)},{tuple(t):1-F(1,d)})
    return op
cnt=0
def eq(s,l,r):
    global cnt
    x=y={s:F(1)}
    for o in reversed(l): x=lin(o,x)
    for o in reversed(r): y=lin(o,y)
    assert x==y,(s,); cnt+=1
for k,mx in ((2,8),(3,7),(4,6)):
    for s in itertools.permutations(range(1,mx+1),k):
        eq(s,[D,R],[R,D,S(1)]); eq(s,[S(k-1),R,R],[R,R,S(1)])
        for i in range(1,k-1): eq(s,[S(i),R],[R,S(i+1)])
        for i in range(1,k): eq(s,[S(i),S(i)],[])
    for s in itertools.permutations(range(1,mx+1),k-1):
        eq(s,[S(k-1),M,R],[R,M])
        for i in range(1,k-1): eq(s,[S(i),M],[M,S(i)])
    for s in itertools.permutations(range(1,mx+1),k-2): eq(s,[S(k-1),M,M],[M,M])
print('Prop identities instances ok',cnt)
# build U_k by the paper's recursion at a random rational point with NV variables, tuples with entries <= NV; test M,D,R,S,vanishing,rank
from functools import lru_cache
NV=5; xs=[F(x) for x in (2,3,5,7,11)]; e=[F(1)]+[F(0)]*12
for x in xs:
    for j in range(NV,0,-1): e[j]+=x*e[j-1]
ev[:]=e
hM=lambda i:{i+(c,):xs[c] for c in range(NV) if c not in i}
hD=lambda i:{i[1:]:F(1)}
hR=lambda i:{i[1:]+i[:1]:xs[i[0]]}
hS=lambda q:(lambda i:{i[:q-1]+(i[q],i[q-1])+i[q+1:]:F(1)})
def rank(t):
    k=len(t); w,y=t[:-1],t[-1]; r=[0]*16
    for s,j in enumerate(w,1): r[j]=k+1-s
    if y not in T(w): r[y]=1
    return tuple(reversed(r))
def scal(v,c): return {u:c*d for u,d in v.items() if c*d}
def solve(Mx,rhs):
    n=len(Mx); Mx=[r[:] for r in Mx]; rhs=[dict(r) for r in rhs]
    for i in range(n):
        p=next(r for r in range(i,n) if Mx[r][i]); Mx[i],Mx[p]=Mx[p],Mx[i]; rhs[i],rhs[p]=rhs[p],rhs[i]
        q=1/Mx[i][i]; Mx[i]=[q*a for a in Mx[i]]; rhs[i]=scal(rhs[i],q)
        for r in range(n):
            if r!=i and Mx[r][i]: m=Mx[r][i]; Mx[r]=[a-m*b for a,b in zip(Mx[r],Mx[i])]; rhs[r]=add(rhs[r],rhs[i],-m)
    return rhs
@lru_cache(None)
def block(w):
    Tw=T(w); Z=[z for z in w if z>=2 and z-1 not in w]; assert len(Tw)==len(Z)+1
    rows=[[A(y,w) for y in Tw]]; rhs=[lin(hM,U(w))]
    for z in Z:
        assert all(rank((z-1,)+w)<rank(w+(y,)) for y in Tw)
        rows.append([A(y,w)/(z-y) for y in Tw]); rhs.append(scal(lin(hR,U((z-1,)+w)),e[z-2]/e[z-1]))
    return dict(zip(Tw,solve(rows,rhs)))
@lru_cache(None)
def U(t):
    if not t: return {():F(1)}
    if len(t)==1:
        a=t[0]; o={}
        for c in range(NV):
            p=[F(1)]+[F(0)]*12
            for d in range(NV):
                if d!=c:
                    for j in range(NV,0,-1): p[j]+=xs[d]*p[j-1]
            o[(c,)]=xs[c]*p[a-1]/(a*e[a-1])
        return {u:c for u,c in o.items() if c}
    w,y=t[:-1],t[-1]; b=block(w)
    if y in b: return b[y]
    assert rank((y-1,)+w)<rank(t)
    o=scal(lin(hR,U((y-1,)+w)),-e[y-2]/e[y-1])
    for z,v in b.items(): o=add(o,v,A(z,w)/(y-z))
    return scal(o,1/A(y,(y-1,)+w))
def app(v):
    o={}
    for s,c in v.items(): o=add(o,U(s),c)
    return o
c=Counter()
for k in range(1,5):
    for t in itertools.permutations(range(1,NV+2),k):   # entries <= N+1
        if NV+1 in t: assert U(t)=={},t; c['vanish',k]+=1
        assert lin(hD,U(t))==app(D(t)); c['D',k]+=1
        for s in range(1,k): assert app(S(s)(t))==lin(hS(s),U(t)); c['S',k]+=1
    for w in itertools.permutations(range(1,NV+1),k-1):
        assert app(M(w))==lin(hM,U(w)); c['M',k]+=1
print('U_k built at x=(2,3,5,7,11), N=5; verified',dict(c))
