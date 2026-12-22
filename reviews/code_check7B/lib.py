import sys,random,itertools
from fractions import Fraction as F
from functools import lru_cache
from math import factorial
from collections import Counter
def bits(x):
    while x:
        l=x&-x; yield l.bit_length()-1; x^=l
def conn(adj,mask=None):
    n=len(adj)
    if mask is None: mask=(1<<n)-1
    if not mask: return False
    seen=mask&-mask; fr=seen
    while fr:
        nx=0
        for v in bits(fr): nx|=adj[v]
        fr=nx&mask&~seen; seen|=fr
    return seen==mask
def stables(adj):
    n=len(adj); out=[]
    def rec(cur,c):
        out.append(cur)
        for v in bits(c): rec(cur|1<<v, c&~adj[v]&~((2<<v)-1))
    rec(0,(1<<n)-1); return out
def alpha(adj): return max(bin(s).count('1') for s in stables(adj))
def has_claw(adj):
    n=len(adj)
    for c in range(n):
        for x,y,z in itertools.combinations(list(bits(adj[c])),3):
            if not(adj[x]>>y&1 or adj[x]>>z&1 or adj[y]>>z&1): return True
    return False
def has_net(adj):
    n=len(adj)
    for p in range(n):
        for q in bits(adj[p]&~((2<<p)-1)):
            for r in bits(adj[p]&adj[q]&~((2<<q)-1)):
                P=adj[p]&~adj[q]&~adj[r]&~(1<<q|1<<r); Q=adj[q]&~adj[p]&~adj[r]&~(1<<p|1<<r); R=adj[r]&~adj[p]&~adj[q]&~(1<<p|1<<q)
                for x in bits(P):
                    for y in bits(Q&~adj[x]):
                        if R&~adj[x]&~adj[y]: return True
    return False
def induced(adj,vs):
    return [sum(1<<j for j,w in enumerate(vs) if adj[v]>>w&1) for v in vs]
def c4s(adj):
    n=len(adj)
    for a in range(n):
        for c in range(a+1,n):
            if adj[a]>>c&1: continue
            for b,d in itertools.combinations(list(bits(adj[a]&adj[c])),2):
                if not adj[b]>>d&1: yield (a,b,c,d)
def check(cond,msg,adj):
    if not cond: raise AssertionError((msg,adj))
def check_c4(adj,C,st4,al):
    n=len(adj); cm=sum(1<<c for c in C); E=[[],[],[],[]];D=0;Z=0
    for u in range(n):
        if cm>>u&1: continue
        N=[i for i in range(4) if adj[u]>>C[i]&1]
        if not N: Z|=1<<u
        elif len(N)>=3: D|=1<<u
        else:
            check(len(N)==2 and (N[1]-N[0])%2==1,'c4 step1',adj)
            E[N[0] if N!=[0,3] else 3].append(u)
    for e in E: check(all(adj[a]>>b&1 for a,b in itertools.combinations(e,2)),'Ei clique',adj)
    check(all(not adj[u]&Z for u in bits(D)),'ZD',adj)
    Es=[u for e in E for u in e]
    I=(bool(E[0]+E[2])!=bool(E[1]+E[3])) and any(adj[u]&Z for u in Es)
    Em=[sum(1<<u for u in e) for e in E]
    II=all(E) and not Z and al==4 and all(bin(P).count('1')==4 and all(P&m for m in Em) for P in st4)
    check(I!=II,'I xor II',adj); check(I==bool(Z),'I iff nondom',adj)
    return bool(Z)
def mixed(adj,u,A):
    x=adj[u]&A; return x!=0 and x!=A
def closure(adj,C,rng):
    n=len(adj); cm=sum(1<<c for c in C)
    cand=[]
    for z in range(n):
        if cm>>z&1 or adj[z]&cm: continue
        for x in bits(adj[z]):
            N=[i for i in range(4) if adj[x]>>C[i]&1]
            if len(N)==2 and not cm>>x&1: cand.append((z,x,N[0] if N!=[0,3] else 3))
    z,x,j=rng.choice(cand); c1,c2,c3,c4=[C[(j+i)%4] for i in range(4)]
    A=1<<c1|1<<c2; B=1<<c3|1<<c4
    def inc(A,B):
        vs=list(bits(A)); N=[adj[a]&B for a in vs]
        return conn([sum(1<<j for j in range(len(vs)) if N[i]&~N[j] and N[j]&~N[i]) for i in range(len(vs))])
    while True:
        for X in(A,B): check(all(adj[a]>>b&1 for a,b in itertools.combinations(list(bits(X)),2)),'J1 clique',adj)
        check(not A&B and not (A|B)>>x&1 and not (A|B)>>z&1 and adj[x]&A==A and not adj[x]&B and not adj[z]&(A|B),'J1',adj)
        check(inc(A,B) and inc(B,A),'J2',adj)
        us=[u for u in range(n) if not (A|B)>>u&1 and (mixed(adj,u,A) or mixed(adj,u,B))]
        if not us: break
        u=rng.choice(us)
        if mixed(adj,u,A):
            check(not mixed(adj,u,B),'4b',adj); B|=1<<u
        else: A|=1<<u
    return A,B,(c1,c2,c4,c3)
