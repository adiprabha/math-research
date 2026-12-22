"""Literal test of Sections 3.2,4,5 on every graph given (g6 stdin). bitmask graphs.
usage: struct_.py MINALPHA MAXALPHA ALLCHOICES"""
import sys
from itertools import combinations
from collections import Counter
C=Counter(); ex={}
def note(k,g):
    C[k]+=1; ex.setdefault(k,g)
def rd(s):
    n=ord(s[0])-63;a=[0]*n;k=0
    for j in range(1,n):
        for i in range(j):
            if (ord(s[1+k//6])-63)>>(5-k%6)&1:a[i]|=1<<j;a[j]|=1<<i
            k+=1
    return n,a
def bits(m):
    while m:
        b=m&-m;yield b.bit_length()-1;m^=b
def stables(n,a):
    out=[]
    def r(cur,c):
        out.append(cur)
        for v in bits(c): r(cur|1<<v,c&~a[v]&~((2<<v)-1))
    r(0,(1<<n)-1);return out
def maxcl(n,a):
    out=[]
    def bk(R,P,X):
        if not P and not X: out.append(R);return
        if not P:return
        p=max(bits(P|X),key=lambda u:bin(P&a[u]).count('1'))
        for v in list(bits(P&~a[p])):
            bk(R|1<<v,P&a[v],X&a[v]);P&=~(1<<v);X|=1<<v
    bk(0,(1<<n)-1,0);return out
def isc(a,m): return all((m&~(1<<v))&~a[v]==0 for v in bits(m))
def isst(a,m): return all(m&a[v]==0 for v in bits(m))
def N(a,m):
    r=0
    for v in bits(m): r|=a[v]
    return r&~m
def anti(a,A,B): return all(a[v]&B==0 for v in bits(A))
def has3(a,m):
    for i in bits(m):
        x=m&~a[i]&~((2<<i)-1)
        for j in bits(x):
            if x&~a[j]&~((2<<j)-1):return True
    return False
def nonlinpairs(n,a):
    """closures of induced C4 seeds into homogeneous clique pairs"""
    res=set();full=(1<<n)-1
    for x,x2 in combinations(range(n),2):
        if not a[x]>>x2&1: continue
        for y in bits(a[x]&~a[x2]&~(1<<x2)):
            for y2 in bits(a[x2]&~a[x]&a[y]&~(1<<x)):
                A=1<<x|1<<x2;B=1<<y|1<<y2;ok=True
                while ok:
                    ch=False
                    for v in bits(full&~A&~B):
                        ma=a[v]&A not in(0,A);mb=a[v]&B not in(0,B)
                        if ma and mb: ok=False;break
                        if ma:
                            if a[v]&B!=B: ok=False;break
                            B|=1<<v;ch=True;break
                        if mb:
                            if a[v]&A!=A: ok=False;break
                            A|=1<<v;ch=True;break
                    if not ch:break
                if ok:
                    assert isc(a,A) and isc(a,B)
                    res.add((A,B) if A<B else (B,A))
    return res
def testorder(n,a,cl,g,tag,fwd,nl):
    cl=[c for c in cl if c];m=len(cl);full=(1<<n)-1
    assert sum(cl)==full
    assert all(isc(a,c) for c in cl)
    where={v:i for i,c in enumerate(cl) for v in bits(c)}
    # fwd(i,j): True if edges i->j ; given as function of clique masks
    L=[0]*n;R=[0]*n
    for i in range(m):
        for j in range(i+1,m):
            if any(a[v]&cl[j] for v in bits(cl[i])):
                d=fwd(cl[i],cl[j])
                assert d!=fwd(cl[j],cl[i])
                s,t=(i,j) if d else (j,i)
                for v in bits(cl[s]):
                    for w in bits(a[v]&cl[t]): R[v]|=1<<w;L[w]|=1<<v
    for x in range(n):
        for y in bits(R[x]):
            i=(where[x]+1)%m;M=1<<x|1<<y;seq=[1<<x]
            while i!=where[y]: M|=cl[i];seq.append(cl[i]);i=(i+1)%m
            seq.append(1<<y)
            if not isc(a,M): note('COND1 fail '+tag,g);return
            for p,q in combinations(range(len(seq)),2):
                for u in bits(seq[p]):
                    if seq[q]&~R[u]: note('COND1dir fail '+tag,g);return
    nested=True
    for c in cl:
        for x in bits(c):
            for z in bits(c):
                if L[x]&~L[z] and R[x]&~R[z]: note('COND2 fail '+tag,g);return
                if (R[x]&~R[z] and R[z]&~R[x]) or (L[x]&~L[z] and L[z]&~L[x]): nested=False
    note('order ok '+tag,g)
    if not nested:
        note('non-nested',g)
        if not nl: note('NESTING FAIL without nonlinear pair',g)
        return
    if not nl: note('nested, no nonlinear pair',g)
    else: note('nested although nonlinear pair exists',g)
    od=[]
    for c in cl:
        od+=sorted(bits(c),key=lambda v:(bin(R[v]).count('1'),-bin(L[v]).count('1')))
    pos={v:i for i,v in enumerate(od)}
    r=[]
    for i,v in enumerate(od):
        best=i
        for w in range(n):
            if w==v: continue
            f=(R[v]>>w&1) or (where[w]==where[v] and pos[w]>i)
            if f:
                p=pos[w] if pos[w]>i else pos[w]+n
                best=max(best,p)
        r.append(best)
    # integer model: start i*M, end r*M + increasing fraction
    M=4*n+4
    lift=lambda i:r[i%n]+n*(i//n)
    end=[]
    for i in range(n):
        k=0
        while lift(i-k-1)==lift(i):k+=1
        end.append(r[i]*M+1+k)
    st=[i*M for i in range(n)];T=n*M
    lens=[end[i]-st[i] for i in range(n)]
    if not all(0<l<T for l in lens): note('ARC too long',g);return
    for i in range(n):
        for j in range(n):
            if i==j: continue
            d=(st[j]-st[i])%T;hit=d<=lens[i];hit2=(st[i]-st[j])%T<=lens[j]
            if (hit or hit2)!=bool(a[od[i]]>>od[j]&1): note('ARC adjacency wrong',g);return
            if hit and d+lens[j]<=lens[i]: note('ARC containment',g);return
    note('proper arc model verified',g)
def run(g,allch,lo,hi):
    n,a=rd(g);st=stables(n,a);al=max(bin(s).count('1') for s in st)
    if not lo<=al<=hi:return
    note('graphs',g);full=(1<<n)-1
    # 3-sun
    for s in st:
        if bin(s).count('1')==3:
            o=list(bits(s));c=[a[o[(i+1)%3]]&a[o[(i+2)%3]]&~a[o[i]] for i in range(3)]
            if any(a[p]>>q&1 and a[p]&a[q]&c[2] for p in bits(c[0]) for q in bits(c[1]&a[p])): note('3SUN',g);break
    mc=maxcl(n,a)
    if any(has3(a,N(a,K)) for K in mc): note('alpha(N(K))>=3',g)
    nl=nonlinpairs(n,a)
    if nl: note('has nonlinear pair',g)
    done=set()
    for S in st:
        if bin(S).count('1')!=al: continue
        sup=[(a[v]|1<<v)&S for v in range(n)]
        if any(bin(x).count('1') not in(1,2) for x in sup): note('support size',g)
        F={s:0 for s in bits(S)}
        for v in range(n):
            if not S>>v&1 and bin(sup[v]).count('1')==1: F[sup[v].bit_length()-1]|=1<<v
        for v in range(n):
            for w in bits(a[v]):
                if bin(sup[v]).count('1')==2 and not sup[v]&sup[w]: note('support share',g)
        for s in F:
            if not isc(a,F[s]): note('F not clique',g)
            for v in bits(F[s]):
                if sum(1 for t in F if t!=s and a[v]&F[t])>1: note('free contacts>1',g)
        W={}
        for s in F:
            for t in F:
                if s==t: continue
                w=0
                for v in range(n):
                    if S>>v&1: continue
                    if sup[v]==(1<<s|1<<t) or (F[s]>>v&1 and a[v]&F[t]): w|=1<<v
                if w: W[s,t]=w
        H={s:[t for t in F if (s,t) in W] for s in F}
        if any((t,s) not in W for (s,t) in W): note('H asym',g)
        seen={next(iter(F))};q=list(seen)
        while q:
            for t in H[q.pop()]:
                if t not in seen: seen.add(t);q.append(t)
        if len(seen)<al or max(map(len,H.values()))>2: note('H not path/cycle',g);continue
        quad=False
        for b0 in F:
            for c0 in H[b0]:
                for a0 in H[b0]:
                    for d0 in H[c0]:
                        if len({a0,b0,c0,d0})==4:
                            quad=True
                            if not(isc(a,W[b0,a0]) or isc(a,W[b0,c0]) or isc(a,W[c0,d0])): note('no wing side clique',g)
        found=False
        for b in F:
            if len(H[b])!=2: continue
            for x_ in (0,1):
                A,Cc=H[b][x_],H[b][1-x_]
                if not isc(a,W[b,A]): continue
                found=True
                for Q in mc:
                    if (W[b,A]|1<<b)&~Q: continue
                    X=Y=0
                    for v in bits(N(a,Q)):
                        if sup[v]>>A&1: Y|=1<<v
                        else: X|=1<<v
                        if not sup[v]&(1<<A|1<<b|1<<Cc): note('N(Q) support',g)
                    key=(Q,min(X,Y),max(X,Y))
                    if (Q,X,Y) in done: continue
                    done.add((Q,X,Y))
                    if not X or not Y: note('X or Y empty',g);continue
                    if not isc(a,X) or not isc(a,Y): note('X/Y not clique',g);continue
                    if any(a[v]>>b&1 or a[v]>>Cc&1 for v in bits(Y)): note('Y sees b/c',g)
                    P=full&~Q&~X&~Y
                    if not anti(a,X,Y):
                        note('exceptional',g)
                        if not P or not isc(a,P): note('P bad',g);continue
                        if len(F)!=4: note('exc alpha',g)
                        for x in bits(X):
                            for y in bits(a[x]&Y):
                                if P&~a[x] or P&~a[y]: note('P not complete to cross-edge',g)
                                if a[x]&a[y]&Q: note('common nbr in Q',g)
                        ordr=[Q,X,P,Y]
                        E={(Q,X),(X,P),(P,Y),(Y,Q),(X,Y)}
                        testorder(n,a,ordr,g,'exc',lambda i,j:(i,j) in E,nl);continue
                    def layers(Z):
                        L=[Z];se=Z|Q
                        while True:
                            nx=N(a,L[-1])&~se
                            if not nx:return L
                            L.append(nx);se|=nx
                    LY=layers(Y);LX=layers(X)
                    if not all(isc(a,l) for l in LY+LX): note('layer not clique',g);continue
                    u=0
                    for l in LY:u|=l
                    if not u&X:
                        o=LY[::-1]+[Q]+LX
                        if sum(o)!=full: note('path cover',g);continue
                        ix={c:i for i,c in enumerate(o)}
                        testorder(n,a,o,g,'path',lambda i,j:ix[j]==ix[i]+1,nl);continue
                    k=min(i for i,l in enumerate(LY) if l&X);t=len(LY)-1
                    if k<2 or t>k+1: note('k/t',g);continue
                    if k==t: o=[Q]+LY;tag='cycle';extra=set()
                    else:
                        U=LY[k]&X;D=LY[k]&~X;V=LY[k+1]
                        if V&~X: note('V not in X',g)
                        o=[Q]+LY[:k]+[D,U,V];tag='wrap'+('D' if D else '0')
                        extra={(LY[k-1],U),(D,V),(U,Q)}
                    o=[c for c in o if c];mm=len(o)
                    E=extra|{(o[i],o[(i+1)%mm]) for i in range(mm)}
                    bad=[(i,j) for i in range(mm) for j in range(i) if not anti(a,o[i],o[j]) and (o[i],o[j]) not in E and (o[j],o[i]) not in E]
                    if bad: note('unexpected edges',g);continue
                    testorder(n,a,o,g,tag,lambda i,j:(i,j) in E,nl)
        if not found: note('no b found',g)
        if not allch:break
lo,hi,allch=map(int,sys.argv[1:4])
for g in sys.stdin: run(g.strip(),allch,lo,hi)
for k in sorted(C): print(f'{C[k]:9d}  {k:45s} e.g. {ex[k]}')
