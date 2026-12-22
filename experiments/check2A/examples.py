# worked examples (claw, net) + finite proof-step checks not covered elsewhere
import itertools
def setup(n,G):
    G={frozenset(e) for e in G}; V=range(n); st=lambda S:all(frozenset(p) not in G for p in itertools.combinations(S,2)); return V,st
def sp(L):  # set partitions
    if not L: yield []; return
    a,*r=L
    for k in range(len(r)+1):
        for c in itertools.combinations(r,k):
            for p in sp([x for x in r if x not in c]): yield [(a,)+c]+p
def ordered(V,st,sizes): # ordered partitions of V into stable sets of given sizes
    if not sizes: return int(not V)
    return sum(ordered(tuple(v for v in V if v not in S),st,sizes[1:]) for S in itertools.combinations(V,sizes[0]) if st(S))
com=lambda e,f,st:any(st(S) for S in itertools.combinations(tuple(e)+tuple(f),3))
for nm,n,G in (('claw',4,[(0,1),(0,2),(0,3)]),('net',6,[(3,4),(4,5),(3,5),(0,3),(1,4),(2,5)])):
    V,st=setup(n,G); V=tuple(V); al=max(k for k in range(n+1) for S in itertools.combinations(V,k) if st(S)); T=[S for S in itertools.combinations(V,3) if st(S)]
    print(nm,'alpha',al,'triples',T)
    if nm=='claw': print('  s1s3',ordered(V,st,(1,3)),' s2^2',ordered(V,st,(2,2)),' i2',sum(all(len(b)==2 and st(b) for b in p) and com(*p,st) for p in sp(list(V)) if len(p)==2),' c22',ordered(V,st,(2,2))-2*ordered(V,st,(1,3)))
    else:
        P=[p for p in sp(list(V)) if len(p)==3 and all(len(b)==2 and st(b) for b in p)]
        print('  s3^2',ordered(V,st,(3,3)),' matchings',P,' i3',sum(all(com(a,b,st) for a,b in itertools.combinations(p,2)) for p in P),' s2^3',ordered(V,st,(2,2,2)),' s1s2s3',ordered(V,st,(1,2,3)),' c33',ordered(V,st,(2,2,2))-3*ordered(V,st,(1,2,3))+3*ordered(V,st,(3,3)))
# lem:choose internal claims: T={0,1,2}, y=3,z=4 (+ x=5, xyz triple), B[T], yz edges fixed
def tri(E,S): return all(frozenset(p) in E for p in itertools.combinations(S,2))
base={frozenset(p) for p in ((0,1),(0,2),(1,2),(3,4))}; n5=n6=0; ok=True
for bits in itertools.product((0,1),repeat=6):
    E=base|{frozenset(p) for p,b in zip(itertools.product((0,1,2),(3,4)),bits) if b}
    if any(tri(E,S) for S in itertools.combinations(range(5),4)): continue
    n5+=1; N={v:{t for t in range(3) if frozenset((t,v)) in E} for v in (3,4)}; I=N[3]&N[4]
    C={P:any(tri(E,S) for S in itertools.combinations(P+(3,4),3)) for P in itertools.combinations(range(3),2)}
    ok&=len(I)<=1 and all(C[P]==(set(P)==N[3] or set(P)==N[4] or bool(set(P)&I)) for P in C)
    two=[v for v in (3,4) if len(N[v])==2]
    if I: good=[set(I)]; ok&=not C[tuple(t for t in range(3) if t not in I)]
    elif not two: ok&=not any(C.values()); good=None
    else: ok&=len(two)==1 and {P for P in C if C[P]}=={tuple(sorted(N[two[0]]))}
    for b2 in itertools.product((0,1),repeat=3):
        E2=E|{frozenset((5,3)),frozenset((5,4))}|{frozenset((5,t)) for t in range(3) if b2[t]}
        if any(tri(E2,S) for S in itertools.combinations(range(6),4)): continue
        n6+=1; cand=set(I) if I else (set(range(3)) if not two else N[two[0]]); nx=[u for u in cand if not b2[u]]
        ok&=bool(nx) and all(not C[tuple(t for t in range(3) if t!=u)] for u in nx)
print('lem:choose Steps 1-5 claims (eq Pcommutes, |N∩N|<=1, chosen u in each case):',ok,'configs',n5,n6)
# lem:i4 case B Steps 7-10 stepwise
V=[p+i for p in 'efgh' for i in '12']; F=lambda s:frozenset((s[:2],s[2:]))
EB=set(map(F,'e1e2 f1f2 g1g2 h1h2 e1f1 e1f2 e2g1 e2g2 f1g1 f1g2 h1e1 h1e2 h2f1 h2f2 g1h1 g1h2'.split())); NB=set(map(F,'f1h1 g2h1 e1g1 e2h2 f2g1 g2h2 e1h2'.split()))
al=[frozenset(p) for p in itertools.combinations(V,2)]; fr=[p for p in al if p not in EB and p not in NB]; print('free pairs after Step 6:',sorted(''.join(sorted(p)) for p in fr))
def sun(E,x,y): return tri(E,x) and not any(frozenset(p) in E for p in itertools.combinations(y,2)) and all((frozenset((y[i],x[j])) in E)==(i!=j) for i in range(3) for j in range(3))
s7=s8=s9=s10=True;cnt=0
for bits in itertools.product((0,1),repeat=len(fr)):
    E=EB|{p for p,b in zip(fr,bits) if b}
    if any(tri(E,S) for S in itertools.combinations(V,4)): continue
    cnt+=1; h=lambda s:F(s) in E; clawT=not any(frozenset(('f2',x)) in E for x in ('e2','g1','g2'))
    S7=h('f2g2') or h('f2h1'); s7&=S7 or sun(E,('g1','h2','f1'),('f2','g2','h1'))
    if S7: s8&=h('f2g2') or clawT
    if h('f2g2'): s9&=not h('e1g2'); s10&=sun(E,('h1','g1','e2'),('g2','e1','h2'))
print('lem:i4 case B Steps 7,8,9,10:',s7,s8,s9,s10,'K4-free completions',cnt)
