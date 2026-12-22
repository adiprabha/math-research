import pickle,random
from itertools import combinations
from local import *; from check import ecoef; from gen_gq import gq
G=pickle.load(open("graphs.pkl","rb"))
from collections import Counter
C=Counter()
for A in G[6]:
    tt=sum(tri(A,(0,)+s) and tri(A,tuple(set(range(1,6))-set(s))) for s in combinations(range(1,6),2))
    i3=sum(all(A[a]>>b&1 for a,b in M) and all(comm(A,e,f) for e,f in combinations(M,2)) for M in pms(tuple(range(6))))
    C[2*tt,i3]+=1
print("unlabelled (2TT,i3)",dict(C))
print("4 pairwise commuting disjoint edges on 8 vertices:",sum(1 for A in G[8] for M in pms(tuple(range(8))) if all(A[a]>>b&1 for a,b in M) and all(comm(A,e,f) for e,f in combinations(M,2))))
n,A=gq(); random.seed(3)
print("GQ(2,4): n",n,"deg",{bin(x).count('1') for x in A},"CN-free",ok(n,A))
for k,rep in ((9,20),(12,20),(15,12),(16,4)):
    lo=None
    for _ in range(rep):
        S=random.sample(range(n),k); B=[sum(1<<j for j in range(k) if A[S[i]]>>S[j]&1) for i in range(k)]
        c=ecoef(k,B); assert ok(k,B); m=min(c.values()); lo=m if lo is None else min(lo,m)
    print("induced complements, n=",k,"samples",rep,"min coefficient",lo,flush=True)
