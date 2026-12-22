# independent cross-check of the C++ graph filter and of Lemma 12.5, n<=9, networkx, naive
import networkx as nx, itertools as I, subprocess, collections
claw=nx.star_graph(3); net=nx.Graph([(0,1),(1,2),(0,2),(0,3),(1,4),(2,5)])
from networkx.algorithms.isomorphism import GraphMatcher as GM
cnt=collections.Counter(); 
for n in (7,8,9):
  for l in subprocess.run(['nauty-geng','-cq',str(n)],capture_output=True).stdout.split():
    G=nx.from_graph6_bytes(l); A=[set(G[v]) for v in G]
    if any(all(not G.has_edge(a,b) for a,b in I.combinations(t,2)) for v in G for t in I.combinations(A[v],3)): continue
    st=[c for c in I.combinations(G,4) if not any(G.has_edge(a,b) for a,b in I.combinations(c,2))]
    if not st: continue
    if GM(G,net).subgraph_is_isomorphic(): continue
    bad=False
    for c in I.combinations(G,4):
      H=G.subgraph(c)
      if H.number_of_edges()==4 and all(d==2 for _,d in H.degree()) and set().union(*(A[v] for v in c))|set(c)!=set(G): bad=True;break
    if bad: continue
    cnt['graphs',n]+=1
    C=list(nx.find_cliques(nx.complement(G))); m=max(map(len,C))
    for S in (set(c) for c in C if len(c)==m):
      cnt['pairs',n]+=1; tr={v:frozenset((A[v]|{v})&S) for v in G}
      V={s:[v for v in G if tr[v]=={s}] for s in S}
      Lk={s:{t for t in S if t!=s and (frozenset((s,t)) in tr.values() or any(b in A[a] for a in V[s] for b in V[t]))} for s in S}
      nums=[p for p in I.permutations(S) if all((p.index(a)-p.index(b))%m in(1,m-1) for a in S for b in Lk[a])]
      assert nums
      for p in nums:   # every admissible numbering
        cl={}
        for i in range(m): cl[2*i]=V[p[i]]; cl[2*i+1]=[v for v in G if tr[v]=={p[i],p[(i+1)%m]}]
        assert sorted(sum(cl.values(),[]))==sorted(G)
        for c in cl:
          F=set(cl[(c+1)%(2*m)]+cl[(c+2)%(2*m)]);B=set(cl[(c-1)%(2*m)]+cl[(c-2)%(2*m)])
          for u,v in I.combinations(cl[c],2):
            cnt['class pairs',n]+=1
            le=lambda x,y:A[x]&F<=A[y]&F and A[y]&B<=A[x]&B
            assert le(u,v) or le(v,u); assert A[u]&F<=A[v]&F or A[v]&F<=A[u]&F
print(dict(cnt))
