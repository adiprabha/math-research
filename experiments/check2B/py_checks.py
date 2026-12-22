import random, itertools, subprocess, math, sys
from fractions import Fraction as Fr
from collections import Counter, defaultdict
from functools import lru_cache
import networkx as nx
random.seed(7)
# ---------- literal arcs
def meet(I,J):
    (s,l),(t,m)=I,J
    return any(s+k<=t+m and t<=s+k+l for k in range(math.floor(t-s-l)-1, math.ceil(t+m-s)+2))
def sub(I,J):   # I subset of J (closed arcs, lengths <1; lifts of J are pairwise disjoint)
    (s,l),(t,m)=I,J
    return any(t<=s+k and s+k+l<=t+m for k in range(math.floor(t-s)-2, math.ceil(t+m-s)+3))
def inside(x,J): return meet((x,Fr(0)),J)
def dist(I,J):   # distance of closed arcs
    if meet(I,J): return Fr(0)
    (s,l),(t,m)=I,J
    return min((t-s-l)%1,(s-t-m)%1)
def proper(M): 
    return all(0<=M[v][1]<1 for v in M) and all(not sub(M[u],M[v]) for u in M for v in M if u!=v)
def graph(M): return {frozenset((u,v)) for u in M for v in M if u!=v and meet(M[u],M[v])}
def witness(I,J): # a point of I not in J (None if I subset J)
    c=[I[0],I[0]+I[1],J[0]+J[1]+(1-J[1])/2]+[J[0]+J[1]+(1-J[1])*Fr(1,1000),J[0]-(1-J[1])*Fr(1,1000)]
    c=[x for x in c if inside(x,I) and not inside(x,J)]
    if not c:
        assert sub(I,J) , (I,J)
        return None
    return max(c,key=lambda x:dist((x,Fr(0)),J))
def thicken(M,frac):
    b=[(1-l)/2 for s,l in M.values()]
    for u in M:
        for w in M:
            if u!=w:
                x=witness(M[u],M[w]); assert x is not None
                b.append(dist((x,Fr(0)),M[w]))
                if not meet(M[u],M[w]): b.append(dist(M[u],M[w])/2)
    d=min(b)*frac
    return d,{u:(s-d,l+2*d) for u,(s,l) in M.items()}
def twin(M,v,new,frac):
    d,Md=thicken(M,frac); assert proper(Md) and graph(Md)==graph(M),"thickening"
    s,L=Md[v]; b=[L,1-L]
    lim=[d]
    for u in M:
        if u!=v:
            b.append(dist((witness(Md[u],Md[v]),Fr(0)),Md[v])); b.append(dist((witness(Md[v],Md[u]),Fr(0)),Md[u]))
            if not meet(Md[u],Md[v]): b.append(dist(Md[u],Md[v]))
    e=min(min(b)*frac,d)
    N=dict(Md); N[new]=(s+e,L); return N
def randmodel(n,m):
    M={}
    for _ in range(60):
        if len(M)==n: break
        s=Fr(random.randrange(m),m); l=Fr(random.choice([0,0,1,1,2,3,random.randrange(m)]),m)
        T=dict(M); T[len(M)]=(s,l)
        if l<1 and proper(T): M=T
    return M
st=Counter()
for it in range(1500):
    M=randmodel(random.randint(1,7),random.randint(2,12)); g0=graph(M)
    st['models']+=1; st['with point arcs']+=any(l==0 for s,l in M.values())
    st['with single point contact']+=any((M[u][0]+M[u][1]-M[v][0])%1==0 for u in M for v in M if u!=v)
    st['two arcs covering circle']+=any(meet(M[u],M[v]) and not sub(M[u],M[v]) and M[u][1]+M[v][1]>=1 for u in M for v in M if u!=v)
    # eq (end): meeting arcs contain an end point of each other
    for u in M:
        for v in M:
            if u!=v and meet(M[u],M[v]): assert inside(M[u][0],M[v]) or inside(M[u][0]+M[u][1],M[v]); st['end-point remark pairs']+=1
    mu={v:random.choice([0,1,1,2,3]) for v in M}
    if it%10==0: mu={v:random.choice([0,1,6]) for v in M}
    if it%50==0: mu={v:0 for v in M}
    H={(v,1):M[v] for v in M if mu[v]}
    assert proper(H)
    for v in M:
        for i in range(2,mu[v]+1): H=twin(H,(v,1),(v,i),Fr(random.randint(1,9),10)); st['twin steps']+=1
    want={frozenset((x,y)) for x in H for y in H if x!=y and (x[0]==y[0] or frozenset((x[0],y[0])) in g0)}
    assert proper(H) and graph(H)==want and len(H)==sum(mu.values()), M
    st['blow-ups ok']+=1; st['max size']=max(st['max size'],len(H))
