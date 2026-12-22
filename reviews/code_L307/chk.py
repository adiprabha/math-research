import networkx as nx,subprocess,itertools
from networkx.algorithms.isomorphism import GraphMatcher
claw=nx.star_graph(3);net=nx.Graph([(0,1),(1,2),(0,2),(0,3),(1,4),(2,5)])
for n in range(4,9):
    out=subprocess.run(['nauty-geng','-cq',str(n)],capture_output=True,text=True).stdout.split()
    c=0
    for g in out:
        G=nx.from_graph6_bytes(g.encode())
        if any(len(I)==3 and G.subgraph(I).size()==0 for v in G for I in itertools.combinations(G[v],3)):continue
        if n>=6 and GraphMatcher(G,net).subgraph_is_isomorphic():continue
        c+=1
    print(n,c)
