import sys,time,random,pickle
sys.argv=['x','2']
exec(open('run1.py').read())
stat.clear(); t0=time.time(); L=[a for a in geng(8) if clawfree(a) and alpha(a)==3 and netfree(a)]
N=0
for a in L:
    if time.time()-t0>400: break
    test(a); N+=1
print('n=8 tested',N,'of',len(L),round(time.time()-t0),flush=True)
for k,v in stat.items(): print(k,v)
stat.clear(); keep,cores=pickle.load(open('cores.pkl','rb')); random.seed(1); t1=time.time(); M=0
random.shuffle(keep)
for a in keep:
    if time.time()-t1>150: break
    test(a); M+=1
print('n=9 (partitionable into 3 triples) tested',M,'of',len(keep),round(time.time()-t1))
for k,v in stat.items(): print(k,v)
