"""Small obstruction to a per-class orientation inequality, by exact enumeration."""
from itertools import permutations
from collections import defaultdict,Counter
from check_two_parts import edgeset,forbidden

E=edgeset([(0,2),(0,3),(0,5),(1,2),(1,3),(1,4),(2,3)])
V=set(range(6))
if forbidden(6,E): raise ArithmeticError("bad graph")
O={frozenset((i,j) for i in V for j in V if i!=j and (min(i,j),max(i,j)) in E and p.index(i)<p.index(j)) for p in permutations(range(6))}

def sources(o,s):
    return s-{v for u,v in o if u in s}

def count(o):
    total=0
    for v in V:
        side={v}
        for _ in range(6):
            side |= {j for i,j in o if i in side}
        if len(side)==2 and len(sources(o,V-side))==1: total+=1
    return int(len(sources(o,V))==1),total

nbr=defaultdict(set)
for o in O:
    for v in sources(o,V):
        other=frozenset((j,i) if i==v else (i,j) for i,j in o)
        if other not in O: raise ValueError("bad flip")
        nbr[o].add(other)
        nbr[other].add(o)
visited=set()
totals=[]
for o in O:
    if o in visited: continue
    todo=[o]
    first=second=0
    while todo:
        d=todo.pop()
        if d in visited: continue
        visited.add(d)
        a,b=count(d)
        first+=a
        second+=b
        todo.extend(nbr[d]-visited)
    totals.append((first,second))
print("orientations",len(O),"class counts",sorted(totals),"e_(4,2)",sum(b-a for a,b in totals))
if sorted(totals)!=[(6,4)]*2+[(6,12)]*2: raise ArithmeticError("unexpected class counts")
