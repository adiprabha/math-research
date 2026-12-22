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
def ok(a):
    n=len(a); x=n-1; W=range(x)
    non=[w for w in W if not adj(a,x,w)]; nb=[w for w in W if adj(a,x,w)]
    if any(stable(a,t) for t in combinations(non,3)): return False
    if any(stable(a,t) for t in combinations(nb,3)): return False
    for v in nb:
        o=[w for w in non if adj(a,v,w)]
        if any(not adj(a,p,q) for p,q in combinations(o,2)): return False
    return netfree(a)
