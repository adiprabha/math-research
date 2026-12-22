# exact X_G tests: Lemma 3.1 on all graphs / all homogeneous clique pairs; Cor 3.2 iterated over the maximal proper pairs; e-positivity
import sys, itertools, subprocess
from fractions import Fraction as Fr
from collections import Counter
from functools import lru_cache
def dec(l):
    n=ord(l[0])-63;a=[0]*n;k=0
    for j in range(1,n):
        for i in range(j):
            if (ord(l[1+k//6])-63)>>(5-k%6)&1:a[i]|=1<<j;a[j]|=1<<i
            k+=1
    return a
bits=lambda s:[i for i in range(s.bit_length()) if s>>i&1]
def X(a):
    """stable partition type counts (determines X_G)"""
    n=len(a)
    @lru_cache(None)
    def f(rem):
        if not rem:return {():1}
        v=rem.bit_length()-1; out=Counter()
        def ext(block,cand,k):
            for t,c in f(rem&~block).items(): out[tuple(sorted(t+(k,),reverse=True))]+=c
            while cand:
                w=cand.bit_length()-1; cand&=~(1<<w); ext(block|1<<w,cand&~a[w],k+1)
        ext(1<<v,rem&~(1<<v)&~a[v],1)
        return out
    return dict(f((1<<n)-1))
def parts(n,m=None):
    m=m or n
    if n==0: yield ();return
    for k in range(min(n,m),0,-1):
        for r in parts(n-k,k): yield (k,)+r
conj=lambda l:tuple(sum(x>i for x in l) for i in range(l[0]))
@lru_cache(None)
def basis(n):
    B={}
    for l in parts(n):
        a=[0]*n;s=0
        for k in l:
            m=((1<<k)-1)<<s
            for i in range(s,s+k):a[i]=m&~(1<<i)
            s+=k
        B[l]=X(a)
    return B
def epos(x,n):
    """scaled e-coefficients: repeatedly eliminate lexicographically largest type"""
    x={k:Fr(v) for k,v in x.items()};B=basis(n);neg=False;co={}
    for mu in sorted(parts(n),reverse=True):
        c=x.get(mu,0)
        if c:
            lam=conj(mu);b=B[lam];q=Fr(c)/b[mu]
            assert max(b)==mu
            co[lam]=q
            for k,v in b.items(): x[k]=x.get(k,0)-q*v
    assert not any(x.values()); return all(v>=0 for v in co.values()),co
def cliques(a):
    n=len(a);return [s for s in range(1,1<<n) if all((s&~(1<<v))&~a[v]==0 for v in bits(s))]
def split(a,v,s):t=a[v]&s;return t not in(0,s)
def homog(a,A,B):return all(not split(a,v,A) and not split(a,v,B) for v in range(len(a)) if not (A|B)>>v&1)
def avg(a,A,B):
    """returns list (prob, graph) for Lemma 3.1"""
    if bin(A).count('1')>bin(B).count('1'):A,B=B,A
    la,lb=bits(A),bits(B);c=Counter()
    for f in itertools.permutations(lb,len(la)): c[sum(not a[u]>>w&1 for u,w in zip(la,f))]+=1
    N=sum(c.values());o=[]
    for k,m in c.items():
        b=list(a)
        for i,u in enumerate(la):
            b[u]=b[u]&~B if i<k else b[u]|B
            for w in lb: b[w]=b[w]&~(1<<u) if i<k else b[w]|1<<u
        o.append((Fr(m,N),b))
    return o
def comb(l):
    s=Counter()
    for p,x in l:
        for k,v in x.items(): s[k]+=p*v
    return {k:v for k,v in s.items() if v}
if sys.argv[1]=='lemma':
    for n in range(2,int(sys.argv[2])+1):
        t=bad=nh=nhbad=0
        for l in subprocess.run(['nauty-geng','-q',str(n)],capture_output=True,text=True).stdout.split():
            a=dec(l);x=X(a);cl=cliques(a)
            for A in cl:
                for B in cl:
                    if A<B and not A&B:
                        h=homog(a,A,B)
                        if not h and n>5: continue
                        ok=comb([(p,X(b)) for p,b in avg(a,A,B)])==x
                        if h:t+=1;bad+=not ok
                        else:nh+=1;nhbad+=not ok
        print('n',n,'homogeneous pairs',t,'failures',bad,'| non-homogeneous control',nh,'failures',nhbad,flush=True)
else:
    n=int(sys.argv[2]);tot=wp=terms=badid=bade=badg=mult=0
    def stab(a,r):
        if not r:return 0
        v=r.bit_length()-1;return max(1+stab(a,r&~a[v]&~(1<<v)),stab(a,r&~(1<<v)))
    for l in open(f'L{n}'):
        a=dec(l.strip())
        if stab(a,(1<<n)-1)<4: continue
        tot+=1;x=X(a);badg+=not epos(x,n)[0]
        cl=[s for s in cliques(a) if s&(s-1)]
        P=[(A,B) for A in cl for B in cl if A<B and not A&B and homog(a,A,B) and all(split(a,v,B) for v in bits(A)) and all(split(a,v,A) for v in bits(B))]
        inc=lambda p,q:p!=q and ((not p[0]&~q[0] and not p[1]&~q[1]) or (not p[0]&~q[1] and not p[1]&~q[0]))
        M=[p for p in P if not any(inc(p,q) for q in P)]
        if not M: continue
        wp+=1;mult+=len(M)>1;cur=[(Fr(1),a)]
        for A,B in M: cur=[(p*q,c) for p,b in cur for q,c in avg(b,A,B)]
        xs=[(p,X(b)) for p,b in cur];terms+=len(xs)
        badid+=comb(xs)!=x; bade+=sum(not epos(y,n)[0] for _,y in xs)
    print('n',n,'alpha>=4 graphs',tot,'not e-pos',badg,'with pairs',wp,'(>=2 pairs',mult,') terms',terms,'identity failures',badid,'non-e-positive terms',bade)
