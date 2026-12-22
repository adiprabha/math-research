from common import *
# S2: L_n = n * |linear coeff of chi| = # acyclic orientations with unique source
k=0
for n in range(1,8):
    for s,A in geng(n):
        if not alpha_le3(A):continue
        k+=1;a=Counter()
        for mu,c in monoms(A).items(): a[len(mu)]+=c//math.prod(math.factorial(x) for x in Counter(mu).values())
        T=abs(sum(c*(-1)**(j-1)*math.factorial(j-1) for j,c in a.items()))
        P=Pieces.__new__(Pieces);P.A=A
        assert Ring(A).L[n].get((1<<n)-1,0)==n*T==sum(1 for _ in P.pyramids(range(n),'v')),s
print('S2 ok on all alpha<=3 graphs n<=7:',k)
# S1 as a polynomial identity
import sympy as sp
y=sp.symbols('y1:4');e3=y[0]*y[1]*y[2];q=[sp.cancel(e3/t) for t in y]
Lf=lambda n:sum(t**n for t in y);Rf=lambda n:sum(t**n for t in q)
for b in range(1,7):
    for c in range(1,7):
        m=sum(y[i]**(b+c)*y[j]**b for i in range(3) for j in range(3) if i!=j)
        rhs=Lf(c)*Rf(b)-(e3**b*Lf(c-b) if c>=b else e3**c*Rf(b-c))
        assert sp.expand(m-rhs)==0
print('S1 polynomial identity ok b,c<=6')
# negative controls: tests must detect failure outside the hypotheses
def fe(n,E):
    A=[0]*n
    for i,j in E:A[i]|=1<<j;A[j]|=1<<i
    return A
net=fe(6,[(0,1),(1,2),(0,2),(0,3),(1,4),(2,5)])
try:Pieces(net);print('net: NOT detected')
except AssertionError as x:print('net detected:',x)
claw=fe(4,[(0,1),(0,2),(0,3)]);P=Pieces(claw)
print('claw pyramid weight',sum(size(t) for _,t in P.pyramids(range(4),'p')),'vs c22',eexp(claw)[(2,2)])
