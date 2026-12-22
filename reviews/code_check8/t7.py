from lib import *
import itertools
K=mk(5,[(0,i) for i in range(1,5)]); print('K14',coeffs(K))
claw=mk(4,[(0,1),(0,2),(0,3)]);print('claw',coeffs(claw))
net=mk(6,[(0,1),(1,2),(0,2),(0,3),(1,4),(2,5)]);print('net',coeffs(net))
N=mk(7,[(0,1),(0,2),(1,2),(0,3),(1,4),(2,5),(3,6)]);print('netext',coeffs(N),clawfree(N),alpha(N),conn(N))
H=mk(7,[(i,(i+1)%5) for i in range(5)]+[(5,i) for i in range(5)]+[(6,0),(6,1)])
print('H',sum(bin(x).count('1') for x in H)//2,clawfree(H),netfree(H),alpha(H),conn(H),coeffs(H))
def hasC4(a):
    n=len(a)
    for x,y in itertools.combinations(range(n),2):
        if not a[x]>>y&1:
            for p,q in itertools.combinations(list(bits(a[x]&a[y])),2):
                if not a[p]>>q&1: return True
    return False
print('C4',[hasC4(g) for g in (K,N,H)])
def pca(a):
    n=len(a)
    # monotone reach functions
    Rs=[]
    def rec(R):
        i=len(R)
        if i==n:
            if R[-1]<=R[0]+n: Rs.append(tuple(R))
            return
        for r in range(max(i,R[-1] if R else 0),i+n): rec(R+[r])
    rec([])
    gs={}
    for R in Rs:
        adj=mk(n,{(min(i,j%n),max(i,j%n)) for i in range(n) for j in range(i+1,R[i]+1)})
        gs[tuple(adj)]=R
    for p in itertools.permutations(range(1,n)):
        o=(0,)+p
        if tuple(sub(a,o)) in gs: return True
    return False
print('pca: K14,net,netext,H,C7,W5',[pca(g) for g in (K,net,N,H,mk(7,[(i,(i+1)%7) for i in range(7)]),sub(H,range(6)))])
c=0;cb=0
for mu in itertools.product(range(4),repeat=7):
    if sum(mu)>9: continue
    b=blow(H,mu)
    assert clawfree(b) and netfree(b) and (not b or alpha(b)<=3); c+=1
    if sum(mu)<=8 and max(mu)<=2:
        assert all(x>=0 for x in coeffs(b).values()); cb+=1
print('blowups of H claw/net/alpha ok',c,'e-pos',cb)
d=coeffs(H);p={}
