"""Check Claims 3 and 4 (13- and 16-vertex witnesses) from the paper's definitions. Exact arithmetic."""
from itertools import combinations, permutations
from fractions import Fraction as F
from math import prod

def make(names):
    lab={v:int(v.rstrip("ab'")) for v in names}
    def adj(u,v):
        if u==v: return False
        k=abs(lab[u]-lab[v]); return min(k,11-k)<=2
    return adj

def stable(adj,S): return all(not adj(x,y) for x,y in combinations(S,2))
def report_class(V,adj):
    nb={v:[w for w in V if adj(v,w)] for v in V}
    claws=sum(stable(adj,t) for c in V for t in combinations(nb[c],3))
    nets=0
    for a,b,c in combinations(V,3):
        if adj(a,b) and adj(b,c) and adj(a,c):
            pa,pb,pc=([x for x in nb[p] if x not in (q,r) and not adj(x,q) and not adj(x,r)]
                      for p,q,r in((a,b,c),(b,a,c),(c,a,b)))
            nets+=sum(stable(adj,(x,y,z)) for x in pa for y in pb for z in pc)
    # brute-force second net test on 6-subsets by degree sequence (net = triangle + 3 pendants;
    # 6 vertices, 6 edges, degrees 3,3,3,1,1,1 with the three degree-3 vertices mutually adjacent)
    nets2=0
    for S in combinations(V,6):
        d={v:sum(adj(v,w) for w in S) for v in S}
        if sorted(d.values())==[1,1,1,3,3,3]:
            t=[v for v in S if d[v]==3]
            if all(adj(x,y) for x,y in combinations(t,2)): nets2+=1
    alpha=max(k for k in range(1,6) if any(stable(adj,S) for S in combinations(V,k)))
    print(f"  |V|={len(V)} claws={claws} nets={nets} nets(second test)={nets2} alpha={alpha}")
    assert claws==nets==nets2==0 and alpha==3

class Heap:
    """pieces: frozenset; arrows: frozenset of (above,below)."""
    def __init__(s,noncomm,pieces=frozenset(),arrows=frozenset()):
        s.nc=noncomm; s.p=frozenset(pieces); s.a=frozenset(arrows)
    def put(s,g):
        assert g not in s.p
        return Heap(s.nc,s.p|{g},s.a|{(g,h) for h in s.p if s.nc(g,h)})
    def remove(s,g):
        assert g in s.sources()
        return Heap(s.nc,s.p-{g},{x for x in s.a if g not in x})
    def sources(s): return {g for g in s.p if all(y!=g for _,y in s.a)}
    def sinks(s): return {g for g in s.p if all(x!=g for x,_ in s.a)}
    def good(s): return not s.p or len(s.sinks())==1
    def key(s): return (s.p,s.a)

def noncomm_pairs(adj):
    def nc(e,f):
        if e==f: return False
        if e&f: return True
        return not any(stable(adj,t) for t in combinations(e|f,3))
    return nc
def peel(adj,M,D):
    return [(e,v) for e in M.sources() for v in D.sources() if stable(adj,tuple(e)+(v,))]
def supp(M,D): return set().union(*M.p)|set(D.p)
def valid(M,D,e,u):
    return (not D.p or any(D.nc(u,x) for x in D.p)) and (not M.p or any(M.nc(e,g) for g in M.p))
def step(adj,M,D,T,u):
    T=frozenset(T); assert u in T and len(T)==3 and stable(adj,T) and not T&supp(M,D)
    e=T-{u}; ok=valid(M,D,e,u)
    return M.put(e),D.put(u),ok

S=lambda e:"{"+",".join(sorted(e))+"}"
V13="0 1 2 3a 3b 4 5 6 7 8 9a 9b 10".split()
V16=V13+["2'","7'","10'"]
moves=[(("2","10"),"7"),(("0","8"),"3a"),(("3b","9a"),"6"),(("1","4"),"9b")]

