# B:lem:compare Step 2/whole lemma for all graphs satisfying the standing assumptions, all max stable S, both numberings
from lib import *
import itertools,sys
def run(a,st):
    n=len(a);A=lambda x,y:a[x]>>y&1
    # all induced C4 dominating
    for x,y in itertools.combinations(range(n),2):
        if not A(x,y):
            for p,q in itertools.combinations(list(bits(a[x]&a[y])),2):
                if not A(p,q):
                    C=1<<x|1<<y|1<<p|1<<q
                    if (a[x]|a[y]|a[p]|a[q]|C)!=(1<<n)-1: return
    st['g']+=1
    m=alpha(a)
    for S in itertools.combinations(range(n),m):
        if any(A(x,y) for x,y in itertools.combinations(S,2)): continue
        st['S']+=1
        tr=[frozenset(s for s in S if s==v or A(s,v)) for v in range(n)]
        assert all(1<=len(t)<=2 for t in tr)
        for u,v in itertools.combinations(range(n),2):
            if tr[u]==tr[v]: assert A(u,v)
        L={s:set() for s in S}
        for v in range(n):
            if len(tr[v])==2: x,y=tr[v];L[x].add(y);L[y].add(x)
        for u,v in itertools.permutations(range(n),2):
            if A(u,v) and not tr[u]&tr[v]:
                assert len(tr[u])==len(tr[v])==1
                x,=tr[u];y,=tr[v];L[x].add(y);L[y].add(x)
        num=0
        for p in itertools.permutations(S[1:]):
            o=(S[0],)+p
            if not all(o[(i+1)%m]==t or o[i-1]==t for i in range(m) for t in L[o[i]]): continue
            num+=1
            cls={}
            for i in range(m): cls[frozenset([o[i]])]=2*i; cls[frozenset([o[i],o[(i+1)%m]])]=2*i+1
            c=[cls[t] for t in tr]
            No=[sum(1<<w for w in bits(a[v]) if (c[w]-c[v])%(2*m) in(1,2)) for v in range(n)]
            Ni=[sum(1<<w for w in bits(a[v]) if (c[v]-c[w])%(2*m) in(1,2)) for v in range(n)]
            for u,v in itertools.combinations(range(n),2):
                assert not A(u,v) or min((c[u]-c[v])%(2*m),(c[v]-c[u])%(2*m))<=2
                if c[u]==c[v]:
                    st['pairs']+=1
                    assert No[u]&~No[v]==0 or No[v]&~No[u]==0
                    assert (No[u]&~No[v]==0 and Ni[v]&~Ni[u]==0) or (No[v]&~No[u]==0 and Ni[u]&~Ni[v]==0)
        assert num>=1; st['num']+=num
st=dict(g=0,S=0,num=0,pairs=0)
for n in range(4,10):
    k=0
    for a in geng(n,'-c'):
        if clawfree(a) and alpha(a)>=4 and netfree(a): k+=1; run(a,st)
    print(n,'class',k,st,flush=True)
