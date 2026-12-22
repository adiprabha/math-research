# checks X_G = sum_k Pr(h=k) X_{G_k} for every crossing homogeneous pair of cliques found by forced closure, all connected CN-free graphs on n vertices
import sys,subprocess
from fractions import Fraction as Fr
from itertools import permutations
from collections import Counter
from math import factorial
def dec(s):
    n=ord(s[0])-63;b=''.join(format(ord(c)-63,'06b') for c in s[1:]);k=0;a=[0]*n
    for j in range(1,n):
        for i in range(j):
            if b[k]=='1':a[i]|=1<<j;a[j]|=1<<i
            k+=1
    return n,a
def X(n,a):  # counts of stable set partitions by type
    r=Counter();bl=[]
    def rec(v):
        if v==n:r[tuple(sorted(bin(x).count('1') for x in bl))]+=1;return
        for i in range(len(bl)):
            if not bl[i]&a[v]:bl[i]|=1<<v;rec(v+1);bl[i]^=1<<v
        bl.append(1<<v);rec(v+1);bl.pop()
    rec(0);return r
def clo(n,a,A,B):
    ch=True
    while ch:
        ch=False
        for u in range(n):
            if (A|B)>>u&1:continue
            x,y=a[u]&A,a[u]&B;ma=x not in(0,A);mb=y not in(0,B)
            if ma and mb:return None
            if ma:
                if y!=B:return None
                B|=1<<u;ch=True
            elif mb:
                if x!=A:return None
                A|=1<<u;ch=True
    return A,B
tot=0;gr=0
for n in range(6,int(sys.argv[1])+1):
    for s in subprocess.run(['./gengcn','-c','-q',str(n)],capture_output=True,text=True).stdout.split():
        n,a=dec(s);e=lambda i,j:a[i]>>j&1;P=set()
        for p in range(n):
            for x in range(p+1,n):
                if not e(p,x):continue
                for b in range(n):
                    if b in(p,x) or not e(p,b) or e(b,x):continue
                    for y in range(n):
                        if y in(p,x,b) or not(e(b,y) and e(x,y)) or e(p,y):continue
                        c=clo(n,a,1<<p|1<<x,1<<b|1<<y)
                        if c:P.add(c)
        gr+=bool(P)
        for A,B in P:
            if bin(A).count('1')>bin(B).count('1'):A,B=B,A
            LA=[i for i in range(n) if A>>i&1];LB=[i for i in range(n) if B>>i&1];h=Counter();N=0
            for ph in permutations(LB,len(LA)):h[sum(not e(i,j) for i,j in zip(LA,ph))]+=1;N+=1
            R=Counter()
            for k,c in h.items():
                g=a[:]
                for t,i in enumerate(LA):
                    for j in LB:
                        if t<k:g[i]&=~(1<<j);g[j]&=~(1<<i)
                        else:g[i]|=1<<j;g[j]|=1<<i
                for l,m in X(n,g).items():R[l]+=Fr(c,N)*m
            Y=X(n,a);assert all(R[l]==Y[l] for l in set(R)|set(Y)),s;tot+=1
    print(n,'graphs with crossing hom pair so far',gr,'identities verified',tot,flush=True)
