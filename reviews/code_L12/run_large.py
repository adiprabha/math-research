from common import *
import random,time,sys
random.seed(int(sys.argv[1]));T=float(sys.argv[2])
ed=list(C(range(6),2)); LK6=[sum(1<<j for j,f in enumerate(ed) if f!=e and set(e)&set(f)) for e in ed]
L=[('a',i) for i in range(6)]+[('b',i) for i in range(6)]+[('c',p) for p in ed]
def meet(x,y):
    if x[0]>y[0]:x,y=y,x
    k=x[0]+y[0]
    if k=='ab':return x[1]!=y[1]
    if k in('ac','bc'):return x[1] in y[1]
    if k=='cc':return not set(x[1])&set(y[1])
    return False
SCH=[sum(1<<j for j,y in enumerate(L) if i!=j and not meet(x,y)) for i,x in enumerate(L)]
assert all(bin(a).count('1')==16 for a in SCH)
for G in(LK6,SCH):assert good(G) and stables(G,3)
def bias(G,n):
    "choose union of disjoint triples when possible (rich in e3), else random"
    vs=set();tr=stables(G,3)
    if random.random()<.7:
        random.shuffle(tr)
        for t in tr:
            if len(vs)+3<=n and not vs&set(t):vs|=set(t)
    r=[v for v in range(len(G)) if v not in vs];random.shuffle(r)
    return sorted(list(vs)+r[:n-len(vs)])
st=Counter();seen=set();t0=time.time()
while time.time()-t0<T:
    name,G=random.choice([('LK6',LK6),('SCH',SCH),('SCH',SCH)])
    n=random.choice([8,9,10,11,12,12]);vs=tuple(bias(G,n))
    if (name,vs) in seen:continue
    seen.add((name,vs));A=induced(G,vs);assert good(A)
    r=Ring(A);P=Pieces(A);full=(1<<n)-1;S=tuple(range(n));e=eexp(A)
    assert min(e.values())>=0
    for lam in parts(n):assert r.m(lam).get(full,0)==e[lam]
    st[(name,n,'graphs')]+=1
    if n%2==0:
        w=0
        for h,t in P.pyramids(S,'p'):w+=size(t);st['blocktop']+=size(t)==3
        assert w==e[(n//2,n//2)],('S4',name,vs,w); st[(name,n,'S4 pyr weight')]+=w
    for b,c in pairs_bc(n):
        LR=mul(r.L[c],r.R[b]).get(full,0); lam=tuple(sorted((b+c,b),reverse=True))
        if LR-e[lam]>150000: st['inj skipped (domain>150000)']+=1;continue
        d,bl=inject(P,b,c,random.randrange(6))
        assert LR-d==e[lam]; st[('inj',n,b,c,'graphs')]+=1;st[('inj',n,b,c,'blocktop')]+=bl
for k,v in sorted(st.items(),key=str):print(k,v)
