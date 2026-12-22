"""Independent exact e-expansion: X_G via stable set partitions in monomials, then
triangular elimination with e_lambda -> m (0-1 matrix counts). No power sums used."""
from functools import lru_cache
from math import factorial
from collections import Counter
def g6(s):
    s=s.strip(); n=ord(s[0])-63; bits=[]
    for ch in s[1:]:
        x=ord(ch)-63; bits+=[x>>i&1 for i in range(5,-1,-1)]
    adj=[0]*n; k=0
    for j in range(n):
        for i in range(j):
            if bits[k]: adj[i]|=1<<j; adj[j]|=1<<i
            k+=1
    return n,adj
def parts(n,m=None):
    if m is None:m=n
    if n==0: yield (); return
    for k in range(min(n,m),0,-1):
        for r in parts(n-k,k): yield (k,)+r
@lru_cache(None)
def e2m(lam,mu):
    """coefficient of m_mu in e_lam = # 0-1 matrices with row sums lam, col sums mu"""
    if not lam: return 1 if sum(mu)==0 else 0
    from itertools import combinations
    k=lam[0]; tot=0
    idx=[i for i,x in enumerate(mu) if x]
    for c in combinations(idx,k):
        v=list(mu)
        for i in c: v[i]-=1
        tot+=e2m(lam[1:],tuple(sorted(v,reverse=True)))
    return tot
def xmono(n,adj):
    """coefficients of m_mu in X_G"""
    cnt=Counter()
    def rec(v,blocks):
        if v==n:
            cnt[tuple(sorted((bin(b).count('1') for b in blocks),reverse=True))]+=1; return
        for i in range(len(blocks)):
            if not blocks[i]&adj[v]:
                blocks[i]|=1<<v; rec(v+1,blocks); blocks[i]^=1<<v
        blocks.append(1<<v); rec(v+1,blocks); blocks.pop()
    rec(0,[])
    out={}
    for mu,c in cnt.items():
        m=1
        for x in Counter(mu).values(): m*=factorial(x)
        out[mu]=c*m
    return out
def conj(l): return tuple(sum(1 for x in l if x>i) for i in range(l[0])) if l else ()
def ecoef(n,adj):
    X=Counter(xmono(n,adj)); res={}
    # e_lam = m_{lam'} + lower in dominance/lex -> peel lexicographically largest mu
    for mu in parts(n):         # decreasing lex
        c=X[mu]; lam=conj(mu); res[lam]=c
        if c:
            for nu in parts(n):
                k=e2m(lam,nu)
                if k: X[nu]-=c*k
    assert all(v==0 for v in X.values())
    return res
