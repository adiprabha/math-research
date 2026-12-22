from main import *
pr=[0]*6
def E(a,i,j):a[i]|=1<<j;a[j]|=1<<i
for i,j in ((0,1),(1,2),(0,2),(3,4),(4,5),(3,5),(0,3),(1,4),(2,5)):E(pr,i,j)
two=pr+[x<<6 for x in pr]
print('prism CN-free',cnfree(pr),'alpha',alpha(pr),'PCA',ispca(g6(pr)),'crossing pairs',len(crossing_pairs(pr)))
print('2 prisms CN-free',cnfree(two),'alpha',alpha(two),'crossing pairs',len(crossing_pairs(two)),'epos',epos(two))
# empty small side in the reduction (L5 assumes nonempty A,B)
s=[l.split()[0] for l in open('cn8.txt') if int(l.split()[1])>=4 and not ispca(l.split()[0])]
k=0
for g in s:
    a=dec(g)
    for A,B,cr in crossing_pairs(a):
        for K in (A,B):
            m=[0 if K>>v&1 else 1 for v in range(8)]
            out=reduce_step(a,m,(A,B,cr[0]))
            assert comb([(p,types(blow(H,mm))) for p,H,mm in out])==types(blow(a,m));k+=1
print('empty-side cases ok',k)
# all PCA blow-up / hereditary sanity: every one-vertex twin or deletion of a PCA graph n<=8 is PCA
c=0
for n in range(1,9):
    L=set()
    for g in PCA[n]:
        a=dec(g)
        for v in range(n):
            L.add(g6(blow(a,[2 if w==v else 1 for w in range(n)])))
            if n>1:L.add(g6(blow(a,[0 if w==v else 1 for w in range(n)])))
    L=list(L);C=canon(L);assert all(x in PCA[ord(x[0])-63] for x in C);c+=len(L)
print('twin/delete closure ok, graphs',c)
