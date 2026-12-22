# (1) check c_(m,m)=m(m-2)![(m-1)M-T] when no two disjoint stable triples (alpha=3); (2) tight (m,m) zeros == family F(p)
import subprocess,itertools,sys
from math import factorial as f
import networkx as nx
from chk import g6
def data(lev,n):
    return subprocess.run(["./core_all",lev,str(n)],capture_output=True,text=True).stdout.split("\n")
def fam(p):
    m=sum(p)+1;G=nx.Graph([(0,1)]);Q=[(i,0,k) for i,x in enumerate(p) for k in range(x)];R=[(i,1,k) for i,x in enumerate(p) for k in range(x)]
    G.add_edges_from((1,q) for q in Q);G.add_edges_from(itertools.combinations(Q,2));G.add_edges_from(itertools.combinations(R,2));G.add_edges_from((q,r) for q in Q for r in R if q[0]!=r[0]);return G
def parts(n,k=None):
    k=k or n
    if n==0: yield ();return
    for i in range(min(n,k),0,-1):
        for r in parts(n-i,i): yield (i,)+r
for n in (6,8,10,12):
    m=n//2;bad=tot=0;Z=[]
    for l in data(f"a3/lev{n}.bin",n):
        if not l: continue
        s,al,dis,c,M,T=l.split();al,dis,c,M,T=map(int,(al,dis,c,M,T))
        if al==3 and not dis: tot+=1;bad+= c!=m*f(m-2)*((m-1)*M-T)
        if al==3 and c==0 and M>0: Z.append(s)
    F=[fam(p) for p in parts(m-1) if len(p)>1];H=[]
    for s in Z:
        k,A=g6(s);G=nx.Graph();G.add_nodes_from(range(k));G.add_edges_from((i,j) for i in A and range(k) for j in A[i]);H.append(G)
    print("n",n,"identity checked on",tot,"bad",bad,"zeros with M>0:",len(Z),"family size",len(F),"matched",sum(any(nx.is_isomorphic(h,g) for g in F) for h in H))
