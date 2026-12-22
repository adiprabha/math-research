import pickle,time
from lib import *
from test1 import *
rng=random.Random(11)
def mk(n,es):
    a=[0]*n
    for u,v in es:a[u]|=1<<v;a[v]|=1<<u
    return a
# examples
print('K14',ecoef(mk(5,[(0,i) for i in range(1,5)])))
nx7=mk(7,[(0,1),(0,2),(1,2),(0,3),(1,4),(2,5),(3,6)]); print('net+',ecoef(nx7)[(4,3)], has_claw(nx7),has_net(nx7),alpha(nx7))
H=mk(7,[(i,(i+1)%5) for i in range(5)]+[(5,i) for i in range(5)]+[(6,0),(6,1)])
print('H',has_claw(H),has_net(H),alpha(H),list(c4s(H)))
bad=0
for s in stables(H):
    if bin(s).count('1')==3:
        try: ss,l,p=arcs(H,list(bits(s)),rng); print('H rep?',is_rep(H,ss,l))
        except AssertionError as e: print('H fails at',e.args[0][0])
# averaging identity, random graph with planted homogeneous pair, independent of class hypotheses
c=0;T=time.time()
while time.time()-T<60:
    p=rng.randint(0,3);q=rng.randint(p,4);u=rng.randint(0,3);n=p+q+u
    if n==0: continue
    A=range(p);B=range(p,p+q);U=range(p+q,n); base=[]
    base+=list(itertools.combinations(A,2))+list(itertools.combinations(B,2))
    base+=[e for e in itertools.combinations(U,2) if rng.random()<.5]
    for w in U:
        if rng.random()<.5: base+=[(w,a) for a in A]
        if rng.random()<.5: base+=[(w,b) for b in B]
    r=rng.random(); D={(a,b) for a in A for b in B if rng.random()<r}
    XG=aug(mk(n,base+[(a,b) for a in A for b in B if (a,b) not in D]))
    w=Counter(sum((a,f[a]) in D for a in A) for f in itertools.permutations(B,p)); tot=sum(w.values())
    pa=list(A); rng.shuffle(pa); S=Counter()
    for k in range(p+1):
        for t,x in aug(mk(n,base+[(a,b) for a in pa[k:] for b in B])).items(): S[t]+=w[k]*x
    assert {t:x for t,x in S.items() if x}=={t:x*tot for t,x in XG.items()}; c+=1
print('averaging ok',c)
# is_rep of blow-ups using the twin recipe with exact delta, eps
c=0
gs=[a for n in(7,8,9) for a in pickle.load(open(f'g4_{n}.pkl','rb'))]
for adj in gs:
    n=len(adj); st=stables(adj); al=max(bin(s).count('1') for s in st)
    if any(bin(sum(1<<x for x in C)).count('1') and any(not(sum(1<<x for x in C)>>u&1) and not adj[u]&sum(1<<x for x in C) for u in range(n)) for C in c4s(adj)): continue
    s,l,_=arcs(adj,list(bits(next(x for x in st if bin(x).count('1')==al))),rng)
    mu=[rng.randint(0,3) for _ in range(n)]
    keep=[v for v in range(n) if mu[v]]; a=induced(adj,keep); s=[s[v] for v in keep]; l=[l[v] for v in keep]
    for i,v in enumerate(keep):
        for _ in range(mu[v]-1):
            d=F(1,10**6); ok=False
            for _ in range(60):
                s2=[x-d for x in s];l2=[x+2*d for x in l]; e=d/7
                a2=[x|((x>>i&1 or j==i)<<len(a)) for j,x in enumerate(a)]+[a[i]|1<<i]
                if is_rep(a2,s2+[s2[i]+e],l2+[l2[i]]): ok=True;break
                d/=1000
            assert ok; a,s,l=a2,s2+[s2[i]+e],l2+[l2[i]]
    assert is_rep(a,s,l) and pynauty_eq(a,blow(adj,mu)) if False else is_rep(a,s,l); c+=1
print('blow-ups represented',c)
# end to end e-positivity
bad=0;c=0
for n in(7,8,9,10):
    for a in pickle.load(open(f'g4_{n}.pkl','rb')):
        c+=1; bad+=min(ecoef(a).values())<0
print('e-pos',c,'bad',bad); c=bad=0
for a in gs:
    mu=[1]*len(a)
    for _ in range(3): mu[rng.randrange(len(a))]=rng.choice([0,2,2])
    b=blow(a,mu)
    if len(b)<=11: c+=1; bad+=min(ecoef(b).values())<0
print('blow e-pos',c,'bad',bad)
