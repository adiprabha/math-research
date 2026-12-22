import sys
from collections import Counter,deque
from brute import g6
from local import tables
import subprocess
def ecc(n,adj,v):
    d={v:0};q=deque([v])
    while q:
        x=q.popleft()
        for y in range(n):
            if adj[x]>>y&1 and y not in d: d[y]=d[x]+1;q.append(y)
    return max(d.values()),d
def lexbfs_last(n,adj,start):
    lab={v:() for v in range(n)};lab[start]=(99,);order=[];
    for i in range(n):
        v=max(lab,key=lambda x:(lab[x],-x)); del lab[v]; order.append(v)
        for w in lab:
            if adj[v]>>w&1: lab[w]=lab[w]+(n-i,)
    return order[-1]
def subset_pow(n,adj):pass
for n in map(int,sys.argv[1:]):
  for al in (2,3):
    R=subprocess.run(['./good','x'],stdin=open(f'cn{n}_{al}.g6'),capture_output=True,text=True).stdout.split('\n')
    c=Counter();ex={}
    for l in R:
        if not l: continue
        s,g,sm=l.split(); g=int(g,16); n,adj=g6(s); c['G']+=1
        st,A,T=tables(n,adj); full=2**n-1
        deg=[bin(a).count('1') for a in adj]; t=[T[full^(1<<v)] for v in range(n)]
        E=[ecc(n,adj,v)[0] for v in range(n)]
        nminl=[v for v in range(n) if not any(w!=v and (adj[w]|1<<w)&~(adj[v]|1<<v)==0 and (adj[w]|1<<w)!=(adj[v]|1<<v) for w in range(n))]
        def chk(name,cand,allv):
            cand=list(cand); r=[g>>v&1 for v in cand]
            ok=all(r) if allv else any(r)
            if not ok: c[name]+=1; ex.setdefault(name,s)
        chk('maxTdel_all',[v for v in range(n) if t[v]==max(t)],True)
        chk('mindeg_all',[v for v in range(n) if deg[v]==min(deg)],True)
        chk('mindeg_any',[v for v in range(n) if deg[v]==min(deg)],False)
        chk('maxecc_all',[v for v in range(n) if E[v]==max(E)],True)
        chk('maxecc_any',[v for v in range(n) if E[v]==max(E)],False)
        m=min((-E[v],deg[v]) for v in range(n))
        chk('maxecc_mindeg_all',[v for v in range(n) if (-E[v],deg[v])==m],True)
        chk('Nmin_all',nminl,True)
        chk('Nmin_any',nminl,False)
        # last layer min degree
        for nm,f in (('bfs2_lastlayer_all',True),('bfs2_lastlayer_any',False)):
            for s0 in range(n):
                e,d=ecc(n,adj,s0); L=[v for v in range(n) if d[v]==e]; md=min(deg[v] for v in L)
                chk(nm,[v for v in L if deg[v]==md],f)
        # every nbr-avg: avg of Q over closed cliques? skip
        chk('lexbfs2',[lexbfs_last(n,adj,lexbfs_last(n,adj,s0)) for s0 in range(n)],True)
        # nonadjacent pair of good vertices; good set not a clique
        gv=[v for v in range(n) if g>>v&1]
        if g==full: c['allgood']+=1
        if all(adj[x]>>y&1 for x in gv for y in gv if x!=y) and any(d<n-1 for d in deg): c['good set is clique']+=1; ex.setdefault('good set is clique',s)
    print(n,al,dict(c),ex,flush=True)
