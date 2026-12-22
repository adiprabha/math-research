import random,time
from ident import *
import strucheck as sc
random.seed(7);t0=time.time();bad=collections.Counter();st=collections.Counter();ex={}
# A: identity (3) on arbitrary graphs with homogeneous clique pair (claws etc. allowed)
for _ in range(400):
    r=random.randint(1,3);s=random.randint(r,4);e=random.randint(0,3);n=r+s+e;N=[0]*n
    def add(a,b): N[a]|=1<<b;N[b]|=1<<a
    A=(1<<r)-1;B=((1<<s)-1)<<r
    for i in range(r):
        for j in range(i): add(i,j)
        for j in range(r,r+s):
            if random.random()<.5: add(i,j)
    for i in range(r,r+s):
        for j in range(r,i): add(i,j)
    for x in range(r+s,n):
        if random.random()<.5: [add(x,i) for i in range(r)]
        if random.random()<.5: [add(x,i) for i in range(r,r+s)]
        for y in range(r+s,x):
            if random.random()<.5: add(x,y)
    Y=collections.Counter()
    for p,M,pl in avg(n,N,A,B):
        for t,c in ptypes(n,M).items(): Y[t]+=p*c
    st['identity random',{t:c for t,c in Y.items() if c}==ptypes(n,N)]+=1
print(dict(st),flush=True)
# B: random growth of claw/net-free graphs to 13-18 vertices
while time.time()-t0<400:
    q=random.choice([7,8,8,9,9,10,10,11,12,13]);lin=random.random()<.35
    N=[0]*q
    for i in range(q-(1 if lin else 0)): j=(i+1)%q; N[i]|=1<<j;N[j]|=1<<i
    target=random.randint(12,17);tries=0
    while len(N)<target and tries<300:
        tries+=1;n=len(N);v=random.randrange(n);S=N[v]|1<<v
        cand=0
        for u in bits(S): cand|=N[u]
        for _ in range(random.choice([0,1,1,2,2,3])):S^=1<<random.choice(list(bits(cand|S)))
        if not S: continue
        M=[N[i]|(1<<n if S>>i&1 else 0) for i in range(n)]+[S]
        if hasclaw(M) or hasnet(M): continue
        N=M
    n=len(N);m,Ss=maxind(n,N)
    if m<4: continue
    pairs=set()
    for S in random.sample(Ss,min(2,len(Ss))):
        try: st[analyse(n,N,S,m,pairs)+f' n={n}']+=1
        except Bad as e: bad[str(e)]+=1;ex.setdefault(str(e),(N,bin(S)))
    for A,B in pairs:
        st['pair size',tuple(sorted((bin(A).count('1'),bin(B).count('1'))))]+=1
        if min(bin(A).count('1'),bin(B).count('1'))<=4 and max(bin(A).count('1'),bin(B).count('1'))<=6:
            for p,M,pl in avg(n,N,A,B):
                if hasclaw(M) or hasnet(M) or classes(M)>=classes(N): bad['Gf']+=1
print(dict(st));print(dict(sc.stat));print('BAD',dict(bad),ex)
