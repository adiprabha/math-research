from itertools import combinations, permutations, product
from fractions import Fraction
from collections import Counter
def parts(n,m=None):
    m=m or n
    if n==0: yield (); return
    for k in range(min(n,m),0,-1):
        for r in parts(n-k,k): yield (k,)+r
def XG(n,E):
    """exact: X_G in n variables via set partitions into stable sets, solved in the e basis (m-coeffs)"""
    adj=set(map(frozenset,E)); stab=lambda S: all(frozenset(p) not in adj for p in combinations(S,2))
    # monomial coefficients: number of colourings with content mu (mu composition = partition)
    cnt=Counter()
    def rec(rem,blocks):
        if not rem:
            t=tuple(sorted(map(len,blocks),reverse=True)); cnt[t]+=1; return
        v=rem[0]; rest=rem[1:]
        for k in range(len(rest)+1):
            for c in combinations(rest,k):
                if stab((v,)+c): rec([x for x in rest if x not in c],blocks+[(v,)+c])
    rec(list(range(n)),[])
    from math import factorial
    P=list(parts(n))
    mc={}
    for mu in P:
        f=1
        for k in Counter(mu).values(): f*=factorial(k)
        mc[mu]=cnt[mu]*f
    # e_lambda coefficient of m_mu = 0-1 matrices with row sums lambda col sums mu
    from functools import lru_cache
    @lru_cache(None)
    def M(l,mu):
        if not l: return int(all(x==0 for x in mu))
        s=0
        for c in combinations(range(len(mu)),l[0]):
            if all(mu[i]>0 for i in c):
                s+=M(l[1:],tuple(mu[i]-(i in c) for i in range(len(mu))))
        return s
    # solve sum c_l M(l,mu)=mc[mu]
    A=[[Fraction(M(l,mu)) for l in P]+[Fraction(mc[mu])] for mu in P]
    N=len(P)
    for i in range(N):
        p=next(r for r in range(i,N) if A[r][i]!=0); A[i],A[p]=A[p],A[i]
        A[i]=[x/A[i][i] for x in A[i]]
        for r in range(N):
            if r!=i and A[r][i]!=0:
                f=A[r][i]; A[r]=[x-f*y for x,y in zip(A[r],A[i])]
    return {P[i]:int(A[i][N]) for i in range(N) if A[i][N]!=0}
claw=[(0,1),(0,2),(0,3)]; net=[(0,1),(1,2),(0,2),(0,3),(1,4),(2,5)]
print('claw',XG(4,claw)); print('net',XG(6,net)); print('P5',XG(5,[(i,i+1) for i in range(4)]))
# net triples in B (x=3,4,5; y=0,1,2)
adj=set(map(frozenset,net)); trip=[t for t in combinations(range(6),3) if all(frozenset(p) not in adj for p in combinations(t,2))]
nm='y1 y2 y3 x1 x2 x3'.split()
for t in trip:
    c=[v for v in range(6) if v not in t]; print([nm[v] for v in t],'compl',[nm[v] for v in c],'triple?',tuple(c) in trip,'#y',sum(v<3 for v in c))
# S3^-
C=[('c1','c2'),('c2','c3'),('c3','c4'),('c4','c1')]
att={1:('c1','c2'),2:('c2','c3'),3:('c3','c4'),4:('c4','c1')}
S3m=[tuple(x) for x in 'be bf ea ed ad dc cf df'.split()]
S=set(map(frozenset,S3m)); lab='abcdef'
for i,j in combinations(range(1,5),2):
    E=C+[(f'e{i}',x) for x in att[i]]+[(f'e{j}',x) for x in att[j]]
    for extra in ([],[(f'e{i}',f'e{j}')]):
        F=set(map(frozenset,E+extra)); V=['c1','c2','c3','c4',f'e{i}',f'e{j}']
        iso=[dict(zip(lab,p)) for p in permutations(V) if {frozenset(dict(zip(lab,p))[u] for u in e) for e in S}==F]
        print('e%d,e%d'%(i,j),'adjacent' if extra else 'nonadj','iso S3-:',bool(iso),iso[:1])
