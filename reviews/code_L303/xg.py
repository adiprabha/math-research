# exact e-expansion of X_G; Lemma 7 identity; end-to-end
import sys,random
from fractions import Fraction as Fr
from functools import lru_cache
from math import comb,factorial,perm
from itertools import permutations,combinations
def parse(l):
    n=ord(l[0])-63;a=[0]*n;k=0
    for j in range(1,n):
        for i in range(j):
            if (ord(l[1+k//6])-63)>>(5-k%6)&1:a[i]|=1<<j;a[j]|=1<<i
            k+=1
    return n,a
def stabparts(n,a):
    """number of partitions of V into stable blocks by type"""
    memo={0:{():1}}
    def rec(m):
        if m in memo:return memo[m]
        v=m.bit_length()-1;out={}
        cand=m&~a[v]&~(1<<v);
        def ch(S,c):
            for t,k in rec(m&~S).items():
                u=tuple(sorted(t+(bin(S).count('1'),),reverse=True));out[u]=out.get(u,0)+k
            while c:
                w=c.bit_length()-1;c&=~(1<<w);ch(S|1<<w,c&~a[w])
        ch(1<<v,cand);memo[m]=out;return out
    return rec((1<<n)-1)
@lru_cache(None)
def parts(n,m=None):
    m=n if m is None else m
    if n==0:return((),)
    return tuple((k,)+p for k in range(min(n,m),0,-1) for p in parts(n-k,k))
def conj(p):return tuple(sum(1 for x in p if x>i) for i in range(p[0])) if p else ()
@lru_cache(None)
def M(rows,cols):
    if not rows:return 1 if not any(cols) else 0
    r=rows[0];s=0;idx=[i for i,c in enumerate(cols) if c]
    for S in combinations(idx,r):
        c=list(cols)
        for i in S:c[i]-=1
        s+=M(rows[1:],tuple(sorted(c,reverse=True)))
    return s
def eexp(n,a):
    f={}
    for t,k in stabparts(n,a).items():
        x=k
        for i in set(t):x*=factorial(t.count(i))
        f[t]=x
    res={}
    for mu in parts(n):  # decreasing lex: leading term of e_{mu'} is m_mu
        c=f.get(mu,0)
        if c:
            l=conj(mu);res[l]=c
            for nu in parts(n):
                z=M(nu,l)
                if z:f[nu]=f.get(nu,0)-c*z
    assert not any(f.values());return res
def mixed(a,y,S):t=a[y]&S;return t and t!=S
bits=lambda m:[i for i in range(m.bit_length()) if m>>i&1]
def clq(a,S):return all((S&~(1<<v))&~a[v]==0 for v in bits(S))
def lemma7(n,a,A,B):
    if bin(A).count('1')>bin(B).count('1'):A,B=B,A
    P,Q=bits(A),bits(B);m,k=len(P),len(Q);dist={}
    for f in permutations(Q,m):
        J=sum(not a[p]>>q&1 for p,q in zip(P,f));dist[J]=dist.get(J,0)+1
    tot={}
    for J,c in dist.items():
        h=a[:]
        for i,p in enumerate(P):
            for q in Q:
                if i<J:h[p]&=~(1<<q);h[q]&=~(1<<p)
                else:h[p]|=1<<q;h[q]|=1<<p
        for l,x in eexp(n,h).items():tot[l]=tot.get(l,0)+Fr(c*x,perm(k,m))
    return {l:x for l,x in tot.items() if x}==eexp(n,a)
if __name__=='__main__':
    mode=sys.argv[1]
    if mode=='selftest':
        print('claw',eexp(4,[14,1,1,1]));
        E=[(0,1),(1,2),(0,2),(0,3),(1,4),(2,5)];a=[0]*6
        for i,j in E:a[i]|=1<<j;a[j]|=1<<i
        print('net',eexp(6,a))
    if mode=='epos':
        N=neg=0
        for l in sys.stdin:
            n,a=parse(l.strip());N+=1
            if min(eexp(n,a).values())<0:neg+=1;print('NEG',l.strip())
        print('graphs',N,'negative',neg)
    if mode=='l7':  # ALL pairs of disjoint cliques, outside uniform (homogeneous), any graph
        T=bad=G=pr=0
        for l in sys.stdin:
            n,a=parse(l.strip());G+=1;V=(1<<n)-1
            cl=[S for S in range(1,V+1) if clq(a,S)]
            for A in cl:
                for B in cl:
                    if A&B or A>B:continue
                    if any(mixed(a,y,A) or mixed(a,y,B) for y in bits(V&~A&~B)):continue
                    p=all(mixed(a,y,B) for y in bits(A)) and all(mixed(a,y,A) for y in bits(B))
                    if len(sys.argv)>2 and not p:continue
                    T+=1;pr+=bool(p)
                    if not lemma7(n,a,A,B):bad+=1;print('BAD',l.strip(),A,B)
        print('graphs',G,'homog clique pairs',T,'proper',pr,'identity failures',bad)
