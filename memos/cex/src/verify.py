#!/usr/bin/env python3
"""Standalone verifier. usage: verify.py n "0-1,0-2,..." "a,b,..."   (or: verify.py g6 STRING "a,b,...")
Brute-force claw (4-subsets) / net (6-subsets) check; exact c_lambda via Whitney/power sums (subset DP) in Python integers/Fractions."""
import sys, itertools as it
from fractions import Fraction as Fr
from functools import lru_cache
def g6(s):
    n=ord(s[0])-63; b=[(ord(c)-63)>>i&1 for c in s[1:] for i in range(5,-1,-1)]
    return n,[(i,j) for k,(i,j) in enumerate((i,j) for j in range(1,n) for i in range(j)) if b[k]]
def induced(n,E,pat,k):
    """is some k-subset inducing a graph isomorphic to pat (degree screen, then all permutations)?"""
    P=set(map(frozenset,pat)); dp=sorted(sum(v in e for e in P) for v in range(k))
    for S in it.combinations(range(n),k):
        F={frozenset((i,j)) for i,j in it.combinations(range(k),2) if frozenset((S[i],S[j])) in E}
        if len(F)==len(P) and sorted(sum(v in e for e in F) for v in range(k))==dp:
            if any({frozenset(p[x] for x in e) for e in P}==F for p in it.permutations(range(k))): return S
    return None
def main():
    if sys.argv[1]=="g6": n,E=g6(sys.argv[2]); lam=sys.argv[3]
    else: n=int(sys.argv[1]); E=[tuple(map(int,e.split("-"))) for e in sys.argv[2].split(",")]; lam=sys.argv[3]
    lam=tuple(sorted(map(int,lam.split(",")),reverse=True)); assert sum(lam)==n
    Es=set(map(frozenset,E)); adj=[sum(1<<j for j in range(n) if frozenset((i,j)) in Es) for i in range(n)]
    print("n",n,"edges",sorted(E)); print("claw:",induced(n,Es,[(0,1),(0,2),(0,3)],4),"net:",induced(n,Es,[(0,1),(0,2),(1,2),(0,3),(1,4),(2,5)],6))
    stable=[True]*(1<<n)
    for m in range(1,1<<n):
        v=(m&-m).bit_length()-1; stable[m]=stable[m&(m-1)] and not adj[v]&m
    w=[0]*(1<<n)               # w[S]= sum over connected spanning edge sets F of G[S] of (-1)^|F|
    st=[m for m in range(1,1<<n) if stable[m]]
    for m in range(1,1<<n):
        low=m&-m; w[m]=int(stable[m])-sum(w[m^s] for s in st if s&~(m^low)==0)
    L=len(lam)
    # c_lam needs only products of <= L power sums, p_k -> sum_mu (-1)^(k-l) k (l-1)!/prod m_i! e_mu
    from math import factorial as f
    def coef(blocks):          # [e_lam] prod p_b : distribute the parts of lam (as a multiset) among blocks
        @lru_cache(None)
        def go(i,rest):
            if i==len(blocks): return Fr(not rest)
            tot=Fr(0)
            for r in range(1,len(rest)+1):
                for mu in set(it.combinations(rest,r)):
                    if sum(mu)!=blocks[i]: continue
                    q=list(rest); [q.remove(x) for x in mu]
                    c=Fr((-1)**(blocks[i]-r)*blocks[i]*f(r-1))
                    for x in set(mu): c/=f(mu.count(x))
                    tot+=c*go(i+1,tuple(q))
            return tot
        return go(0,lam)
    cnt={}
    def rec(R,left,sizes,val):
        if not R: cnt[sizes]=cnt.get(sizes,0)+val; return
        if not left: return
        low=R&-R; r=R^low; x=r
        while True:
            B=x|low
            if w[B] and (left>1 or B==R): rec(R^B,left-1,tuple(sorted(sizes+(B.bit_count(),))),val*w[B])
            if not x: break
            x=(x-1)&r
    rec((1<<n)-1,L,(),1); print("c",lam,"=",sum(v*coef(s) for s,v in cnt.items()))
main()
