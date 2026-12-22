from chk import *
# (1) one-step sum fails without the peelable-pair hypothesis?  (2) peelable pair that is not last move of any path (b=d=2,n=6)
gs=subprocess.run("nauty-geng -q 6 || geng -q 6",shell=True,capture_output=True,text=True).stdout.split()
f1=f2=0
for g in gs:
    G=nx.from_graph6_bytes(g.encode())
    if not ok(G) or alpha(G)>3: continue
    st=lambda S:stable(G,S)
    com=lambda e,f:any(st(S) for S in I.combinations(tuple(e)+tuple(f),3))
    for T in I.combinations(G,3):
        if not st(T): continue
        R=[x for x in G if x not in T]
        for x in R:
            f=tuple(y for y in R if y!=x)
            if not st(f) or st(R): continue   # state ({f},{x}) good, no peelable pair
            val=[u for u in T if G.has_edge(u,x) and not com([t for t in T if t!=u],f)]
            if not val:
                f1+=1
                if f1==1: print("no valid choice: edges",list(G.edges),"M=",f,"D=",x,"T=",T)
    # targets: M two noncommuting pairs e above f ; D two adjacent vertices v above w
    for v,w in I.permutations(G,2):
        if not G.has_edge(v,w): continue
        R=[x for x in G if x not in(v,w)]
        for e in I.combinations(R,2):
            f=tuple(x for x in R if x not in e)
            if st(e) and st(f) and not com(e,f) and st(e+(v,)) and not st(f+(w,)):
                f2+=1
                if f2==1: print("peelable but on no path: edges",list(G.edges),"M",e,"over",f,"D",v,"over",w)
print(f1,f2)
