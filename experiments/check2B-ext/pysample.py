# independent spot check (plain Python, own parser, sets): random graphs of F_n.  usage: pysample.py FILE COUNT SEED
import sys,random
from itertools import combinations as co
L=open(sys.argv[1]).read().split();random.seed(int(sys.argv[3]));L=random.sample(L,int(sys.argv[2]));tot=[0,0]
for s in L:
    n=ord(s[0])-63;bits=[(ord(c)-63)>>k&1 for c in s[1:] for k in range(5,-1,-1)];it=iter(bits);N=[set() for _ in range(n)]
    for j in range(1,n):
        for i in range(j):
            if next(it): N[i].add(j);N[j].add(i)
    V=set(range(n));st=lambda T:all(b not in N[a] for a,b in co(T,2))
    assert not any(st(T) for v in V for T in co(N[v],3)),s
    for a,b,c in co(range(n),3):
        if b in N[a] and c in N[a] and c in N[b]:
            for x in N[a]-N[b]-N[c]-{b,c}:
                for y in N[b]-N[a]-N[c]-{a,c}-N[x]:
                    assert not (N[c]-N[a]-N[b]-{a,b}-N[x]-N[y]),s
    assert any(st(T) for T in co(range(n),4)),s
    R={0};F=[0]
    while F:
        for w in N[F.pop()]-R: R.add(w);F.append(w)
    assert R==V
    C4=[(a,b,c,d) for a,c in co(range(n),2) if c not in N[a] for b,d in co(N[a]&N[c],2) if d not in N[b]]
    dom=all(V-{a,b,c,d}<=N[a]|N[b]|N[c]|N[d] for a,b,c,d in C4)
    # crossing homogeneous pair containing a given C4 side pair: grow the smallest homogeneous pair forced by the crossing, independent of x,z
    def cross():
        for a,b,c,d in C4:
            for A,B in (({a,b},{c,d}),({b,c},{d,a})):
                # least pair containing (A,B): any u mixed on A or B must be in A or B; branch
                todo=[(frozenset(A),frozenset(B))];seen=set()
                while todo:
                    A1,B1=todo.pop()
                    if (A1,B1) in seen: continue
                    seen.add((A1,B1))
                    if any(q not in N[p] for X in(A1,B1) for p,q in co(X,2)): continue
                    m=[u for u in V-A1-B1 if any(0<len(N[u]&X)<len(X) for X in(A1,B1))]
                    if not m: return True
                    todo+=[(A1|{m[0]},B1),(A1,B1|{m[0]})]
        return False
    assert cross()==(not dom),s
    tot[dom]+=1
print(sys.argv[1],'sample',len(L),'non-dominating',tot[0],'dominating',tot[1],'all consistent')
