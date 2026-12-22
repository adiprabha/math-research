import sys,subprocess
from itertools import permutations,product,combinations
exec(open('struct_.py').read().split('lo,hi,allch=')[0])
def cparts(n,a):
    def r(v,p):
        if v==n: yield p[:];return
        for i in range(len(p)):
            if p[i]&~a[v]==0:
                p[i]|=1<<v;yield from r(v+1,p);p[i]&=~(1<<v)
        p.append(1<<v);yield from r(v+1,p);p.pop()
    yield from r(0,[])
nmax,mm=int(sys.argv[1]),int(sys.argv[2])
for n in range(2,nmax+1):
    C.clear();ex.clear()
    for g in subprocess.run(['nauty-geng','-q',str(n)],capture_output=True,text=True).stdout.split():
        _,a=rd(g);nl=nonlinpairs(n,a)
        for p in cparts(n,a):
            if not 2<=len(p)<=mm: continue
            for o in permutations(p[1:]):
                cl=[p[0],*o]
                J=[(i,j) for i,j in combinations(range(len(cl)),2) if not anti(a,cl[i],cl[j])]
                for d in product((0,1),repeat=len(J)):
                    E={(cl[i],cl[j]) if e else (cl[j],cl[i]) for (i,j),e in zip(J,d)}
                    testorder(n,a,cl,g,'',lambda x,y:(x,y) in E,nl)
    print(n,dict(C),{k:ex[k] for k in ex if 'NEST' in k or 'ARC' in k},flush=True)
