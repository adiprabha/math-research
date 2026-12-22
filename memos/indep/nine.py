import pickle,random,sys
from itertools import combinations
from heaps import run; from check import ecoef; from local import tri
G=pickle.load(open("graphs.pkl","rb"))[9]
T=lambda A:sum(tri(A,t) for t in combinations(range(9),3))
bad=sum(min(ecoef(9,A).values())<0 for A in G); print("n=9 graphs",len(G),"negative",bad,flush=True)
G=[A for A in G if T(A)]; G.sort(key=T,reverse=True); random.seed(5)
L=G[:25]+random.sample(G[25:],25); mins={}
for i,A in enumerate(L):
    c=ecoef(9,A)
    for b in range(1,5):
        x,mn=run(9,A,b,9-2*b); assert x==c[(9-b,b)]; mins[b]=mn if mins.get(b) is None else (mins[b] if mn is None else min(mins[b],mn))
    print(i,"triples",T(A),"ok",{k:str(v) for k,v in mins.items()},flush=True)
