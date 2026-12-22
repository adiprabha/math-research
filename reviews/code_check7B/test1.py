import pickle,sys,time
from lib import *
from gen import canon,claw_at
rng=random.Random(7)
stat=Counter()
def fullcheck(adj,allchoices=True):
    n=len(adj); st=stables(adj); al=max(bin(s).count('1') for s in st); st4=[s for s in st if bin(s).count('1')>=4]
    check(al>=4,'alpha',adj); stat['graphs']+=1; stat['alpha%d'%al]+=1
    nd=[]
    for C in c4s(adj):
        stat['C4']+=1
        if check_c4(adj,C,st4,al): nd.append(C)
        else: stat['C4 typeII']+=1
    if nd:
        stat['nonPCA branch']+=1
        for C in (nd if allchoices else rng.sample(nd,min(3,len(nd)))):
            for _ in range(2):
                A,B,(a1,a2,b1,b2)=closure(adj,C,rng); stat['closures']+=1
                U=((1<<n)-1)&~(A|B)
                check(adj[a1]>>b1&1 and adj[a2]>>b2&1 and not adj[a1]>>b2&1 and not adj[a2]>>b1&1,'crossing',adj)
                for X in (1<<a1|1<<a2|1<<b1, 1<<b1|1<<b2|1<<a1):
                    H=induced(adj,list(bits(U|X)))
                    check(len(H)<n and conn(H) and alpha(H)==al and not has_claw(H) and not has_net(H),'reduction',adj)
    else:
        stat['PCA branch']+=1
        ms=[s for s in st if bin(s).count('1')==al]
        for s in (ms if allchoices else rng.sample(ms,min(3,len(ms)))):
            ss,l,p=arcs(adj,list(bits(s)),rng); stat['arc models']+=1; stat['path' if p else 'cycle']+=1
            check(is_rep(adj,ss,l),'PCA rep',adj)
if __name__=='__main__':
    if sys.argv[1]=='ex':
        for n in map(int,sys.argv[2:]):
            for a in pickle.load(open(f'g4_{n}.pkl','rb')): fullcheck(a)
            print(n,dict(stat),flush=True)
    else:
        T=time.time()+int(sys.argv[2]); tgt=int(sys.argv[3])
        while time.time()<T:
            # start: path or cycle seed, or random blow up/arcs, then random class-preserving extensions
            r=rng.random(); k=rng.randint(7,10)
            if r<.35: adj=[(1<<((i+1)%k))|(1<<((i-1)%k)) for i in range(k)]; 
            else:
                # random unit arcs
                k=rng.randint(8,13); w=rng.uniform(.12,.3); xs=[rng.random() for _ in range(k)]
                adj=[sum(1<<j for j in range(k) if j!=i and min((xs[i]-xs[j])%1,(xs[j]-xs[i])%1)<=w) for i in range(k)]
            if not conn(adj) or has_claw(adj) or has_net(adj) : continue
            fails=0
            while len(adj)<tgt and fails<4000:
                n=len(adj)
                if rng.random()<.8:
                    v=rng.randrange(n);N=adj[v]|1<<v
                    for _ in range(rng.randint(0,3)): N^=1<<rng.randrange(n)
                else: N=rng.getrandbits(n)&rng.getrandbits(n)
                if not N: continue
                a=[adj[v]|((N>>v&1)<<n) for v in range(n)]+[N]
                if claw_at(a,n) or any(claw_at(a,v) for v in bits(N)) or has_net(a): fails+=1;continue
                adj=a
            if alpha(adj)>=4: fullcheck(adj,False)
        print(dict(stat))
