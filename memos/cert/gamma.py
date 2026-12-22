"""squarefree check on G: Gamma_k(G)= # perfect matchings of complement whose edges pairwise span a complement triangle.
 compare Gamma_2 with #stable triples (n=4), Gamma_3 with #ordered partitions into 2 stable triples (n=6), Gamma_4 (n=8), Gamma_5"""
import pickle
from itertools import combinations
from collections import Counter
def data(n,adj):
    st=lambda *S: all(not adj[i]>>j&1 for i,j in combinations(S,2))
    def span(f,g):
        S=f+g
        return any(st(*[s for s in S if s!=x]) for x in S)
    def rec(rem,ch):
        if not rem: return 1
        a=rem[0];t=0
        for b in rem[1:]:
            if st(a,b) and all(span((a,b),h) for h in ch):
                t+=rec([r for r in rem if r not in(a,b)],ch+[(a,b)])
        return t
    G=rec(list(range(n)),[])
    if n==4: r=sum(st(*S) for S in combinations(range(4),3))
    elif n==6: r=sum(st(*S) and st(*[x for x in range(6) if x not in S]) for S in combinations(range(6),3))
    else: r=0
    return G,r
if __name__=="__main__":
    lev=pickle.load(open('cn3.pkl','rb'))
    claw=[14,1,1,1]; net=[0b1110,0b10101,0b100011,1,2,4]
    print('claw',data(4,claw),'net',data(6,net))
    for n in (4,6,8): 
        C=Counter(data(n,g) for g in lev[n]); print(n,sorted(C.items()))
        if n in lev:
            for g in lev[n]:
                d=data(n,g)
                if (n==4 and d[0]!=d[1]) or (n==6 and d[0]>d[1]) or (n==8 and d[0]): print('BAD/NOTE',n,g,d); break
