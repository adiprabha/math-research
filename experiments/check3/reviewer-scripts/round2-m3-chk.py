import networkx as nx, subprocess, sys
from itertools import combinations as C, permutations as P
from collections import Counter
def free(n,a):
    for c in range(n):
        N=[u for u in range(n) if a[c]>>u&1]
        for x,y,z in C(N,3):
            if not(a[x]>>y&1 or a[x]>>z&1 or a[y]>>z&1): return False
    for t in C(range(n),3):
        if not all(a[x]>>y&1 for x,y in C(t,2)): continue
        L=[[u for u in range(n) if u not in t and [a[u]>>w&1 for w in t]==[int(w==v) for w in t]] for v in t]
        for x in L[0]:
            for y in L[1]:
                if a[x]>>y&1: continue
                for z in L[2]:
                    if not(a[x]>>z&1 or a[y]>>z&1): return False
    return True
st=Counter()
for n in range(4,10):
  p=subprocess.Popen(f"nauty-geng -q {'-c' if n==9 else ''} {n}",shell=True,stdout=subprocess.PIPE,text=True)
  for l in p.stdout:
    G=nx.from_graph6_bytes(l.strip().encode()); a=[0]*n
    for u,v in G.edges: a[u]|=1<<v;a[v]|=1<<u
    if not free(n,a): continue
    ad=lambda u,v:a[u]>>v&1
    stab=lambda s:not any(ad(u,v) for u,v in C(s,2))
    k4=any(stab(q) for q in C(range(n),4))
    if not k4:
      st['A']+=1
      T=[t for t in C(range(n),3) if stab(t)]; Ts=set(map(frozenset,T))
      E=[e for e in C(range(n),2) if stab(e)]
      cm=lambda e,f:not set(e)&set(f) and any(frozenset(t) in Ts for t in C(e+f,3))
      adj={e:{f for f in E if cm(e,f)} for e in E}
      i2=Counter(frozenset(e+f) for e,f in C(E,2) if f in adj[e])
      s13=Counter(frozenset(t+(v,)) for t in T for v in range(n) if v not in t); assert i2==s13
      s33=Counter(frozenset(t+u) for t in T for u in T if not set(t)&set(u)); i3=Counter()
      for e,f,g in C(E,3):
        if f in adj[e] and g in adj[e] and g in adj[f]:
          i3[frozenset(e+f+g)]+=1
          assert not(adj[e]&adj[f]&adj[g])
      for k in i3: assert i3[k]<=s33[k]; st[(i3[k],s33[k])]+=1
      # Lemma choose + local two-pair bound
      for t in T:
        for f in E:
          if set(t)&set(f): continue
          assert any(tuple(w for w in t if w!=u) not in adj[f] for u in t)
          for x in range(n):
            if x in t or x in f or not stab(f+(x,)): continue
            assert any(tuple(w for w in t if w!=u) not in adj[f] and ad(u,x) for u in t); st['ch']+=1
    elif nx.is_connected(G):
      st['B']+=1; nd=False
      for q in C(range(n),4):
        for c in ((q[0],q[1],q[2],q[3]),(q[0],q[2],q[1],q[3]),(q[0],q[1],q[3],q[2])):
          if not(all(ad(c[i],c[(i+1)%4]) for i in range(4)) and not ad(c[0],c[2]) and not ad(c[1],c[3])): continue
          Ei=[[] for _ in c];Z=[];D=[]
          for u in range(n):
            if u in c: continue
            N=[i for i in range(4) if ad(u,c[i])]
            if not N: Z.append(u)
            elif len(N)>2: D.append(u)
            else:
              i=[i for i in range(4) if set(N)=={i,(i+1)%4}]; Ei[i[0]].append(u)
          assert not any(ad(z,d) for z in Z for d in D)
          o=bool(Ei[0]+Ei[2]);v=bool(Ei[1]+Ei[3])
          if Z: assert o!=v and any(ad(z,e) for z in Z for F in Ei for e in F); nd=True;st['I']+=1
          else: assert all(Ei) and not any(stab(s) for s in C(range(n),5)); st['II']+=1
      if nd:
        cl=[s for r in range(2,n) for s in C(range(n),r) if all(ad(u,v) for u,v in C(s,2))]
        def hom(A,B):
          if set(A)&set(B): return False
          for u in range(n):
            if u in A or u in B: continue
            if len({ad(u,x) for x in A})>1 or len({ad(u,x) for x in B})>1: return False
          return any(ad(x,z) and ad(y,w) and not ad(x,w) and not ad(y,z) for x,y in P(A,2) for z,w in P(B,2))
        assert any(hom(A,B) for A,B in C(cl,2)); st['closure']+=1
      else: st['arc']+=1
  print(n,dict(st),flush=True)
# averaging identity, checked via chromatic polynomials in noncommuting-free form: number of colourings by type
