"""alpha arbitrary: is Gamma_3<= [t^3] e_3[e_2], sign pattern of K_G vs clique poly of Gamma; and c_(b,b)"""
from gen import gen; import gen as G
from inject import algebra,T
from fractions import Fraction as F
from collections import Counter
lev={}
def filt(N):
    L={1:[[0]]}
    return G.gen(N,a=9)
lev=filt(8)
def ek(n,adj):
    st,pc,P,subs=algebra(n,adj); N=1<<n
    # p_j[e2] = (p_j^2-p_2j)/2, support size 2j ; k e_k = sum (-1)^{j-1} p_j e_{k-j}
    R=[0]*N
    for S in range(1,N):
        if pc[S]%2==0:
            R[S]=(sum(P[A]*P[S^A] for A in subs(S) if pc[A]*2==pc[S])-P[S])//2
    E=[0]*N;E[0]=1
    for S in range(1,N):
        if pc[S]%2==0:
            k=pc[S]//2; s=sum((-1)**(pc[A]//2-1)*R[A]*E[S^A] for A in subs(S) if pc[A]%2==0)
            assert s%k==0; E[S]=s//k
    return E[N-1],R[N-1]
def gam(n,adj):
    t=T(n,adj)
    def rec(rem,ch):
        if not rem: return 1
        a=rem[0];r=0
        for b in rem[1:]:
            if t.st((a,b)) and all(t.tri((a,b)+h) for h in ch): r+=rec([x for x in rem if x not in(a,b)],ch+[(a,b)])
        return r
    return rec(list(range(n)),[])
for n in (4,6,8):
    C=Counter(); mr=None
    for g in lev[n]:
        e,R=ek(n,g); ga=gam(n,g); al=max(a for a in range(1,n+1) if not G.alpha_le(n,g,a-1))
        d=(-1)**(n//2)*(ga-e); C[al,'D'+('<0' if d<0 else '=0' if d==0 else '>0')]+=1
        mr=R if mr is None else min(mr,R)
    print(n,'min R_b',mr,sorted(C.items()))
