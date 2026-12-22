# hypotheses alpha>=4 : which statements fail at alpha=3 (claw-free, net-free, connected)
from strucheck import *
import collections
c=collections.Counter();ex={}
for n in (6,7,8,9):
  for s in open(f'a3_{n}.g6'):
    s=s.strip();n,N=rd(s);m,Ss=maxind(n,N)
    for S in Ss:
        an=list(bits(S));cl=[N[v]|1<<v for v in range(n)];sup=[x&S for x in cl]
        lk=set();F=lambda s:sum(1<<v for v in range(n) if sup[v]==1<<s)
        for v in range(n):
            if bin(sup[v]).count('1')==2: lk.add(sup[v])
            else:
                for u in bits(N[v]):
                    if bin(sup[u]).count('1')==1 and sup[u]!=sup[v]: lk.add(sup[u]|sup[v])
        c['sets']+=1
        if len(lk)==3: c['triangle wings']+=1
        else:
            c['path wings']+=1
            mid=next(a for a in an if all(l>>a&1 for l in lk))
            for K in ext(N,1<<mid):
                en=0
                for v in bits(K): en|=N[v]
                if ind3(N,en&~K): c['L7 fails (path, alpha=3)']+=1; ex.setdefault('L7',(s,bin(S)))
print(dict(c),ex)
