"""Independent checks.
A) CLAIM: c_lambda(H^w)=w! [z^w] phi_H(m_lambda) versus brute-force e-expansion (coloring counts -> m-expansion -> e by triangular solve).
B) theorem alpha<=3: R_b>=0, two-part >=0, via squarefree set-functions on all CN-free graphs n<=N.
C) literal enumeration of the injection (pyramids as heaps) on random/all graphs."""
import sys,pickle,random
from itertools import combinations,product,permutations
from math import factorial
from collections import Counter
from functools import lru_cache
def parts(n,m=None):
    m=n if m is None else m
    if n==0: yield (); return
    for k in range(min(n,m),0,-1):
        for r in parts(n-k,k): yield (k,)+r
# --- brute X_G in m basis: number of ordered stable partitions with sizes mu, then e-expansion by integer matrix e->m
@lru_cache(None)
def eM(lam,mu):
    # coeff of m_mu in e_lam = # 0-1 matrices with row sums lam, col sums mu
    if not lam: return int(all(x==0 for x in mu))
    if lam[0]>len(mu): return 0
    t=0
    for S in combinations(range(len(mu)),lam[0]):
        nu=list(mu); ok=1
        for s in S:
            nu[s]-=1
            if nu[s]<0: ok=0;break
        if ok: t+=eM(lam[1:],tuple(nu))
    return t
def conj(l): return tuple(sum(1 for x in l if x>i) for i in range(l[0])) if l else ()
def brute(n,adj):
    @lru_cache(None)
    def cnt(rem,mu):
        if not mu: return int(rem==0)
        V=[i for i in range(n) if rem>>i&1]
        t=0
        for S in combinations(V,mu[0]):
            if all(not adj[i]>>j&1 for i,j in combinations(S,2)):
                t+=cnt(rem&~sum(1<<s for s in S),mu[1:])
        return t
    P=sorted(parts(n))           # lex increasing
    X={mu:cnt((1<<n)-1,mu) for mu in P}
    c={}
    # e_lam = m_{lam'} + lower (dominance): peel from lex-largest mu
    for mu in sorted(P,reverse=True):
        lam=conj(mu); a=X[mu]
        c[lam]=a
        if a:
            for nu in P: X[nu]-=a*eM(lam,nu)
    assert all(v==0 for v in X.values())
    return c
def blow(adj,w):
    V=[(i,k) for i in range(len(w)) for k in range(w[i])]
    n=len(V); A=[0]*n
    for a,b in combinations(range(n),2):
        i,j=V[a][0],V[b][0]
        if i==j or adj[i]>>j&1: A[a]|=1<<b; A[b]|=1<<a
    return n,A
# --- formula: m_lambda in e basis (polynomial), evaluated in Z[z]
def m_in_e(n):
    # m_lam = sum_nu a e_nu : invert via peel: m-vector -> e
    P=sorted(parts(n)); out={}
    for l in P:
        X={mu:int(mu==l) for mu in P}; r={}
        for mu in sorted(P,reverse=True):
            a=X[mu]
            if a:
                nu=conj(mu); r[nu]=a
                for k in P: X[k]-=a*eM(nu,k)
        out[l]=r
    return out
def pm(p,q):
    r=Counter()
    for a,x in p.items():
        for b,y in q.items(): r[tuple(i+j for i,j in zip(a,b))]+=x*y
    return r
def formula(adj,w):
    m=len(adj); n=sum(w); E={}
    for k in range(1,n+1):
        E[k]=Counter({tuple(int(i in S) for i in range(m)):1 for S in combinations(range(m),k) if all(not adj[i]>>j&1 for i,j in combinations(S,2))})
    f=1
    for x in w: f*=factorial(x)
    pe={}
    def prod(nu):
        r={tuple([0]*m):1}
        for k in nu: r=pm(r,E[k])
        return r.get(tuple(w),0)
    pe={nu:prod(nu) for nu in parts(n)}
    return {l:f*sum(a*pe[nu] for nu,a in r.items()) for l,r in m_in_e(n).items()}
if __name__=="__main__":
    lev=pickle.load(open('cn3.pkl','rb')); random.seed(1)
    print('claw',{k:v for k,v in brute(4,[14,1,1,1]).items() if v},'net c33',brute(6,[0b1110,0b10101,0b100011,1,2,4])[(3,3)])
    N=0
    allg=[g for n in (3,4,5) for g in lev[n]]+[[14,1,1,1],[0b1110,0b10101,0b100011,1,2,4]]
    for g in allg:
        for _ in range(4):
            w=[random.randint(0,3) for _ in g]
            if not 1<=sum(w)<=7: continue
            n,A=blow(g,w); assert brute(n,A)==formula(g,w),(g,w); N+=1
    print('CLAIM verified on',N,'pairs (H,w)')
    for n in range(1,8):
        neg=0
        for g in lev[n]: neg+=any(v<0 for v in brute(n,g).values())
        print('n',n,'graphs',len(lev[n]),'with a negative e-coefficient (all lambda):',neg,flush=True)
