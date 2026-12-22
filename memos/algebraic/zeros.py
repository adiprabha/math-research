import subprocess
from itertools import combinations
from collections import Counter
from brute import g6
from local import tables
c=Counter()
for n in (6,7,8,9):
    for s in open(f'cn{n}_3.g6'):
        n,adj=g6(s); st,A,T=tables(n,adj); full=2**n-1
        w=0
        for S in range(1,full+1):
            if bin(S).count('1')>w and all(adj[i]&S==S^(1<<i) for i in range(n) if S>>i&1): w=bin(S).count('1')
        for b in range(2,n//2+1):
            a=n-b
            F=a*b*sum(T[S]*T[full^S] for S in range(1,full) if bin(S).count('1')==a)-n*T[full]
            if F==0: c[(a,b),'omega>a' if w>a else 'omega<=a']+=1
            elif w>a: c[(a,b),'omega>a but c>0']+=1
print(sorted(c.items()))
