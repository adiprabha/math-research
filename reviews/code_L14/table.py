from lib import *
from itertools import product
from collections import Counter
r=Counter()
for bits in product((0,1),repeat=9):
    B=[(i,3+j) for i in range(3) for j in range(3) if bits[3*i+j]]
    # G cross edges = complement; S, S' stable
    a=fromedges(6,[(i,3+j) for i in range(3) for j in range(3) if (i,3+j) not in B])
    if not clawfree(a) or alpha(a)>3: continue
    deg=[sum(v in e for e in B) for v in range(6)]
    par=list(range(6))
    def f(x):
        while par[x]!=x: x=par[x]
        return x
    for i,j in B: par[f(i)]=f(j)
    comp=tuple(sorted(Counter(f(v) for v in range(6)).values()))
    r[(len(B),comp,'net-free' if netfree(a) else 'NET',s3sq(a,range(6)),i_k(a,range(6),3))]+=1
print('(cross B-edges, comp sizes, net?, [z^A]s3^2, i_3): #labelled')
for k,v in sorted(r.items()): print(k,v)
print('total cross patterns',sum(r.values()))
