# all graphs B (complements) with G=co-B CN-free, alpha(G)<=3, up to iso
import sys,pickle
from local import ok,ext
import igraph
def cert(n,A):
    g=igraph.Graph(n,[(i,j) for i in range(n) for j in range(i) if A[i]>>j&1]); p=g.canonical_permutation()
    return tuple(sorted(tuple(sorted(e)) for e in g.permute_vertices(p).get_edgelist()))
N=int(sys.argv[1]); L=[[0]]; out={1:L}
for n in range(2,N+1):
    s={}
    for A in L:
        for B in ext(n-1,A):
            if ok(n,B):
                c=cert(n,B)
                if c not in s: s[c]=B
    L=list(s.values()); out[n]=L; print(n,len(L),flush=True)
    pickle.dump(out,open("graphs.pkl","wb"))
