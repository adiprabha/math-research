import itertools, subprocess
from functools import lru_cache
def g6(s):
    s=s.strip(); n=ord(s[0])-63; bits=[]
    for c in s[1:]:
        x=ord(c)-63; bits+=[(x>>i)&1 for i in range(5,-1,-1)]
    a=[0]*n;k=0
    for j in range(1,n):
        for i in range(j):
            if bits[k]: a[i]|=1<<j; a[j]|=1<<i
            k+=1
    return a
def geng(n,opt=''):
    p=subprocess.run(['nauty-geng','-q']+opt.split()+[str(n)],capture_output=True,text=True,check=True)
    return [g6(l) for l in p.stdout.split()]
def mk(n,E):
    a=[0]*n
    for i,j in E: a[i]|=1<<j; a[j]|=1<<i
    return a
def bits(x):
    while x:
        b=x&-x; yield b.bit_length()-1; x^=b
def clawfree(a):
    for v in range(len(a)):
        N=list(bits(a[v]))
        for x,y,z in itertools.combinations(N,3):
            if not(a[x]>>y&1 or a[x]>>z&1 or a[y]>>z&1): return False
    return True
def netfree(a):
    n=len(a)
    for x,y,z in itertools.combinations(range(n),3):
        if a[x]>>y&1 and a[x]>>z&1 and a[y]>>z&1:
            A=a[x]&~(a[y]|a[z])&~(1<<y|1<<z);B=a[y]&~(a[x]|a[z])&~(1<<x|1<<z);C=a[z]&~(a[y]|a[x])&~(1<<y|1<<x)
            for p in bits(A):
                for q in bits(B&~a[p]):
                    if C&~a[p]&~a[q]: return False
    return True
def alpha(a):
    @lru_cache(None)
    def f(m):
        if not m: return 0
        v=(m&-m).bit_length()-1
        return max(f(m&~(1<<v)),1+f(m&~(1<<v)&~a[v]))
    return f((1<<len(a))-1)
def conn(a,m=None):
    if m is None: m=(1<<len(a))-1
    if not m: return False
    r=m&-m
    while 1:
        q=r
        for v in bits(r): q|=a[v]&m
        if q==r: return r==m
        r=q
def sub(a,vs):
    return mk(len(vs),[(i,j) for i in range(len(vs)) for j in range(i) if a[vs[i]]>>vs[j]&1])
def blow(a,mu):
    V=[v for v in range(len(a)) for _ in range(mu[v])]
    return mk(len(V),[(i,j) for i in range(len(V)) for j in range(i) if V[i]==V[j] or a[V[i]]>>V[j]&1])
def parts(n,m=None):
    if m is None:m=n
    if n==0: yield ();return
    for k in range(min(n,m),0,-1):
        for r in parts(n-k,k): yield (k,)+r
@lru_cache(None)
def e2m(lam,mu): # number of 0-1 matrices row sums lam, col sums mu
    if not lam: return int(all(x==0 for x in mu))
    t=0; mu=list(mu)
    for S in itertools.combinations(range(len(mu)),lam[0]):
        if all(mu[i]>0 for i in S):
            nu=mu[:]
            for i in S: nu[i]-=1
            t+=e2m(lam[1:],tuple(sorted(nu,reverse=True)))
    return t
def conj(l): return tuple(sum(1 for x in l if x>i) for i in range(l[0])) if l else ()
def coeffs(a):
    """c_lambda from colouring counts: coefficient of m_mu = # ordered colourings with class sizes mu"""
    n=len(a); st=[1]*(1<<n)
    for m in range(1,1<<n):
        v=(m&-m).bit_length()-1; r=m&(m-1)
        st[m]=st[r] and not(a[v]&r)
    from collections import defaultdict
    @lru_cache(None)
    def f(m):  # multiset of types of unordered stable partitions
        if not m: return {():1}
        low=m&-m; r=m^low; d=defaultdict(int); s=r
        while 1:
            S=s|low
            if st[S]:
                k=bin(S).count('1')
                for t,c in f(m^S).items(): d[tuple(sorted(t+(k,),reverse=True))]+=c
            if not s: break
            s=(s-1)&r
        return dict(d)
    from math import factorial,prod
    from collections import Counter
    X={t:c*prod(factorial(x) for x in Counter(t).values()) for t,c in f((1<<n)-1).items()}
    res={}
    for mu in parts(n): # decreasing lex: leading m of e_lam is lam'
        c=X.get(mu,0)
        if c:
            lam=conj(mu); res[lam]=c
            for nu in parts(n):
                X[nu]=X.get(nu,0)-c*e2m(lam,nu)
    assert not any(X.values())
    return res
