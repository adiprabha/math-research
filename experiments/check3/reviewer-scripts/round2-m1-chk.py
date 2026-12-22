from fractions import Fraction as F
import random, itertools, networkx as nx, subprocess
from math import comb
r=[F(2),F(3),F(7)]; e3=42; q=[21,14,6]
for b in range(1,7):
  for d in range(1,7):
    K=sum(q[k]**b*r[k]**d for k in range(3)); m=min(b,d)
    base=lambda t: t**0
    def f(ex): return e3**ex*(sum(x**(b-d) for x in q) if b>d else sum(x**(d-b) for x in r) if b<d else 3)
    assert f(m)==K
    if f(b)!=K: print("printed (c) fails b,d=",b,d, K, f(b)) if b<=3 else None
# starts formula on small graphs: c_(b+d,b) = m_lambda evaluation; compare K coefficient, and positivity
def stable(G):
  V=list(G); return [frozenset(c) for i in range(1,5) for c in itertools.combinations(V,i) if not any(G.has_edge(x,y) for x,y in itertools.combinations(c,2))]
def ok(G):
  V=list(G)
  for v in V:
    for c in itertools.combinations(G[v],3):
      if not any(G.has_edge(x,y) for x,y in itertools.combinations(c,2)): return False
  for c in itertools.combinations(V,3):
    if all(G.has_edge(x,y) for x,y in itertools.combinations(c,2)):
      o=[[x for x in V if x not in c and [G.has_edge(x,y) for y in c]==[j==i for j in range(3)]] for i in range(3)]
      for t in itertools.product(*o):
        if not any(G.has_edge(x,y) for x,y in itertools.combinations(t,2)): return False
  return True
def mul(f,g):
  h={}
  for a,x in f.items():
    for b,y in g.items():
      if not a&b: h[a|b]=h.get(a|b,0)+x*y
  return {k:v for k,v in h.items() if v}
def add(f,g,c=1):
  h=dict(f)
  for k,v in g.items(): h[k]=h.get(k,0)+c*v
  return {k:v for k,v in h.items() if v}
def pw(E,n):
  e1,e2,e3=E; P=[{0:3},e1,add(mul(e1,e1),e2,-2)]
  while len(P)<=n: P.append(add(add(mul(e1,P[-1]),mul(e2,P[-2]),-1),mul(e3,P[-3])))
  return P
cnt=0;mn=9;bad=0
for n in range(3,8):
  for l in subprocess.run(['nauty-geng','-q',str(n)],capture_output=True,text=True).stdout.split():
    G=nx.from_graph6_bytes(l.encode()); S=stable(G)
    if any(len(s)==4 for s in S) or not ok(G): continue
    s=[{} for _ in range(4)]
    for t in S: s[len(t)][sum(1<<x for x in t)]=1
    pr=pw(s[1:],n); pq=pw([s[2],mul(s[1],s[3]),mul(s[3],s[3])],n); full=2**n-1
    cnt+=1
    for b in range(1,(n-1)//2+1):
      d=n-2*b; m=min(b,d)
      E=mul(pq[b],pr[d]).get(full,0); K=(pq[b-d] if b>d else pr[d-b])
      for _ in range(m): K=mul(K,s[3])
      K=K.get(full,0) 
      mn=min(mn,E-K); bad+=E<K
      if b>d and K: nz=globals().get('nz',0)+1
print("graphs",cnt,"min E-K",mn,"neg",bad,"b>d with K!=0:",nz)