print('PCA blow-up construction',dict(st))
# ---------- symmetric functions: type vector -> e basis
def parts(n,m=None):
    m=n if m is None else m
    if n==0: yield (); return
    for k in range(min(n,m),0,-1):
        for r in parts(n-k,k): yield (k,)+r
@lru_cache(None)
def mcoef(lam,mu): # number of 0-1 matrices with row sums lam, col sums mu = [m_mu] e_lam
    if not lam: return int(all(x==0 for x in mu))
    r=0; k=lam[0]
    cnt=Counter(mu); vals=[v for v in cnt if v>0]
    def rec(i,left,cur,w):
        nonlocal r
        if i==len(vals):
            if left==0: r+=w*mcoef(lam[1:],tuple(sorted(cur,reverse=True)))
            return
        v=vals[i]
        for t in range(min(left,cnt[v])+1): rec(i+1,left-t,cur+[v-1]*t+[v]*(cnt[v]-t),w*math.comb(cnt[v],t))
    rec(0,k,[0]*cnt.get(0,0),1)
    return r
def conj(l): return tuple(sum(1 for x in l if x>i) for i in range(l[0])) if l else ()
def to_e(tv,n): # tv: partition->number of stable partitions
    m={l:tv.get(l,0)*math.prod(math.factorial(c) for c in Counter(l).values()) for l in parts(n)}
    out={}
    for l in sorted(parts(n),reverse=True): # lexicographically largest mu first: e_{conj mu} = m_mu + lower
        c=m[l]
        if c:
            lam=conj(l); out[lam]=c
            for nu in m:
                if nu<=l: m[nu]-=c*mcoef(lam,nu)
    assert not any(m.values()); return out
def types(E,V):
    tv=Counter(); V=list(V); adj={v:set() for v in V}
    for e in E: u,v=tuple(e); adj[u].add(v); adj[v].add(u)
    def rec(i,bl):
        if i==len(V): tv[tuple(sorted(map(len,bl),reverse=True))]+=1; return
        for b in bl:
            if not adj[V[i]]&b: b.add(V[i]); rec(i+1,bl); b.discard(V[i])
        bl.append({V[i]}); rec(i+1,bl); bl.pop()
    rec(0,[]); return tv
def Xe(E,V): return to_e(types(E,V),len(V))
def ed(s): return [tuple(x.split('-')) for x in s.split()]
# direct check of to_e: compare with colour enumeration polynomial
def poly_dir(E,V,N):
    V=list(V); ix={v:i for i,v in enumerate(V)}; P=Counter()
    for k in itertools.product(range(N),repeat=len(V)):
        if all(k[ix[a]]!=k[ix[b]] for a,b in E):
            m=[0]*N
            for c in k: m[c]+=1
            P[tuple(m)]+=1
    return +P
def pmul(p,q):
    r=Counter()
    for a,x in p.items():
        for b,y in q.items(): r[tuple(i+j for i,j in zip(a,b))]+=x*y
    return r
def ek(k,N): return Counter({tuple(int(i in S) for i in range(N)):1 for S in itertools.combinations(range(N),k)})
def e_poly(d,N):
    r=Counter()
    for l,c in d.items():
        p=Counter({(0,)*N:1})
        for k in l: p=pmul(p,ek(k,N))
        for a,x in p.items(): r[a]+=c*x
    return {a:x for a,x in r.items() if x}
k=0
for g in nx.graph_atlas_g()[1:]:
    n=len(g)
    if n>5: break
    N=min(n,4) if n==5 else n
    assert e_poly(Xe(g.edges,g.nodes),N)==dict(poly_dir(list(g.edges),g.nodes,N)); k+=1
