"""Independent finite checks of the submitted alpha <= 3 argument.

Run with Python 3.10+ and pynauty (tested on Python 3.12, pynauty 2.8.8.1).
python fhm_audit.py 8       # exhaustive up to order 8
python fhm_audit.py 9       # include order 9
python fhm_audit.py --side  # separate check of (n-2,2), also requires networkx
The optional second argument limits the exhaustive path check (default 9).
The third selects a process count (default 4). The local tests and the
25-vertex stress test run independently of these limits.
Assertions must be enabled. No input graphs, random sampling, or floating point.
Vertices are one-bit masks throughout. G[v] is the mask of neighbours of v.
"""
import sys
from collections import Counter, defaultdict
from fractions import Fraction
from functools import cache
from itertools import combinations, permutations, product
from math import factorial, prod
import pynauty

def bits(S):
    while S:
        v = S & -S
        yield v
        S ^= v

def graph(n, edges):
    G = {1 << i:0 for i in range(n)}
    for i,j in edges:
        G[1<<i] |= 1<<j
        G[1<<j] |= 1<<i
    return G

def qualifies(G):
    # Every stable set of size 4, claw or net has a stable triple.
    V = sum(G)
    for x,y,z in combinations(G,3):
        if G[x] & (y|z) or G[y] & z:
            continue
        if (G[x] | G[y] | G[z] | x | y | z) != V: return False
        if G[x] & G[y] & G[z]: return False
        # A net with leaves x,y,z has one private neighbour of each
        # in the core, all mutually adjacent.
        A = G[x] & ~(G[y]|G[z])
        B = G[y] & ~(G[x]|G[z])
        C = G[z] & ~(G[x]|G[y])
        for a in bits(A):
            for b in bits(B & G[a]):
                if G[a] & G[b] & C: return False
    return True

def augment(previous,n):
    found = {}
    v = 1<<(n-1)
    for parent in previous:
        for neighbours in range(v):
            G = parent.copy()
            G[v] = neighbours
            for u in bits(neighbours): G[u] |= v
            if not qualifies(G): continue
            adj = {i:[u.bit_length()-1 for u in bits(G[1<<i])] for i in range(n)}
            key = pynauty.certificate(pynauty.Graph(n,adjacency_dict=adj))
            found.setdefault(key,G)
    return list(found.values())

if not __debug__: raise RuntimeError("Run without -O")

def partitions(n,bound=None):
    if not n:
        yield ()
        return
    for k in range(min(n,bound or n),0,-1):
        for rest in partitions(n-k,k):
            yield (k,)+rest

@cache
def transition(lam,mu):
    """[m_mu]e_lam by assigning variables to the factors of e_lam."""
    if not lam: return int(not mu)
    ans=0
    for indices in combinations(range(len(mu)),lam[0]):
        exps=list(mu)
        for i in indices: exps[i]-=1
        ans+=transition(lam[1:],tuple(sorted(filter(None,exps),reverse=True)))
    return ans

@cache
def elimination(n):
    rows=[]
    for mu in partitions(n):
        conj=tuple(sum(j>=i for j in mu) for i in range(1,mu[0]+1)) if mu else ()
        assert transition(conj,mu)==1
        rows.append((mu,conj,[(a,t) for _,a,_ in rows if (t:=transition(a,mu))]))
    return rows

def brute(G,S):
    """Enumerate proper colourings up to renaming colours, then restore
    multiplicities for a fixed monomial. No root or heap formula is used."""
    classes=[]
    m=Counter()
    def visit(left):
        if not left:
            mu=tuple(sorted((c.bit_count() for c in classes),reverse=True))
            m[mu]+=1
            return
        u=left & -left
        for i,c in enumerate(classes):
            if not G[u]&c:
                classes[i]=c|u
                visit(left^u)
                classes[i]=c
        classes.append(u)
        visit(left^u)
        classes.pop()
    visit(S)
    e={}
    for mu,lam,lower in elimination(S.bit_count()):
        e[lam]=(m[mu]*prod(factorial(c) for c in Counter(mu).values())
                - sum(t*e[a] for a,t in lower))
    return e

