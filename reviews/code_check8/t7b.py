from lib import *
exec(open('t7.py').read().split("H=mk")[0].replace('print','(lambda *a:0)'))
H=mk(7,[(i,(i+1)%5) for i in range(5)]+[(5,i) for i in range(5)]+[(6,0),(6,1)])
# sum over F in power sums for netext, partition types
from collections import Counter
E=[(0,1),(0,2),(1,2),(0,3),(1,4),(2,5),(3,6)];c=Counter()
for m in range(128):
    F=[E[i] for i in range(7) if m>>i&1];p=list(range(7))
    for x,y in F: p=[p[x] if z==p[y] else z for z in p]
    c[tuple(sorted(Counter(p).values(),reverse=True))]+=(-1)**len(F)
print('p7',c[(7,)],'p43',c[(4,3)],'->',-7*c[(7,)]-12*c[(4,3)])
bl=0
from itertools import product
for a in (H,):
    for b in range(1,4):
        pass
