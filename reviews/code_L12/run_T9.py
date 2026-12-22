from common import *
import time
n=9;k=0;t0=time.time();z=0;a3=0
for s,A in geng(9):
    if not good(A):continue
    k+=1;a3+=bool(stables(A,3));e=eexp(A)
    assert min(e.values())>=0,(s,e)
    r=Ring(A)
    for lam in parts(9):assert r.m(lam).get(511,0)==e[lam],s
    P=None
    if stables(A,3):
        P=Pieces(A)
        for b,c in pairs_bc(9):
            d,bl=inject(P,b,c,0); z+=bl
            assert mul(r.L[c],r.R[b]).get(511,0)-d==e[tuple(sorted((b+c,b),reverse=True))]
print('n=9 CN-free alpha<=3:',k,'with alpha=3:',a3,'T ok, S0/S1 ok, injections ok; block-top domain elts',z,'%.0fs'%(time.time()-t0))
