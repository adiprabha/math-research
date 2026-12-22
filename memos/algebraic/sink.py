"""Test the prescribed-sink inequality Q_b(v): b*sum_{B not ni v,|B|=b} T(B)T(V-B) >= T(G) for all 1<=b<=n-1.
usage: sink.py n mode(cn|net|all2)"""
import subprocess,sys
from collections import Counter
from brute import g6
from local import tables
def run(n,mode,verbose=6):
    p1=subprocess.Popen(['./geng','-cq',str(n)],stdout=subprocess.PIPE)
    args=['./tp','cn','3','l'] if mode=='cn' else ['./tp','net','0' ,'l']
    if mode=='cn2': args=['./tp','cn','2','l']
    out=subprocess.run(args,stdin=p1.stdout,capture_output=True,text=True).stdout.split('\n')
    c=Counter(); shown=0; failb=Counter()
    for s in out:
        if not s: continue
        s=s.split()[0]; n,adj=g6(s); st,A,T=tables(n,adj); full=(1<<n)-1
        good=[]; fb=[]
        P=[[0]*n for _ in range(n)]
        for S in range(1,full):
            w=T[S]*T[full^S]
            if w:
                b=bin(S).count('1')
                for v in range(n):
                    if not S>>v&1: P[v][b]+=b*w
        for v in range(n):
            f=[b for b in range(1,n) if P[v][b]<T[full]]
            if not f: good.append(v)
            for b in f: failb[b]+=1
        simp=[v for v in range(n) if all((adj[v]&~(1<<w)&~adj[w])==0 for w in range(n) if adj[v]>>w&1)]
        c['graphs']+=1; c['somev']+=bool(good); c['allv']+=len(good)==n; c['has_simplicial']+=bool(simp); c['simplicial_v']+=len(simp); c['simplicial_good']+=len(set(simp)&set(good))
        if not good and shown<verbose:
            shown+=1; print('  none good:',s,'T',T[full],[[P[v][b]-T[full] for b in range(1,n)] for v in range(n)])
    print(n,mode,dict(c),'fails by b',dict(failb),flush=True)
if __name__=='__main__':
    m=sys.argv[1]
    for n in map(int,sys.argv[2:]): run(n,m)