print('e-expansion routine vs direct colouring polynomials: graphs',k,'ok')
# ---------- multiplicativity
at=[g for g in nx.graph_atlas_g()[1:] if len(g)<=4]; k=0
EX={i:Xe(g.edges,g.nodes) for i,g in enumerate(at)}
for i,j in itertools.combinations_with_replacement(range(len(at)),2):
    u=nx.disjoint_union(at[i],at[j]); pr=Counter()
    for a,x in EX[i].items():
        for b,y in EX[j].items(): pr[tuple(sorted(a+b,reverse=True))]+=x*y
    assert {a:x for a,x in pr.items() if x}==Xe(u.edges,u.nodes); k+=1
print('multiplicativity pairs',k,'ok')
# ---------- averaging proof steps 1-3 with literal colourings in N colours
N=5; tests=0; dtests=0
def msum(P,c,Q):
    for a,x in Q.items(): P[a]+=c*x
for g in nx.graph_atlas_g()[1:]:
    n=len(g)
    if n>5: break
    V=list(g); N=5 if n<=4 else 4
    for lab in itertools.product('ABU',repeat=n):
        A=[v for v in V if lab[v]=='A'];B=[v for v in V if lab[v]=='B'];U=[v for v in V if lab[v]=='U'];p,q=len(A),len(B)
        if p>q or p==0 or any(not g.has_edge(x,y) for S in(A,B) for x,y in itertools.combinations(S,2)): continue
        if any(len({g.has_edge(u,x) for x in S})>1 for u in U for S in (A,B)): continue
        cA=[u for u in U if g.has_edge(u,A[0])];cB=[u for u in U if g.has_edge(u,B[0])]
        Phi=[Counter() for _ in range(p+1)]
        for rho in itertools.product(range(N),repeat=len(U)):
            r=dict(zip(U,rho))
            if any(r[x]==r[y] for x,y in itertools.combinations(U,2) if g.has_edge(x,y)): continue
            for S in itertools.combinations(range(N),p):
                if any(r[u] in S for u in cA): continue
                for T in itertools.combinations(range(N),q):
                    if any(r[u] in T for u in cB): continue
                    m=[0]*N
                    for c in list(rho)+list(S)+list(T): m[c]+=1
                    Phi[len(set(S)&set(T))][tuple(m)]+=1
        for j in range(p+1):
            f=math.factorial(j)*math.factorial(p-j)*math.factorial(q-j)
            for a in Phi[j]: Phi[j][a]*=f
        AB=[(a,b) for a in A for b in B]
        base=[e for e in g.edges if not (lab[e[0]]+lab[e[1]] in('AB','BA'))]
        def mj(D):
            r=[0]*(p+1)
            for k_ in range(p+1):
                r[k_]=sum(1 for M in itertools.combinations(D,k_) if len({x for x,_ in M})==k_==len({y for _,y in M}))
            return r
        for bits in range(1<<len(AB)):
            D=[x for i,x in enumerate(AB) if bits>>i&1]; mm=mj(D)
            P=Counter()
            for j in range(p+1): msum(P,mm[j],Phi[j])
            assert {a:x for a,x in P.items() if x}==dict(poly_dir(base+[x for x in AB if x not in D],V,N)); dtests+=1
            w=Counter(sum((A[i],b) in D for i,b in enumerate(ph)) for ph in itertools.permutations(B,p)); tot=math.perm(q,p)
            for j in range(p+1):
                assert Fr(sum(w[k_]*math.comb(k_,j)*math.perm(q,j) for k_ in range(p+1)),tot)==mm[j]
        for k_ in range(p+1): assert mj([(a,b) for a in A[:k_] for b in B])==[math.comb(k_,j)*math.perm(q,j) for j in range(p+1)]
        tests+=1
