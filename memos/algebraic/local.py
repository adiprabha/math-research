"""Exact exploration. For CN-free / net-containing claw-free graphs alpha=3: per-nonedge transport slack
3F(a-1,b-1)(G-xy) - sum_{z: xyz stable}[F(a-2,b-1)+F(a-1,b-2)](G-xyz), b>=2, convention F(p,0)=2u."""
import subprocess,sys
from collections import Counter,defaultdict
from itertools import combinations
from brute import g6
def tables(n,adj):
    full=(1<<n)-1
    st=[[] for _ in range(n)]
    for i in range(n):
        st[i].append((1<<i,1))
        for j in range(i+1,n):
            if not adj[i]>>j&1:
                st[i].append((1<<i|1<<j,-1))
                for k in range(j+1,n):
                    if not (adj[i]|adj[j])>>k&1: st[i].append((1<<i|1<<j|1<<k,1))
    A=[0]*(full+1);A[0]=1;T=[0]*(full+1)
    for S in range(1,full+1):
        x=0
        for i in range(n):
            if S>>i&1:
                y=0
                for t,s in st[i]:
                    if t&~S==0: y+=s*A[S^t]
                if x==0 and T[S]==0 and (S&-S)==1<<i: T[S]=y
                x+=y
        A[S]=x
    return st,A,T
def subs(M,k):
    v=[1<<i for i in range(M.bit_length()) if M>>i&1]
    for c in combinations(v,k): yield sum(c)
def main(n,mode):
    p1=subprocess.Popen(['./geng','-cq',str(n)],stdout=subprocess.PIPE)
    out=subprocess.run(['./tp',mode,'3','l'],stdin=p1.stdout,capture_output=True,text=True).stdout.split('\n') if mode=='cn' else NETS[n]
    bad=Counter();tot=Counter();ex={}
    for s in out:
        if not s: continue
        s=s.split()[0]
        n,adj=g6(s); st,A,T=tables(n,adj)
        memo={}
        def F(M,p,q):
            u=bin(M).count('1')*T[M]
            if min(p,q)==0: return 2*u
            key=(M,p)
            if key not in memo: memo[key]=p*q*sum(T[S]*T[M^S] for S in subs(M,p))-u
            return memo[key]
        full=(1<<n)-1
        for b in range(2,n//2+1):
            a=n-b
            for i in range(n):
                for t,sg in st[i]:
                    if sg==-1:
                        H=full^t
                        sl=3*F(H,a-1,b-1)
                        for j in range(n):
                            for t3,s3 in st[j]:
                                if s3==1 and t3!=1<<j and t3&t==t:
                                    K=full^t3; sl-=F(K,a-2,b-1)+F(K,a-1,b-2)
                        tot[a,b]+=1
                        if sl<0:
                            bad[a,b]+=1
                            if (a,b) not in ex or sl<ex[a,b][0]: ex[a,b]=(sl,s,[k for k in range(n) if t>>k&1])
    print(n,mode,'tested',dict(tot),'negative',dict(bad),ex,flush=True)
if __name__=='__main__':
    for n in (5,6,7,8): main(n,'cn')
