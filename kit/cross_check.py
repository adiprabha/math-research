"""Cross-check the Newton recurrence against the spanning-subgraph formula.
Use the left-hand order of vertices in a multiplicity vector. Python >= 3.10.
"""
from check_two_parts import edgeset, two_coefficients, forbidden
from itertools import combinations
from math import factorial
from functools import lru_cache
from random import Random

def expand(g, w):
    v=[i for i,c in enumerate(w) for j in range(c)]
    e=[(i,j) for i,j in combinations(range(len(v)),2)
       if v[i]==v[j] or (v[i],v[j]) in g]
    return len(v),e

def direct(n,edges):
    # Sum (-1)^|F| p_type(F). For one or two parts, only spanning
    # subgraphs with one or two components contribute.
    totals=[0]*(n//2+1)
    for bits in range(1<<len(edges)):
        labels=list(range(n))
        for k,(a,b) in enumerate(edges):
            if bits>>k&1:
                x,y=labels[a],labels[b]
                if x!=y: labels=[x if i==y else i for i in labels]
        parts=set(labels)
        if len(parts)>2:continue
        sign=(-1)**(bits.bit_count()+n-2)
        if len(parts)==1:
            for j in range(1,len(totals)): totals[j]+=sign*n
        else:
            j=min(labels.count(x) for x in parts)
            totals[j]+=sign*j*(n-j)*(1+(2*j==n))
    return {(n-j,j):totals[j]//(1+(2*j==n)) for j in range(1,len(totals))}

def run():
    rng=Random(217123)
    count=0
    for _ in range(35):
        n=rng.randint(3,5)
        g=edgeset([e for e in combinations(range(n),2) if rng.randrange(2)])
        seen=set()
        for w,parts,val in two_coefficients(n,g,2):
            if sum(w)>6:continue
            if w not in seen:
                k,edges=expand(g,w)
                if len(edges)>11:continue
                ans=direct(k,edges)
                seen.add(w)
            if ans[parts]!=val:raise ArithmeticError((g,w,parts,val,ans))
            count+=1
    print('exact spanning-subgraph cross-checks',count)
if __name__=='__main__':run()
