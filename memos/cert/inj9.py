import pickle,random,time
from inject import *
from gen import gen
lev=pickle.load(open('cn3.pkl','rb')); random.seed(9)
# n=9 graphs containing a block (Delta>0 on some 6-set) with disjoint stable triple: exercises b=4,c=1 (3-label case) and b=c=3
n8=[g for g in lev[8]]
from gen import ok_new
cnt=blk=0; t0=time.time()
while time.time()-t0<500 and blk<150:
    g=random.choice(n8); nb=random.getrandbits(8)
    adj=[g[i]|((nb>>i&1)<<8) for i in range(8)]+[nb]
    if not ok_new(9,adj,3): continue
    t=T(9,adj)
    hasb=any(t.st(S) and t.e33(U:=[x for x in range(9) if x not in S])>t.gamma3(U) for S in combinations(range(9),3))
    if not hasb and random.random()>.05: continue
    run(9,adj); cnt+=1; blk+=hasb
print('n=9 graphs',cnt,'of which with block-label case exercised',blk,'OK')
