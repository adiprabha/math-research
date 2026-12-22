# larger graphs: random proper arc models, C_n^k, then random homogeneous-pair crossings / vertex additions; Skrien recogniser
import random,time,subprocess
from search import g6
from conv import blow
def pca(a):  # connected graph: local-tournament orientable (parity union-find)
    n=len(a);par={};
    def find(x):
        r=0
        while par.setdefault(x,(x,0))[0]!=x: r^=par[x][1];x=par[x][0]
        return x,r
    for v in range(n):
        N=[u for u in range(n) if a[v]>>u&1]
        for i,u in enumerate(N):
            for w in N[:i]:
                if not a[u]>>w&1: # orient(u->v) != orient(w->v)
                    e=(min(u,v),max(u,v));f=(min(w,v),max(w,v));p=(u<v)^(w<v)^1
                    (x,r),(y,s)=find(e),find(f)
                    if x==y:
                        if r^s!=p:return False
                    else: par[x]=(y,r^s^p)
    return True
bits=lambda m:[i for i in range(m.bit_length()) if m>>i&1]
def cn(a):
    n=len(a);V=(1<<n)-1
    for v in range(n):
        for x in bits(a[v]):
            for y in bits(a[v]&~a[x]&~(1<<x)):
                if a[v]&~a[x]&~a[y]&~(1<<x|1<<y):return False
    for x in range(n):
        for y in bits(a[x]):
            for z in bits(a[x]&a[y]):
                if x<y<z:
                    c=1<<x|1<<y|1<<z;X=a[x]&~a[y]&~a[z]&~c;Y=a[y]&~a[x]&~a[z]&~c;Z=a[z]&~a[x]&~a[y]&~c
                    for p in bits(X):
                        for q in bits(Y&~a[p]):
                            if Z&~a[p]&~a[q]:return False
    return True
def alpha(a,S):
    if not S:return 0
    v=S.bit_length()-1;return max(1+alpha(a,S&~a[v]&~(1<<v)),alpha(a,S&~(1<<v)) if a[v]&S else 0)
def conn(a):
    r=1;o=0
    while r!=o:
        o=r
        for v in bits(o):r|=a[v]
    return r==(1<<len(a))-1
def closure(a,C): # naive forced closure for splitting {c0,c1}|{c2,c3}
    A={C[0],C[1]};B={C[2],C[3]};n=len(a)
    while 1:
        for u in range(n):
            if u in A or u in B:continue
            x=sum(a[u]>>t&1 for t in A);y=sum(a[u]>>t&1 for t in B)
            ma,mb=0<x<len(A),0<y<len(B)
            if ma or mb:
                if x==len(A):A.add(u)
                elif y==len(B):B.add(u)
                else:return False
                break
        else:return True
def test(a):
    n=len(a);V=(1<<n)-1;dom=True;cr=False
    for p in range(n):
        for q in bits(a[p]):
            for r in bits(a[q]&~a[p]&~(1<<p)):
                for s in bits(a[r]&a[p]&~a[q]&~(1<<q)):
                    nd=(a[p]|a[q]|a[r]|a[s])!=V;h=closure(a,(p,q,r,s))or closure(a,(q,r,s,p))
                    dom&=not nd;cr|=h
                    if nd!=h:return 'C4 FAIL'
    P=pca(a)
    return ('ok-pca' if P else 'ok-nonpca') if P==dom==(not cr) else 'FAIL'
print('recogniser counts',[sum(pca(g6(l)) for l in subprocess.run(['nauty-geng','-cq',str(n)],capture_output=True,text=True).stdout.split()) for n in (4,5,6,7,8)],'expect 5 14 46 155 574',flush=True)
from collections import Counter
random.seed(5);res=Counter();sizes=Counter();t0=time.time()
def power(n,k):return [sum(1<<((i+d)%n) for d in range(-k,k+1) if d%n) for i in range(n)]
base=[power(n,k) for n in range(8,24) for k in range(1,6) if n//(k+1)>=4]
for a in base:res['power '+test(a)]+=1
while time.time()-t0<100:
    if random.random()<.4:a=random.choice(base)
    else:
        n=random.randint(9,16);L=random.uniform(.12,.3);st=sorted(random.random() for _ in range(n));a=[0]*n
        for i in range(n):
            for j in range(n):
                if i!=j and (st[j]-st[i])%1<=L:a[i]|=1<<j;a[j]|=1<<i
        if not conn(a):continue
    if len(a)<15 and random.random()<.5:a=blow(a,[random.choice([1,1,1,2]) for _ in a])
    for _ in range(300): # local mutations staying CN-free
        b=list(a);i,j=random.sample(range(len(a)),2);b[i]^=1<<j;b[j]^=1<<i
        if random.random()<.5:
            i,j=random.sample(range(len(a)),2);b[i]^=1<<j;b[j]^=1<<i
        if cn(b) and conn(b):a=b
        if random.random()<.03 and alpha(a,(1<<len(a))-1)>=4:
            r=test(a);res[r]+=1;sizes[len(a)]+=1
            if 'FAIL' in r:print(r,a)
print(dict(res),sorted(sizes.items()))
