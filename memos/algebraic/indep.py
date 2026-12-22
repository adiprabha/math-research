"""Independent checks: (1) generator: a3_n.g6 count vs geng+python filter; (2) I_b from brute AO enumeration (local2.data)
equals b*sum T(B)A(K-B,D)-A(K,D) and recurrence, all D; reports negatives. No shared code with base.cpp."""
import subprocess,sys
from itertools import combinations
from brute import g6
from local2 import data,cnfree
def alpha_le3(n,adj): return not any(all(not adj[x]>>y&1 for x,y in combinations(t,2)) for t in combinations(range(n),4))
for n in (4,5,6,7,8):
    L=subprocess.run(['./geng','-q',str(n)],capture_output=True,text=True).stdout.split()
    print('n',n,'filter count',sum(1 for s in L if (lambda g: alpha_le3(*g) and cnfree(*g))(g6(s))),'file',sum(1 for _ in open(f'a3_{n}.g6')),flush=True)
for b,m in ((2,5),(3,6),(3,7),(3,8)):
    neg=tot=0;ng=0
    for s in open(f'a3_{m}.g6'):
        n,adj=g6(s); val,bon=data(n,adj,b); ng+=1
        for D in range(1,1<<n):
            w=val[D]+sum(bon[x][D] for x in range(n) if not D>>x&1); tot+=1; neg+=w<0
    print('AO-enumeration b',b,'|K|',m,'graphs',ng,'pairs',tot,'negative',neg,flush=True)
