"""Locality test for a rooted injection. Fix G, sink v, b<=n/2.
bad O: AO with unique sink v, no principal up-set of size b.  crossing z: |up(z)|>b, every cover-size<b.
token holders: USO(v) with N_b>=2 (capacity N_b-1); two-sink AO {v,v'} with |up(v')|=b (capacity 1).
O may be sent to O* if they agree outside an up-set R' (common to both) with up(z) subset R', |R'|<=|up(z)|+L.
Max flow must saturate all bad O. usage flow.py L b file [max graphs]"""
import sys
from collections import defaultdict
from brute import g6
sys.setrecursionlimit(100000)
def aos(n,adj):
    """yield tuple below-masks 'up' : inn[x]=set of in-neighbours; acyclic, via source removal canonical: enumerate by greedy layers"""
    full=(1<<n)-1
    out=[]
    def rec(S,inn,last,placed):
        # Cartier-Foata: next layer = stable set I in S, each elt adjacent to an elt of last layer
        if S==0: out.append(tuple(inn)); return
        def ch(cands,cur,forb):
            for i,x in enumerate(cands):
                if forb>>x&1: continue
                c=cur|1<<x
                inn2=list(inn)
                yield c
                yield from ch(cands[i+1:],c,forb|adj[x])
        cands=[x for x in range(n) if S>>x&1 and (last is None or adj[x]&last)]
        for I in ch(cands,0,0):
            inn2=list(inn)
            for x in range(n):
                if I>>x&1: inn2[x]=adj[x]&placed
            rec(S&~I,inn2,I,placed|I)
    rec(full,[0]*n,None,0)
    return out
def ups(n,inn):
    up=[0]*n
    def f(x):
        if not up[x]:
            m=1<<x
            for y in range(n):
                if inn[x]>>y&1: m|=f(y)
            up[x]=m
        return up[x]
    for x in range(n): f(x)
    return up
pc=lambda m: bin(m).count('1')
def upsets(n,inn,lo,hi,contain=0):
    """all up-sets R (closed under in-nbrs) with size lo..hi containing 'contain'"""
    res=set(); up=ups(n,inn)
    seen={contain}; stack=[contain]
    while stack:
        R=stack.pop()
        if lo<=pc(R)<=hi: res.add(R)
        for x in range(n):
            if not R>>x&1:
                Q=R|up[x]
                if pc(Q)<=hi and Q not in seen: seen.add(Q); stack.append(Q)
    return res
def test(s,b,L):
    n,adj=g6(s); allO=aos(n,adj); assert len(set(allO))==len(allO)
    full=(1<<n)-1; fails=[]
    bysink=defaultdict(list)
    for O in allO:
        outm=0
        for x in range(n): outm|=O[x]
        sinks=[x for x in range(n) if not outm>>x&1]
        if len(sinks)==1: bysink[sinks[0]].append((O,None))
        elif len(sinks)==2: bysink[sinks[0]].append((O,sinks[1])); bysink[sinks[1]].append((O,sinks[0]))
    res=[]
    for v in range(n):
        bad=[];tok=defaultdict(list);cap={}
        for O,v2 in bysink[v]:
            up=ups(n,O)
            if v2 is None: N=sum(1 for x in range(n) if pc(up[x])==b)
            else: N=2 if pc(up[v2])==b else 1
            if N==0:
                keys=set()
                for z in range(n):
                    if pc(up[z])>b and all(pc(up[x])<b for x in range(n) if O[z]>>x&1):
                        for R in upsets(n,O,1,min(n,pc(up[z])+L),up[z]):
                            keys.add((R,tuple(O[x] for x in range(n) if not R>>x&1)))
                bad.append((O,keys))
            elif N>=2:
                cap[O]=N-1
                for R in upsets(n,O,b+1,min(n,2*b-1+L)):
                    tok[(R,tuple(O[x] for x in range(n) if not R>>x&1))].append(O)
        assert sum(cap.values())>=0
        used=defaultdict(list); unsat=0
        def aug(i,vis):
            for k in bad[i][1]:
                for O in tok.get(k,()):
                    if O in vis: continue
                    vis.add(O)
                    if len(used[O])<cap[O]: used[O].append(i); return True
                    for idx,j in enumerate(used[O]):
                        if aug(j,vis): used[O][idx]=i; return True
            return False
        for i in range(len(bad)):
            if not aug(i,set()): unsat+=1
        res.append((v,len(bad),sum(cap.values()),unsat))
    return res
if __name__=='__main__':
    L=int(sys.argv[1]);b=int(sys.argv[2]);lim=int(sys.argv[4]) if len(sys.argv)>4 else 10**9
    ng=nf=0; tb=0; shown=0
    for s in list(open(sys.argv[3]))[:lim]:
        s=s.split()[0]; r=test(s,b,L); ng+=1; tb+=sum(x[1] for x in r)
        f=[x for x in r if x[3]]
        if f:
            nf+=1
            if shown<4: shown+=1; print('  unsat',s,'(v,#bad,#tokens,unsat)',f)
    print(f'L={L} b={b} {sys.argv[3]}: graphs {ng}, bad O total {tb}, graphs where local flow fails {nf}',flush=True)
