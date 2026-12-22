from audit import *
base=[(0,1),(2,3),(4,5),(6,7),(0,2),(0,3),(1,4),(1,5),(2,4),(2,5),(0,6),(1,6),(2,7),(3,7),(4,6),(4,7)]
for nm,x in (('claw ex',[(0,5),(3,6)]),('net ex',[(1,3)])):
    B={tuple(e) for e in base+x};G=nx.Graph();G.add_nodes_from(range(8));G.add_edges_from(e for e in it.combinations(range(8),2) if e not in B)
    s=Part(G);tc=true_c(G)
    print(nm,feats(G),'G edges',sorted(G.edges()),'i4[V]',s.ik[4],'i3<=s3^2',all(v>=0 for v in s.Delta.values()),'c44',tc[4,4],'neg',{l:c for l,c in tc.items() if c<0})
G=nx.complement(nx.Graph([(0,1)]))if 0 else None
