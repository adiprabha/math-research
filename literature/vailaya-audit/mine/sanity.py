import sys,time,random; sys.path.insert(0,sys.argv[1])
from csf import *
import pynauty
def cert(n,adj):
    g=pynauty.Graph(n,adjacency_dict={i:[j for j in range(n) if adj[i]>>j&1] for i in range(n)}); return pynauty.certificate(g)
# controls
print('claw',show(e_exp(4,graph(4,[(0,1),(0,2),(0,3)]))))
for n in range(1,9):
    assert e_exp(n,graph(n,[(i,j) for i in range(n) for j in range(i)]))=={(n,):factorial(n)}
print('K_n = n! e_n ok n<=8'); print('P3',show(e_exp(3,graph(3,[(0,1),(1,2)])))); 
net=[(0,1),(1,2),(0,2),(0,3),(1,4),(2,5)]; print('net',show(e_exp(6,graph(6,net))))
def seqs(n):
    """cyclic f: Z_n->{0..n-1}, f(i+1)>=f(i)-1"""
    def rec(p):
        if len(p)==n:
            if p[0]>=p[-1]-1: yield tuple(p)
            return
        for x in range(max(0,p[-1]-1),n): yield from rec(p+[x])
    for a in range(n): yield from rec([a])
def fgraph(f):
    n=len(f); return graph(n,[(i,(i+j)%n) for i in range(n) for j in range(1,f[i]+1)])
def connected(n,adj):
    s=1;o=0
    while s!=o:
        o=s
        for i in range(n):
            if s>>i&1: s|=adj[i]
    return s==(1<<n)-1
NM=int(sys.argv[2]); classes={}
for n in range(1,NM+1):
    t=time.time(); seen=set(); cl={}; nf=0
    for f in seqs(n):
        nf+=1; a=tuple(fgraph(f))
        if a in seen: continue
        seen.add(a); c=cert(n,list(a)); cl.setdefault(c,a)
    neg=0;mn=None;conn=0;twin=0
    for a in cl.values():
        a=list(a); conn+=connected(n,a)
        cn=[a[i]|1<<i for i in range(n)]; twin+=len(set(cn))<n
        d=e_exp(n,a)
        if min(d.values())<0: neg+=1; print('NEGATIVE',n,a,d)
    classes[n]=set(cl); print(f'n={n} models={nf} labelled={len(seen)} iso={len(cl)} connected={conn} with_twins={twin} negative={neg} t={time.time()-t:.1f}',flush=True)
# independent generator cross-check: random real arcs, literal definition (closed arcs, no containment)
random.seed(1)
for n in range(1,8):
    got=set(); tries=0
    while tries<60000 and len(got)<len(classes[n]):
        tries+=1; M=2*n+random.randrange(0,4*n); den=M
        st=random.sample(range(M),n) if n<=M else None; L0=random.randrange(0,M)
        ar=[(s,max(0,min(M-1,L0+random.randrange(-2,3)*random.randrange(0,3)))) for s in st]
        P=[frozenset((s2+x)%(2*M) for x in range(2*l+1)) for s2,l in ((2*s,l) for s,l in ar)]
        # half-integer points detect containment/intersection of integer-endpoint arcs exactly, l<M
        if any(P[i]<=P[j] for i in range(n) for j in range(n) if i!=j): continue
        got.add(cert(n,graph(n,[(i,j) for i in range(n) for j in range(i) if P[i]&P[j]])))
    print('random arcs n',n,'classes found',len(got),'of',len(classes[n]),'all inside:',got<=classes[n],'tries',tries)
print('cycle powers')
bad=0;tot=0
for n in range(3,13):
    for k in range(1,n//2+1):
        d=e_exp(n,graph(n,[(i,(i+j)%n) for i in range(n) for j in range(1,k+1)])); tot+=1
        if min(d.values())<0: bad+=1; print('NEG',n,k)
print('C_n^k tested',tot,'negative',bad)
# worked examples
print('ex pca',show(e_exp(6,graph(6,[(0,1),(1,2),(2,3),(3,4),(4,5),(5,0),(0,2),(5,1)]))))
print('ex stanstem',show(e_exp(7,graph(7,[(0,1),(1,2),(0,2),(2,3),(3,4),(3,5),(4,5),(4,6),(5,6)]))))
