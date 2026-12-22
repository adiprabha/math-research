import sys; sys.path.insert(0,'.')
from heap import S
from itertools import combinations, permutations, product
def circ(n,k): return n,[(i,(i+j)%n) for i in range(n) for j in range(1,k+1)]
def path(n,k=1): return n,[(i,i+j) for i in range(n) for j in range(1,k+1) if i+j<n]
def okgraph(s):
    n=s.n;a=s.adj
    for q in combinations(range(n),4):
        if all(s.B(*p) for p in combinations(q,2)): return 'alpha'
    for t in s.trip:
        for c in range(n):
            if c not in t and all(a[c][x] for x in t): return 'claw'
    for t in s.trip:
        x,y,z=t; rest=[v for v in range(n) if v not in t]
        X=[v for v in rest if a[v][x] and not a[v][y] and not a[v][z]]
        Y=[v for v in rest if a[v][y] and not a[v][x] and not a[v][z]]
        Z=[v for v in rest if a[v][z] and not a[v][y] and not a[v][x]]
        for p in product(X,Y,Z):
            if a[p[0]][p[1]] and a[p[1]][p[2]] and a[p[0]][p[2]]: return 'net'
    return None
def order_heap(s,seq): # heap built by stacking pieces bottom to top
    H=(frozenset(),frozenset())
    for g in seq: H=s.put(H,g)
    return H
def blow(H,types):
    n=len(types); h=[[False]*H[0] for _ in range(H[0])]
    for u,v in H[1]: h[u][v]=h[v][u]=True
    return n,[(i,j) for i,j in combinations(range(n),2) if types[i]==types[j] or h[types[i]][types[j]]]
def reach(s,M,D,db,dd,base):
    """is (M,D) reachable by valid moves from a base? returns triples list"""
    if base(M,D): return []
    if len(s.sinks(*M))>1 or len(s.sinks(*D))>1 or not M[0] or not D[0]: return None
    for e,v in s.peel(M,D):
        M2=(M[0]-{e},frozenset(x for x in M[1] if e not in x)); D2=(D[0]-{v},frozenset(x for x in D[1] if v not in x))
        if (M2[0] and len(s.sinks(*M2))!=1) or (D2[0] and len(s.sinks(*D2))!=1): continue
        r=reach(s,M2,D2,db,dd,base)
        if r is not None: return r+[(e,v)]
    return None
HS={'C7':circ(7,1),'P6':path(6),'C6':circ(6,1),'P5':path(5),'C10^2':circ(10,2),'C11^2':circ(11,2),'P8^2':path(8,2)}
for name,H in HS.items():
    sH=S(*H); print(name,okgraph(sH),'big',len(sH.big))
    if okgraph(sH): continue
    n=H[0]; adj=lambda a,b: a==b or sH.adj[a][b]
    trs=[tuple(t) for t in sH.trip]
    P=[tuple(sorted(p)) for p in sH.pairs]
    tr=lambda a,b,c: not(adj(a,b) or adj(a,c) or adj(b,c))
    com=lambda e,f: any(tr(x,*f) for x in e) or any(tr(x,*e) for x in f)
    ev=[((t[i],t[j]),t[3-i-j]) for t in trs for i,j in ((0,1),(0,2),(1,2))]
    found13=foundbig=None
    for c in product(ev,repeat=3):
        es=[x[0] for x in c]; vs=[x[1] for x in c]
        if not tr(*vs) or not all(com(a,b) for a,b in combinations(es,2)): continue
        for a,b in product(range(n),repeat=2):
            if not adj(a,b): continue
            tyD=[a,b]+vs
            # D heap stacked a, b, v1,v2,v3 ; check single sink a
            if not all(adj(v,a) or adj(v,b) for v in vs): continue
            if foundbig is None:
              for B in {x[1] for x in sH.big}:
                ty=list(sorted(B))+[z for e in es for z in e]+tyD
                s=S(*blow(H,ty)) ; assert okgraph(s) is None
                big=[g for g in s.big if g[1]==frozenset(range(6))][0]
                M=order_heap(s,[big]+[frozenset((6+2*i,7+2*i)) for i in range(3)]); D=order_heap(s,list(range(12,17)))
                if len(s.sinks(*M))==1 and len(s.sinks(*D))==1 and len(s.peel(M,D))==3:
                    foundbig=(ty,len(M[0])-1); print('  good state, 3 peelable pairs, M has only',foundbig[1],'pairs + 1 big piece; n=17; types',ty); break
            if found13 is None:
              for g in P:
                if any(com(g,e) for e in es): continue
                ty=list(g)+[z for e in es for z in e]+tyD
                s=S(*blow(H,ty)); assert okgraph(s) is None
                M=order_heap(s,[frozenset((2*i,2*i+1)) for i in range(4)]); D=order_heap(s,list(range(8,13)))
                if len(s.sinks(*M))==1 and len(s.sinks(*D))==1 and len(s.peel(M,D))==3:
                    r=reach(s,M,D,4,5,lambda M,D: not M[0] and len(D[0])==1)
                    if r: found13=(ty,r); print('  n=13 (4,5) attained on a path; types',ty,'moves',[(sorted(e),v) for e,v in r],'edges',len(blow(H,ty)[1])); 
                    ty2=ty+list(trs[0]); s2=S(*blow(H,ty2)); 
                    if r: print('  n=16 graph ok',okgraph(s2) is None,'extra triple',frozenset((13,14,15)) in s2.T); break
        if found13 and foundbig: break
