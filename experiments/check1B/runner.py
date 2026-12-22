"""Executes the proof of Theorem B on a concrete base graph, in the order of the dependency path, and
raises Fail(statement/step, reason) at the first CLAIM that is false.  Written from the text."""
from lib import *
def st(a,vs): return not any(adj(a,u,v) for u,v in combinations(vs,2))
def nbr(a,C): return lambda u: frozenset(i for i,c in enumerate(C) if adj(a,u,c))
def c4lemma(a,C,names=str):
    n=len(a); N=nbr(a,C); O=[v for v in range(n) if v not in C]
    E=[[],[],[],[]]; D=[];Z=[]
    for u in O:
        k=N(u)
        if not k: Z.append(u)
        elif len(k)>=3: D.append(u)
        else:
            for i in range(4):
                if k=={i,(i+1)%4}: E[i].append(u); break
            else: raise Fail('C4.1 (V=C+D+E+Z)',(C,u,sorted(k)))
    Es=sum(E,[])
    for i in range(4):
        for e,f in combinations(E[i],2):
            if not adj(a,e,f): raise Fail('C4.2 (E_i clique)',(C,i+1,e,f))
    for z in Z:
        for d in D:
            if adj(a,z,d): raise Fail('C4.3 (no Z-D edge)',(C,z,d))
    ss=stables(a); CD=set(C)|set(D)
    for P in ss:
        if len(P)>=3 and set(P)<=CD: raise Fail('C4.4 (stable in C+D <=2)',(C,P))
    if not Es:
        # locate the sentence
        if Z: raise Fail('C4.5 sentence "As G is connected, Z=empty" [CONN]',(C,'Z=',Z))
        raise Fail('C4.5 sentence "alpha(G)<=2, a contradiction" [ALPHA]',(C,))
    for P in ss:
        if len(P)>=4 and not set(P)&set(Z):
            if len(P)!=4 or any(len(set(P)&set(e))!=1 for e in E): raise Fail('C4.6',(C,P))
    big=[P for P in ss if len(P)>=4]
    if any(E[i] and E[(i+1)%4] for i in range(4)):
        for z in Z:
            for j in range(4):
                for x in E[j]:
                    if adj(a,z,x):
                        for y in E[(j+1)%4]+E[(j-1)%4]:
                            if not adj(a,z,y): raise Fail('C4.7a',(C,'z,x,y=',z,x,y,'x~y' if adj(a,x,y) else 'x!~y (net case)'))
        Z0=[z for z in Z if not any(adj(a,z,e) for e in Es)]; Z1=[z for z in Z if z not in Z0]
        for z in Z1:
            if not all(adj(a,z,e) for e in Es): raise Fail('C4.7b',(C,z))
        if Z0:
            if not any(adj(a,z,w) for z in Z0 for w in Z1): raise Fail('C4.7c sentence "Since G is connected..." [CONN]',(C,Z0))
            raise Fail('C4.7c claw/net',(C,Z0,Z1))
        for z,w in combinations(Z,2):
            if not adj(a,z,w): raise Fail('C4.7d',(C,z,w))
        if not big: raise Fail('C4.7e sentence "stable P with |P|>=4 exists" [ALPHA]',(C,'E=',E,'Z=',Z))
        for P in big:
            if set(P)&set(Z): raise Fail('C4.7e P meets Z',(C,P))
        if Z: raise Fail('C4.7e z claw',(C,Z))
        return 'II',E,Z,D
    if not big: 
        if not Z: raise Fail('C4.8 sentence "Let P be a stable set with |P|>=4" [ALPHA]',(C,'E=',E))
        # alpha<4 but the conclusion Z nonempty true: continue, note it
    if not Z: raise Fail('C4.8 Z nonempty',(C,))
    if not any(adj(a,z,e) for z in Z for e in Es): raise Fail('C4.8 sentence "As G is connected, there is an edge" [CONN]',(C,Z))
    return 'I',E,Z,D
