"""Literal test of the injections and of R_b = weighted count of pyramids. Squarefree: graph G itself, w=1."""
import pickle,random,sys
from itertools import combinations,permutations
from functools import lru_cache
def pyramids(pieces,conc):
    """All pyramids using each listed piece once: acyclic orientations of conc graph with unique max.
       return canonical: frozenset of (lower,upper), top"""
    n=len(pieces); seen={}
    E=[(i,j) for i,j in combinations(range(n),2) if conc(pieces[i],pieces[j])]
    for p in permutations(range(n)):
        pos={x:k for k,x in enumerate(p)}
        o=frozenset((pieces[i],pieces[j]) if pos[i]<pos[j] else (pieces[j],pieces[i]) for i,j in E)
        if o in seen: continue
        low={a for a,b in o}; mx=[x for x in pieces if x not in low]
        seen[o]=mx[0] if len(mx)==1 else None
    return [(o,t) for o,t in seen.items() if t is not None]
class T:
    def __init__(s,n,adj):
        s.n,s.adj=n,adj
        s.st=lambda S: all(not adj[i]>>j&1 for i,j in combinations(S,2))
    def tri(s,W): return any(s.st(t) for t in combinations(sorted(W),3))
    def vp(s,W):
        return pyramids(sorted(W),lambda a,b: s.adj[a]>>b&1)
    def conc(s,f,g):
        if len(f)==6 or len(g)==6: return True      # block (tuple of 6 + index stored separately)
        return not s.tri(f+g)
    def gamma3(s,U):
        U=sorted(U);t=0
        for M in s.match(U):
            if all(s.tri(f+g) for f,g in combinations(M,2)): t+=1
        return t
    def match(s,U):
        if not U: yield []; return
        a=U[0]
        for b in U[1:]:
            if s.st((a,b)):
                for M in s.match([x for x in U if x not in(a,b)]): yield [(a,b)]+M
    def e33(s,U): return sum(s.st(t) and s.st([x for x in U if x not in t]) for t in combinations(sorted(U),3))
    def Rp(s,W):
        """weighted pyramid objects on support W: (orientation, top, label). Blocks: (6-tuple,idx)->piece = 6-tuple+? """
        W=sorted(W); out=[]
        def cover(rem,used):
            if not rem: yield list(used); return
            a=rem[0]
            for b in rem[1:]:
                if s.st((a,b)): yield from cover([x for x in rem if x not in(a,b)],used+[(a,b)])
            if len(rem)>=6:
                for r in combinations(rem[1:],5):
                    U=(a,)+r; d=s.e33(U)-s.gamma3(U); assert d>=0
                    for k in range(d): yield from cover([x for x in rem if x not in U],used+[U+(100+k,)])
        def conc(f,g): return len(f)>2 or len(g)>2 or not s.tri(f+g)
        for C in cover(W,[]):
            for o,t in pyramids(C,conc):
                for l in range(3 if len(t)>2 else 1): out.append((frozenset(C),o,t,l))
        return out
    def triples(s,W,k):
        W=sorted(W)
        if k==0:
            if not W: yield []
            return
        for t in combinations(W,3):
            if s.st(t):
                for r in s.triples([x for x in W if x not in t],k-1): yield [t]+r
    def partner(s,v,T1,T2):
        o=[x for x in T1 if x!=v]
        for p in permutations(T2):
            if s.adj[v]>>p[0]&1 and s.adj[o[0]]>>p[1]&1 and s.adj[o[1]]>>p[2]&1: return p[0]
        raise AssertionError('no matching')
def algebra(n,adj):
    """P(S), L, R via set-function recursion; returns e2..; R_b[S] from K; also check two-part identity"""
    st=[False]*(1<<n)
    for S in range(1<<n):
        V=[i for i in range(n) if S>>i&1]
        st[S]=all(not adj[i]>>j&1 for i,j in combinations(V,2))
    pc=[bin(S).count('1') for S in range(1<<n)]
    def subs(S):
        A=S
        while A: yield A; A=(A-1)&S
    a=[0]*(1<<n); a[0]=1; P=[0]*(1<<n)
    for S in range(1,1<<n):
        for A in subs(S):
            if st[A]:
                s=1 if pc[A]&1 else -1
                a[S]+=s*a[S^A]; P[S]+=s*pc[A]*a[S^A]
    return st,pc,P,subs
