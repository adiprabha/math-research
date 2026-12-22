# Local test of Lemma localsum Step 7 (p=3): can one u cover >=2 peelable pairs, so that u_1=u_2 != u_3 is a legal choice?
import random, itertools as I
from collections import Counter
random.seed(1)
def tri(B,s): return all(y in B[x] for x,y in I.combinations(s,2))
def comm(B,e,f): return any(tri(B,s) for s in I.combinations(e+f,3))
def run(n,trials):
    st=Counter(); ex=None
    for _ in range(trials):
        pts=sorted(random.random() for _ in range(n)); L=random.uniform(.2,.3)
        d=lambda a,b:min(abs(a-b),1-abs(a-b))
        B={i:{j for j in range(n) if j!=i and d(pts[i],pts[j])>L} for i in range(n)}
        T3=[t for t in I.combinations(range(n),3) if tri(B,t)]
        if any(set.intersection(*(B[x] for x in t)) for t in T3): continue # alpha<=3; unit-arc graph: claw-free, checked below
        if any(not(B[v]&set(t)) for t in T3 for v in range(n) if v not in t): st['claw']+=1; continue
        for _ in range(60):
            if not T3: break
            T=random.choice(T3); vs=random.choice(T3)
            if set(T)&set(vs): continue
            rest=[x for x in range(n) if x not in T+vs]
            def rec(i,es,used):
                if i==3: yield es; return
                for e in I.combinations([x for x in rest if x not in used],2):
                    if tri(B,e+(vs[i],)) and all(comm(B,e,f) for f in es): yield from rec(i+1,es+[e],used|set(e))
            for es in I.islice(rec(0,[],set()),20):
                C={}
                for u in T:
                    P=tuple(x for x in T if x!=u)
                    valid=any(not comm(B,P,e) for e in es) and any(v not in B[u] for v in vs)
                    # legal outputs of Lemma choose(ii) for pair i
                    C[u]=(valid,[i for i in range(3) if not comm(B,P,es[i]) and vs[i] not in B[u]],[i for i in range(3) if not comm(B,P,es[i]) or vs[i] not in B[u]])
                st['configs']+=1
                st['all three u valid']+=all(c[0] for c in C.values())
                s=sum(1/(1+3-len(c[2])) for c in C.values() if c[0]); st['sum<1']+= s<1-1e-9
                opts=[[u for u in T if i in C[u][1]] for i in range(3)]
                if any(len(set(q))==2 for q in I.product(*opts)): st['some legal choice has exactly 2 distinct u_i']+=1
                if not any(len(set(q))==3 for q in I.product(*opts)):
                    st['NO legal choice has u_1,u_2,u_3 distinct']+=1
                    if ex is None: ex=(n,{k:sorted(v) for k,v in B.items()},T,es,vs,C)
    return st,ex
for n in (12,13,14): 
    s,e=run(n,1500); print(n,dict(s)); print(e)
