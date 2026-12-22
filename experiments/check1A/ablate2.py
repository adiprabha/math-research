"""Necessity of each hypothesis in Lemmas i3 / i4: forced-edge brute force (own code)."""
import itertools as it
from collections import Counter
from audit import mul,Part,nx
SUNP=None
def analyse(n,adj):
    # adj: list of bitmasks of B. returns (claw,net,K4) in G=complement
    R=range(n);tri=[(a,b,c) for a,b,c in it.combinations(R,3) if adj[a]>>b&1 and adj[a]>>c&1 and adj[b]>>c&1]
    k4=any(adj[a]&adj[b]&adj[c] for a,b,c in tri)
    claw=any((adj[a]|adj[b]|adj[c]|1<<a|1<<b|1<<c)!=(1<<n)-1 for a,b,c in tri)
    net=False
    for a,b,c in tri:
        T=1<<a|1<<b|1<<c
        cl=[[y for y in R if not T>>y&1 and (adj[y]&T)==T&~(1<<x)] for x in (a,b,c)]
        if any(not(adj[p]>>q&1 or adj[p]>>r&1 or adj[q]>>r&1) for p,q,r in it.product(*cl)): net=True;break
    return claw,net,k4
def run(n,L,rep):
    L=[tuple(sorted(x)) for x in L];fr=[x for x in it.combinations(range(n),2) if x not in L]
    C=Counter();ex={}
    for r in it.product((0,1),repeat=len(fr)):
        E=L+[x for x,b in zip(fr,r) if b];adj=[0]*n
        for a,b in E:adj[a]|=1<<b;adj[b]|=1<<a
        k=analyse(n,adj)
        if rep:
            G=nx.Graph();G.add_nodes_from(range(n));G.add_edges_from(x for x in it.combinations(range(n),2) if x not in E)
            s=Part(G);k=k+(s.ik[3].get(63,0),mul(s.s3,s.s3).get(63,0))
        C[k]+=1;ex.setdefault(k,E)
    for k,v in sorted(C.items()):print('  (claw,net,K4%s)='%(',i3,s3^2' if rep else ''),k,'count',v,'e.g. B-edges',ex[k] if not rep or k[3]>k[4] else '')
print('two triples 012,345, all 512 H');run(6,[(0,1),(0,2),(1,2),(3,4),(3,5),(4,5)],1)
e1,e2,f1,f2,g1,g2,h1,h2=range(8)
A=[(e1,e2),(f1,f2),(g1,g2),(h1,h2),(e1,f1),(e1,f2),(f2,h1),(f2,h2),(h1,e1),(h1,e2),(e2,g1),(e2,g2),(f1,g1),(f1,g2),(h2,g1),(h2,g2)]
B=[(e1,e2),(f1,f2),(g1,g2),(h1,h2),(e1,f1),(e1,f2),(e2,g1),(e2,g2),(f1,g1),(f1,g2),(h1,e1),(h1,e2),(h2,f1),(h2,f2),(g1,h1),(g1,h2)]
print('i4 case A');run(8,A,0);print('i4 case B');run(8,B,0)
