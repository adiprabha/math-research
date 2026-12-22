import sys,random,subprocess,itertools
from fractions import Fraction as F
from functools import lru_cache
from collections import Counter,defaultdict
from math import factorial
random.seed(1)
def dec(s):
    n=ord(s[0])-63;a=[0]*n;k=0
    for j in range(1,n):
        for i in range(j):
            if (ord(s[1+k//6])-63)>>(5-k%6)&1:a[i]|=1<<j;a[j]|=1<<i
            k+=1
    return a
def g6(a):
    n=len(a);b=[a[j]>>i&1 for j in range(1,n) for i in range(j)]
    while len(b)%6:b.append(0)
    return chr(63+n)+''.join(chr(63+int(''.join(map(str,b[k:k+6])),2)) for k in range(0,len(b),6))
def canon(L):return subprocess.run(['nauty-labelg','-q'],input='\n'.join(L)+'\n',capture_output=True,text=True).stdout.split()
PCA={n:set(open(f'pca{n}.txt').read().split()) for n in range(1,11)}
@lru_cache(None)
def ispca(s):return canon([s])[0] in PCA[ord(s[0])-63]
def bits(m):
    while m:
        l=m&-m;yield l.bit_length()-1;m^=l
def cliques(a):
    n=len(a);out=[]
    def rec(C,cand):
        if C.bit_count()>=2:out.append(C)
        for v in bits(cand):rec(C|1<<v,cand&a[v]&~((2<<v)-1))
    rec(0,(1<<n)-1);return out
def crossing_pairs(a,first=False):
    n=len(a);full=(1<<n)-1;res=[];cl=cliques(a)
    # mixed[K] = vertices outside K neither complete nor anticomplete to K
    info=[]
    for K in cl:
        mixed=0
        for u in bits(full&~K):
            x=a[u]&K
            if x and x!=K:mixed|=1<<u
        info.append((K,mixed))
    for i,(A,mA) in enumerate(info):
        for B,mB in info[i+1:]:
            if A&B or mA&~B or mB&~A:continue
            cr=[(x,y,z,w) for x in bits(A) for y in bits(A) if x!=y for z in bits(B&a[x]&~a[y]) for w in bits(B&a[y]&~a[x])]
            if cr:
                res.append((A,B,cr))
                if first:return res
    return res
def conn(a):
    s=1
    while 1:
        t=s
        for v in bits(s):t|=a[v]
        if t==s:return s==(1<<len(a))-1
        s=t
def cnfree(a):
    n=len(a)
    for c in range(n):
        for x,y,z in itertools.combinations(bits(a[c]),3):
            if not(a[x]>>y&1 or a[x]>>z&1 or a[y]>>z&1):return False
    for p,q,r in itertools.combinations(range(n),3):
        if a[p]>>q&1 and a[p]>>r&1 and a[q]>>r&1:
            T=1<<p|1<<q|1<<r
            for x in bits(a[p]&~a[q]&~a[r]&~T):
                for y in bits(a[q]&~a[p]&~a[r]&~T&~a[x]):
                    if a[r]&~a[p]&~a[q]&~T&~a[x]&~a[y]:return False
    return True
def alpha(a,m=None):
    if m is None:m=(1<<len(a))-1
    if not m:return 0
    v=(m&-m).bit_length()-1
    return max(1+alpha(a,m&~a[v]&~(1<<v)),alpha(a,m&~(1<<v)))
def blow(a,m):
    own=[v for v in range(len(a)) for _ in range(m[v])]
    return [sum(1<<j for j,w in enumerate(own) if j!=i and (w==v or a[v]>>w&1)) for i,v in enumerate(own)]
def types(a):
    "Counter partition-> #stable partitions of that type"
    @lru_cache(None)
    def P(M):
        if not M:return {():1}
        v=M&-M;r=defaultdict(int)
        def ext(S,cand):
            for t,c in P(M&~S).items():r[tuple(sorted(t+(S.bit_count(),),reverse=True))]+=c
            for u in bits(cand):ext(S|1<<u,cand&~a[u]&~((2<<u)-1))
        ext(v,M&~v&~a[v.bit_length()-1]);return dict(r)
    return P((1<<len(a))-1)
def parts(n,m=None):
    if m is None:m=n
    if n==0:yield ();return
    for k in range(min(n,m),0,-1):
        for r in parts(n-k,k):yield (k,)+r
@lru_cache(None)
def e_in_m(l):
    "e_l = sum M m_mu; coefficient of x^mu, mu partition"
    n=sum(l);N=n
    # DP: coefficient extraction per mu: # 0-1 matrices with row sums l, col sums mu
    @lru_cache(None)
    def cnt(i,cols):
        if i==len(l):return int(not any(cols))
        g=Counter(cols);g.pop(0,None);vals=sorted(g);tot=0
        def rec(j,left,new,w):
            nonlocal tot
            if j==len(vals):
                if left==0:tot+=w*cnt(i+1,tuple(sorted(new,reverse=True)))
                return
            c=g[vals[j]]
            for t in range(min(c,left)+1):
                b=factorial(c)//factorial(t)//factorial(c-t)
                rec(j+1,left-t,new+[vals[j]-1]*t+[vals[j]]*(c-t),w*b)
        rec(0,l[i],[],1);return tot
    return {m:c for m in parts(n) if (c:=cnt(0,m))}
def conj(l):return tuple(sum(1 for x in l if x>i) for i in range(l[0])) if l else ()
def ecoef(a):
    X={}
    for t,c in types(a).items():
        w=1
        for k in Counter(t).values():w*=factorial(k)
        X[t]=c*w
    out={}
    while X:
        t=max(X);c=X[t];l=conj(t);out[l]=c
        for m,d in e_in_m(l).items():
            v=X.get(m,0)-c*d
            if v:X[m]=v
            else:X.pop(m,None)
    return out
def epos(a):return all(c>=0 for c in ecoef(a).values())
def hdist(Dnon,p,q):
    "distribution of h: random injection from p rows to q cols; Dnon[i]=set mask of nonedge cols. DP"
    d={(0,0):1}
    for r in Dnon:
        e=defaultdict(int)
        for (u,h),c in d.items():
            for y in range(q):
                if not u>>y&1:e[u|1<<y,h+(r>>y&1)]+=c
        d=e
    res=Counter()
    for (u,h),c in d.items():res[h]+=c
    T=sum(res.values());assert T==factorial(q)//factorial(q-p)
    return {h:F(c,T) for h,c in res.items()}
stat=Counter()
def reduce_step(a,m,pair):
    "L8 rev2 (a') literally. returns list (weight, base G', m')"
    A,B,(a1,a2,b1,b2)=pair
    A=list(bits(A));B=list(bits(B))
    assert a[a1]>>b1&1 and a[a2]>>b2&1 and not a[a1]>>b2&1 and not a[a2]>>b1&1
    sA=sum(m[v] for v in A);sB=sum(m[v] for v in B)
    if sA<=sB: S,L,full,none,other=A,B,a1,a2,b1      # G'={a1,a2,b1}; a1~b1,a2!~b1
    else: S,L,full,none,other=B,A,b1,b2,a1; sA,sB=sB,sA; stat['swapped']+=1
    keep=[v for v in range(len(a)) if v not in A and v not in B]+[full,none,other]
    H=[sum(1<<j for j,w in enumerate(keep) if a[v]>>w&1) for v in keep]
    Lc=[w for w in L for _ in range(m[w])]
    rows=[sum(1<<j for j,w in enumerate(Lc) if not a[v]>>w&1) for v in S for _ in range(m[v])]
    out=[]
    for h,p in hdist(rows,sA,sB).items():
        out.append((p,H,[m[v] for v in keep[:-3]]+[sA-h,h,sB]))
    assert sum(p for p,_,_ in out)==1 and all(p>0 for p,_,_ in out)
    return out
def comb(L):
    r=defaultdict(F)
    for p,t in L:
        for k,c in t.items():r[k]+=p*c
    return {k:c for k,c in r.items() if c}
chk={}
def base_ok(a,n0,al0):
    s=g6(a)
    if s not in chk:chk[s]=(cnfree(a),conn(a),alpha(a))
    c,k,al=chk[s];assert c and k and al==al0 and len(a)<n0,(s,c,k,al,al0,n0)
def expand(a,m,pick):
    s=g6(a)
    if ispca(s):
        stat['terminal']+=1;b=blow(a,m)
        if b:
            assert epos(b),('NEG',s,m)
            if len(b)<=10:assert ispca(g6(b)),('blowup not PCA',s,m)
        return
    stat['nonPCA steps']+=1
    ps=crossing_pairs(a);assert ps,('no pair',s)
    A,B,cr=pick(ps);out=reduce_step(a,m,(A,B,pick(cr)))
    X=types(blow(a,m));Y=comb([(p,types(blow(H,mm))) for p,H,mm in out])
    assert Y==X,('IDENTITY',s,m)
    al0=chk[s][2]
    for p,H,mm in out:
        assert sum(mm)==sum(m)
        if min(mm)==0:stat['zero mult']+=1
        b=blow(H,mm)
        if b and not conn(b):stat['output disconnected']+=1
        if b and alpha(b)<4:stat['output alpha<4']+=1
        if b and len(b)==len(a):stat['output same order as G']+=1
        base_ok(H,len(a),al0);expand(H,mm,pick)
if __name__=='__main__':
    claw=[0b1110,1,1,1];net=dec(g6([0b001110,0b010101,0b100011,1,2,4]))
    print('claw',ecoef(claw),'net e33',ecoef(net).get((3,3)),'K4',ecoef([14,13,11,7]))
    # (i)
    for n in range(4,11):
        L=[l.split() for l in open(f'cn{n}.txt')]
        for lo,hi,name in ((4,99,'alpha>=4'),(3,3,'alpha=3')):
            if name=='alpha=3' and n>9:continue
            S=[s for s,al in L if lo<=int(al)<=hi]
            if not S:continue
            c=canon(S);tab=Counter((x in PCA[n],bool(crossing_pairs(dec(s),True))) for s,x in zip(S,c))
            print(n,name,len(S),'(PCA,has crossing pair):',dict(tab),flush=True)
    # (0) direct e-positivity, all CN-free incl disconnected, n<=8 ; connected alpha>=4 n=9,10
    bad=0;N=0
    for n in range(4,9):
        for l in open(f'all{n}.txt'):N+=1;bad+=not epos(dec(l.split()[0]))
    print('all CN-free 4<=n<=8:',N,'negative',bad)
    N=0
    for n in (9,10):
        for l in open(f'cn{n}.txt'):
            s,al=l.split()
            if int(al)>=4:N+=1;bad+=not epos(dec(s))
    print('conn alpha>=4 n=9,10:',N,'negative',bad,flush=True)
    # (ii),(iii)
    runs=0
    for n in (8,9,10):
        S=[s for s,al in (l.split() for l in open(f'cn{n}.txt')) if int(al)>=4 and not ispca(s)]
        for s in S:
            a=dec(s);chk[s]=(cnfree(a),conn(a),alpha(a));assert chk[s][0] and chk[s][1]
            expand(a,[1]*n,lambda L:L[0]);runs+=1
            for _ in range(6 if n<10 else 2):
                m=[random.choice((0,1,1,1,2)) for _ in range(n)]
                while sum(m)>13 or sum(m)==0:m=[random.choice((0,1,1,1,2)) for _ in range(n)]
                expand(a,m,random.choice);runs+=1
        print(n,'nonPCA alpha>=4 bases',len(S),'cumulative runs',runs,dict(stat),flush=True)