def arcs(adj,S,rng):
    n=len(adj); m=len(S); Sm=sum(1<<s for s in S)
    tr=[(adj[v]|1<<v)&Sm for v in range(n)]
    check(all(1<=bin(t).count('1')<=2 for t in tr),'classes a',adj)
    L={s:set() for s in S}
    for v in range(n):
        for w in range(n):
            if v!=w and adj[v]>>w&1:
                if tr[v]==tr[w] or tr[v]&tr[w]: continue
                check(bin(tr[v]).count('1')==1==bin(tr[w]).count('1'),'classes c',adj)
                a=tr[v].bit_length()-1;b=tr[w].bit_length()-1; L[a].add(b);L[b].add(a)
        t=list(bits(tr[v]))
        if len(t)==2: L[t[0]].add(t[1]);L[t[1]].add(t[0])
    check(all(len(L[s])<=2 for s in S),'deg L',adj)
    ends=[s for s in S if len(L[s])==1]
    path=bool(ends)
    o=[rng.choice(ends or S)]
    while True:
        nx=[t for t in sorted(L[o[-1]]) if t not in o]
        if not nx: break
        o.append(nx[0])
    check(len(o)==m,'L conn',adj)
    r=rng.randrange(m); o=o[r:]+o[:r]
    K=[[] for _ in range(2*m)]; cls=[None]*n
    for v in range(n):
        t=[o.index(s) for s in bits(tr[v])]
        if len(t)==1: c=2*t[0]
        else:
            a,b=t
            check((b-a)%m in(1,m-1),'cyc',adj)
            c=2*a+1 if (b-a)%m==1 else 2*b+1
        cls[v]=c;K[c].append(v)
    km=[sum(1<<v for v in k) for k in K]
    for v in range(n):
        for w in bits(adj[v]): check((cls[w]-cls[v])%(2*m) in(0,1,2,2*m-1,2*m-2),'dist',adj)
    Nout=[adj[v]&(km[(cls[v]+1)%(2*m)]|km[(cls[v]+2)%(2*m)]) for v in range(n)]
    Nin=[adj[v]&(km[(cls[v]-1)%(2*m)]|km[(cls[v]-2)%(2*m)]) for v in range(n)]
    le=lambda u,v: not Nout[u]&~Nout[v] and not Nin[v]&~Nin[u]
    order=[]
    for k in K:
        for u,v in itertools.combinations(k,2): check(adj[u]>>v&1 and (le(u,v) or le(v,u)),'compare',adj)
        k=k[:]; rng.shuffle(k)
        k.sort(key=lambda v:(bin(Nout[v]).count('1'),-bin(Nin[v]).count('1')))
        for u,v in itertools.combinations(k,2): check(le(u,v),'sorted',adj)
        order+=k
    vv=lambda i:order[i%n]; gam=lambda i:cls[order[i%n]]+2*m*(i//n)
    to=lambda i,j:gam(j)-gam(i)<=2 and adj[vv(i)]>>vv(j)&1
    R=[]
    for i in range(-2*n,2*n):
        js=[j for j in range(i+1,i+n) if to(i,j)]
        check(js==list(range(i+1,i+1+len(js))),'interval',adj); R.append(i+len(js))
    s={};l={}
    for i in range(n):
        idx=i+2*n if False else i+2*n
        f=i
        while R[f-1+2*n]==R[i+2*n]: f-=1
        g=R[i+2*n]+F(i-f,n+1); s[vv(i)]=F(i,n); l[vv(i)]=(g-i)/n
    return [s[v] for v in range(n)],[l[v] for v in range(n)],path
def inarc(x,s,l): return (x-s)%1<=l
def is_rep(adj,s,l):
    n=len(adj)
    for u in range(n):
        if not 0<=l[u]<1: return False
        for v in range(n):
            if u==v: continue
            d=(s[u]-s[v])%1
            if d+l[u]<=l[v]: return False      # A_u inside A_v
            meet=inarc(s[u],s[v],l[v]) or inarc(s[v],s[u],l[u])
            if meet!=bool(adj[u]>>v&1): return False
    return True
def blow(adj,mu):
    vs=[(v,i) for v in range(len(adj)) for i in range(mu[v])]
    return [sum(1<<j for j,(w,b) in enumerate(vs) if j!=i and (v==w or adj[v]>>w&1)) for i,(v,a) in enumerate(vs)]
def aug(adj):
    """X_G = sum over stable partitions; returns Counter type->count"""
    n=len(adj)
    @lru_cache(None)
    def rec(rem):
        if not rem: return {():1}
        v=rem&-rem; vi=v.bit_length()-1; out=Counter()
        def ex(cur,c):
            for t,k in rec(rem&~cur).items(): out[tuple(sorted(t+(bin(cur).count('1'),),reverse=True))]+=k
            for w in bits(c): ex(cur|1<<w,c&~adj[w]&~((2<<w)-1))
        ex(v,rem&~v&~adj[vi]); return out
    return rec((1<<n)-1)
def parts(n,m=None):
    if m is None:m=n
    if n==0: yield ();return
    for k in range(min(n,m),0,-1):
        for r in parts(n-k,k): yield (k,)+r
@lru_cache(None)
def em(lam,mu):
    "coeff of x^mu in e_lam"
    if not lam: return 1 if not any(mu) else 0
    t=0
    for S in itertools.combinations(range(len(mu)),lam[0]):
        if all(mu[i] for i in S):
            t+=em(lam[1:],tuple(sorted((mu[i]-(i in S) for i in range(len(mu)) if mu[i]-(i in S)>0),reverse=True)))
    return t
def conj(l): return tuple(sum(1 for x in l if x>i) for i in range(l[0])) if l else ()
def ecoef(adj):
    n=len(adj); a=aug(adj); x={}
    for t,k in a.items():
        f=1
        for c in Counter(t).values(): f*=factorial(c)
        x[t]=k*f
    out={}
    # leading (lex-max) monomial of e_lam is conj(lam)
    for mu in parts(n):
        c=x.get(mu,0)
        lam=conj(mu)
        if c:
            out[lam]=c
            for nu in parts(n):
                q=em(lam,nu)
                if q: x[nu]=x.get(nu,0)-c*q
    assert not any(x.values()); return out
