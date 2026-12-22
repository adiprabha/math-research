"""Parse pyramid_subsets output; report exact two-part coefficients, negatives and smallest normalised values."""
import sys
from math import factorial
from fractions import Fraction
cur=None; neg=0; tested=0; zero=0; best={}
for line in open(sys.argv[1]):
    t=line.split()
    if t[0]=='S':
        S=int(t[1],16); k=int(t[2]); U=(int(t[3])<<64)+int(t[4]); cur=(S,k,U)
    else:
        b=int(t[1]); v=[(int(t[2+2*i])<<64)+int(t[3+2*i]) for i in range(4)]
        N=(v[0]<<128)+(v[1]<<64)+(v[2]<<64)+v[3]
        S,k,U=cur; a=k-b
        val=N-U
        tested+=1
        if val<0:
            neg+=1; print("NEGATIVE", hex(S), (a,b), val)
        if val==0: zero+=1
        r=Fraction(val, factorial(k))
        key=(k,b)
        if key not in best or r<best[key][0]: best[key]=(r,S,val)
print("tested",tested,"negative",neg,"zero",zero)
if len(sys.argv)>2:
    for key in sorted(best): print(key, float(best[key][0]), hex(best[key][1]), best[key][2])
