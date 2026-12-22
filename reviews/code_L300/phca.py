# Independent test of the cited forbidden list, straight from the arc-model definition.
import sys, itertools, subprocess
import networkx as nx, pynauty
def cert(n,adj):
    return pynauty.certificate(pynauty.Graph(n,adjacency_dict={i:[j for j in range(n) if adj[i]>>j&1] for i in range(n)}))
def models(n):
    """circular words in L^n R^n (starting with L of arc 0), right ends in same cyclic order as left ends, shift s"""
    for pos in itertools.combinations(range(1,2*n),n-1):
        L=(0,)+pos; Ls=set(L); R=[p for p in range(2*n) if p not in Ls]
        for s in range(n):
            arcs=[]
            for i in range(n):
                r=R[(s+i)%n]; m=0; p=L[i]
                while p!=r: m|=1<<p; p=(p+1)%(2*n)   # gaps p..p+1 covered
                arcs.append(m)
            yield arcs
def analyse(n):
    pca=set(); phca=set(); seen={}
    full=(1<<2*n)-1
    for arcs in models(n):
        if any(i!=j and arcs[i]&~arcs[j]==0 for i in range(n) for j in range(n)): continue
        adj=[0]*n
        for i in range(n):
            for j in range(n):
                if i!=j and arcs[i]&arcs[j]: adj[i]|=1<<j
        k=tuple(adj); c=seen.get(k)
        if c is None: c=seen[k]=cert(n,adj)
        pca.add(c)
        if c in phca: continue
        # Helly: every clique (pairwise intersecting subfamily) has common gap
        ok=True
        def rec(cand,inter):
            nonlocal ok
            if not ok: return
            if inter==0: ok=False; return
            while cand:
                b=cand&-cand; i=b.bit_length()-1; cand^=b
                rec(cand&adj[i],inter&arcs[i])
        rec((1<<n)-1,full)
        if ok: phca.add(c)
    return pca,phca
def forb():
    F=[nx.star_graph(3),nx.Graph([(0,1),(1,2),(0,2),(0,3),(1,4),(2,5)]),nx.wheel_graph(5),nx.wheel_graph(6),nx.circular_ladder_graph(3)]
    F.append(nx.complement(F[1]))
    for l in range(4,9):
        g=nx.cycle_graph(l); g.add_node(l); F.append(g)
    return F
def main(N):
    F=forb(); prev=None
    FC={}
    for f in F: 
        f=nx.convert_node_labels_to_integers(f); n=len(f)
        FC.setdefault(n,set()).add(cert(n,[sum(1<<j for j in f[i]) for i in range(n)]))
    good={0}
    for n in range(1,N+1):
        cur=set(); tot=0
        for line in subprocess.run(['nauty-geng','-q',str(n)],capture_output=True).stdout.split():
            g=nx.from_graph6_bytes(line); adj=[sum(1<<j for j in g[i]) for i in range(n)]
            c=cert(n,adj); tot+=1
            if c in FC.get(n,()): continue
            ok=True
            if n>1:
              for v in range(n):
                keep=[u for u in range(n) if u!=v]
                a=[sum(1<<k for k,w in enumerate(keep) if adj[u]>>w&1) for u in keep]
                if cert(n-1,a) not in good: ok=False;break
            if ok: cur.add(c)
        good=cur
        if n==1: print(1,tot,len(cur)); continue
        pca,ph=analyse(n)
        print(n,'graphs',tot,'listfree',len(cur),'PHCA(model)',len(ph),'PCA(model)',len(pca),'equal',cur==ph,'PHCA<=PCA',ph<=pca,flush=True)
main(int(sys.argv[1]))
