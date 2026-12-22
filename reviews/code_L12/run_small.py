import sys,time
from common import *
claw=[0b1110,1,1,1]; net=g6('E{O_') if 0 else None
def fromedges(n,E):
    A=[0]*n
    for i,j in E:A[i]|=1<<j;A[j]|=1<<i
    return A
net=fromedges(6,[(0,1),(1,2),(0,2),(0,3),(1,4),(2,5)])
print('controls',eexp(claw)[(2,2)],eexp(net)[(3,3)],has_claw(claw),has_net(net),has_net(claw),has_claw(net))
# (a) S0,S1
k=0
for n in range(1,7):
    for s,A in geng(n):
        if not alpha_le3(A):continue
        k+=1;r=Ring(A);e=eexp(A)
        for lam in parts(n):assert r.m(lam).get((1<<n)-1,0)==e[lam],(s,lam)
print('(a) S0,S1 ok, graphs alpha<=3, n<=6:',k)
# (b) S3
for n in (4,6,8):
    k=0;ctrl=Counter();ctl_ex={}
    slack=Counter()
    for s,A in geng(n):
        if not alpha_le3(A):continue
        cf=not has_claw(A);nf=not has_net(A)
        lk={f:0 for f in stables(A,2)}
        class Q:pass
        P=Pieces.__new__(Pieces);P.A=A;P.lk={(f,g):linked(A,f,g) for f in lk for g in lk}
        for f in lk:P.lk[f]=True
        g=P.gamma(range(n),n//2);tr=set(stables(A,3))
        if n==4:ok=g==len(tr)
        elif n==6:
            e=sum(1 for t in tr if tuple(x for x in range(6) if x not in t) in tr);ok=g<=e
            if cf and nf:slack[(g,e)]+=1
        else:ok=g==0
        if cf and nf:
            k+=1;assert ok,(n,s,'S3 FAILS')
        elif not ok:ctrl[(cf,nf)]+=1;ctl_ex.setdefault((cf,nf),s)
    print('(b) S3 n=%d ok on %d CN-free; failures outside class by (clawfree,netfree):'%(n,k),dict(ctrl),ctl_ex,'(Gamma3,e3^2):',dict(slack),flush=True)
