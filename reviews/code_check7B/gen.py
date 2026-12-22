import pynauty,pickle,sys
from lib import *
def canon(adj):
    n=len(adj); return pynauty.certificate(pynauty.Graph(n,adjacency_dict={v:list(bits(adj[v])) for v in range(n)}))
def claw_at(adj,v):
    for x,y,z in itertools.combinations(list(bits(adj[v])),3):
        if not(adj[x]>>y&1 or adj[x]>>z&1 or adj[y]>>z&1): return True
    return False
if __name__=='__main__':
    lev=[[0]]
    for n in range(2,int(sys.argv[1])+1):
        seen={}
        for adj in lev:
            for N in range(1,1<<(n-1)):
                # quick filter: new vertex claw as centre
                a=[adj[v]|((N>>v&1)<<(n-1)) for v in range(n-1)]+[N]
                if claw_at(a,n-1) or any(claw_at(a,v) for v in bits(N)) or has_net(a): continue
                k=canon(a)
                if k not in seen: seen[k]=a
        lev=list(seen.values()); g4=[a for a in lev if alpha(a)>=4]
        print(n,len(lev),len(g4),flush=True); pickle.dump(g4,open(f'g4_{n}.pkl','wb'))
        pickle.dump([a for a in lev if len(a)<=8],open(f'all_{n}.pkl','wb')) if n<=8 else None
