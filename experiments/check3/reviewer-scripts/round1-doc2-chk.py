import subprocess,itertools as I,sys
import networkx as nx
from collections import Counter
def g6(n,c=''):
    for l in subprocess.run(f'nauty-geng -q {c} {n}',shell=True,capture_output=True).stdout.split(): yield nx.from_graph6_bytes(l)
def adj(G): return [set(G[v]) for v in range(len(G))]
def claw(A):
    return any(all(y not in A[x] for x,y in I.combinations(t,2)) for a in A for t in I.combinations(a,3))
def net(A):
    n=len(A)
    for t in I.combinations(range(n),3):
        a,b,c=t
        if b in A[a] and c in A[a] and c in A[b]:
            P=[[x for x in A[t[i]] if x not in t and not any(x in A[t[j]] for j in range(3) if j!=i)] for i in range(3)]
            for x,y,z in I.product(*P):
                if y not in A[x] and z not in A[x] and z not in A[y]: return True
    return False
def stab(A,k): return [s for s in I.combinations(range(len(A)),k) if all(y not in A[x] for x,y in I.combinations(s,2))]
def partA(A):
    n=len(A); S2=list(map(frozenset,stab(A,2))); S3=list(map(frozenset,stab(A,3)))
    com=lambda e,f: not e&f and any(t<=e|f for t in S3)
    i2=Counter(e|f for e,f in I.combinations(S2,2) if com(e,f))
    r=Counter(t|{v} for t in S3 for v in range(n) if v not in t)
    assert i2==r
    s33=Counter(a|b for a in S3 for b in S3 if not a&b)
    i3=Counter()
    for e,f in I.combinations(S2,2):
        if com(e,f):
            for g in S2:
                if com(e,g) and com(f,g): i3[e|f|g]+=1
    for k,v in i3.items(): assert v%3==0 and v//3<=s33[k]
    if n>=8:
        for q in I.combinations(S2,4): assert not all(com(a,b) for a,b in I.combinations(q,2))
    for T in S3:
        for f in S2:
            if T&f: continue
            ok=[u for u in T if not com(T-{u},f)]
            assert ok
            for x in range(n):
                if x not in T|f and f|{x} in S3: assert any(u in A[x] for u in ok)
def partB(A):
    n=len(A);nd=False
    for a,c in stab(A,2):
        for b,d in stab(A,2):
            if a<b and {a,c}.isdisjoint({b,d}) and b in A[a] and b in A[c] and d in A[a] and d in A[c]:
                C=[a,b,c,d];E=[set() for _ in C];Z=set();D=set()
                for u in range(n):
                    if u in C: continue
                    N=[i for i in range(4) if C[i] in A[u]]
                    if not N: Z.add(u)
                    elif len(N)>2: D.add(u)
                    else:
                        k=[i for i in range(4) if set(N)=={i,(i+1)%4}]; assert k; E[k[0]].add(u)
                assert not any(A[z]&D for z in Z)
                if Z: assert (bool(E[0]|E[2])!=bool(E[1]|E[3])); nd=True
                else: assert all(E) and not stab(A,5)
    return nd
ca=cb=nd=0
for n in range(1,10):
    for G in g6(n,'' if n<9 else '-c'):
        A=adj(G)
        if claw(A) or net(A): continue
        if n<9 and not stab(A,4): partA(A);ca+=1
        elif stab(A,4) and nx.is_connected(G):
            cb+=1;nd+=partB(A)
    print(n,ca,cb,nd,flush=True)
