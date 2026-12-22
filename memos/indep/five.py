from local import *;
names={'3K2':[(0,3),(1,4),(2,5)],'P4+K2':[(0,3),(1,3),(1,4),(2,5)],'P3+P3':[(0,3),(0,4),(1,5),(2,5)],'P6':[(0,3),(1,3),(1,4),(2,4),(2,5)],'C6':[(0,3),(1,3),(1,4),(2,4),(2,5),(0,5)]}
for nm,E in names.items():
    A=[0]*6
    for a,b in E+[(0,1),(0,2),(1,2),(3,4),(3,5),(4,5)]: A[a]|=1<<b;A[b]|=1<<a
    tt=[(0,)+s for s in combinations(range(1,6),2) if tri(A,(0,)+s) and tri(A,tuple(set(range(1,6))-set(s)))]
    M=[M for M in pms(tuple(range(6))) if all(A[a]>>b&1 for a,b in M) and all(comm(A,e,f) for e,f in combinations(M,2))]
    print(nm,"ok",ok(6,A),"TT",tt,"i3",len(M),M)
