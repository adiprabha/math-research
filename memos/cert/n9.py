import pickle
from gen import *; from inject import algebra
lev=pickle.load(open('cn3.pkl','rb')); s=set()
for g in lev[8]:
    for nb in range(256):
        a=[g[i]|((nb>>i&1)<<8) for i in range(8)]+[nb]
        if ok_new(9,a,3): s.add(g6(9,a))
L=canon(sorted(s)); L=[ung6(x) for x in set(L)]; print('n=9 graphs',len(L),flush=True)
m=None
for g in L:
    st,pc,P,subs=algebra(9,g); M=511
    for b in range(1,5):
        v=sum(P[A]*P[M^A] for A in subs(M) if pc[A]==b)-P[M]; assert v>=0,(g,b); m=v if m is None else min(m,v)
print('all two-part coefficients >=0; min',m)