def run(n,adj,full=True):
    t=T(n,adj); V=range(n); st,pc,P,subs=algebra(n,adj)
    M=(1<<n)-1; tot=0
    def two(S,x,y): # [z^S] L_xL_y - L_{x+y}
        return sum(P[A]*P[S^A] for A in subs(S) if pc[A]==x)-P[S]
    # R_b on V, b=n/2
    if n%2==0:
        c=two(M,n//2,n//2); assert c%2==0
        assert c//2==len(t.Rp(V)),(adj,c//2,len(t.Rp(V)))
    if not full: return
    # injections: b+ (b+c)=n, i.e. 2b+c=n, b,c>=1
    for b in range(1,(n-1)//2+1):
        c=n-2*b
        dom=[]
        if c>=b:
            for U in combinations(V,3*b):
                rest=[x for x in V if x not in U]
                pis=t.vp(rest) if rest else [None]
                for Ts in t.triples(U,b):
                    for pi in pis:
                        for v1 in ([next(v for v in Ts[0] if adj[pi[1]]>>v&1)] if pi else Ts[0]):
                            vs=[v1]
                            for i in range(1,b): vs.append(t.partner(vs[-1],Ts[i-1],Ts[i]))
                            dom.append((Ts,pi,None,vs))
        else:
            for U in combinations(V,3*c):
                rest=[x for x in V if x not in U]
                rs=t.Rp(rest)
                for Ts in t.triples(U,c):
                    for r in rs:
                        top=r[2]
                        if len(top)>2: v1=Ts[0][r[3]]
                        else: v1=next(v for v in Ts[0] if not t.tri(tuple(x for x in Ts[0] if x!=v)+top))
                        vs=[v1]
                        for i in range(1,c): vs.append(t.partner(vs[-1],Ts[i-1],Ts[i]))
                        dom.append((Ts,None,r,vs))
        img=set()
        for Ts,pi,r,vs in dom:
            o=set(pi[0]) if pi else set(); vert=[x for e in o for x in e]
            verts=set(vert)|({pi[1]} if pi else set())
            for v in vs:
                o|={(x,v) for x in verts if adj[x]>>v&1}; verts.add(v)
            low={a for a,_ in o}; assert [x for x in verts if x not in low]==[vs[-1]] and len(verts)==c
            fs=[tuple(x for x in Ti if x!=v) for Ti,v in zip(Ts,vs)]
            C=set(r[0]) if r else set(); q=set(r[1]) if r else set()
            for f in fs:
                q|={(g,f) for g in C if len(g)>2 or not t.tri(g+f)}; C.add(f)
            low={a for a,_ in q}; assert [x for x in C if x not in low]==[fs[-1]]
            assert sum(3 if len(g)>2 else 1 for g in C)==b
            img.add((frozenset(verts),frozenset(o),frozenset(C),frozenset(q)))
        assert len(img)==len(dom)
        # codomain size R_b L_c minus domain == c_{(b+c,b)} == algebra
        codom=0
        for A in combinations(V,c):
            Am=sum(1<<x for x in A)
            if P[Am]: 
                R=two(M^Am,b,b)//2
                codom+=P[Am]*R
        assert codom-len(dom)==two(M,b+c,b),(adj,b,c,codom,len(dom),two(M,b+c,b))
        assert two(M,b+c,b)>=0
        tot+=1
    return tot
if __name__=="__main__":
    lev=pickle.load(open('cn3.pkl','rb')); random.seed(5)
    for n in range(3,9):
        L=lev[n] if n<8 else random.sample(lev[n],60)
        for g in L: run(n,g)
        print('n',n,'graphs',len(L),'R_b=weighted pyramids; injection well-defined+injective; |codom|-|dom|=c_(b+c,b): OK',flush=True)
