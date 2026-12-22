import pickle
from collections import Counter
from inject import algebra
from gen import *
lev=pickle.load(open('cn3.pkl','rb'))
def red(n,adj):
    cl={}
    for i in range(n): cl.setdefault(adj[i]|1<<i,[]).append(i)
    reps=[v[0] for v in cl.values()]; w=[len(v) for v in cl.values()]
    return reps,w
def conn(n,adj):
    s=1;f=1
    while f:
        nf=0
        for i in range(n):
            if f>>i&1: nf|=adj[i]
        f=nf&~s; s|=nf
    return s==(1<<n)-1
def name(n,adj):
    reps,w=red(n,adj); m=len(reps)
    A=[sum(1<<k for k,y in enumerate(reps) if adj[x]>>y&1) for x in reps]
    deg=[bin(a).count('1') for a in A]; e=sum(deg)//2
    if max(deg)<=2 and conn(m,A):
        if e==m: return f'C{m}',tuple(w)
        # path order
        s=deg.index(1) if m>1 else 0; o=[s]; prev=-1;c=s
        while len(o)<m:
            nx=[j for j in range(m) if A[c]>>j&1 and j!=prev][0]; prev,c=c,nx;o.append(c)
        ww=tuple(w[i] for i in o); return f'P{m}',min(ww,ww[::-1])
    return canon([g6(m,A)])[0]+f'(m{m},e{e})',tuple(sorted(w))
tab={}
for n in range(3,9):
    mn=Counter()
    for g in lev[n]:
        if alpha_le(n,g,2) or not conn(n,g): continue
        st,pc,P,subs=algebra(n,g); M=(1<<n)-1
        for b in range(1,n//2+1):
            a=n-b
            v=sum(P[A]*P[M^A] for A in subs(M) if pc[A]==a)-P[M]
            if a==b: v//=2
            assert v>=0; mn[(a,b),'tot']+=1
            if v==0: tab.setdefault((a,b),[]).append(name(n,g)); mn[(a,b),'zero']+=1
    print(n,{str(k):v for k,v in sorted(mn.items())},flush=True)
for k,v in sorted(tab.items(),key=lambda x:(sum(x[0]),x[0])): print(k,len(v),v[:60])
