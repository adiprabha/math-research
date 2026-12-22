"""Exact CSF in the e-basis: stable partitions -> m -> e (integers only)."""
from functools import lru_cache
from math import factorial
from collections import Counter
@lru_cache(None)
def parts(n,m=None):
    if m is None: m=n
    if n==0: return [()]
    return [(k,)+r for k in range(min(n,m),0,-1) for r in parts(n-k,k)]
def conj(l): return tuple(sum(1 for x in l if x>i) for i in range(l[0])) if l else ()
@lru_cache(None)
def zeroone(rows,cols):
    """# 0-1 matrices with given row sums / column sums (cols sorted tuple)"""
    if not rows: return int(all(c==0 for c in cols))
    r=rows[0]; g=sorted(Counter(cols).items()); tot=0
    from math import comb
    def rec(i,left,new,mult):
        nonlocal tot
        if i==len(g):
            if left==0: tot+=mult*zeroone(rows[1:],tuple(sorted(new)))
            return
        v,c=g[i]
        for t in range(0,min(c,left)+1):
            if t and v==0: break
            rec(i+1,left-t,new+[v-1]*t+[v]*(c-t),mult*comb(c,t))
    rec(0,r,[],1); return tot
def stable_types(n,adj):
    """Counter: type -> # partitions of V into stable sets"""
    full=(1<<n)-1; ind=[True]*(1<<n)
    for S in range(1,1<<n):
        v=S.bit_length()-1; R=S^(1<<v); ind[S]=ind[R] and not(adj[v]&R)
    @lru_cache(None)
    def f(S):
        if S==0: return {():1}
        v=S.bit_length()-1; R=S^(1<<v); out={}
        T=R
        while True:
            B=T|(1<<v)
            if ind[B]:
                s=bin(B).count('1')
                for t,c in f(S^B).items():
                    u=tuple(sorted(t+(s,),reverse=True)); out[u]=out.get(u,0)+c
            if T==0: break
            T=(T-1)&R
        return out
    return f(full)
def e_exp(n,adj):
    a=stable_types(n,adj); m={}
    for l,c in a.items():
        f=1
        for x in Counter(l).values(): f*=factorial(x)
        m[l]=c*f
    out={}
    for l in parts(n):              # reverse-lex: dominance-largest first
        c=m.get(l,0)
        if c:
            L=conj(l); out[L]=c
            for mu in parts(n):
                k=zeroone(L,tuple(sorted(mu)))
                if k: m[mu]=m.get(mu,0)-c*k
    assert all(v==0 for v in m.values())
    return out
def graph(n,edges):
    adj=[0]*n
    for i,j in edges:
        if i!=j: adj[i]|=1<<j; adj[j]|=1<<i
    return adj
def show(d): return ' + '.join(f"{c}*e{list(l)}" for l,c in sorted(d.items()))
