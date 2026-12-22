# n=8,9 : paths only (no target enumeration). in-weight, out-weight, number of peelable pairs, and in-weight if all weights were 1
from lib import *
import itertools,sys,random
from fractions import Fraction as F
n=int(sys.argv[1]);stride=int(sys.argv[2]);NB=int(sys.argv[3])
st=dict(graphs=0,starts=0,paths=0,targets=0,maxin=F(0),maxin_unweighted=0,in1=0);ks={}
def run(a):
    B=[((1<<n)-1)&~a[v]&~(1<<v) for v in range(n)];full=(1<<n)-1
    pairs=[1<<i|1<<j for i in range(n) for j in range(i) if B[i]>>j&1]
    trip=[1<<i|1<<j|1<<k for i,j,k in itertools.combinations(range(n),3) if B[i]>>j&1 and B[i]>>k&1 and B[j]>>k&1]
    ts=set(trip)
    com=lambda e,f: e&f==0 and any((e|f)&~(1<<v) in ts for v in bits(e|f))
    mc=com; dc=lambda u,v: bool(B[u]>>v&1)
    top=lambda H,g,c:(H[0]|{g},H[1]|{(g,h) for h in H[0] if not c(g,h)})
    def src(H): t={y for x,y in H[1]};return [g for g in H[0] if g not in t]
    snk=lambda H:[g for g in H[0] if all(x!=g for x,y in H[1])]
    E=(frozenset(),frozenset())
    memo={}
    def heaps(kind,S): # bases built from pairs only (big pieces omitted: only weakens the test)
        if not S: return {E}
        if (kind,S) not in memo:
            r=set()
            for g in (pairs if kind else range(n)):
                s=g if kind else 1<<g
                if s&~S==0:
                    for H in heaps(kind,S&~s): r.add(top(H,g,mc if kind else dc))
            memo[kind,S]=r
        return memo[kind,S]
    st['graphs']+=1
    for b in range(1,n//2+1):
        d=n-2*b
        if d<1: continue
        m=min(b,d)
        if m<2: continue
        c=3 if b==d else 1;inn={};cnt={}
        for Ts in itertools.permutations(trip,m):
            u=0
            for T in Ts:
                if u&T: break
                u|=T
            else:
                R=full&~u
                bases=[(M,E) for M in heaps(1,R) if len(snk(M))==1] if b>d else [(E,x) for x in heaps(0,R) if len(snk(x))==1] if b<d else [(E,E)]
                if len(bases)>NB: bases=random.sample(bases,NB)
                for s0 in bases:
                    st['starts']+=1;out=F(0);cur=[(s0[0],s0[1],F(1))]
                    for T in Ts:
                        nx=[]
                        for M,D,wt in cur:
                            for v in bits(T):
                                e=T&~(1<<v)
                                if D[0] and not any(a[v]>>x&1 for x in D[0]): continue
                                if M[0] and all(mc(e,g) for g in M[0]): continue
                                M2,D2=top(M,e,mc),top(D,v,dc)
                                k=sum(1 for f in src(M2) for x in src(D2) if f|1<<x in ts)
                                ks[k]=ks.get(k,0)+1;nx.append((M2,D2,wt/k))
                        cur=nx
                    for M,D,wt in cur:
                        out+=wt;inn[M,D]=inn.get((M,D),0)+wt;cnt[M,D]=cnt.get((M,D),0)+1;st['paths']+=1
                    assert out>=c,(a,b,d,Ts,s0)
        for t in inn:
            assert inn[t]<=1
            st['in1']+=inn[t]==1
        if inn:
            st['targets']+=len(inn);st['maxin']=max(st['maxin'],max(inn.values()));st['maxin_unweighted']=max(st['maxin_unweighted'],max(cnt.values()))
random.seed(3);i=0
# complements: B K4-free <=> alpha<=3; claw/net-free filter
for a in geng(n):
    if clawfree(a) and alpha(a)<=3 and netfree(a):
        i+=1
        if i%stride==0: run(a)
print(n,'class',i,{k:str(v) for k,v in st.items()},'k-histogram',ks)