def closure(a,C):
    ty,E,Z,D=c4lemma(a,C)
    if ty!='I': raise Fail('closure.1 type I',C)
    j,x,z=[(j,x,z) for j in range(4) for x in E[j] for z in Z if adj(a,x,z)][0]
    c=C[j:]+C[:j]; A=[c[0],c[1]]; B=[c[2],c[3]]
    def key(a1,a2,b1,b2,u):
        C2=(a1,a2,b2,b1); ty,E,Z,D=c4lemma(a,C2)
        if ty!='I': raise Fail('closure.3 type I',C2)
        if E[1] or E[3]: raise Fail('closure.3 E2,E4 empty',C2)
        if u not in D or adj(a,u,z): raise Fail('closure.3 (*)',(C2,u))
    def inc(P,Q):
        o=[]
        for p,q in combinations(P,2):
            X=[v for v in Q if adj(a,p,v) and not adj(a,q,v)]; Y=[v for v in Q if adj(a,q,v) and not adj(a,p,v)]
            if X and Y: o.append((p,q,X[0],Y[0])); o.append((q,p,Y[0],X[0]))
        return o
    def J1J2():
        ok=not set(A)&set(B) and all(adj(a,u,v) for P in(A,B) for u,v in combinations(P,2)) and x not in A+B and z not in A+B \
          and all(adj(a,x,v) and not adj(a,z,v) for v in A) and not any(adj(a,x,v) or adj(a,z,v) for v in B)
        for P,Q in((A,B),(B,A)):
            I=inc(P,Q); R={P[0]}
            while True:
                n=R|{q for p,q,_,_ in I if p in R}
                if n==R: break
                R=n
            ok=ok and R==set(P)
        return ok
    if not J1J2(): raise Fail('closure.2',c)
    mx=lambda u,P: any(adj(a,u,p) for p in P) and not all(adj(a,u,p) for p in P)
    while True:
        us=[u for u in range(len(a)) if u not in A+B and (mx(u,A) or mx(u,B))]
        if not us: break
        u=us[0]
        if mx(u,B):
            T=[t for t in inc(B,A) if adj(a,u,t[0]) and not adj(a,u,t[1])]
            if not T: raise Fail('closure.4a',u)
            for b1,b2,a1,a2 in T:
                key(a1,a2,b1,b2,u)
                if not adj(a,u,x): raise Fail('closure.4a claw',(a2,x,u,b2))
        if mx(u,A):
            T=[t for t in inc(A,B) if adj(a,u,t[0]) and not adj(a,u,t[1])]
            for p,q,b,b1 in T: key(p,q,b,b1,u)
            if adj(a,u,x): raise Fail('closure.4b claw',(x,z,u))
            if mx(u,B) or not all(adj(a,u,b) for b in B): raise Fail('closure.4b complete',u)
            B.append(u)
        else:
            if not all(adj(a,u,v) for v in A): raise Fail('closure.4c',u)
            A.append(u)
        if not J1J2(): raise Fail('closure.4 invariants',u)
    return A,B