def controls():
    claw=graph(4,[(0,1),(0,2),(0,3)])
    net=graph(6,[(0,1),(1,2),(2,0),(0,3),(1,4),(2,5)])
    for G,expected in [(claw,{(2,1,1):1,(2,2):-2,(3,1):5,(4,):4}),
                       (net,{(3,2,1):6,(3,3):-6,(4,1,1):6,(4,2):12,(5,1):18,(6,):12})]:
        assert not qualifies(G)
        assert {k:v for k,v in brute(G,sum(G)).items() if v}==expected
    print("Both control expansions agree.",flush=True)

@cache
def subsets(S,k):
    return tuple(map(sum,combinations(bits(S),k)))

# Explicit heaps are sorted tuples of (piece, outgoing neighbours).
# Vertex names are their masks. Pair and big-piece names are support
# masks plus a high-bit label for parallel big pieces.
def push(H,p,conflict):
    return tuple(sorted(H+((p,tuple(q for q,_ in H if conflict(p,q))),)))

def pop_source(H,p):
    assert p in sources(H)
    return tuple(x for x in H if x[0]!=p)

@cache
def sources(H):
    below={u for _,out in H for u in out}
    return tuple(p for p,_ in H if p not in below)

def sink(H):
    root,=(p for p,out in H if not out)
    return root

def pyramid(H):
    return sum(not out for _,out in H)==1

def orientations(labels,conflict):
    # All distinct orientations induced by linear orders.
    def orient(order):
        return tuple(sorted((p,tuple(sorted(q for q in order[i+1:] if conflict(p,q))))
                            for i,p in enumerate(order)))
    return tuple(H for H in {orient(order) for order in permutations(labels)} if pyramid(H))

