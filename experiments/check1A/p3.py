"""non-vacuity of the p=3 case (Lemma localsum Step 7) for good states, on circular distance graphs alpha=3"""
import random
from audit import *
random.seed(1)
def light(n,adjG):  # Part without the exponential i_k/pq work
    s=Part.__new__(Part);s.n=n;s.V=list(range(n));s.B=[[i!=j and not adjG(i,j) for j in range(n)] for i in range(n)]
    m=lambda c:sum(1<<i for i in c)
    st=lambda k:[m(c) for c in it.combinations(range(n),k) if all(s.B[a][b] for a,b in it.combinations(c,2))]
    s.pairs=st(2);s.tr=st(3);s.trs=set(s.tr);s.k4=st(4);return s
found=Counter();mins={}
ps={}
for n,r in ((15,4),(16,4),(18,5),(18,6),(19,5)):
    s=light(n,lambda i,j:min((i-j)%n,(j-i)%n)<r); 
    G=nx.Graph();G.add_nodes_from(range(n));G.add_edges_from((i,j) for i,j in it.combinations(range(n),2) if not s.B[i][j])
    print(n,r,'K4s',len(s.k4),'triples',len(s.tr))
    if s.k4 or not s.tr:continue
    for trial in range(60000):
        vs=list(range(n));random.shuffle(vs)
        T=random.choice(s.tr);vs=[v for v in vs if not T>>v&1]
        D=EH;M=EH
        for v in vs[:4]:D=s.put(D,v,s.nadjD)
        if len(s.sinks(D))!=1 or len(s.sources(D))!=3:continue
        rest=vs[4:];pc=[]
        while len(rest)>1 and len(pc)<4:
            a=rest.pop();c=[x for x in rest if s.B[a][x]]
            if c:b=random.choice(c);rest.remove(b);pc.append(1<<a|1<<b)
        for e in pc:M=s.put(M,('p',e,0),s.nadjM)
        if len(pc)<4 or len(s.sinks(M))!=1:continue
        P=s.peel((M,D));found[n,r,len(P)]+=1
        if len(P)==3:
            tot=F(0)
            for u in range(n):
                if T>>u&1:
                    e=('p',T&~(1<<u),0)
                    if any(s.nadjD(u,v) for v in D[0]) and any(s.nadjM(e,g) for g in M[0]):
                        tot+=F(1,1+sum(s.com(p[0][1],e[1]) and s.B[p[1]][u] for p in P))
            ps[n,r,str(tot)]=ps.get((n,r,str(tot)),0)+1
print(dict(found));print('local sums at p=3',ps)
