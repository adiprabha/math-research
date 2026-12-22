# exact: with the outside multiplicities and |A~|,|B~| kept (what the proof produces), a FIXED G'={a1,a2,b1} fails when |A~|>|B~|
from primal import fe
from conv import *
def cert(name,g,A,B,cr,m):
    a1,a2,b1,b2=cr;out=[v for v in range(len(g)) if v not in A and v not in B];p=sum(m[a] for a in A);q=sum(m[b] for b in B)
    Gp=ind(g,out+[a1,a2,b1]);t=X(blow(g,m));P=[X(blow(Gp,[m[v] for v in out]+[p-k,k,q])) for k in range(p+1)]
    ty=sorted({x for z in P+[t] for x in z});D=[[z.get(x,0)-t.get(x,0) for x in ty] for z in P]
    # exact elimination: find small integer y (at most 2 nonzero entries) with y.D>0 for all k
    for i,j in itertools.combinations(range(len(ty)),2):
        for u in range(-40,41):
            for v in range(-6,7):
                if all(u*d[i]+v*d[j]>0 for d in D):
                    print(name,'edges',[(a,b) for a in range(len(g)) for b in range(a) if g[a]>>b&1],'cr',cr,'m',m,'CERT',{ty[i]:u,ty[j]:v},'margins',[u*d[i]+v*d[j] for d in D]);return
    print(name,m,'no small cert')
h=fe(5,'01 12 23 03 04 14')
cert('house',h,(0,1),(3,2),(0,1,3,2),[3,0,1,1,1]);cert('house+',h,(0,1),(3,2),(0,1,3,2),[5,1,1,1,1])
g=list(map(int,open('cross.txt').readline().split()))[1:]
for A,B,cr in hompairs(g):
    m=[1]*8;m[cr[0]],m[cr[1]]=3,0;cert('alpha4',g,A,B,cr,m)
    print('swapped identity exact:',avg(g,A,B,cr,m))