def audit(G,literal=True):
    n=len(G)
    V=sum(G)
    stats=Counter(graphs=1)
    e=brute(G,V)
    assert min(e.values())>=0
    stats['coefficients']=len(e)
    if not n: return stats
    stable=[0]
    for u in G: stable += [s|u for s in stable if not s&G[u]]
    pairs={x for x in stable if x.bit_count()==2}
    triples={x for x in stable if x.bit_count()==3}
    assert all(x.bit_count()<=3 for x in stable)
    stats['has_triple']=bool(triples)
    stats['twins']=any(not ((G[x]^G[y])&~(x|y)) for x,y in combinations(G,2))
    # Count acyclic orientations by inclusion-exclusion on prescribed
    # nonempty sink sets, then restrict to a single sink by the sieve.
    total=[0]*(V+1)
    total[0]=1
    D=[0]*(V+1)
    for A in range(1,V+1):
        a=sum(total[A^u] for u in bits(A))
        d=a
        for p in pairs:
            if p&A==p:
                h=total[A^p]
                a-=h
                d-=2*h
        for t in triples:
            if t&A==t:
                h=total[A^t]
                a+=h
                d+=3*h
        total[A]=a
        D[A]=d
    assert D[V]==e[n,]
    stats['disconnected']=int(D[V]==0)

    def dconf(x,y): return bool(G[x]&y)
    commutes={T|u for T in triples for u in bits(V^T)}
    def mconf(p,q): return p>V or q>V or (p|q) not in commutes
    def weight(p): return 3 if p>V else 1

    M=[0]*(V+1)
    MH=defaultdict(list)
    def add(A,F):
        heaps=orientations(F,mconf)
        MH[A].extend(heaps)
        for H in heaps:
            M[A]+=weight(sink(H))
    def matching(A,F,remaining):
        if A:
            if len(F)>=2 and all(not mconf(p,q) for p,q in combinations(F,2)):
                assert len(F)<=3
                counts[A]+=1
            add(A,F)
        for i,p in enumerate(remaining):
            if not A&p: matching(A|p,F+(p,),remaining[i+1:])
    counts=Counter()
    matching(0,(),sorted(pairs))
    for A in subsets(V,4):
        assert counts[A]==sum(T&A==T for T in triples)
    for A in subsets(V,6):
        delta=sum(A^T in triples for T in triples)-counts[A]
        assert delta>=0
        stats['big_labels']+=delta
        for j in range(1,delta+1):
            p=(j<<n)|A
            add(A,(p,))
            for q in pairs:
                if not q&A: add(A|q,(p,q))
    # For n <= 9 at most one big piece and one further pair fit.
    if n%2==0: assert e[n//2,n//2]==M[V]
    @cache
    def reduced(A,lam):
        if not lam: return int(not A)
        if len(lam)==1: return D[A]
        if len(lam)==2:
            a,b=lam
            d=a-b
            if d==0: return M[A]
            E=sum(M[U]*D[A^U] for U in subsets(A,2*b))
            return E-correction(A,b,d,min(b,d))
        if len(lam)==3:
            child=tuple(i-1 for i in lam if i>1)
            return sum(reduced(A^t,child) for t in triples if t&A==t)
        return 0
    @cache
    def correction(A,b,d,m):
        if not m: return M[A] if b>d else D[A] if d>b else 3
        return sum(correction(A^t,b,d,m-1) for t in triples if t&A==t)
    for lam,value in e.items():
        assert value==reduced(V,lam),(G,lam,value,reduced(V,lam))
    stats['unequal_shapes']=(n-1)//2
    if not literal or not triples: return stats
    @cache
    def d_heaps(A):
        result=orientations(tuple(bits(A)),dconf)
        assert len(result)==D[A]
        return result

    def peel(H,J):
        P=frozenset((q,u) for q in sources(H) if q<=V for u in sources(J)
                    if (q|u) in triples)
        assert len(P)==len({q for q,_ in P})==len({u for _,u in P})<=3
        return P

    def lists(A,m):
        if m==0:
            yield (),A
        else:
            for T in triples:
                if T&A==T:
                    for tail,U in lists(A^T,m-1):
                        yield (T,)+tail,U

    def walk(H,J,ts,seq,w):
        if not ts:
            assert weight(sink(H))==omega
            assert sum((q&V).bit_count() for q,_ in H)==2*b and len(J)==d
            stats['paths']+=1
            target=(H,J)
            assert seq not in received[target]
            received[target].add(seq)
            inflow[target]+=w
            # Recompute each reverse step using explicit edge deletion.
            probability=Fraction(1)
            for q,u in reversed(seq):
                P=peel(H,J)
                assert (q,u) in P
                probability/=len(P)
                H,J=pop_source(H,q),pop_source(J,u)
            assert (H,J)==base and probability==w
            assert tuple(q|u for q,u in seq)==ts0
            return w
        T=ts[0]
        P=peel(H,J)
        if H and J: assert P
        stats['p='+str(len(P))]+=1
        mass=Fraction(0)
        output=Fraction(0)
        for u in bits(T):
            q=T^u
            A,B=push(H,q,mconf),push(J,u,dconf)
            valid=(not H or any(mconf(q,v) for v,_ in H)) and (
                   not J or any(dconf(u,v) for v,_ in J))
            assert valid==(pyramid(A) and pyramid(B))
            if not valid: continue
            survivors={(f,x) for f,x in P if not mconf(q,f) and not dconf(u,x)}
            k=1+len(survivors)
            assert peel(A,B)==survivors|{(q,u)}
            stats['k='+str(k)]+=1
            mass+=Fraction(1,k)
            output+=walk(A,B,ts[1:],seq+((q,u),),w/k)
        assert mass>=1
        if not H and not J: assert mass==3
        return output

    for b in range(1,(n-1)//2+1):
        d=n-2*b
        m=min(b,d)
        received=defaultdict(set)
        inflow=defaultdict(Fraction)
        K=0
        phi=Fraction(0)
        factor=3 if b==d else 1
        for ts0,A in lists(V,m):
            if b==d: bases=[((),())]
            elif b>d: bases=((H,()) for H in MH[A])
            else: bases=(((),J) for J in d_heaps(A))
            for base in bases:
                omega=weight(sink(base[0])) if b>d else 1
                K+=omega*factor
                stats['starts']+=1
                if omega==3: stats['big_starts']+=1
                value=walk(*base,ts0,(),Fraction(1))
                assert value>=factor
                phi+=omega*value
        assert K==correction(V,b,d,m)
        assert all(0<w<=1 for w in inflow.values())
        stats['targets_hit']+=len(inflow)
        stats['multiple_paths']+=sum(len(x)>1 for x in received.values())
        assert phi==sum(weight(sink(H))*w for (H,J),w in inflow.items())
        assert K<=phi<=e[b+d,b]+K
        sources.cache_clear()
    return stats

def large_stress():
    """A reachable p=3 state followed by another insertion at order 25.
    Vertices with the same type are true twins, each occurrence is new."""
    F=graph(9,[(0,3),(0,6),(0,7),(1,4),(1,7),(1,8),(2,5),(2,8),(3,6),(4,7),(5,8)])
    pattern=[(2,7,3),(0,8,4),(1,3,2),(4,8,0),(3,5,1),(6,7,2),(0,1,2)]
    types=[0,7,1,8]+[i for t in pattern for i in t]
    G=graph(25,[(i,j) for i,j in combinations(range(25),2)
                if types[i]==types[j] or F[1<<types[i]]&(1<<types[j])])
    assert qualifies(G)
    triples={x|y|z for x,y,z in combinations(G,3) if not (G[x]&(y|z) or G[y]&z)}
    def dconf(x,y): return bool(G[x]&y)
    def mconf(p,q): return not any((p|q)^u in triples for u in bits(p|q))
    def peel(H,J):
        return {(q,u) for q in sources(H) for u in sources(J) if q|u in triples}
    ts=tuple(7<<i for i in range(4,25,3))
    assert set(ts)<=triples
    J0=()
    for i in range(4): J0=push(J0,1<<i,dconf)
    assert pyramid(J0)
    counts=Counter()
    inflow=defaultdict(Fraction)
    hits=defaultdict(set)
    def check(H,J,i,w,seq):
        if i==7:
            target=(H,J)
            assert seq not in hits[target]
            hits[target].add(seq)
            inflow[target]+=w
            reverse=Fraction(1)
            for q,u in reversed(seq):
                P=peel(H,J)
                assert (q,u) in P
                reverse/=len(P)
                H,J=pop_source(H,q),pop_source(J,u)
            assert (H,J)==((),J0) and reverse==w
            counts['paths']+=1
            return
        t=ts[i]
        old=peel(H,J)
        counts['p='+str(len(old))]+=1
        ks=[]
        for u in bits(t):
            q=t^u
            A,B=push(H,q,mconf),push(J,u,dconf)
            if not pyramid(A) or not pyramid(B): continue
            P=peel(A,B)
            assert P=={(q,u)}|{(f,x) for f,x in old if not mconf(f,q) and not dconf(x,u)}
            ks.append(len(P))
            check(A,B,i+1,w/len(P),seq+((q,u),))
        assert sum(Fraction(1,k) for k in ks)>=1
        if i==6 and all(u==1<<(6+3*j) for j,(_,u) in enumerate(seq)):
            assert len(old)==3 and ks==[3,3,3]
            counts['tight_p3']+=1
    check((),J0,0,Fraction(1),())
    assert counts['tight_p3']==1 and counts['p=2'] and counts['p=3']
    assert sum(inflow.values())>=1 and max(inflow.values())<=1
    print("25 vertices, one start, b=7, d=11",dict(counts),"mass",sum(inflow.values()),flush=True)

def local_checks():
    """Exhaust labelled local instances without isomorphism reduction."""
    def templates(n):
        vertices=tuple(range(n))
        edges=list(combinations(vertices,2))
        value={edge:1<<i for i,edge in enumerate(edges)}
        def mask(L):
            return sum(value[tuple(sorted(e))] for e in L)
        def clique(A): return mask(combinations(A,2))
        triangles={t:clique(t) for t in combinations(vertices,3)}
        forbidden=[clique(A) for A in combinations(vertices,4)]
        claws=[(clique(A),clique(set(A)-{x})) for A in combinations(vertices,4) for x in A]
        suns=[(clique(A),clique(t)|mask((x,y) for i,x in enumerate(t)
                    for j,y in enumerate(outer) if i!=j))
              for A in combinations(vertices,6) for t in combinations(A,3)
              for outer in permutations(set(A)-set(t))]
        def defect(B,allow_net=False):
            if any(B&q==q for q in forbidden): return "K4"
            if any(B&q==p for q,p in claws): return "claw"
            if not allow_net and any(B&q==p for q,p in suns): return "net"
            return "ok"
        return vertices,edges,mask,clique,triangles,defect

    def matchings(A):
        if not A: yield ()
        else:
            for j in A[1:]:
                for rest in matchings(tuple(i for i in A[1:] if i!=j)):
                    yield ((A[0],j),)+rest

    for n in (4,5,6):
        vertices,edges,mask,clique,triangles,defect=templates(n)
        mats=list(matchings(vertices)) if n!=5 else []
        table=Counter()
        for B in range(1<<len(edges)):
            if defect(B,True)!='ok': continue
            def commute(e,f):
                return any(B&clique(t)==clique(t) for t in combinations(e+f,3))
            if n in (5,6):
                # By relabelling, take T=012, f=34 and, for (ii), x=5.
                fixed=clique((0,1,2))|clique(tuple(range(3,n)))
                if B&fixed==fixed:
                    admissible=[u for u in range(3) if
                        not commute(tuple(set(range(3))-{u}),(3,4))]
                    assert admissible and (n==5 or
                        any(not B&mask([(u,5)]) for u in admissible))
                    table["Lemma 6"]+=1
            if n==5 or defect(B)!='ok': continue
            left=sum(B&mask(M)==mask(M) and all(commute(e,f) for e,f in combinations(M,2))
                     for M in mats)
            right=sum(B&t==t and (n==4 or B&clique(set(vertices)-set(T))==clique(set(vertices)-set(T)))
                      for T,t in triangles.items())
            assert left==right if n==4 else left<=right
            table[right,left]+=1
        print("Local",n,dict(table),flush=True)
    vertices,edges,mask,clique,triangles,defect=templates(8)
    F=((0,1),(2,3),(4,5),(6,7))
    options=[]
    for a,b in combinations(F,2):
        links=list(product(a,b))
        options.append([mask(E) for k in (2,3) for E in combinations(links,k)
                      if k==3 or len(set(sum(E,())))==3])
    assert all(len(x)==8 for x in options)
    base=mask(F)
    counts=Counter(defect(base+sum(L)) for L in product(*options))
    assert counts=={'K4':260256,'claw':1696,'net':192}
    print("Four fixed commuting pairs",dict(counts),flush=True)


def main(limit,path_limit,workers):
    from multiprocessing import Pool
    assert 0<=limit<=9
    controls()
    local_checks()
    large_stress()
    graphs=[{}]
    totals=Counter()
    with Pool(workers) as pool:
        for n in range(limit+1):
            if n: graphs=augment(graphs,n)
            rows=pool.starmap(audit,((G,n<=path_limit) for G in graphs),chunksize=6)
            stats=sum(rows,Counter())
            print(n,dict(stats),flush=True)
            totals.update(stats)
    print("All checks passed",dict(totals),flush=True)

def side_check():
    """Check the additional argument on claw-free graphs of orders 4 to 7."""
    import networkx as nx
    Z=Counter()
    for h in nx.graph_atlas_g():
        n=len(h)
        if n<4: continue
        G=graph(n,h.edges())
        if any(G[x]&G[y]&G[z] for x,y,z in combinations(G,3) if not(G[x]&(y|z) or G[y]&z)):continue
        Z['graphs']+=1
        v=brute(G,sum(G))[n-2,2]
        assert v>=0
        if v==0:Z["zero"]+=1
        if not nx.is_connected(h):continue
        def conf(a,b):return bool(G[a]&b)
        O=orientations(tuple(G),conf)
        tally=Counter()
        used=set()
        l={}
        for H in O:
            front=set(sources(H))
            incoming={a:set() for a in G}
            for a,N in H:
                for b in N:incoming[b].add(a)
            l[H]=sum(len(d)==1 and d<=front for d in incoming.values())
            if l[H]:continue
            y=min(v for v in G if incoming[v] and incoming[v]<=front)
            a,b=sorted(incoming[y],key=lambda k:G[k].bit_count())
            if G[a].bit_count()==1:
                H0=tuple((p, tuple(q for q in outs if q not in [y,a])) for p,outs in H if p not in [y,a])
                assert pyramid(H0) and (y,a,H0) not in used
                used.add((y,a,H0))
                assert {v for v in sources(H0) if G[v]&y}=={b}
            else:
                H2=tuple((p, tuple(sorted(outs+(a,b))) if p==y else tuple(q for q in outs if q!=y)) for p,outs in H)
                assert (H2,y) not in used
                used.add((H2,y))
                tally[H2]+=1
        assert all(tally[k]<=l[k]-1 for k in tally)
        pendant=sum(len(orientations(tuple(bits(sum(G)^(a|G[a]))),conf)) for a in G if G[a].bit_count()==1)
        assert sum(l.values())+pendant-len(O)==(1+(n==4))*v
        assert sum(1 for tag in used if len(tag)==3)<=pendant
        Z["orientations"]+=len(O)
        Z["pendant"]+=sum(1 for tag in used if len(tag)==3)
        Z["nonpendant"]+=sum(tally.values())
        sources.cache_clear()
    print(Z)
    

if __name__=='__main__':
    if sys.argv[1:]==['--side']:
        side_check()
        sys.exit()
    args=list(map(int,sys.argv[1:]))
    main(*(args+[8,9,4][len(args):]))
