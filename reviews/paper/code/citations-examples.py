import networkx as nx, itertools as I
from networkx.algorithms.isomorphism import GraphMatcher as GM
from fractions import Fraction as Fr
from collections import Counter
from math import factorial
claw=nx.star_graph(3); net=nx.Graph([(0,1),(1,2),(0,2),(0,3),(1,4),(2,5)])
paw=nx.Graph([(0,1),(1,2),(0,2),(0,3)]); copaw=nx.complement(paw)
S3m=nx.Graph(['ad','ae','be','bf','cd','cf','de','df'])
has=lambda G,H:GM(G,H).subgraph_is_isomorphic()
def alpha(G):
    C=nx.complement(G); return max(len(c) for c in nx.find_cliques(C))
def c4s(G):
    r=[]
    for q in I.combinations(G,4):
        H=G.subgraph(q)
        if H.number_of_edges()==4 and all(d==2 for _,d in H.degree()): r.append(q)
    return r
dom=lambda G,S:all(v in S or any(u in S for u in G[v]) for v in G)
def orient(edges,cons):
    pass
def transorient(G): # comparability test by implication classes
    E=list(G.edges()); seen={}
    for e in E:
        if e in seen or e[::-1] in seen: continue
        st=[e]; cl={e}
        while st:
            a,b=st.pop()
            for c in G[a]:
                if c!=b and not G.has_edge(b,c) and (a,c) not in cl: cl.add((a,c)); st.append((a,c))
            for c in G[b]:
                if c!=a and not G.has_edge(a,c) and (c,b) not in cl: cl.add((c,b)); st.append((c,b))
        if any((y,x) in cl for x,y in cl): return False
        for x in cl: seen[x]=1
    return True
def pca(G): # round-type test: Skrien: connected PCA iff orientable as local tournament: 2-SAT parity constraints
    # x->y, x->z => y~z ; y->x, z->x => y~z. So nonadjacent y,z in N(x): exactly one of xy, xz is out.
    F=nx.Graph(); F.add_nodes_from((a,b) for e in G.edges() for (a,b) in (e,e[::-1]))
    # var o(a,b)=1 iff a->b; o(a,b)!=o(b,a); nonadj y,z: o(x,y)!=o(x,z)
    for a,b in G.edges(): F.add_edge((a,b),(b,a))
    for x in G:
        for y,z in I.combinations(G[x],2):
            if not G.has_edge(y,z): F.add_edge((x,y),(x,z))
    return nx.is_bipartite(F)
def dompair(G,a,b): return all(dom(G,set(p)) for p in nx.all_simple_paths(G,a,b) if G.subgraph(p).number_of_edges()==len(p)-1)
def XGe(G): # e-expansion via stable partitions -> monomial, then triangular solve
    V=list(G); n=len(V); cnt=Counter()
    def rec(i,bl):
        if i==n: cnt[tuple(sorted(map(len,bl),reverse=True))]+=1; return
        v=V[i]
        for b in bl:
            if not any(G.has_edge(v,u) for u in b): b.append(v); rec(i+1,bl); b.pop()
        bl.append([v]); rec(i+1,bl); bl.pop()
    rec(0,[])
    m={}
    for l,c in cnt.items():
        k=c
        for x in Counter(l).values(): k*=factorial(x)
        m[l]=k
    # coefficient of x^mu in e_lam = number of 0-1 matrices
    from functools import lru_cache
    @lru_cache(None)
    def M(lam,mu):
        if not lam: return int(all(x==0 for x in mu))
        s=0
        for S in I.combinations(range(len(mu)),lam[0]):
            if all(mu[i]>0 for i in S):
                nu=tuple(sorted((x-(i in S) for i,x in enumerate(mu)),reverse=True)); s+=M(lam[1:],nu)
        return s
    def parts(n,k):
        if n==0: yield (); return
        for a in range(min(n,k),0,-1):
            for r in parts(n-a,a): yield (a,)+r
    conj=lambda l:tuple(sum(1 for x in l if x>i) for i in range(l[0]))
    P=list(parts(n,n)) # lexicographically decreasing
    res={}
    m={k:Fr(v) for k,v in m.items()}
    for mu in P:
        c=m.get(mu,0)
        if c:
            l=conj(mu); res[l]=c
            for nu in P:
                t=M(l,nu)
                if t: m[nu]=m.get(nu,0)-c*t
    assert all(v==0 for v in m.values())
    return {k:int(v) for k,v in res.items()}
def rep(n,G,exp=False):
    cs=c4s(G)
    print(n,'n',len(G),'m',G.size(),'conn',nx.is_connected(G),'claw',has(G,claw),'net',has(G,net),'alpha',alpha(G),'C4s',len(cs),'allDom',all(dom(G,set(c)) for c in cs),'PCA',[pca(G.subgraph(c)) for c in nx.connected_components(G)],'incomp',transorient(nx.complement(G)))
    if exp:
        x=XGe(G); print('   neg',{k:v for k,v in x.items() if v<0}, x if len(x)<12 else '')
