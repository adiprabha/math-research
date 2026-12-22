"""All CN-free graphs (alpha<=amax), up to iso, by vertex extension. Graph = list of adjacency bitmasks."""
from itertools import combinations
import pickle, sys, subprocess
def g6(n,adj):
    bits=[adj[j]>>i&1 for j in range(n) for i in range(j)]
    bits+=[0]*(-len(bits)%6)
    return chr(63+n)+''.join(chr(63+int(''.join(map(str,bits[k:k+6])),2)) for k in range(0,len(bits),6))
def ung6(s):
    n=ord(s[0])-63; bits=[int(c) for ch in s[1:] for c in format(ord(ch)-63,'06b')]
    adj=[0]*n;k=0
    for j in range(n):
        for i in range(j):
            if bits[k]: adj[i]|=1<<j; adj[j]|=1<<i
            k+=1
    return adj
def canon(strs):
    r=subprocess.run(['nauty-labelg','-q'],input='\n'.join(strs)+'\n',capture_output=True,text=True,check=True)
    return r.stdout.split()
def alpha_le(n,adj,a):
    return not any(all(not adj[i]>>j&1 for i,j in combinations(S,2)) for S in combinations(range(n),a+1))
def is_claw(adj,S):
    return any(all(adj[c]>>x&1 for x in S if x!=c) and all(not adj[x]>>y&1 for x,y in combinations([s for s in S if s!=c],2)) for c in S)
def is_net(adj,S):
    m=sum(1<<s for s in S)
    d={s:bin(adj[s]&m).count('1') for s in S}
    if sorted(d.values())!=[1,1,1,3,3,3]: return False
    c=[s for s in S if d[s]==3]
    if not all(adj[x]>>y&1 for x,y in combinations(c,2)): return False
    return all(any(adj[x]>>s&1 for s in S if d[s]==1) for x in c)
def ok_new(n,adj,a):
    v=n-1
    for S in combinations(range(v),3):
        if is_claw(adj,S+(v,)): return False
    for S in combinations(range(v),a):
        if all(not adj[i]>>j&1 for i,j in combinations(S+(v,),2)): return False
    for S in combinations(range(v),5):
        if is_net(adj,S+(v,)): return False
    return True
def gen(N,a=3,net=True):
    lev={1:[[0]]}
    for n in range(2,N+1):
        seen=set()
        for g in lev[n-1]:
            for nb in range(1<<(n-1)):
                adj=[g[i]|((nb>>i&1)<<(n-1)) for i in range(n-1)]+[nb]
                if not ok_new(n,adj,a): continue
                seen.add(g6(n,adj))
        lev[n]=[ung6(x) for x in sorted(set(canon(sorted(seen))))]; print(n,len(lev[n]),flush=True)
    return lev
if __name__=="__main__":
    lev=gen(int(sys.argv[1])); pickle.dump(lev,open('cn3.pkl','wb'))
