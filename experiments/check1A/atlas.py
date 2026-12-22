from audit import *
from networkx.generators.atlas import graph_atlas_g
res=defaultdict(Counter);first={};N=Counter();disc=0
for G in graph_atlas_g():
    f=feats(G); 
    if sum(f)>1: continue
    cl=('none','claw only','net only','K4 only')[0 if not any(f) else 1+f.index(True)]
    N[cl]+=1
    if cl=='none' and G.number_of_nodes() and not nx.is_connected(G):disc+=1
    bad,s,tc=check(G)
    if any(v<0 for v in tc.values()): bad['TRUE NEGATIVE COEFF']=[(l,v) for l,v in tc.items() if v<0]
    for k,v in bad.items():
        k=k.split(' b=')[0]; res[cl][k]+=1; first.setdefault((cl,k),(G.number_of_nodes(),sorted(G.edges()),v))
print(dict(N),'disconnected in class',disc)
for cl in res:
    for k,c in sorted(res[cl].items()): print(cl,'|',k,'|',c,'| first',first[cl,k])
print({k:v for k,v in STAT.items() if k[0]=='p'})
