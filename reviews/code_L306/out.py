# outside the hypotheses + validation of the PCA list against Tucker's theorem
import networkx as nx, itertools as I, subprocess
def g6(G): return subprocess.run(['nauty-labelg','-q'],input=nx.to_graph6_bytes(nx.convert_node_labels_to_integers(G),header=False),capture_output=True).stdout.decode().strip()
rd=lambda f:[l.strip() for l in open(f)]
P={n:set(rd(f'out/pca{n}.g6')) for n in range(2,9)}
cl=lambda G,S:all(G.has_edge(*e) for e in I.combinations(S,2))
def nlpair(G):
    V=set(G)
    C=[frozenset(s) for k in range(2,len(V)-1) for s in I.combinations(V,k) if cl(G,s)]
    for A in C:
        for B in C:
            if A&B or min(A)>min(B): continue
            if any(len(set(G[x])&S) not in (0,len(S)) for x in V-A-B for S in (A,B)): continue
            if any(set(G[x])&B-set(G[y]) and set(G[y])&B-set(G[x]) for x,y in I.combinations(A,2)): return A,B
alpha=lambda G:max(map(len,nx.find_cliques(nx.complement(G))))
for n in range(4,9):
    bad=[]
    for s in rd(f'out/c{n}.g6'):
        if s in P[n]: continue
        G=nx.from_graph6_bytes(s.encode())
        if nlpair(G) is None: bad.append((s,alpha(G)))
    print('connected in class, not PCA, no nonlinear homogeneous pair: n',n,'count',len(bad),'alphas',sorted({a for _,a in bad}), bad[:2])
    if bad: print('   edges',list(nx.from_graph6_bytes(bad[-1][0].encode()).edges()))
G=nx.disjoint_union(nx.cycle_graph(5),nx.empty_graph(2)); print('C5+2K1: alpha',alpha(G),'PCA',g6(G) in P[7],'pair',nlpair(G))
# minimal non-PCA graphs n<=7
for n in range(4,8):
    m=[]
    for s in subprocess.run(['nauty-geng','-q',str(n)],capture_output=True,text=True).stdout.split():
        G=nx.from_graph6_bytes(s.encode())
        if g6(G) in P[n]: continue
        if n==4 or all(g6(G.subgraph(set(G)-{v})) in P[n-1] for v in G): m.append(G)
    print('minimal non-PCA n',n,len(m),[sorted(d for _,d in G.degree()) for G in m])
