import pickle,sys,itertools,collections,random
from fractions import Fraction
from math import comb,factorial
from strucheck import *
def ptypes(n,N):
    """number of stable set partitions by type (= coefficients of X_G in augmented monomials): exact"""
    memo={0:{():1}}
    def rec(S):
        if S in memo: return memo[S]
        v=(S&-S).bit_length()-1; r=collections.Counter()
        def sub(T,cand):
            for t,c in rec(S&~T).items(): r[tuple(sorted(t+(bin(T).count('1'),),reverse=True))]+=c
            for u in bits(cand): sub(T|1<<u,cand&~N[u]&~((2<<u)-1))
        sub(1<<v,S&~N[v]&~(1<<v)); memo[S]=dict(r); return memo[S]
    return rec((1<<n)-1)
def parts(n,mx=None):
    mx=mx or n
    if n==0: yield ();return
    for k in range(min(n,mx),0,-1):
        for p in parts(n-k,k): yield (k,)+p
_c={}
def e2m(n):
    if n in _c: return _c[n]
    @lru_cache(None)
    def M(l,mu): # 0-1 matrices row sums l col sums mu
        if not l: return int(not any(mu))
        t=0
        for c in itertools.combinations(range(len(mu)),l[0]):
            if all(mu[i] for i in c): t+=M(l[1:],tuple(sorted((x-(i in c) for i,x in enumerate(mu)),reverse=True)))
        return t
    P=list(parts(n)); _c[n]=(P,{l:{mu:M(l,mu) for mu in P} for l in P}); return _c[n]
def ecoef(n,N):
    pt=ptypes(n,N); P,M=e2m(n)
    X={mu:0 for mu in P}
    for mu,c in pt.items():
        f=1
        for v in collections.Counter(mu).values(): f*=factorial(v)
        X[mu]=c*f
    conj=lambda l:tuple(sum(1 for x in l if x>i) for i in range(l[0]))
    out={}
    for mu in P: # P is in reverse lex order; e_l = m_{l'} + lower
        l=conj(mu); c=X[mu]
        if c:
            out[l]=c
            for nu in P: X[nu]-=c*M[l][nu]
    assert not any(X.values()); return out
def avg(n,N,A,B):
    """distribution of G_f by set A+, returns list (prob, graph)"""
    if bin(A).count('1')>bin(B).count('1'): A,B=B,A
    a=list(bits(A));b=list(bits(B)); cnt=collections.Counter()
    for f in itertools.permutations(b,len(a)):
        cnt[sum(1<<x for x,y in zip(a,f) if N[x]>>y&1)]+=1
    tot=sum(cnt.values());res=[]
    for pl,c in cnt.items():
        M=list(N)
        for x in a: M[x]=(M[x]&~B)|(B if pl>>x&1 else 0)
        for y in b: M[y]=(M[y]&~A)|pl
        res.append((Fraction(c,tot),M,pl))
    return res
def classes(N): return len({N[v]|1<<v for v in range(len(N))})
def conn(N): 
    L=layers(N,1,(1<<len(N))-1); return sum(L)==(1<<len(N))-1
if __name__=='__main__':
    print('claw',ecoef(4,rd('Cs')[1])if True else 0)
    netN=[0]*6
    for a,b in((0,1),(1,2),(0,2),(0,3),(1,4),(2,5)): netN[a]|=1<<b;netN[b]|=1<<a
    print('net',ecoef(6,netN))
    # the draft's averaging example
    N=[0]*10
    for a,b in [(i,(i+1)%8) for i in range(8)]+[(7,8),(8,0),(8,9),(9,1),(9,2)]: N[a]|=1<<b;N[b]|=1<<a
    print('example mixed hom',mixedhom(N,1|1<<8,2|1<<9,1023),'claw/net',hasclaw(N),hasnet(N))
    for nm,g in [('orig',N)]+[(p,M) for p,M,_ in avg(10,N,1|1<<8,2|1<<9)]:
        e=ecoef(10,g); print(nm,[e.get(l,0) for l in((10,),(8,2),(6,4),(5,5),(4,3,2,1))])
    st=collections.Counter()
    for n in (8,9,10):
        neg=0;gs=0
        for s,pairs,ty in pickle.load(open(f'a4_c0n0_{n}.g6.pairs0','rb')):
            nn,N=rd(s); e=ecoef(n,N); gs+=1
            if any(c<0 for c in e.values()): neg+=1
            if not pairs: continue
            X=ptypes(n,N); al=maxind(n,N)[0]
            for A,B in pairs:
                Y=collections.Counter()
                for p,M,pl in avg(n,N,A,B):
                    for t,c in ptypes(n,M).items(): Y[t]+=p*c
                    st['G_f']+=1
                    if hasclaw(M) or hasnet(M): st['BAD gf class']+=1
                    if classes(M)>=classes(N): st['BAD classes']+=1
                    if not conn(M): st['Gf disconnected']+=1
                    if maxind(n,M)[0]<4: st['Gf alpha<=3']+=1
                    if conn(M) and maxind(n,M)[0]<4: st['Gf conn alpha<=3']+=1; ex=(s,A,B)
                st['pairs']+=1
                if {t:c for t,c in Y.items() if c}!=X: st['BAD identity']+=1
        print(n,'graphs',gs,'with negative e coeff',neg,dict(st),flush=True)
