# exhaustive finite checks: 4a (4 vtx), 4b (6), 4c (8), 6 (6 vtx / 5 vtx)
from lib import *
from collections import Counter
for n in (4,5,6,8):
    N=0; bad=Counter(); ex={}
    for a in geng(n):
        if not clawfree(a) or alpha(a)>3: continue
        nf=netfree(a); V=range(n); t=('CN' if nf else 'net'); N+=nf
        def rep(s):
            bad[s,t]+=1; ex.setdefault((s,t),a)
        if n==4 and i_k(a,V,2)!=len(triples(a,V)): rep('4a')
        if n==6 and i_k(a,V,3)>s3sq(a,V): rep('4b')
        if n==6: bad['Delta',s3sq(a,V)-i_k(a,V,3),t]+=1
        if n==8 and i_k(a,V,4): rep('4c')
        if n==6:
            for T in triples(a,V):
                T2=tuple(set(V)-set(T))
                if not stable(a,T2): continue
                for x in T2:
                    f=tuple(y for y in T2 if y!=x)
                    if not any(adj(a,u,x) and not commute(a,tuple(v for v in T if v!=u),f) for u in T): rep('6i')
        if n==5:
            for T in triples(a,V):
                f=tuple(set(V)-set(T))
                if stable(a,f) and all(commute(a,tuple(v for v in T if v!=u),f) for u in T): rep('6ii')
    print(n,'CN-free alpha<=3:',N,dict(bad),ex)
