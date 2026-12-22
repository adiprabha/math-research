# (1) averaging identity + reduction (e), exact, on small random blow-ups; (2) is alpha/conn/net/claw preservation non-vacuous
import random
from lib import *
from itertools import permutations
from sweep_load import load,al
random.seed(1); cnt=0
Gs=[a for a in load('cn10.txt') if len(a)<=8 and conn(a) and al(a)>=4 and crossing_pair(a)]
Gs+= [a for a in load('all8.txt') if 4<=len(a)<=6 and crossing_pair(a)][:60]
for a in Gs:
    A,B=crossing_pair(a)
    n=len(a)
    for (P,Q) in ((A,B),(B,A)):
        cr=[(a1,a2,b1) for a1 in P for a2 in P for b1 in Q for b2 in Q if adj(a,a1,b1) and adj(a,a2,b2) and not adj(a,a1,b2) and not adj(a,a2,b1)][0]
        for rep in range(3):
            mu=[random.choice((0,1,1,2)) for _ in range(n)]
            while sum(mu)>9: mu[random.randrange(n)]=0
            p=sum(mu[x] for x in P); q=sum(mu[x] for x in Q)
            if p>q: continue
            def blow(mu):
                vs=[(v,i) for v in range(n) for i in range(mu[v])]
                return vs,[sum(1<<j for j,(w,l) in enumerate(vs) if (w,l)!=(v,i) and (v==w or adj(a,v,w))) for v,i in vs]
            vs,J=blow(mu); PT=[i for i,(v,_) in enumerate(vs) if v in P]; QT=[i for i,(v,_) in enumerate(vs) if v in Q]
            w=[0]*(p+1); tot=0
            for ph in permutations(QT,p):
                w[sum(not adj(J,x,y) for x,y in zip(PT,ph))]+=1; tot+=1
            R={}
            for k in range(p+1):
                if not w[k]: continue
                nu=[mu[v] if v not in P+Q else 0 for v in range(n)]
                nu[cr[0]]=p-k; nu[cr[1]]=k; nu[cr[2]]=q
                for l,c in X_e(blow(nu)[1]).items(): R[l]=R.get(l,0)+Fraction(w[k]*c,tot)
            assert {l:c for l,c in R.items() if c}==X_e(J); cnt+=1
print('reduction(e) exact checks',cnt,'base graphs',len(Gs))
