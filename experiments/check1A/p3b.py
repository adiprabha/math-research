import random
import p3
from p3 import *
random.seed(2);ps=Counter();ex=None
for n,r in ((15,4),(18,5),(19,5),(21,6),(22,6)):
    s=light(n,lambda i,j:min((i-j)%n,(j-i)%n)<r)
    if s.k4: continue
    for trial in range(20000):
        vt=random.choice(s.tr);v=[i for i in range(n) if vt>>i&1];used=vt;es=[]
        for x in v:
            c=[t&~(1<<x) for t in s.tr if t>>x&1 and not (t&~(1<<x))&used and all(s.com(t&~(1<<x),e) for e in es)]
            if not c:break
            e=random.choice(c);es.append(e);used|=e
        if len(es)<3:continue
        c=[t for t in s.tr if not t&used]
        if not c:continue
        T=random.choice(c);used|=T
        free=[i for i in range(n) if not used>>i&1];random.shuffle(free)
        k=random.choice((1,2,3));D=EH
        for a in free[:k]:D=s.put(D,a,s.nadjD)
        rest=free[k:];M=EH
        while len(rest)>1:
            a=rest.pop();c=[x for x in rest if s.B[a][x]]
            if c:b=random.choice(c);rest.remove(b);M=s.put(M,('p',1<<a|1<<b,0),s.nadjM)
        for x in v:D=s.put(D,x,s.nadjD)
        for e in es:M=s.put(M,('p',e,0),s.nadjM)
        if len(s.sinks(M))!=1 or len(s.sinks(D))!=1:continue
        P=s.peel((M,D))
        if len(P)!=3:continue
        tot=F(0)
        for u in range(n):
            if T>>u&1:
                e=('p',T&~(1<<u),0)
                if any(s.nadjD(u,q) for q in D[0]) and any(s.nadjM(e,g) for g in M[0]):
                    tot+=F(1,1+sum(s.com(p[0][1],e[1]) and s.B[p[1]][u] for p in P))
        ps[n,r,str(tot)]+=1
print('good states with p=3, value of local sum:',dict(ps))
