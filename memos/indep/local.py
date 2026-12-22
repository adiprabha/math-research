# Finite local lemmas. All graphs below are B = complement of G. adj = dict/bitmask rows.
from itertools import combinations, permutations, product
def ok(n,A,verts=None):
    """B K4-free, every triangle dominating (G claw-free), no induced 3-sun (G net-free)"""
    V=range(n) if verts is None else verts
    tris=[t for t in combinations(V,3) if A[t[0]]>>t[1]&1 and A[t[0]]>>t[2]&1 and A[t[1]]>>t[2]&1]
    for t in tris:
        out={1:[],2:[]}
        for x in V:
            if x in t: continue
            c=sum(A[x]>>y&1 for y in t)
            if c==0 or c==3: return False
            if c==2: out[2].append(x)
        for u,v,w in combinations(out[2],3):
            if A[u]>>v&1 or A[u]>>w&1 or A[v]>>w&1: continue
            if len({tuple(A[x]>>y&1 for y in t) for x in(u,v,w)})==3: return False
    return True
def tri(A,S): return any(A[a]>>b&1 and A[a]>>c&1 and A[b]>>c&1 for a,b,c in combinations(S,3))
def comm(A,e,f): return tri(A,e+f)
def pms(S):
    if not S: yield (); return
    for i in range(1,len(S)):
        for r in pms(S[1:i]+S[i+1:]): yield ((S[0],S[i]),)+r
def ext(n,A):  # extend by one vertex
    for m in range(1<<n):
        B=[A[i]|((m>>i&1)<<n) for i in range(n)]+[m]
        yield B
if __name__=="__main__":
    # L-pair (4 vertices): #commuting PMs = #triangles ; and 6-vertex: i3 <= 2*TT, exhaustively over labelled graphs
    from collections import Counter
    pr=list(combinations(range(4),2)); nb=0
    for m in range(64):
        A=[0]*4
        for k,(a,b) in enumerate(pr):
            if m>>k&1: A[a]|=1<<b;A[b]|=1<<a
        if not ok(4,A): continue
        t=sum(tri(A,s) for s in combinations(range(4),3))
        c=sum(all(A[a]>>b&1 for a,b in M) and comm(A,*M) for M in pms(tuple(range(4))))
        assert t==c; nb+=1
    print("4-vertex graphs ok",nb)
    pr=list(combinations(range(6),2)); C=Counter()
    for m in range(1<<15):
        A=[0]*6
        for k,(a,b) in enumerate(pr):
            if m>>k&1: A[a]|=1<<b;A[b]|=1<<a
        if not ok(6,A): continue
        tt=sum(tri(A,(0,)+s) and tri(A,tuple(set(range(1,6))-set(s))) for s in combinations(range(1,6),2))
        i3=sum(all(A[a]>>b&1 for a,b in M) and all(comm(A,e,f) for e,f in combinations(M,2)) for M in pms(tuple(range(6))))
        C[(2*tt,i3)]+=1
    print("(2TT,i3) labelled counts",dict(C))
    # k pairwise commuting disjoint edges
    lvl=[[0b10,0b01]]
    for k in range(2,7):
        new=set()
        for A in lvl:
            n=2*(k-1)
            for m1 in range(1<<n):
                B=[A[i]|((m1>>i&1)<<n) for i in range(n)]+[m1]
                if not ok(n+1,B): continue
                for m2 in range(1<<n):
                    m=m2|1<<n
                    D=[B[i]|((m>>i&1)<<(n+1)) for i in range(n+1)]+[m]
                    if not all(comm(D,(2*j,2*j+1),(n,n+1)) for j in range(k-1)): continue
                    if ok(n+2,D): new.add(tuple(D))
        # reduce by pair symmetries
        red=set()
        for D in new:
            best=None
            n=2*k
            for p in permutations(range(k)):
                for fl in product((0,1),repeat=k):
                    pos=[2*p[i//2]+((i&1)^fl[i//2]) for i in range(n)]
                    R=[0]*n
                    for i in range(n):
                        for j in range(n):
                            if D[i]>>j&1: R[pos[i]]|=1<<pos[j]
                    R=tuple(R)
                    if best is None or R<best: best=R
            red.add(best)
        lvl=[list(x) for x in red]
        print(k,"pairwise commuting edges: labelled",len(new),"types",len(lvl),flush=True)
        if k==3: print(lvl)
        if not lvl or len(lvl)*4**(2*k)>3e9: break
