import math,subprocess,sys
from collections import Counter
from functools import lru_cache
# ---------- symmetric functions: type vector -> e basis
def parts(n,m=None):
    m=n if m is None else m
    if n==0: yield (); return
    for k in range(min(n,m),0,-1):
        for r in parts(n-k,k): yield (k,)+r
@lru_cache(None)
def mcoef(lam,mu): # number of 0-1 matrices with row sums lam, col sums mu = [m_mu] e_lam
    if not lam: return int(all(x==0 for x in mu))
    r=0; k=lam[0]
    cnt=Counter(mu); vals=[v for v in cnt if v>0]
    def rec(i,left,cur,w):
        nonlocal r
        if i==len(vals):
            if left==0: r+=w*mcoef(lam[1:],tuple(sorted(cur,reverse=True)))
            return
        v=vals[i]
        for t in range(min(left,cnt[v])+1): rec(i+1,left-t,cur+[v-1]*t+[v]*(cnt[v]-t),w*math.comb(cnt[v],t))
    rec(0,k,[0]*cnt.get(0,0),1)
    return r
def conj(l): return tuple(sum(1 for x in l if x>i) for i in range(l[0])) if l else ()
def to_e(tv,n): # tv: partition->number of stable partitions
    m={l:tv.get(l,0)*math.prod(math.factorial(c) for c in Counter(l).values()) for l in parts(n)}
    out={}
    for l in sorted(parts(n),reverse=True): # lexicographically largest mu first: e_{conj mu} = m_mu + lower
        c=m[l]
        if c:
            lam=conj(l); out[lam]=c
            for nu in m:
                if nu<=l: m[nu]-=c*mcoef(lam,nu)
    assert not any(m.values()); return out
def dump(f):
    neg=0;k=0;
    for l in subprocess.run(['./dump'],stdin=open(f),capture_output=True).stdout.decode().splitlines():
        a=l.split();n=ord(a[0][0])-63;tv={}
        for x in a[1:]:
            c,v=x.split(':');c=int(c,16);t=[]
            for i in range(16):
                t+= [i+1]*((c>>(4*i))&15)
            tv[tuple(sorted(t,reverse=True))]=int(v)
        x=to_e(tv,n);k+=1;neg+=any(v<0 for v in x.values())
        if neg==1 and any(v<0 for v in x.values()): print('  negative',a[0])
    print('e-positivity',f,'graphs',k,'non-e-positive',neg)

for f in sys.argv[1:]: dump(f)
