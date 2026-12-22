# test draft formula (4) against direct e-expansion on terminal graphs (linear + cyclic)
import sys,pickle,itertools,collections
from fractions import Fraction
from ident import *
def A(y,sig):
    if y in sig: return 0
    r=Fraction(1)
    if y==1:
        for u in sig: r*=Fraction(u-1,u)
        return r
    a=y-1
    if a not in sig: return 0
    r=Fraction(a+1,a)
    for u in sig:
        if u!=a: r*=Fraction(a-u+1,a-u)
    return r
def form4(n,k,E):
    """E: set of (i,j) i<j edges on 1..n+k"""
    nb={v:[u for u in range(1,v) if (u,v) in E] for v in range(1,n+k+1)}
    out=collections.Counter()
    for st in itertools.permutations(range(1,n+1),k):
        # DP over active window: state = columns of last vertices still needed
        states={(st,(0,)*(n+2)):Fraction(1)}
        for v in range(k+1,n+k+1):
            new=collections.Counter()
            for (h,b),w in states.items():
                off=v-len(h)      # h holds columns of off..v-1
                sig=[h[u-off] for u in nb[v]]
                for y in {1}|{a+1 for a in sig}:
                    if y>n: continue
                    if v>n and y!=st[v-n-1]: continue
                    p=A(y,sig)
                    assert p>=0
                    if p==0: continue
                    b2=b[:y]+(b[y]+1,)+b[y+1:]
                    h2=h+(y,)
                    lo=min([u for x in range(v+1,n+k+1) for u in nb[x]]+[v])  # still needed
                    new[(h2[max(0,lo-off):],b2)]+=w*p
            states=new
        for (h,b),w in states.items():
            lam=[]
            for j in range(n,0,-1):
                m=b[j]-b[j+1]; assert m>=0
                lam+=[j]*m
            out[tuple(lam)]+=w
    return {l:c for l,c in out.items() if c}
if __name__=='__main__':
    # all cyclic/linear natural orders: R nondecreasing, R(i)>=i+1, R(i)<i+n, periodic; and linear H
    import random
    tot=collections.Counter()
    for n in range(4,8):
        def recR(R):
            if len(R)==n:
                if R[-1]<=R[0]+n: yield tuple(R)
                return
            i=len(R)+1
            for r in range(max(i+1,R[-1] if R else 0),min(i+3,i+n-1)+1): yield from recR(R+[r])
        seen=set()
        for R in recR([]):
            # simple-lift requirement: distance to translate >=4 -> R^3(i)<i+n   (true in the draft's cyclic case, m>=4)
            Rf=lambda i:R[(i-1)%n]+((i-1)//n)*n
            deep=all(Rf(Rf(Rf(i)))<i+n for i in range(1,n+1))
            if any(Rf(Rf(i))>=i+n for i in range(1,n+1)): tot['skip short']+=1;continue  # not simple cover
            k=Rf(n)-n
            if k>3 : continue
            N=[0]*n;E=set()
            for i in range(1,n+k+1):
                for j in range(i+1,min(Rf(i),n+k)+1):
                    E.add((i,j));a,b=(i-1)%n,(j-1)%n;N[a]|=1<<b;N[b]|=1<<a
            key=tuple(N)
            if key in seen: continue
            seen.add(key)
            if random.random()>(1 if n<7 else .15): continue
            ok=form4(n,k,E)==ecoef(n,N); tot[('cyc',n,ok)]+=1
        # linear, connected
        def recL(R):
            if len(R)==n: yield tuple(R);return
            i=len(R)+1
            for r in range(max(min(i+1,n),R[-1] if R else 0),n+1): yield from recL(R+[r])
        for R in recL([]):
            N=[0]*n;E=set()
            for i in range(1,n+1):
                for j in range(i+1,R[i-1]+1): E.add((i,j));N[i-1]|=1<<(j-1);N[j-1]|=1<<(i-1)
            tot[('lin',n,form4(n,0,E)==ecoef(n,N))]+=1
        print(n,dict(tot),flush=True)
    # cyclic alpha>=4 : cycles C8, C9 and blowups
    for n,sz in ((8,(1,)*8),(9,(2,)+(1,)*7),(9,(1,)*9)):
        cl=[i for i,s in enumerate(sz) for _ in range(s)];q=len(sz)
        R=[max(j for j in range(i,i+n) if (cl[j%n]+q*(j//n))-cl[i]<=1)+1 for i in range(n)]
        Rf=lambda i:R[(i-1)%n]+((i-1)//n)*n
        k=Rf(n)-n;N=[0]*n;E=set()
        for i in range(1,n+k+1):
            for j in range(i+1,min(Rf(i),n+k)+1):
                E.add((i,j));a,b=(i-1)%n,(j-1)%n;N[a]|=1<<b;N[b]|=1<<a
        print('alpha',maxind(n,N)[0],'n',n,'k',k,form4(n,k,E)==ecoef(n,N),flush=True)
