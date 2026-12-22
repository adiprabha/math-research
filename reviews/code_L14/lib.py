from itertools import combinations, permutations
from fractions import Fraction as F
from functools import lru_cache
import subprocess
def geng(n):
    for l in subprocess.run(['nauty-geng','-q',str(n)],capture_output=True,text=True).stdout.split():
        yield g6(l)
def g6(s):
    n=ord(s[0])-63; bits=[]
    for ch in s[1:]:
        v=ord(ch)-63; bits+=[(v>>i)&1 for i in range(5,-1,-1)]
    a=[0]*n; k=0
    for j in range(n):
        for i in range(j):
            if bits[k]: a[i]|=1<<j; a[j]|=1<<i
            k+=1
    return a
def fromedges(n,es):
    a=[0]*n
    for i,j in es: a[i]|=1<<j; a[j]|=1<<i
    return a
def adj(a,i,j): return a[i]>>j&1
def stable(a,S): return all(not adj(a,i,j) for i,j in combinations(S,2))
def clawfree(a):
    n=len(a)
    return not any(stable(a,t) for v in range(n) for t in combinations([w for w in range(n) if adj(a,v,w)],3))
def netfree(a):
    n=len(a)
    for x,y,z in combinations(range(n),3):
        if adj(a,x,y) and adj(a,y,z) and adj(a,x,z):
            def p(u,v,w): return [t for t in range(n) if t not in(u,v,w) and adj(a,t,u) and not adj(a,t,v) and not adj(a,t,w)]
            for i in p(x,y,z):
                for j in p(y,x,z):
                    if adj(a,i,j): continue
                    for k in p(z,x,y):
                        if not adj(a,i,k) and not adj(a,j,k): return False
    return True
def alpha(a):
    n=len(a); r=0
    for k in range(1,n+1):
        if any(stable(a,S) for S in combinations(range(n),k)): r=k
        else: break
    return r
def triples(a,S): return [t for t in combinations(sorted(S),3) if stable(a,t)]
def pairs(a,S): return [t for t in combinations(sorted(S),2) if stable(a,t)]
def commute(a,e,f):   # small pieces, disjoint
    return any(stable(a,t) for t in combinations(sorted(e+f),3))
def i_k(a,S,k):  # number of k-sets of pairwise disjoint commuting pairs with union S
    S=tuple(sorted(S))
    if len(S)!=2*k: return 0
    def rec(rem,ch):
        if not rem: return 1
        x=rem[0]; c=0
        for y in rem[1:]:
            if adj(a,x,y): continue
            e=(x,y)
            if all(commute(a,e,f) for f in ch):
                c+=rec(tuple(r for r in rem if r not in e),ch+[e])
        return c
    return rec(S,[])
def s3sq(a,A):
    A=set(A); return sum(1 for t in combinations(sorted(A),3) if stable(a,t) and stable(a,tuple(A-set(t))))
# X_G in e basis
@lru_cache(None)
def parts(n,m=None):
    m=n if m is None else m
    if n==0: return [()]
    return [(k,)+p for k in range(min(n,m),0,-1) for p in parts(n-k,k)]
@lru_cache(None)
def zo(rows,cols):  # 0-1 matrices
    if not rows: return 1 if not any(cols) else 0
    r=rows[0]; c=0
    for S in combinations(range(len(cols)),r):
        if all(cols[i]>0 for i in S):
            c+=zo(rows[1:],tuple(sorted((cols[i]-(i in S) for i in range(len(cols))),reverse=True)))
    return c
@lru_cache(None)
def inv(n):
    P=parts(n); N=len(P)
    M=[[F(zo(l,m)) for m in P]+[F(i==j) for j in range(N)] for i,l in enumerate(P)]
    for c in range(N):
        p=next(r for r in range(c,N) if M[r][c]!=0); M[c],M[p]=M[p],M[c]
        d=M[c][c]; M[c]=[x/d for x in M[c]]
        for r in range(N):
            if r!=c and M[r][c]!=0:
                f=M[r][c]; M[r]=[x-f*y for x,y in zip(M[r],M[c])]
    return [row[N:] for row in M]   # m_mu = sum_l inv[mu][l] e_l
def X(a):
    n=len(a); P=parts(n); cnt={}
    def rec(v,bl):
        if v==n:
            t=tuple(sorted((len(b) for b in bl),reverse=True)); cnt[t]=cnt.get(t,0)+1; return
        for i in range(len(bl)):
            if all(not adj(a,v,w) for w in bl[i]):
                bl[i].append(v); rec(v+1,bl); bl[i].pop()
        bl.append([v]); rec(v+1,bl); bl.pop()
    rec(0,[])
    from math import factorial
    I=inv(n); out={}
    for i,m in enumerate(P):
        if m in cnt:
            c=cnt[m]
            for x in set(m): c*=factorial(m.count(x))
            for j,l in enumerate(P): out[l]=out.get(l,0)+c*I[i][j]
    return {l:v for l,v in out.items() if v}
