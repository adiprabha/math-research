# independent: c_lambda from X_G via stable partitions -> monomials -> e basis (exact), compare with E-K printed by ins
import sys, functools
from fractions import Fraction
from math import factorial
from itertools import combinations
import networkx as nx
def parts(n,m=None):
    m=m or n
    if n==0: yield (); return
    for k in range(min(n,m),0,-1):
        for r in parts(n-k,k): yield (k,)+r
@functools.lru_cache(None)
def N01(lam,mu): # number of 0-1 matrices with row sums lam, column sums mu : coefficient of m_mu in e_lam
    if not lam: return int(not any(mu))
    t=0
    for c in combinations(range(len(mu)),lam[0]):
        if all(mu[i]>0 for i in c):
            t+=N01(lam[1:],tuple(sorted((x-(i in c) for i,x in enumerate(mu)),reverse=True)))
    return t
@functools.lru_cache(None)
def solver(n):
    P=list(parts(n)); k=len(P)
    # X=sum c_l e_l, m-coeff x_mu=sum_l c_l N[l][mu]; invert N^T
    A=[[Fraction(N01(l,m)) for l in P]+[Fraction(int(i==j)) for j in range(k)] for i,m in enumerate(P)]
    for c in range(k):
        p=next(r for r in range(c,k) if A[r][c]); A[c],A[p]=A[p],A[c]
        q=A[c][c]; A[c]=[x/q for x in A[c]]
        for r in range(k):
            if r!=c and A[r][c]:
                f=A[r][c]; A[r]=[x-f*y for x,y in zip(A[r],A[c])]
    return P,[row[k:] for row in A]
def coeffs(g6):
    B=nx.from_graph6_bytes(g6.encode()); n=len(B); G=nx.complement(B)
    adj=[sum(1<<u for u in G[v]) for v in range(n)]
    @functools.lru_cache(None)
    def cnt(S): # dict type-> number of stable partitions of S
        if not S: return {():1}
        v=(S&-S).bit_length()-1; R=S&~(1<<v); out={}
        cand=[u for u in range(n) if R>>u&1 and not adj[v]>>u&1]
        def ext(cur,av):
            for t,c in cnt(S&~cur).items():
                k=tuple(sorted(t+(bin(cur).count('1'),),reverse=True)); out[k]=out.get(k,0)+c
            for i,u in enumerate(av): ext(cur|1<<u,[w for w in av[i+1:] if not adj[u]>>w&1])
        ext(1<<v,cand); return out
    ty=cnt((1<<n)-1); P,I=solver(n); x=[]
    for m in P:
        c=ty.get(m,0)
        for k in set(m): c*=factorial(m.count(k))
        x.append(c)
    return {l:sum(I[i][j]*x[j] for j in range(len(P))) for i,l in enumerate(P)}
last=None; ok=bad=0; neg=0; gs=0
for line in sys.stdin:
    if not line.startswith('C '): continue
    _,g,b,d,v=line.split(); b=int(b);d=int(d)
    if g!=last: last=g; co=coeffs(g); gs+=1; neg+=any(c<0 for c in co.values())
    if co[(b+d,b)]==int(v): ok+=1
    else: bad+=1; print('MISMATCH',line,co[(b+d,b)])
print('graphs',gs,'agree',ok,'mismatch',bad,'graphs with a negative coefficient (all lambda)',neg)
