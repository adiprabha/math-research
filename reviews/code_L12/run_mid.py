from common import *
import time
for n in range(1,9):
    k=0;pc=0;inj=Counter();src=Counter();t0=time.time()
    for s,A in geng(n):
        if not good(A):continue
        k+=1;r=Ring(A);P=Pieces(A);full=(1<<n)-1;S=tuple(range(n));e=eexp(A)
        assert min(e.values())>=0
        for lam in parts(n):assert r.m(lam).get(full,0)==e[lam]
        nv=sum(1 for _ in P.pyramids(S,'v'));assert nv==r.L[n].get(full,0)==e[(n,)],(s,'S2')
        # sinks theorem check of e-expansion: number of parts vs acyclic orientations is implied for 1 part
        if n%2==0:
            w=0
            for h,t in P.pyramids(S,'p'):
                assert is_pyr(P,h)==t; w+=size(t);pc+=1;src[size(t)]+=1
            assert w==r.R[n//2].get(full,0)==e[(n//2,n//2)],(s,'S4',w)
        for b,c in pairs_bc(n):
            for pick in range(3):
                d,bl=inject(P,b,c,pick)
            LR=mul(r.L[c],r.R[b]).get(full,0)
            assert LR-d==e[tuple(sorted((b+c,b),reverse=True))]
            inj[(b,c)]+=d
    print('n',n,'graphs',k,'S4 pyramids',pc,dict(src),'inj domain',dict(inj),'%.0fs'%(time.time()-t0),flush=True)
