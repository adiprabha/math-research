import sys,io,subprocess
from fractions import Fraction as Fr
from itertools import combinations,permutations
from collections import Counter,defaultdict
from math import factorial
from functools import lru_cache
src=open('struct_.py').read().split('lo,hi,allch=')[0];exec(src)
def Xt(n,a):
    """number of stable partitions by type (coeffs in augmented monomials)"""
    @lru_cache(None)
    def f(rem):
        if not rem:return {():1}
        v=rem.bit_length()-1;out=Counter()
        def ext(cur,c):
            for t,m in f(rem&~cur).items(): out[tuple(sorted(t+(bin(cur).count('1'),),reverse=True))]+=m
            for w in bits(c): ext(cur|1<<w,c&~a[w]&~((2<<w)-1))
        ext(1<<v,rem&~(1<<v)&~a[v]);return dict(out)
    return f((1<<n)-1)
def parts(n,m=None):
    m=m or n
    if n==0: yield();return
    for k in range(min(n,m),0,-1):
        for p in parts(n-k,k): yield (k,)+p
@lru_cache(None)
def binm(rows,cols): # 0/1 matrices, rows sums, col sums
    if not rows: return int(not any(cols))
    r=0
    for S in combinations(range(len(cols)),rows[0]):
        if all(cols[i] for i in S):
            c=list(cols)
            for i in S:c[i]-=1
            r+=binm(rows[1:],tuple(sorted(c,reverse=True)))
    return r
conj=lambda l:tuple(sum(1 for x in l if x>i) for i in range(l[0]))
def eexp(n,a):
    X=dict()
    for t,m in Xt(n,a).items():
        q=1
        for c in Counter(t).values(): q*=factorial(c)
        X[t]=m*q
    out={}
    for mu in parts(n): # reverse lex descending
        c=X.get(mu,0)
        if c:
            lam=conj(mu);out[lam]=c
            for nu in parts(n):
                b=binm(lam,nu)
                if b: X[nu]=X.get(nu,0)-c*b
    assert not any(X.values());return out
def mk(n,E):
    a=[0]*n
    for i,j in E:a[i]|=1<<j;a[j]|=1<<i
    return a
def admissible(n,a):
    if any(has3(a,a[v]) for v in range(n)):return False
    for p,q,r in combinations(range(n),3):
        if a[p]>>q&1 and a[p]&a[q]>>r&1:
            P=a[p]&~a[q]&~a[r]&~(1<<q|1<<r);Q=a[q]&~a[p]&~a[r]&~(1<<p|1<<r);R=a[r]&~a[p]&~a[q]&~(1<<p|1<<q)
            if any(R&~a[i]&~a[j] for i in bits(P) for j in bits(Q&~a[i])):return False
    return True
def tw(n,a): return len({a[v]|1<<v for v in range(n)})
def Gk(n,a,A,B,k):
    b=a[:];AA=list(bits(A))
    for i,v in enumerate(AA):
        if i<k: b[v]&=~B
        else: b[v]|=B
    for w in bits(B):
        b[w]&=~A
        for i,v in enumerate(AA):
            if i>=k:b[w]|=1<<v
    return b
def dist(a,A,B):
    AA=list(bits(A));BB=list(bits(B));c=Counter();t=0
    for f in permutations(BB,len(AA)): c[sum(1 for x,y in zip(AA,f) if not a[x]>>y&1)]+=1;t+=1
    return {k:Fr(v,t) for k,v in c.items()}
def identity(n,a,A,B):
    s=defaultdict(Fr)
    for k,p in dist(a,A,B).items():
        for t,m in Xt(n,Gk(n,a,A,B,k)).items(): s[t]+=p*m
    return {t:m for t,m in s.items() if m}==Xt(n,a)
if __name__=='__main__':
    print('claw',eexp(4,mk(4,[(0,1),(0,2),(0,3)])));print('net',eexp(6,mk(6,[(0,1),(1,2),(0,2),(0,3),(1,4),(2,5)])))
    # identity, all graphs n<=6, all homogeneous clique pairs with |A|<=|B|
    for n in range(2,7):
        tot=bad=badbig=big=0
        for g in subprocess.run(['nauty-geng','-q',str(n)],capture_output=True,text=True).stdout.split():
            _,a=rd(g);full=(1<<n)-1;cl=[m for m in range(1,full+1) if isc(a,m)]
            for A in cl:
                for B in cl:
                    if A&B:continue
                    if not all(a[v]&A in(0,A) and a[v]&B in(0,B) for v in bits(full&~A&~B)):continue
                    if bin(A).count('1')<=bin(B).count('1'):
                        if bin(A).count('1')==bin(B).count('1') and A>B: continue
                        tot+=1;bad+=not identity(n,a,A,B)
        print('identity n',n,'pairs',tot,'fail',bad,flush=True)
    for n in range(7,11):
        c=Counter();exs={}
        for g in open(f'c{n}.g6'):
            g=g.strip();_,a=rd(g);al=max(bin(s).count('1') for s in stables(n,a))
            if al<4: continue
            c['graphs']+=1
            if min(eexp(n,a).values())<0:c['NEG']+=1
            for A,B in nonlinpairs(n,a):
                if bin(A).count('1')>bin(B).count('1'):A,B=B,A
                c['pairs']+=1
                A0,B0=A,B
                while True:
                    ra=sum(1<<v for v in bits(A) if a[v]&B in(0,B));A&=~ra
                    rb=sum(1<<v for v in bits(B) if a[v]&A in(0,A));B&=~rb
                    if not ra|rb:break
                if (A,B)!=(A0,B0):c['pruned']+=1
                if not identity(n,a,A,B):c['IDENT FAIL']+=1
                for k in dist(a,A,B):
                    b=Gk(n,a,A,B,k);c['Gk']+=1
                    if not admissible(n,b):c['Gk INADMISSIBLE']+=1
                    if tw(n,b)>=tw(n,a):c['twin classes not decreasing']+=1
                    if max(bin(s).count('1') for s in stables(n,b))<4:c['Gk alpha<=3']+=1;exs.setdefault('a3',(g,A,B,k))
                    se=1;q=[0]
                    while q:
                        for w in bits(b[q.pop()]&~se):se|=1<<w;q.append(w)
                    if se!=(1<<n)-1:c['Gk disconnected']+=1;exs.setdefault('disc',(g,A,B,k))
        print(n,dict(c),exs,flush=True)
