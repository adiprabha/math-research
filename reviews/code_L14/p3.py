import pickle,time
from multi_f import *
keep,cores=pickle.load(open('cores.pkl','rb')); by={}
for a,o in cores: by.setdefault(tuple(a),[]).append(o)
t0=time.time(); st=Counter(); n=0; ng=0
for i,(a,olds) in enumerate(by.items()):
    a=list(a)
    # single-vertex extensions, then join pairwise-compatible (new vertices mutually nonadjacent)
    one=[m for m in range(512) if ok([a[j]|((m>>j&1)<<9) for j in range(9)]+[m])]
    def join(ms): return [a[j]|sum((m>>j&1)<<(9+k) for k,m in enumerate(ms)) for j in range(9)]+list(ms)
    good={(x,y) for x in one for y in one if x<=y and ok(join((x,y)))}
    for x,y in sorted(good):
        for z in one:
            if z<y or (y,z) not in good or (x,z) not in good: continue
            g=join((x,y,z))
            if not ok(g): continue
            ng+=1
            for o in olds:
                ks=cond(g,(9,10,11),o); st[ks]+=1; n+=1
                assert sum(F(1,k) for k in ks)>=1,(g,o)
    print(i,len(one),len(good),ng,round(time.time()-t0),flush=True)
print('p=3: graphs',ng,'configs',n,'profiles',dict(st))