F=nx.Graph([('U','u'),('u','a1'),('u','a2'),('a1','a2'),('a1','b1'),('a2','b2'),('b1','b2'),('b1','v'),('b2','v'),('v','W')])
rep('claw',claw,1);rep('net',net,1);print('net has paw',has(net,paw),'copaw',has(net,copaw))
rep('C7',nx.cycle_graph(7));rep('P7',nx.path_graph(7));rep('P5',nx.path_graph(5),1)
rep('F',F,1);print('F dompair U,W',dompair(F,'U','W'),'U nbrs in C4',set(F['U'])&{'a1','a2','b1','b2'},'P7 ends',dompair(nx.path_graph(7),0,6),'dom pairs of F',[(a,b) for a,b in I.combinations(F,2) if dompair(F,a,b)])
print('F c44',XGe(F)[(4,4)],'net free check')
def hom(G,A,B): return all((len(set(G[v])&A) in(0,len(A))) and (len(set(G[v])&B) in (0,len(B))) for v in G if v not in A|B)
print('F hom',hom(F,{'a1','a2'},{'b1','b2'}))
G0=F.copy();G0.add_edges_from([('a1','b2'),('a2','b1')]);G2=F.copy();G2.remove_edges_from([('a1','b1'),('a2','b2')])
x,y,z=XGe(F),XGe(G0),XGe(G2)
print('avg',all(2*x.get(k,0)==y.get(k,0)+z.get(k,0) for k in set(x)|set(y)|set(z)),y.get((4,4)),z.get((4,4)),'conn G2',nx.is_connected(G2),'alpha G0',alpha(G0))
D=F.copy();D.remove_node('b2');rep('F-b2',D)
K=F.copy();K.add_edges_from([('a3',t) for t in('u','a1','a2','b1')]);rep('F+a3',K)
A,B={'a1','a2'},{'b1','b2'}
print('semi',all(A<=set(K[v]) or B<=set(K[v]) or not set(K[v])&(A|B) for v in K if v not in A|B),'hom',hom(K,A,B))
H=nx.cycle_graph(5);H.add_edges_from([('h',i) for i in range(5)]+[('x',0),('x',1)]);rep('H',H,1);print('H has C5',has(H,nx.cycle_graph(5)))
# type II smallest, S3^- in it
T=nx.cycle_graph(4)
for i in range(4): T.add_edges_from([('e%d'%i,i),('e%d'%i,(i+1)%4)])
rep('C4+4',T); print('C+e0+e1 = S3-',nx.is_isomorphic(T.subgraph([0,1,2,3,'e0','e1']),S3m))
def crossing(G):
    V=list(G);cl=[set(c) for r in range(2,len(V)+1) for c in I.combinations(V,r) if all(G.has_edge(a,b) for a,b in I.combinations(c,2))]
    return any(not a&b and hom(G,a,b) and c4s(G.subgraph(a|b)) for a in cl for b in cl)
print('crossing pair: F',crossing(F),'F+a3',crossing(K),'C4+4',crossing(T),'H',crossing(H))
rep('K14',nx.star_graph(4),1)
N=net.copy();N.add_edge(3,6);rep('net+',N,1)
for s in ['K?`CRAWWUXIM','K?`CR@`bAbRB']:
    g=nx.from_graph6_bytes(s.encode()); rep(s,g); print('nets',sum(1 for c in I.combinations(g,6) if g.subgraph(c).size()==6 and nx.is_isomorphic(g.subgraph(c),net)))
# generalized pyramids: K_{r+s+t} plus a,b,c each complete to two parts
def GP(p):
    g=nx.complete_graph(sum(p));P=[];k=0
    for q in p:P.append(range(k,k+q));k+=q
    for i in range(3): g.add_edges_from(('t%d'%i,v) for j in range(3) if j!=i for v in P[j])
    return g
print('GP claw/net',[(p,has(GP(p),claw),has(GP(p),net)) for p in [(1,1,1),(2,1,1),(2,2,2),(3,2,2)]])
# LLWY: tadpole/lariat twins
def tw(g,v):
    h=g.copy();h.add_edges_from([('T',v)]+[('T',u) for u in g[v]]);return h
for h in range(3,6):
  for l in range(1,4):
    g=nx.cycle_graph(h);nx.add_path(g,[0]+['p%d'%i for i in range(l)])
    if any(v<0 for v in XGe(g).values()): print('tadpole neg?',h,l);continue
    for v in g:
      t=tw(g,v)
      if any(c<0 for c in XGe(t).values()): print('twin of tadpole',h,l,'at',v,'not e-pos; claw',has(t,claw),'net',has(t,net))
