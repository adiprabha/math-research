import itertools as I, networkx as nx, subprocess
from fractions import Fraction as F
from collections import Counter
from math import factorial
def parts(n,m=None):
    if m is None:m=n
    if n==0: yield ();return
    for k in range(min(n,m),0,-1):
        for r in parts(n-k,k): yield (k,)+r
def stable(G,S): return not any(G.has_edge(a,b) for a,b in I.combinations(S,2))
def mono(G):
    # coefficient of m_mu in X_G = coefficient of x^mu: colourings with colour i used mu_i times
    V=list(G); out={}
    from functools import lru_cache
    def cnt(rest,mu):
        if not mu: return 1
        return sum(cnt(tuple(v for v in rest if v not in S),mu[1:]) for S in I.combinations(rest,mu[0]) if stable(G,S))
    return {mu:cnt(tuple(V),mu) for mu in parts(len(V))}
from functools import lru_cache
@lru_cache(None)
def M01(lam,mu):
    # coefficient of x^mu in e_lam : 0-1 matrices rows lam cols mu
    if not lam: return int(all(x==0 for x in mu))
    t=0
    for S in I.combinations(range(len(mu)),lam[0]):
        if all(mu[i]>0 for i in S):
            t+=M01(lam[1:],tuple(sorted((x-(i in S) for i,x in enumerate(mu)),reverse=True)))
    return t
def conj(l): return tuple(sum(1 for x in l if x>i) for i in range(l[0])) if l else ()
def eexp(G):
    X=mono(G); n=len(G); c={}
    # e_lam = m_{lam'} + lower ; process mu in decreasing lex order
    for mu in sorted(X,reverse=True):
        lam=conj(mu); v=X[mu]
        if v:
            c[lam]=v
            for nu in X: X[nu]-=v*M01(lam,nu)
    assert all(v==0 for v in X.values()); return c
claw=nx.star_graph(3); net=nx.Graph([(0,1),(1,2),(0,2),(0,3),(1,4),(2,5)])
def ind(G,H): return nx.algorithms.isomorphism.GraphMatcher(G,H).subgraph_is_isomorphic()
def alpha(G): return max((k for k in range(len(G)+1) for S in I.combinations(G,k) if stable(G,S)),default=0)
def ok(G): return not ind(G,claw) and not ind(G,net)
def acyc(nodes,edges):
    r=[]
    for bits in I.product((0,1),repeat=len(edges)):
        o=[(a,b) if x else (b,a) for x,(a,b) in zip(bits,edges)]
        D=nx.DiGraph();D.add_nodes_from(nodes);D.add_edges_from(o)
        if nx.is_directed_acyclic_graph(D): r.append(D)
    return r
if __name__=="__main__":
    print("claw",eexp(claw));print("net",eexp(net))
    P5=nx.path_graph(range(1,6));print("P5",eexp(P5))
    tr=[S for S in I.combinations(P5,3) if stable(P5,S)];print("triples",tr)
    com=lambda e,f:any(stable(P5,S) for S in I.combinations(tuple(e)+tuple(f),3))
    tot=0
    for v in P5:
        R=[x for x in P5 if x!=v];seen=[]
        for e in I.combinations(R,2):
            f=tuple(x for x in R if x not in e)
            if e<f and stable(P5,e) and stable(P5,f): seen.append((e,f,'commute' if com(e,f) else 'nc')); tot+=0 if com(e,f) else 2
        print(" v",v,seen)
    print("E",tot,"splits",[(u,not com(tuple(x for x in tr[0] if x!=u),(2,4))) for u in tr[0]])
    F8=nx.Graph([("u'",'u'),('u','a1'),('u','a2'),('a1','a2'),('a1','b1'),('a2','b2'),('b1','b2'),('b1','v'),('b2','v'),('v',"v'")])
    G0=F8.copy();G0.add_edges_from([('a1','b2'),('a2','b1')]);G2=F8.copy();G2.remove_edges_from([('a1','b1'),('a2','b2')])
    ex=[eexp(g) for g in(F8,G0,G2)]
    print("F8",ok(F8),nx.is_connected(F8),[alpha(g) for g in(F8,G0,G2)],[nx.is_connected(g) for g in(F8,G0,G2)],[e.get((4,4),0) for e in ex])
    print(" avg all coeffs",all(2*ex[0].get(l,0)==ex[1].get(l,0)+ex[2].get(l,0) for l in parts(8)))
    H7=F8.subgraph(set(F8)-{'b2'}).copy();print(" G-b2",len(H7),nx.is_connected(H7),alpha(H7))
    def blow(G,mu):
        B=nx.Graph();V=[(v,i) for v in G for i in range(mu[v])];B.add_nodes_from(V)
        B.add_edges_from((x,y) for x,y in I.combinations(V,2) if x[0]==y[0] or G.has_edge(x[0],y[0]));return B
    m={v:1 for v in H7}
    print(" blowups",nx.is_isomorphic(G0,blow(H7,{**m,'a1':2,'a2':0,'b1':2})),nx.is_isomorphic(G2,blow(H7,{**m,'a1':0,'a2':2,'b1':2})))
    K14=nx.star_graph(4);print("K14",eexp(K14).get((2,2,1)))
    N7=net.copy();N7.add_edge(3,6);print("net+",eexp(N7).get((4,3)),alpha(N7),ind(N7,claw))
    H=nx.cycle_graph(5);H.add_edges_from([('h',i) for i in range(5)]+[('x',0),('x',1)])
    c4=nx.cycle_graph(4);print("H",len(H),H.number_of_edges(),ok(H),alpha(H),"C4",ind(H,c4),"epos",min(eexp(H).values()),"C5",ind(H,nx.cycle_graph(5)))
    print("C7",ok(nx.cycle_graph(7)),alpha(nx.cycle_graph(7)))
    E4=nx.empty_graph(4);print("4K1",eexp(E4))
    # crossing homogeneous pair in H?
    def chp(G):
        V=list(G);cl=[set(c) for k in range(2,len(V)) for c in I.combinations(V,k) if all(G.has_edge(a,b) for a,b in I.combinations(c,2))]
        for A in cl:
            for B in cl:
                if A&B: continue
                if any(len(set(G[u])&A) not in(0,len(A)) or len(set(G[u])&B) not in(0,len(B)) for u in set(V)-A-B): continue
                if any(G.has_edge(a,b) and G.has_edge(c,d) and not G.has_edge(a,d) and not G.has_edge(c,b) for a in A for c in A for b in B for d in B): return A,B
    print("chp H",chp(H),"F8",chp(F8))
    K9=F8.copy();K9.add_edges_from([('a3',x) for x in('u','a1','a2','b1')]);print("F+a3 ok",ok(K9),alpha(K9),nx.is_connected(K9))