print('averaging Steps 1,2,3 literal: settings',tests,'(setting,D\') pairs',dtests,'ok')
# ---------- examples
def claw(g): return any(not any(g.has_edge(a,b) for a,b in itertools.combinations(T,2)) for v in g for T in itertools.combinations(g[v],3))
netg=nx.Graph(ed('p-q q-r r-p p-x q-y r-z'))
def hasind(g,h): return nx.algorithms.isomorphism.GraphMatcher(g,h).subgraph_is_isomorphic()
def alpha(g): return max(len(c) for c in nx.find_cliques(nx.complement(g)))
pcas={}
def ispca(g):
    n=len(g)
    if n not in pcas: pcas[n]={l.strip() for l in open(f'pca_{n}.g6')}
    r=subprocess.run(['./canon'],input=nx.to_graph6_bytes(nx.convert_node_labels_to_integers(g),header=False),capture_output=True).stdout.decode().strip()
    return r in pcas[n]
C4=nx.cycle_graph(4)
def crossing_hom(g):
    V=list(g)
    for lab in itertools.product('ABU',repeat=len(V)):
        A=[v for v,l in zip(V,lab) if l=='A'];B=[v for v,l in zip(V,lab) if l=='B'];U=[v for v,l in zip(V,lab) if l=='U']
        if len(A)<2 or len(B)<2 or any(not g.has_edge(x,y) for S in(A,B) for x,y in itertools.combinations(S,2)): continue
        if any(len({g.has_edge(u,x) for x in S})>1 for u in U for S in(A,B)): continue
        if any(g.has_edge(a,b) and g.has_edge(c,d) and not g.has_edge(a,d) and not g.has_edge(c,b) for a in A for c in A for b in B for d in B): return True
    return False
def report(name,g,X=True):
    r=dict(n=len(g),m=g.number_of_edges(),connected=nx.is_connected(g),claw=claw(g),net=hasind(g,netg),alpha=alpha(g),C4=hasind(g,C4))
    if len(g)<=8: r['crossing_hom_pair']=crossing_hom(g)
    if len(g)<=11: r['PCA']=ispca(g)
    if X: x=Xe(g.edges,g.nodes); r['negative e-coeffs']={k:v for k,v in x.items() if v<0}
    print(name,r)
report('K_{1,4}',nx.star_graph(4))
report('net',netg)
ext=nx.Graph(ed('p-q p-r q-r p-x q-y r-z x-v')); report('extended net',ext)
H=nx.Graph([(f'w{i}',f'w{(i+1)%5}') for i in range(5)]+[('h',f'w{i}') for i in range(5)]+[('x','w0'),('x','w1')]); report('H',H)
print(' H degrees',dict(H.degree))
report('2H',nx.disjoint_union(H,H),X=False)
for nm,s in [('EUZw','EUZw'),('F?bAO','F?bAO'),('F?qbW','F?qbW'),('FEhbo','FEhbo'),('G?qabW','G?qabW'),('F?qkw','F?qkw')]:
    g=nx.from_graph6_bytes(s.encode()); report('witness '+s+' '+str(sorted(g.edges)),g)
# net example: contributions by F
E=list(ext.edges); con=Counter()
for r in range(len(E)+1):
    for F in itertools.combinations(E,r):
        g=nx.Graph(); g.add_nodes_from(ext); g.add_edges_from(F); t=tuple(sorted(map(len,nx.connected_components(g))))
        if t in((7,),(3,4)): con[(t,len(F))]+=1
print(' F contributions',dict(con),'value',sum((-1)**f*c*(-7 if t==(7,) else 3*-4) for (t,f),c in con.items()))
# ---------- e-positivity of the family
def dump(f):
    neg=0;k=0;
    for l in subprocess.run(['./dump'],stdin=open(f),capture_output=True).stdout.decode().splitlines():
        a=l.split();n=ord(a[0][0])-63;tv={}
        for x in a[1:]:
            c,v=x.split(':');c=int(c,16);t=[]
            for i in range(16):
                t+= [i+1]*((c>>(4*i))&15)
            tv[tuple(sorted(t,reverse=True))]=int(v)
        x=to_e(tv,n);k+=1;neg+=any(v<0 for v in x.values())
        if neg==1 and any(v<0 for v in x.values()): print('  negative',a[0])
    print('e-positivity',f,'graphs',k,'non-e-positive',neg)
for n in (7,8,9,10): dump(f'fam{n}a4.g6')
for n in range(1,11): dump(f'pca_{n}.g6')
