import sys,itertools
from chk import g6,claw,net
for s in sys.argv[1:]:
    n,A=g6(s);V=range(n);ad=[A[i]|{i} for i in V]
    cl={}
    for i in V: cl.setdefault(frozenset(ad[i]),[]).append(i)
    co=[(i,j) for i in V for j in range(i) if j not in A[i]]
    tri=[t for t in itertools.combinations(V,3) if all(y not in A[x] for x,y in itertools.combinations(t,2))]
    cd=[n-1-len(A[i]) for i in V]
    print(s,"n",n,"claw",claw(n,A),"net",net(n,A),"twinclasses",sorted(len(c) for c in cl.values()),"edges",sum(map(len,A))//2,"\n  co-edges",sorted((b,a) for a,b in co),"\n  co-degrees",cd,"stable triples",tri)
