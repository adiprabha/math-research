# all PCA graphs from circular arc models: i adj to next r_i starts, i+r_i nondecreasing (proper), compare with orientation test
import sys,itertools,pynauty,networkx as nx
def canon(n,adj): return pynauty.certificate(pynauty.Graph(n,adjacency_dict=adj))
for n in (5,6,7,8):
    S=set()
    def rec(r):
        if len(r)==n:
            if r[0]>=r[-1]-1:
                E={(min(i,(i+k)%n),max(i,(i+k)%n)) for i in range(n) for k in range(1,r[i]+1)}
                adj={i:[] for i in range(n)}
                for a,b in E: adj[a].append(b)
                h=nx.Graph(list(E));h.add_nodes_from(range(n))
                if nx.is_connected(h): S.add(canon(n,adj))
            return
        for x in range(max(0,(r[-1]-1) if r else 0),n): rec(r+[x])
    rec([])
    T=set()
    for l in open(f'pca{n}.g6'):
        g=nx.from_graph6_bytes(l.strip().encode());T.add(canon(n,{v:list(g[v]) for v in g}))
    print(n,len(S),len(T),S==T,flush=True)
