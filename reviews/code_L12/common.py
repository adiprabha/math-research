import itertools, functools, subprocess, math
from collections import Counter
C=itertools.combinations
def g6(s):
    b=[ord(c)-63 for c in s.strip()]; n=b[0]; bits=''.join(format(x,'06b') for x in b[1:]); A=[0]*n;k=0
    for j in range(1,n):
        for i in range(j):
            if bits[k]=='1': A[i]|=1<<j; A[j]|=1<<i
            k+=1
    return A
def geng(n):
    p=subprocess.Popen(['nauty-geng','-q',str(n)],stdout=subprocess.PIPE,text=True)
    for l in p.stdout: yield l.strip(),g6(l)
def stables(A,k):
    n=len(A); return [t for t in C(range(n),k) if all(not A[i]>>j&1 for i,j in C(t,2))]
def alpha_le3(A): return not stables(A,4)
def has_claw(A):
    for t in stables(A,3):
        if A[t[0]]&A[t[1]]&A[t[2]]: return True
    return False
def has_net(A):
    n=len(A)
    for a,b,c in C(range(n),3):
        if A[a]>>b&1 and A[a]>>c&1 and A[b]>>c&1:
            pa=[x for x in range(n) if A[a]>>x&1 and not (A[b]|A[c]|1<<b|1<<c)>>x&1]
            pb=[x for x in range(n) if A[b]>>x&1 and not (A[a]|A[c]|1<<a|1<<c)>>x&1]
            pc=[x for x in range(n) if A[c]>>x&1 and not (A[a]|A[b]|1<<a|1<<b)>>x&1]
            for x in pa:
                for y in pb:
                    if A[x]>>y&1: continue
                    for z in pc:
                        if not A[x]>>z&1 and not A[y]>>z&1: return True
    return False
def good(A): return alpha_le3(A) and not has_claw(A) and not has_net(A)
def induced(A,vs): return [sum(1<<j for j,w in enumerate(vs) if A[v]>>w&1) for v in vs]
def parts(n,m=None):
    if m is None:m=n
    if n==0: yield ();return
    for k in range(min(n,m),0,-1):
        for r in parts(n-k,k): yield (k,)+r
# --- brute force e-expansion: monomial coeffs, then triangular solve against e_lam=sum M m_mu
@functools.lru_cache(None)
def M01(lam,mu):
    if not lam: return int(not any(mu))
    t=0; idx=[i for i,x in enumerate(mu) if x]
    for ch in C(idx,lam[0]):
        m=list(mu)
        for i in ch:m[i]-=1
        t+=M01(lam[1:],tuple(sorted(m,reverse=True)))
    return t
def conj(l): return tuple(sum(1 for x in l if x>i) for i in range(l[0])) if l else ()
def monoms(A):
    """coefficient of x^mu in X_G"""
    n=len(A); full=(1<<n)-1
    S=[True]*(1<<n)
    for m in range(1,1<<n):
        v=m.bit_length()-1; r=m^(1<<v); S[m]=S[r] and not A[v]&r
    cnt=Counter()
    def rec(rem,sizes):
        if not rem: cnt[tuple(sorted(sizes,reverse=True))]+=1;return
        v=rem&-rem; r=rem^v; s=r
        while True:
            if S[s|v]: rec(rem&~(s|v),sizes+[bin(s).count('1')+1])
            if not s:break
            s=(s-1)&r
    rec(full,[])
    return {l:c*math.prod(math.factorial(k) for k in Counter(l).values()) for l,c in cnt.items()}
def eexp(A):
    a=dict(monoms(A)); out={}
    # e_lam = m_{lam'} + lower (dominance) terms; peel lexicographically largest mu
    for mu in parts(len(A)):   # reverse lex order
        c=a.get(mu,0); lam=conj(mu); out[lam]=c
        if c:
            for nu in parts(len(A)):
                x=M01(lam,nu)
                if x:a[nu]=a.get(nu,0)-c*x
    assert not any(a.values()); return out
# --- ring R truncated to one graph: dict mask->int
def mul(P,Q):
    o={}
    for a,x in P.items():
        for b,y in Q.items():
            if not a&b:o[a|b]=o.get(a|b,0)+x*y
    return {k:v for k,v in o.items() if v}
def add(P,Q,s=1):
    o=dict(P)
    for k,v in Q.items():o[k]=o.get(k,0)+s*v
    return {k:v for k,v in o.items() if v}