def run(adj,order,verbose=False):
    M=Heap(noncomm_pairs(adj)); D=Heap(adj).put("5"); ks=[]
    assert M.good() and D.good()
    for i in order:
        e,u=moves[i]; M,D,ok=step(adj,M,D,set(e)|{u},u)
        P=peel(adj,M,D); ks.append(len(P))
        assert ok and M.good() and D.good()
        if verbose: print(f"  move {i+1}: {S(e)} | {u}: valid={ok} good=True peelable={len(P)} weight={F(1,len(P))}",
             "pairs:"," ".join(f"({S(a)},{b})" for a,b in sorted(P,key=lambda q:q[1])),"sinks:",S(next(iter(M.sinks()))),next(iter(D.sinks())))
    return M,D,ks

for name,V in(("13-vertex graph",V13),("16-vertex graph",V16)):
    adj=make(V); print(name); report_class(V,adj)
    M,D,ks=run(adj,(0,1,2,3),True)
    assert ks==[1,1,2,3]
    print("  support of state =",len(supp(M,D)),"vertices; deg M =",len(M.p),"deg D =",len(D.p), "support==V:",supp(M,D)==set(V))

adj=make(V13); M,D,_=run(adj,(0,1,2,3)); nc=M.nc
last=[frozenset(m[0]) for m in moves[1:]]; partners=[m[1] for m in moves[1:]]
print("last three pairs commute mutually:",all(not nc(a,b) for a,b in combinations(last,2)))
print("each fails to commute with {2,10}:",[nc(a,frozenset(("2","10"))) for a in last])
print("partners pairwise nonadjacent:",stable(adj,partners)," neighbours of each in {5,7}:",{u:[x for x in("5","7") if adj(u,x)] for u in partners})
tot=F(0)
for o in permutations((1,2,3)):
    M2,D2,ks=run(adj,(0,)+o); w=prod(F(1,k) for k in ks); tot+=w
    print("order",[i+1 for i in (0,)+o],"counts",ks,"weight",w,"same target:",M2.key()==M.key() and D2.key()==D.key())
print("sum of the six weights:",tot)

# all paths, from all starts, that end at this target: go backwards through peelable pairs
paths=[]
def back(Mc,Dc,seq,w,m):
    if m==0:
        if not Mc.p and len(Dc.p)==1: paths.append((seq,w))
        return
    P=peel(adj,Mc,Dc)
    for e,v in P:
        A,B=Mc.remove(e),Dc.remove(v)
        if A.good() and B.good() and valid(A,B,e,v): back(A,B,((e,v),)+seq,w/len(P),m-1)
back(M,D,(),F(1),4)
print("all paths into this target:",len(paths),"total incoming weight",sum(w for _,w in paths))

# p=3 state that is not good, on 9 vertices: only the last three moves
M0=Heap(nc); D0=Heap(adj)
for e,u in moves[1:]: M0=M0.put(frozenset(e)); D0=D0.put(u)
print("last three moves alone: support",len(supp(M0,D0)),"peelable",len(peel(adj,M0,D0)),"sinks of M,D",len(M0.sinks()),len(D0.sinks()),"(not good)")

adj=make(V16); M,D,_=run(adj,(0,1,2,3)); T=("2'","7'","10'"); print("16-vertex graph, fifth triple",S(T),"stable:",stable(adj,T),"disjoint:",not set(T)&supp(M,D),"p before =",len(peel(adj,M,D)))
s=F(0)
for u in T:
    M2,D2,ok=step(adj,M,D,T,u); k=len(peel(adj,M2,D2)); s+=F(1,k) if ok else 0
    print(f"  u={u}: valid={ok} k(u)={k} good={M2.good() and D2.good()} support==V: {supp(M2,D2)==set(V16)} deg M,D = {len(M2.p)},{len(D2.p)}; surviving old pairs:",[S(e)+"|"+v for e,v in peel(adj,M2,D2) if v!=u])
print("  local sum =",s)