def arcs(a,S,notes=None):
    n=len(a); m=len(S); Sm=set(S)
    C4=c4s(a)
    for C in C4:
        ty=None
        try: ty,E,Z,D=c4lemma(a,C)
        except Fail as f: raise Fail('T1 <- '+f.args[0],f.args[1])
        if set(C)&Sm or not all(any(adj(a,s,c) for c in C) for s in S): raise Fail('T1',(C,ty))
    for H in c5s(a):
        bad=[v for v in range(n) if v not in H and not any(adj(a,v,h) for h in H)]
        if bad:
            ys=[(z,y) for z in bad for y in range(n) if adj(a,z,y) and any(adj(a,y,h) for h in H)]
            raise Fail('T2 net/claw' if ys else 'T2 sentence "As G is connected, a shortest path..." [CONN]',(H,bad[0],ys[:1]))
    tr=[tuple(s for s in S if s==v or adj(a,s,v)) for v in range(n)]
    for v in range(n):
        if len(tr[v])>2: raise Fail('classes.1 (|tr(v)|<=2) [CLAW]',(v,tr[v]))
        assert tr[v]
    for u,v in combinations(range(n),2):
        if tr[u]==tr[v] and not adj(a,u,v): raise Fail('classes.%d'%(1+len(tr[u])),(u,v))
        if adj(a,u,v) and not set(tr[u])&set(tr[v]) and len(tr[u])+len(tr[v])>2: raise Fail('classes.4 [CLAW]',(u,v))
    V={s:[v for v in range(n) if tr[v]==(s,)] for s in S}
    def W(s,t): return [v for v in range(n) if set(tr[v])=={s,t}]
    link={s:[t for t in S if t!=s and (W(s,t) or any(adj(a,p,q) for p in V[s] for q in V[t]))] for s in S}
    seen={S[0]}
    while True:
        x=seen|{t for s in seen for t in link[s]}
        if x==seen: break
        seen=x
    if seen!=Sm: raise Fail('linking.1 [CONN]',sorted(seen))
    for s in S:
        for v in V[s]:
            ts=[(q,t) for t in S if t!=s for q in V[t] if adj(a,v,q)]
            for (q,t),(q2,t2) in combinations(ts,2):
                if t!=t2: raise Fail('linking.2 '+('net' if adj(a,q,q2) else 'claw'),(v,s,q,q2,t,t2))
    for s in S:
        for T in combinations(link[s],3):
            p=[];q=[]
            for t in T:
                w=W(s,t)
                if w: p.append(w[0]); q.append(t)
                else:
                    e=[(x,y) for x in V[s] for y in V[t] if adj(a,x,y)][0]; p.append(e[0]); q.append(e[1])
            for j in range(3):
                for k in range(3):
                    if j!=k and (p[j]==p[k] or adj(a,p[k],q[j])): raise Fail('linking.4',(s,p,q))
            if any(adj(a,x,y) for x,y in combinations(q,2)): raise Fail('linking.5',(s,p,q))
            c=sum(adj(a,x,y) for x,y in combinations(p,2))
            raise Fail('linking.6 case '+['None (claw)','One (net)','Two (claw)','Three (net)'][c],dict(s=s,t=T,p=p,q=q))
    if m<3 and notes is not None: notes.append('m<3')
    # numbering along L
    ends=[s for s in S if len(link[s])<2]; o=[ends[0] if ends else S[0]]
    while len(o)<m: o.append([t for t in link[o[-1]] if t not in o][0])
    if m<4 and notes is not None: notes.append('linking: "m>=4 vertices" false, m=%d'%m)
    K=[]; 
    for i in range(m): K+= [V[o[i]],W(o[i],o[(i+1)%m])]
    M=2*m; cls={}
    for c,k in enumerate(K):
        for v in k:
            if v in cls: raise Fail('arrangement: classes not disjoint',v)
            cls[v]=c
    if M<5: raise Fail('arrangement: residues -2..2 not distinct [ALPHA]',M)
    for u in range(n):
        for v in bits(a[u]):
            if (cls[v]-cls[u])%M not in (0,1,2,M-1,M-2): raise Fail('eq dist',(u,v))
    out=[{w for w in bits(a[v]) if (cls[w]-cls[v])%M in(1,2)} for v in range(n)]
    inn=[{w for w in bits(a[v]) if (cls[v]-cls[w])%M in(1,2)} for v in range(n)]
    I=dict(order=o,classes=K)
    for v in range(n):
        for u in K[cls[v]]:
            if u==v: continue
            for w in out[v]-out[u]:
                for w2 in inn[v]-inn[u]:
                    d=((cls[w]-cls[v])%M,(cls[v]-cls[w2])%M)
                    why='claw' if not adj(a,w,w2) else ('"d+d\'=2" [ALPHA] d,d\'=%s'%(d,) if sum(d)!=2 else ('net (case V_i)' if cls[v]%2==0 else 'C5 (case W)'))
                    raise Fail('compare.1 '+why,dict(v=v,u=u,wplus=w,wminus=w2,**I))
    for name,F in(('2',out),('3(reflected 2)',inn)):
        for u,v in combinations(range(n),2):
            if cls[u]==cls[v]:
                for w in F[v]-F[u]:
                    for w2 in F[u]-F[v]:
                        why='w~w\' "s_{i+3}" [ALPHA/T1]' if adj(a,w,w2) else ('C5' if cls[u]%2==0 else 'net')
                        raise Fail('compare.%s %s'%(name,why),dict(u=u,v=v,w=w,w2=w2,**I))
    from functools import cmp_to_key
    leq=lambda u,v: out[u]<=out[v] and inn[v]<=inn[u]
    lst=[];g=[]
    for c,k in enumerate(K):
        if any(not leq(u,v) and not leq(v,u) for u in k for v in k): raise Fail('compare.4',k)
        k=sorted(k,key=cmp_to_key(lambda u,v:0 if leq(u,v) and leq(v,u) else (-1 if leq(u,v) else 1)))
        lst+=k; g+=[c]*len(k)
    vv=lambda i: lst[i%n]; gam=lambda i: g[i%n]+M*(i//n)
    arrow=lambda i,j: i<j and gam(j)-gam(i)<=2 and vv(i)!=vv(j) and adj(a,vv(i),vv(j))
    E={frozenset((vv(i),vv(j))) for i in range(n) for j in range(i+1,i+2*n) if arrow(i,j)}
    if E!={frozenset((u,v)) for u in range(n) for v in bits(a[u])}: raise Fail('edges lemma',I)
    for i in range(n):
        for j in range(i+1,i+2*n):
            if arrow(i,j):
                if j>=i+n: raise Fail('i->j implies j<i+n [ALPHA]',(i,j))
                for t in range(i+1,j):
                    if not(arrow(i,t) and arrow(t,j)):
                        d=(gam(t)-gam(i),gam(j)-gam(t))
                        raise Fail('interval '+('3a' if d==(1,1) and gam(i)%2==0 else '3b' if d==(1,1) else '1/2'),(vv(i),vv(t),vv(j),I))
    R=lambda i: max([i]+[j for j in range(i+1,i+2*n) if arrow(i,j)])
    r=[R(i) for i in range(-2*n,3*n)]; f=lambda i: min(j for j in range(-2*n,3*n) if r[j+2*n]==r[i+2*n])
    gg=[Fraction(R(i))+Fraction(i-f(i),n+1) for i in range(n)]
    if not all(gg[i]<gg[i+1] for i in range(n-1)) or gg[-1]>=gg[0]+n: raise Fail('prop.2',gg)
    if not all(i<=gg[i]<i+n for i in range(n)): raise Fail('prop.2 length',gg)
    # verify arcs independently
    def meet(i,j): return any(max(Fraction(i),j+k*n)<=min(gg[i],gg[j]+k*n) for k in(-2,-1,0,1,2))
    def cont(i,j): return any(j+k*n<=i and gg[i]<=gg[j]+k*n for k in(-2,-1,0,1,2))
    for i in range(n):
        for j in range(n):
            if i!=j and (meet(i,j)!=bool(adj(a,lst[i],lst[j])) or cont(i,j)): raise Fail('prop.4/5',(i,j))
    return 'arcs ok'
def run(a,S=None,notes=None):
    """follow Theorem B; returns outcome string"""
    if pca(a): return 'Case1 (PCA)'
    nd=[C for C in c4s(a) if not dominating(a,C)]
    if nd:
        A,B=closure(a,nd[0]); return ('Case2 pair',A,B)
    ss=stables(a); al=max(map(len,ss))
    S=S or [P for P in ss if len(P)==al][0]
    arcs(a,S,notes)
    return 'CONTRADICTION: arcs built for non-PCA graph'
