"""Local inequality I_b(K,D,C0) = sum_{O in AO(K), sinks(O) subset D}(N_b(O)-1)
   + sum_{x in C0} #{O : sinks(O)=S+{x}, 0!=S subset D, |up(x)|=b}.
 usage: local2.py b file   -> statistics over all D (nonempty)"""
import sys
from collections import Counter,defaultdict
from brute import g6
from flow import aos,ups,pc
def data(n,adj,b):
    val=[0]*(1<<n); bon=[[0]*(1<<n) for _ in range(n)]
    for O in aos(n,adj):
        o=0
        for m in O: o|=m
        S=((1<<n)-1)&~o; up=ups(n,O)
        val[S]+=sum(1 for x in range(n) if pc(up[x])==b)-1
        for x in range(n):
            if S>>x&1 and pc(up[x])==b and S!=1<<x: bon[x][S^(1<<x)]+=1
    def zeta(a):
        for i in range(n):
            for m in range(1<<n):
                if m>>i&1: a[m]+=a[m^(1<<i)]
    zeta(val)
    for x in range(n): zeta(bon[x])
    return val,bon
def cnfree(n,adj):
    from itertools import combinations
    for v in range(n):
        N=[x for x in range(n) if adj[v]>>x&1]
        for t in combinations(N,3):
            if not any(adj[x]>>y&1 for x,y in combinations(t,2)): return False
    for t in combinations(range(n),3):
        x,y,z=t
        if adj[x]>>y&1 and adj[x]>>z&1 and adj[y]>>z&1:
            L=[[w for w in range(n) if w not in t and adj[p]>>w&1 and not adj[q]>>w&1 and not adj[r]>>w&1] for p,q,r in ((x,y,z),(y,x,z),(z,x,y))]
            for p in L[0]:
                for q in L[1]:
                    if adj[p]>>q&1: continue
                    for r in L[2]:
                        if not (adj[p]|adj[q])>>r&1: return False
    return True
if __name__=='__main__':
    b=int(sys.argv[1]); c=Counter(); ex=defaultdict(list)
    for s in open(sys.argv[2]):
        s=s.split()[0]; n,adj=g6(s); val,bon=data(n,adj,b); full=(1<<n)-1; c['K']+=1
        for D in range(1,full+1):
            w0=val[D]; w=w0+sum(bon[x][D] for x in range(n) if not D>>x&1)
            c['D']+=1
            A=[a for a in adj]; 
            for x in range(n):
                if D>>x&1: A[x]|=1<<n
            cn=None
            if w0<0 or w<0: cn=cnfree(n+1,A+[D])
            if w0<0: c['nobonus<0']+=1; c['nobonus<0 & K+r CN']+=cn
            if w<0:
                c['bonus<0']+=1; c['bonus<0 & K+r CN']+=cn
                if len(ex['b'])<5: ex['b'].append((s,[x for x in range(n) if D>>x&1],w))
    print('b',b,sys.argv[2],dict(c),dict(ex),flush=True)
