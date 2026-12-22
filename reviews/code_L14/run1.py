import sys,time
from heap import *
from collections import Counter
stat=Counter()
def test(a):
    n=len(a); c=X(a); g=Eng(a)
    assert min(c.values())>=0,('not e-pos',a)
    for b in range(1,n//2+1):
        d=n-2*b
        if d==0:
            assert sum(g.w(sink(M)) for M in g.Mheaps(range(n)))==c.get((b,b),0); continue
        E,K,nt,nr,tot=g.run(b,d)
        assert E-K==c.get((b+d,b),0),(a,b,d,E,K,c)
        assert K<=tot<=E
        stat['targets']+=nt; stat['reached']+=nr
    for k,v in g.stat.items(): stat[k]+=v
    return c
a=fromedges(7,[(0,1),(1,2),(2,3),(3,4),(0,4),(0,5),(1,5),(2,5),(3,5),(4,5),(0,6),(1,6)])
print(clawfree(a),netfree(a),alpha(a),{k:int(v) for k,v in test(a).items()},flush=True)
print('claw',X(fromedges(4,[(0,1),(0,2),(0,3)])).get((2,2)),'net',X(fromedges(6,[(0,1),(1,2),(0,2),(0,3),(1,4),(2,5)])).get((3,3)))
for n in range(3,int(sys.argv[1])+1):
    t=time.time(); N=0
    for a in geng(n):
        if clawfree(a) and netfree(a) and alpha(a)==3: N+=1; test(a)
    print(n,N,round(time.time()-t,1),flush=True)
for k,v in stat.items(): print(k,v)
