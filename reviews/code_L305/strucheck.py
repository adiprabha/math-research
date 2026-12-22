import sys, itertools, collections, random, pickle
from fractions import Fraction
from functools import lru_cache
def rd(s):
    n=ord(s[0])-63; N=[0]*n;k=0
    for j in range(1,n):
        for i in range(j):
            if (ord(s[1+k//6])-63)>>(5-k%6)&1: N[i]|=1<<j;N[j]|=1<<i
            k+=1
    return n,N
def bits(x):
    while x:
        b=x&-x; yield b.bit_length()-1; x^=b
def hasclaw(N,vs=None):
    for v in (range(len(N)) if vs is None else vs):
        for a in bits(N[v]):
            r=N[v]&~N[a]&~((2<<a)-1)
            for b in bits(r):
                if r&~N[b]&~((2<<b)-1): return True
    return False
def hasnet(N,vs=None):
    for a in (range(len(N)) if vs is None else vs):
        for b in bits(N[a]):
            for c in bits(N[a]&N[b]&~((2<<b)-1)):
                A=N[a]&~N[b]&~N[c]&~(1<<b|1<<c);B=N[b]&~N[a]&~N[c]&~(1<<a|1<<c);C=N[c]&~N[a]&~N[b]&~(1<<a|1<<b)
                if not(A and B and C): continue
                for x in bits(A):
                    for y in bits(B&~N[x]):
                        if C&~N[x]&~N[y]: return True
    return False
def isclq(N,S): return all((S&~N[v])==(1<<v) for v in bits(S))
def maxind(n,N):
    best=[0,[]]
    def rec(S,cur,sz,):
        if not S:
            if sz>best[0]: best[0]=sz;best[1]=[]
            if sz==best[0]: best[1].append(cur)
            return
        if sz+bin(S).count('1')<best[0]: return
        v=(S&-S).bit_length()-1
        rec(S&~N[v]&~(1<<v),cur|1<<v,sz+1)
        if N[v]&S: rec(S&~(1<<v),cur,sz)
    rec((1<<n)-1,0,0); return best[0],sorted(set(c for c in best[1] if bin(c).count('1')==best[0]))
def maxcliques(N,R,P,X,out):
    if not P and not X: out.append(R);return
    u=next(bits(P|X))
    for v in list(bits(P&~N[u])):
        maxcliques(N,R|1<<v,P&N[v],X&N[v],out); P&=~(1<<v); X|=1<<v
def ext(N,C):
    P=(1<<len(N))-1
    for v in bits(C): P&=N[v]
    o=[];maxcliques(N,C,P,0,o);return o
def ind3(N,S):
    return any(S&~N[a]&~N[b]&~(1<<a|1<<b) for a in bits(S) for b in bits(S&~N[a]&~(1<<a)))
def rowpairs(N,A,B):
    """components U of row incomparability with their W; also checks column connectivity"""
    A=list(bits(A)); row={a:N[a]&B for a in A}; inc=lambda x,y:(x&~y) and (y&~x)
    seen=set();res=[]
    for a in A:
        if a in seen: continue
        comp=[a];seen.add(a)
        for x in comp:
            for y in A:
                if y not in seen and inc(row[x],row[y]): seen.add(y);comp.append(y)
        if len(comp)>1:
            un=0;it=B
            for x in comp: un|=row[x];it&=row[x]
            res.append((sum(1<<x for x in comp),un&~it))
    return res
def mixedhom(N,U,W,full):
    if U&W or not isclq(N,U) or not isclq(N,W): return False
    for v in bits(full&~U&~W):
        if (N[v]&U) not in(0,U) or (N[v]&W) not in (0,W): return False
    return all((N[u]&W) not in (0,W) for u in bits(U)) and all((N[w]&U) not in(0,U) for w in bits(W))
def layers(N,start,allowed):
    L=[start];seen=start
    while 1:
        nx=0
        for v in bits(L[-1]): nx|=N[v]
        nx&=allowed&~seen
        if not nx: return L
        L.append(nx);seen|=nx
def umbrella_order(N,Ls):
    o=[]
    for t,L in enumerate(Ls):
        p=Ls[t-1] if t else 0; q=Ls[t+1] if t+1<len(Ls) else 0
        o+=sorted(bits(L),key=lambda v:(-bin(N[v]&p).count('1'),bin(N[v]&q).count('1'),v))
    return o
def isumb(N,o):
    pos={v:i for i,v in enumerate(o)}; m=sum(1<<v for v in o)
    for i,v in enumerate(o):
        js=[pos[u] for u in bits(N[v]&m)]+[i]
        if max(js)-min(js)+1!=len(js): return False
    # every closed nbhd an interval <=> umbrella
    return True
def arcs_ok(n,N,order,R):
    """order: list of n vertices (one period); R[i] offset of greatest nbr index >= i. exact arc check, proper + intersection"""
    I=[(Fraction(i),Fraction(R[i])+Fraction(1,2+R[i]-i)) for i in range(n)]
    for i in range(n):
        if not I[i][1]-I[i][0]<n: return False
        for j in range(n):
            if i==j: continue
            inter=False
            for s in (-2,-1,0,1,2):
                l,r=I[j][0]+s*n,I[j][1]+s*n
                if l<=I[i][1] and I[i][0]<=r: inter=True
                if I[i][0]<=l and r<=I[i][1]: return False
            if inter!=bool(N[order[i]]>>order[j]&1): return False
    return True
class Bad(Exception): pass
def need(c,msg):
    if not c: raise Bad(msg)
stat=collections.Counter()
def analyse(n,N,S,m,pairs,strict7=True):
    full=(1<<n)-1
    an=list(bits(S)); cl=lambda v:N[v]|1<<v
    sup=[cl(v)&S for v in range(n)]
    need(all(1<=bin(x).count('1')<=2 for x in sup),'support size')
    F={s:sum(1<<v for v in range(n) if sup[v]==1<<s) for s in an}
    for s in an: need(isclq(N,F[s]),'F clique')
    link=collections.defaultdict(set)
    for v in range(n):
        if bin(sup[v]).count('1')==2:
            a,b=bits(sup[v]);link[a].add(b);link[b].add(a)
            for u in bits(N[v]): need(sup[u]&sup[v],'bound rule')
        else:
            s=next(bits(sup[v])); oth=set()
            for u in bits(N[v]):
                if bin(sup[u]).count('1')==1 and sup[u]!=sup[v]:
                    t=next(bits(sup[u]));oth.add(t);link[s].add(t);link[t].add(s)
            need(len(oth)<=1,'two singleton classes')
    need(all(len(link[s])<=2 for s in an),'L6 degree')
    # connected?
    seen=[an[0]]
    for x in seen:
        for y in link[x]:
            if y not in seen: seen.append(y)
    need(len(seen)==m,'L6 connected')
    ends=[s for s in an if len(link[s])==1]
    cyc=not ends
    o=[ends[0] if ends else an[0]]
    while len(o)<m: o.append(next(t for t in link[o[-1]] if t not in o))
    if not cyc:
        stat['path']+=1; squares=False
        for sq in (o,o[::-1]):
            H=lambda i,j: sum(1<<v for v in range(n) if sup[v]==(1<<sq[i]|1<<sq[j]) or (sup[v]==1<<sq[i] and N[v]&F[sq[j]]))
            for i in (1,2):
                for K in ext(N,1<<sq[i]):
                    en=0
                    for v in bits(K): en|=N[v]
                    need(not ind3(N,en&~K),'L7'); stat['L7 cliques']+=1
            good=0
            for i,j in((1,0),(2,3),(1,2)):
                h=H(i,j)
                if not isclq(N,h): stat['H not clique']+=1;continue
                good+=1
                for K in ext(N,h|1<<sq[i]):
                    lo=min(i,j)
                    side1=0
                    for v in bits(full&~K):
                        idx=[sq.index(a) for a in bits(sup[v])]
                        need(not(min(idx)<=lo<max(idx)),'crossing support')
                        if max(idx)<=lo: side1|=1<<v
                    side2=full&~K&~side1
                    need(side1 and side2,'both sides')
                    need(all(not N[v]&side2 for v in bits(side1)),'anticomplete')
                    L1=layers(N,K,K|side1);L2=layers(N,K,K|side2)
                    Ls=L1[:0:-1]+L2
                    need(sum(Ls)==full and all(isclq(N,l) for l in Ls),'P9 layers')
                    for a in range(len(Ls)):
                        for v in bits(Ls[a]):
                            al=Ls[a]|(Ls[a-1] if a else 0)|(Ls[a+1] if a+1<len(Ls) else 0)
                            need(not N[v]&~al,'P9 strip')
                    sqf=True
                    for a in range(len(Ls)-1):
                        for U,W in rowpairs(N,Ls[a],Ls[a+1]):
                            sqf=False; need(mixedhom(N,U,W,full),'L12'); pairs.add((U,W))
                    if sqf:
                        order=umbrella_order(N,Ls); need(isumb(N,order),'umbrella')
                        pos={v:i for i,v in enumerate(order)}
                        R=[max([pos[u] for u in bits(N[v])]+[pos[v]]+[-1]) for v in order]
                        need(arcs_ok(n,N,order,R),'arcs lin'); stat['linear terminal']+=1
                    stat['strips path']+=1
            need(good,'L8')
        return 'path'
    stat['cycle m=%d'%m]+=1
    pos={s:i for i,s in enumerate(o)}
    co=[]
    for v in range(n):
        a=[pos[s] for s in bits(sup[v])]
        co.append(2*a[0] if len(a)==1 else (2*m-1 if set(a)=={0,m-1} else sum(a)))
    M=2*m; P=9
    for u in range(n):
        for v in bits(N[u]):
            d=(co[u]-co[v])%M; need(min(d,M-d)<=2,'span')
    # lift: vertex v+n*p
    c=[co[v]+M*p for p in range(P) for v in range(n)]
    G=[0]*(n*P)
    for p in range(P):
        for v in range(n):
            for u in bits(N[v]):
                for q in(p-1,p,p+1):
                    if 0<=q<P and abs(co[u]+M*q-co[v]-M*p)<=2: G[v+n*p]|=1<<(u+n*q)
    mid=[v+n*(P//2) for v in range(n)]
    need(not hasclaw(G,mid),'L10 claw'); need(not hasnet(G,mid),'L10 net')
    # L11 with F = periods 1.. P-1, start vertex at an anchor lift in period 0
    Fset=sum(1<<(v+n*p) for p in range(1,P) for v in range(n))
    st=[v for v in range(n) if co[v]==0][0]; st=o[0]
    # shortest path
    prev={st:None};q=[st];hit=None
    for x in q:
        if Fset>>x&1: hit=x;break
        for y in bits(G[x]):
            if y not in prev: prev[y]=x;q.append(y)
    path=[];x=hit
    while x is not None: path.append(x);x=prev[x]
    need(len(path)>=3,'path dist')
    al=Fset|sum(1<<x for x in path)
    Ls=layers(G,1<<st,al)
    need(sum(Ls)==al and all(isclq(G,l) for l in Ls),'L11 layers')
    midm=sum(1<<v for p in (3,4,5) for v in range(n*p,n*p+n))
    sqf=True
    for a in range(len(Ls)-1):
        for U,W in rowpairs(G,Ls[a],Ls[a+1]):
            if (U|W)&midm:
                sqf=False
                u=0;w=0
                for x in bits(U): u|=1<<(x%n)
                for x in bits(W): w|=1<<(x%n)
                need(bin(u).count('1')==bin(U).count('1') and bin(w).count('1')==bin(W).count('1'),'inj')
                need(mixedhom(N,u,w,full),'L12 cyc'); pairs.add((u,w))
    if sqf:
        order=[v for v in umbrella_order(G,Ls) if midm>>v&1]
        need(isumb(G,order),'umbrella cyc')
        # equivariance for nontwins in the middle
        ps={v:i for i,v in enumerate(order)}
        mids=range(n*4,n*5)
        for x in range(3*n,5*n):
            for y in bits(G[x]):
                if 3*n<=y<5*n and (G[x]|1<<x)!=(G[y]|1<<y): need((ps[x]<ps[y])==(ps[x+n]<ps[y+n]),'L14 equiv')
        # class order with ties by base label
        rep={}
        for x in range(3*n,6*n):
            rep[x]=min(ps[y] for y in range(3*n,6*n) if G[y]|1<<y==G[x]|1<<x)
        o2=sorted(range(3*n,6*n),key=lambda x:(rep[x],x%n))
        start=next(i for i,x in enumerate(o2) if i>=n//2 and x<4*n)
        per=o2[start:start+n+n//2]
        # choose a cut at index start; verify period
        oo=o2[n:2*n]
        need(sorted(x%n for x in oo)==list(range(n)) ,'period') 
        need(all(o2[i+n]==o2[i]+n for i in range(n//2,n+n//2)),'shift n')
        p2={x:i for i,x in enumerate(o2)}
        R=[max([p2[u] for u in bits(G[x]) if u in p2]+[p2[x]])-n for x in oo]
        need(arcs_ok(n,N,[x%n for x in oo],R),'arcs cyc'); stat['cyclic terminal']+=1
    else: stat['cyclic square']+=1
    return 'cycle'
if __name__=='__main__':
    fn,mod,res=sys.argv[1],int(sys.argv[2]),int(sys.argv[3]); cap=int(sys.argv[4]) if len(sys.argv)>4 else 10**9
    bad=collections.Counter();ex={};out=[];ng=0;random.seed(1)
    for ln,s in enumerate(open(fn)):
        if ln%mod!=res: continue
        s=s.strip();n,N=rd(s);m,Ss=maxind(n,N);ng+=1;pairs=set();types=set()
        if len(Ss)>cap: Ss=random.sample(Ss,cap)
        for S in Ss:
            stat['anchor sets']+=1
            try: types.add(analyse(n,N,S,m,pairs))
            except Bad as e: bad[str(e)]+=1; ex.setdefault(str(e),(s,bin(S)))
        out.append((s,sorted(pairs),sorted(types)))
        stat['graphs with pair' if pairs else 'graphs terminal']+=1
        if len(types)>1: stat['mixed type']+=1
    pickle.dump(out,open(fn+f'.pairs{res}','wb'))
    print(fn,res,'graphs',ng,dict(stat),'BAD',dict(bad),ex)
