# exhaustive (II) check in p=2 (9 vtx) and p=3 (12 vtx, by extension of 9-vtx cores)
from lib import *
import sys,time
from collections import Counter
def cond(a,T,old):  # old: list of (e',v'); returns sum of 1/k over valid u (validity witnessed only by old pieces)
    ks=[]
    for u in T:
        e=tuple(x for x in T if x!=u)
        if not any(adj(a,u,v) for _,v in old) or all(commute(a,e,f) for f,_ in old): continue
        ks.append(1+sum(1 for f,v in old if commute(a,e,f) and not adj(a,u,v)))
    return tuple(sorted(ks))
def splits(a,Ts):
    def rec(i,old):
        if i==len(Ts): yield list(old); return
        for v in Ts[i]:
            e=tuple(x for x in Ts[i] if x!=v)
            if all(commute(a,e,f) and not adj(a,v,w) for f,w in old): yield from rec(i+1,old+[(e,v)])
    yield from rec(0,[])
st2=Counter(); cores=[]; N=0; t0=time.time(); keep=[]
def part3(a):
    V=set(range(9))
    for T1 in triples(a,V):
        if 0 not in T1: continue
        R=V-set(T1)
        for T2 in triples(a,R):
            if min(R) in T2 and stable(a,tuple(R-set(T2))): yield T1,T2,tuple(sorted(R-set(T2)))
for a in geng(9):
    if min(bin(~x&511).count('1')-1 for x in a)<0: continue
    P=list(part3(a))
    if not P: continue
    if not clawfree(a) or alpha(a)>3 or not netfree(a): continue
    N+=1; keep.append(a); core=False
    for Ts in P:
        for i in range(3):
            T=Ts[i]; O=[Ts[j] for j in range(3) if j!=i]
            for old in splits(a,O):
                ks=cond(a,T,old); st2[ks]+=1
                assert sum(F(1,k) for k in ks)>=1,(a,T,old)
        for old in splits(a,Ts): cores.append((a,old)); core=True
print('9-vtx CN-free alpha 3 graphs partitioned into 3 triples:',N,'p=2 profiles',dict(st2),'p=3 cores',len(cores),len({tuple(a) for a,_ in cores}),round(time.time()-t0),flush=True)
import pickle; pickle.dump((keep,cores),open('cores.pkl','wb'))
# extension
def ext(a,x_nonadj):
    n=len(a)
    for m in range(1<<n):
        if any(m>>y&1 for y in x_nonadj): continue
        # claw / alpha / net tests involving the new vertex only are implied by full test
        yield [a[i]|((m>>i&1)<<n) for i in range(n)]+[m]
def ok(a):
    n=len(a); x=n-1; W=range(x)
    non=[w for w in W if not adj(a,x,w)]; nb=[w for w in W if adj(a,x,w)]
    if any(stable(a,t) for t in combinations(non,3)): return False
    if any(stable(a,t) for t in combinations(nb,3)): return False
    for v in nb:
        o=[w for w in non if adj(a,v,w)]
        if any(not adj(a,p,q) for p,q in combinations(o,2)): return False
    return netfree(a)
st3=Counter(); n3=0
seen=set()
for a,old in cores:
    for a1 in ext(a,[]):
        if not ok(a1): continue
        for a2 in ext(a1,[9]):
            if not ok(a2): continue
            for a3 in ext(a2,[9,10]):
                if not ok(a3): continue
                n3+=1; ks=cond(a3,(9,10,11),old); st3[ks]+=1
                if sum(F(1,k) for k in ks)<1: print('FAIL',a3,old)
    if time.time()-t0>540: print('time cut'); break
print('p=3 configs',n3,dict(st3),round(time.time()-t0))
