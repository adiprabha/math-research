"""All coefficients of phi_H(m_(a,b)) (all w at once) up to total degree N, by M(a,b)=e2M(a-1,b-1)-e3(M(a-1,b-2)+M(a-2,b-1))-free direct route p_a p_b - p_{a+b}."""
import networkx as nx, sys
from itertools import combinations
from verify import pm
from collections import Counter
def E(G):
    V=list(G); n=len(V); r={}
    for k in (1,2,3,4):
        r[k]=Counter({tuple(int(v in S) for v in V):1 for S in combinations(V,k) if G.subgraph(S).number_of_edges()==0})
    assert not r[4]; return r,n
def add(p,q,c):
    for k,v in q.items(): p[k]+=c*v
def run(name,G,N):
    e,n=E(G); p={1:e[1]}
    for d in range(2,N+1):
        q=Counter()
        for k in (1,2,3):
            if k<d: add(q,pm(e[k],p[d-k]),(-1)**(k-1))
            elif k==d: add(q,e[k],k*(-1)**(k-1))
        p[d]=q
    tot=neg=0; z=0
    for s in range(2,N+1):
        for b in range(1,s//2+1):
            q=pm(p[s-b],p[b]); add(q,p[s],-1)
            tot+=len(q); neg+=sum(v<0 for v in q.values()); z+=sum(v==0 for v in q.values())
    print(name,'vertices',n,'deg<=',N,'coefficients',tot,'negative',neg,'zero',z,flush=True)
H7=nx.cycle_graph(5); H7.add_edges_from([(5,i) for i in range(5)]+[(6,0),(6,1)])
net=nx.Graph([(0,1),(1,2),(0,2),(0,3),(1,4),(2,5)])
run('net control',net,6); run('claw control',nx.star_graph(3),4)
run('H7',H7,10); run('L(K33)=rook3x3',nx.line_graph(nx.complete_bipartite_graph(3,3)),8)
run('L(K6)',nx.line_graph(nx.complete_graph(6)),6)
