import pickle, networkx as nx
from itertools import combinations
from gen import gen
from gamma import data
import inject
# claw-free alpha<=3 but nets allowed: use gen with net test disabled
import gen as G
G.is_net=lambda a,S:False
lev=G.gen(8)
def ed(n,a): return [(i,j) for i,j in combinations(range(n),2) if a[i]>>j&1]
for g in lev[6]:
    d=data(6,g)
    if d!=(0,0): 
        t=inject.T(6,g); Ms=[M for M in t.match(list(range(6))) if all(t.tri(f+h) for f,h in combinations(M,2))]
        print(d,ed(6,g),'deg',sorted(bin(x).count('1') for x in g),'comps',[sorted(c) for c in nx.connected_components(nx.Graph([(i,i) for i in range(6)]+ed(6,g)))],'M',Ms)
print('n=8 Gamma4>0 (nets allowed):',[(ed(8,g),data(8,g)) for g in lev[8] if data(8,g)[0]])