def scal(P,c): return {k:c*v for k,v in P.items()}
def mask(t): return sum(1<<x for x in t)
class Ring:
    def __init__(s,A):
        n=len(A); s.A=A;s.n=n
        s.e=[{0:1}]+[{mask(t):1 for t in stables(A,k)} for k in (1,2,3)]
        s.q=[{0:1},s.e[2],mul(s.e[1],s.e[3]),mul(s.e[3],s.e[3])]
        s.E3=[{0:1}]
        while len(s.E3)<=n//3+1:s.E3.append(mul(s.E3[-1],s.e[3]))
        s.L=s.newton(s.e,n); s.R=s.newton(s.q,n//2)
    def newton(s,e,N):
        p=[{0:3}]
        for k in range(1,N+1):
            r={}
            for i in range(1,min(k,4)):
                r=add(r,mul(e[i],p[k-i]),(-1)**(i-1))
            if k<=3:r=add(r,scal(e[k],k),(-1)**(k-1))
            p.append(r)
        return p
    def m(s,lam):
        if len(lam)>3:return {}
        a,b,c=(tuple(lam)+(0,0,0))[:3]
        if c:return mul(s.E3[c],s.m(tuple(x for x in (a-c,b-c) if x)))
        if a==0:return {0:1}
        if b==0:return s.L[a]
        if a==b:return s.R[b]
        c=a-b
        P=mul(s.L[c],s.R[b])
        return add(P,mul(s.E3[b],s.L[c-b]) if c>=b else mul(s.E3[c],s.R[b-c]),-1)
# Newton: p_k = sum_{i<k}(-1)^{i-1} e_i p_{k-i} + (-1)^{k-1} k e_k
# --- heaps with disjoint supports
def linked(A,f,g):
    if set(f)&set(g):return False
    return any(all(not A[i]>>j&1 for i,j in C(t,2)) for t in C(tuple(f)+tuple(g),3))
class Pieces:
    """vertex pieces ('v',(x,)); pair pieces ('p',f); block pieces ('b',U,i)"""
    def __init__(s,A):
        s.A=A;n=len(A);s.pairs=stables(A,2);tr=set(stables(A,3));s.tr=sorted(tr)
        s.lk={(f,g):linked(A,f,g) for f in s.pairs for g in s.pairs}
        for f in s.pairs:s.lk[f]=True   # membership marker used by covers()/gamma()
        s.blocks={}
        for U in C(range(n),6):
            e32=sum(1 for t in C(U,3) if t in tr and tuple(x for x in U if x not in t) in tr)
            g3=s.gamma(U,3); d=e32-g3
            assert d>=0,('Delta<0',U,g3,e32)
            if d:s.blocks[U]=d
    def gamma(s,W,k):
        def rec(rem,ch):
            if not rem:return 1
            t=0
            for y in rem[1:]:
                f=(rem[0],y)
                if f in s.lk and all(s.lk[f,g] for g in ch):t+=rec(tuple(z for z in rem[1:] if z!=y),ch+[f])
            return t
        return rec(tuple(W),[])
    def comm(s,p,q):
        if p[0]=='v':return not s.A[p[1][0]]>>q[1][0]&1
        if p[0]=='b' or q[0]=='b':return False
        return s.lk[p[1],q[1]]
    def covers(s,S,kind):
        """all sets of pieces tiling S"""
        if kind=='v': yield [('v',(x,)) for x in S];return
        if not S: yield [];return
        x=S[0]
        for y in S[1:]:
            if (x,y) in s.lk:
                for r in s.covers(tuple(z for z in S if z not in(x,y)),kind):yield [('p',(x,y))]+r
        for o in C(S[1:],5):
            U=(x,)+o
            for i in range(s.blocks.get(U,0)):
                for r in s.covers(tuple(z for z in S if z not in U),kind):yield [('b',U,i)]+r
    def pyramids(s,S,kind):
        """heap=(frozenset pieces, frozenset of (below,above) noncommuting pairs); yields (heap,top)"""
        for ps in s.covers(tuple(S),kind):
            k=len(ps); nc=tuple((i,j) for i,j in C(range(k),2) if not s.comm(ps[i],ps[j]))
            for orient,top in uso(k,nc):
                yield (frozenset(ps),frozenset((ps[i],ps[j]) for i,j in orient)),ps[top]
@functools.lru_cache(None)
def uso_perm(k,nc):
    """all acyclic orientations with a unique maximal node, obtained from all linear orders"""
    seen=set();out=[]
    for pi in itertools.permutations(range(k)):
        pos={v:i for i,v in enumerate(pi)}
        o=tuple((i,j) if pos[i]<pos[j] else (j,i) for i,j in nc)
        if o in seen:continue
        seen.add(o)
        mx=set(range(k))-{i for i,j in o}
        if len(mx)==1:out.append((o,mx.pop()))
    return out
@functools.lru_cache(200000)
def acyc(k,nc):
    """all acyclic orientations (list of tuples (below,above)), built vertex by vertex with a transitive-closure cycle test"""
    if k==0:return ((),)
    v=k-1;nb=[i for i,j in nc if j==v];out=[]
    for o in acyc(v,tuple(p for p in nc if p[1]!=v)):
        up=[1<<i for i in range(v)]          # up[i]: nodes >= i
        for _ in range(v):
            ch=False
            for a,b in o:
                if up[b]&~up[a]:up[a]|=up[b];ch=True
            if not ch:break
        for m in range(1<<len(nb)):
            ab=[x for t,x in enumerate(nb) if m>>t&1];be=[x for t,x in enumerate(nb) if not m>>t&1]
            u=0
            for x in ab:u|=up[x]
            if any(u>>x&1 for x in be):continue
            out.append(o+tuple((v,x) for x in ab)+tuple((x,v) for x in be))
    return tuple(out)
@functools.lru_cache(200000)
def uso(k,nc):
    out=[]
    for o in acyc(k,nc):
        mx=set(range(k))-{a for a,b in o}
        if len(mx)==1:out.append((o,mx.pop()))
    return out
def size(p):return {'v':1,'p':1,'b':3}[p[0]]
def stack(P,heap,p):
    ps,o=heap
    return (ps|{p},o|{(q,p) for q in ps if not P.comm(q,p)})
def is_pyr(P,heap):
    """verify valid heap w/ unique max; return top"""
    ps,o=heap; ps=list(ps)
    for a,b in C(ps,2):
        assert not set(a[1])&set(b[1])
        if P.comm(a,b): assert (a,b) not in o and (b,a) not in o
        else: assert ((a,b) in o)!=((b,a) in o)
    rem=set(ps)
    while rem:
        m=[x for x in rem if not any(a==x and b in rem for a,b in o)]
        assert m; rem-=set(m)
    mx=[x for x in ps if not any(a==x for a,b in o)]
    assert len(mx)==1; return mx[0]
def matchings(P,X,Y):
    return [d for d in (dict(zip(X,pp)) for pp in itertools.permutations(Y,len(X))) if all(P.A[a]>>b&1 for a,b in d.items())]
def triptuples(P,S,k):
    if k==0: yield [],tuple(S);return
    for t in P.tr:
        if set(t)<=set(S):
            for r,rest in triptuples(P,[x for x in S if x not in t],k-1): yield [t]+r,rest
def inject(P,b,c,pick=0):
    """returns (#domain, #distinct images); asserts all well-definedness. pick selects among choices"""
    n=len(P.A);S=tuple(range(n));dom=0;im=set();blk=0
    def mt(T1,T2):
        m=matchings(P,T1,T2);assert m,('M1',T1,T2);return m[pick%len(m)]
    empty=(frozenset(),frozenset())
    def out(Ts,v,V,Q):
        vs=[v]
        for i in range(1,len(Ts)):vs.append(mt(Ts[i-1],Ts[i])[vs[-1]])
        for T,x in zip(Ts,vs):
            V=stack(P,V,('v',(x,)));Q=stack(P,Q,('p',tuple(y for y in T if y!=x)))
        assert len(V[0])==c and sum(size(p) for p in Q[0])==b
        t=is_pyr(P,V);assert t==('v',(vs[-1],))
        t=is_pyr(P,Q);assert size(t)==1
        used=[x for p in V[0]|Q[0] for x in p[1]];assert sorted(used)==list(S)
        im.add((V,Q))
    if c>=b:
        for Ts,rest in triptuples(P,S,b):
            if c==b:
                for v in Ts[0]:dom+=1;out(Ts,v,empty,empty)
            else:
                for pi,top in P.pyramids(rest,'v'):
                    ch=[v for v in Ts[0] if P.A[v]>>top[1][0]&1];assert ch
                    dom+=1;out(Ts,ch[pick%len(ch)],pi,empty)
    else:
        for Ts,rest in triptuples(P,S,c):
            for rho,top in P.pyramids(rest,'p'):
                if top[0]=='b':
                    for v in Ts[0]:dom+=1;blk+=1;out(Ts,v,empty,rho)
                else:
                    m=matchings(P,top[1],Ts[0]);assert m,'M2'
                    d=m[pick%len(m)];v=[x for x in Ts[0] if x not in d.values()][0]
                    dom+=1;out(Ts,v,empty,rho)
    assert len(im)==dom,'NOT INJECTIVE'
    return dom,blk
def pairs_bc(n): return [(b,n-2*b) for b in range(1,n//2+1) if n-2*b>=1]
