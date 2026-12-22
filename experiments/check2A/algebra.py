# Identities / heap theory / tables / tournaments / worked examples. Exact arithmetic.
import itertools, random, re, sys
from fractions import Fraction as F
from sympy import symbols, expand, Poly
import networkx as nx
random.seed(1); L=[]
def rep(name,ok,cov): print(f"{name:62s} {'OK' if ok else 'VIOLATED'}  [{cov}]",flush=True)
r1,r2,r3=r=symbols('r1 r2 r3'); e1=r1+r2+r3; e2=r1*r2+r1*r3+r2*r3; e3=r1*r2*r3; q=(r2*r3,r1*r3,r1*r2)
Z=lambda x:expand(x)==0
rep("eq:qrelations",all(Z(q[k]*r[k]-e3) for k in range(3)) and Z(sum(q)-e2) and Z(q[0]*q[1]+q[0]*q[2]+q[1]*q[2]-e1*e3) and Z(q[0]*q[1]*q[2]-e3**2),"symbolic")
def m(l):
    l=tuple(l)+(0,)*(3-len(l)); return sum(r1**a*r2**b*r3**c for a,b,c in set(itertools.permutations(l)))
pb=lambda b:sum(x**b for x in q); pd=lambda d:sum(x**d for x in r)
ok=all(Z(m((b,b))-pb(b)) for b in range(1,9)); ok2=ok3=True
for b in range(1,8):
  for d in range(1,8):
    K=sum(q[k]**b*r[k]**d for k in range(3)); ok2&=Z(m((b+d,b))-pb(b)*pd(d)+K)
    ok3&=Z(K-(e3**d*pb(b-d) if b>d else e3**b*pd(d-b) if b<d else 3*e3**b))
rep("lem:twoparts a: m_(b,b)=p_b(q)",ok,"b<=8 symbolic"); rep("lem:twoparts b: m=E-K",ok2,"b,d<=7"); rep("lem:twoparts c: K cases",ok3,"b,d<=7")
rep("lem:threeparts: m_l=e3 m_mu",all(Z(m((a,b,c))-e3*m((a-1,b-1,c-1))) for a in range(1,7) for b in range(1,a+1) for c in range(1,b+1)),"a<=6")
rep("p2(q),p3 identities (sec. claw/net)",Z(pb(2)-e2**2+2*e1*e3) and Z(pb(3)-e2**3+3*e2*e1*e3-3*e3**2),"symbolic")
# lem:roots leading monomials distinct
s=[(a+b+c,b+c,c) for a in range(9) for b in range(9) for c in range(9)]
ok=len(set(s))==len(s)
for a,b,c in itertools.product(range(4),repeat=3):
    ok&= max(Poly(expand(e1**a*e2**b*e3**c),*r).terms())==((a+b+c,b+c,c),1)
rep("lem:roots leading terms",ok,"a,b,c<=3")
# step 2 of lem:coeff for N=3,4
for Nn in (3,4):
    x=symbols('x1:%d'%(Nn+1)); el=lambda k:sum((lambda t:__import__('math').prod(t))(t) for t in itertools.combinations(x,k)) if k else 1
    lhs=1
    for xi in x: lhs=expand(lhs*(1+e1*xi+e2*xi**2+e3*xi**3))
    rhs=0
    for a in range(Nn+1):
        for b in range(a+1):
            for c in range(b+1): rhs+=m((a,b,c))*el(a)*el(b)*el(c)
    rep(f"lem:coeff Step 2 identity N={Nn}",Z(lhs-rhs),"symbolic")
# --- abstract heaps on all graphs N with <=6 vertices
def acyc(vs,es):  # yields acyclic orientations as dict of out-sets
    vs=list(vs)
    for bits in itertools.product((0,1),repeat=len(es)):
        out={v:set() for v in vs}
        for (a,b),t in zip(es,bits): (out[a].add(b) if t else out[b].add(a))
        left=set(vs); ch=True
        while left and ch:
            z={v for v in left if not out[v]&left}; ch=bool(z); left-=z
        if not left: yield out
def stable(S,adj): return all(b not in adj[a] for a,b in itertools.combinations(S,2))
def subsets(A):
    A=list(A)
    for k in range(len(A)+1): yield from map(frozenset,itertools.combinations(A,k))
def pmul(f,g,maxdeg):
    h={}
    for a,x in f.items():
        for b,y in g.items():
            c=tuple(i+j for i,j in zip(a,b))
            if sum(c)<=maxdeg: h[c]=h.get(c,0)+x*y
    return {k:v for k,v in h.items() if v}
def graphs(nmax):
    import subprocess
    for n in range(1,nmax+1):
        for l in subprocess.run(['nauty-geng','-q',str(n)],capture_output=True,text=True).stdout.split(): yield nx.from_graph6_bytes(l.encode())
cg=0; oE=oI=oL=oS=oR=True
for g in graphs(5):
    n=len(g); cg+=1; adj={v:set(g[v]) for v in g}; ao={}; t={}
    for A in subsets(range(n)):
        es=[(a,b) for a,b in g.edges if a in A and b in A]; O=list(acyc(A,es)); ao[A]=len(O)
        sk=[frozenset(v for v in A if not o[v]) for o in O]; src=[frozenset(v for v in A if not any(v in o[u] for u in A)) for o in O]
        oS&=all(stable(S,adj) and (S or not A) for S in sk+src)
        for x in A: t[A,x]=sum(S=={x} for S in sk)
        for S in subsets(A):
            if stable(S,adj):
                oE&=sum(S<=k for k in sk)==(ao.get(A-S) if A-S in ao else len(list(acyc(A-S,[(a,b) for a,b in g.edges if a in A-S and b in A-S]))))
    # genuine power series in x_0..x_{n-1} up to total degree n (non-squarefree monomials included)
    J={}
    for S in subsets(range(n)):
        if stable(S,adj): J[tuple(int(i in S) for i in range(n))]=F((-1)**len(S))
    one={(0,)*n:F(1)}; U={k:-v for k,v in J.items() if any(k)}; inv=dict(one); lg={}; p=dict(one)
    for k in range(1,n+1):
        p=pmul(p,U,n)
        for a,x in p.items(): inv[a]=inv.get(a,0)+x; lg[a]=lg.get(a,0)+x/k
    for A in subsets(range(n)):
        k=tuple(int(i in A) for i in range(n)); oI&=inv.get(k,0)==ao[A]
        for x in A: oL&=lg.get(k,0)==t[A,x]
rep("eq:sinksstable, sinks nonempty",oS,f"all {cg} graphs N, |C|<=5, all A"); rep("lem:ext",oE,"same"); rep("lem:inverse",oI,"same, full power series"); rep("lem:log (all g)",oL,"same")
# 6-vertex N, squarefree part only, whole set A=C + subsets
def smul(f,g):
    h={}
    for a,x in f.items():
        for b,y in g.items():
            if not a&b: h[a|b]=h.get(a|b,0)+x*y
    return h
cg=0; ok=True; oi=True
for g in graphs(6):
    if len(g)<6 or g.size()>12: continue
    cg+=1; adj={v:set(g[v]) for v in g}
    U={S:-F((-1)**len(S)) for S in subsets(range(6)) if S and stable(S,adj)}; p={frozenset():F(1)}; lg={}; iv={frozenset():F(1)}
    for k in range(1,7):
        p=smul(p,U)
        for a,x in p.items(): lg[a]=lg.get(a,0)+x/k; iv[a]=iv.get(a,0)+x
    A=frozenset(range(6)); O=list(acyc(A,list(g.edges))); oi&=iv.get(A,0)==len(O)
    for x in A: ok&=lg.get(A,0)==sum({v for v in A if not o[v]}=={x} for o in O)
rep("lem:inverse, lem:log at A=C, |C|=6",ok and oi,f"{cg} graphs with <=12 edges")
# --- prop:heaps on random piece systems: overlapping/equal supports, weights 1..4
def heapcheck(V,C,adj,supp,w):
    n=len(C); J={}
    def rmul(f,g):
        h={}
        for (a,s1),x in f.items():
            for (b,s2),y in g.items():
                if not s1&s2: h[a+b,s1|s2]=h.get((a+b,s1|s2),0)+x*y
        return h
    for S in subsets(C):
        if stable(S,adj):
            tt=0; z=frozenset(); good=True
            for x in S:
                if z&supp[x]: good=False
                z|=supp[x]; tt+=w[x]
            if good and S: J[tt,z]=J.get((tt,z),0)-F((-1)**len(S))
    p={(0,frozenset()):F(1)}; lg={}
    for k in range(1,len(V)+1):
        p=rmul(p,J)
        for a,x in p.items(): lg[a]=lg.get(a,0)+x/k
    H={}; cnt=0
    for A in subsets(C):
        if A and all(not supp[a]&supp[b] for a,b in itertools.combinations(A,2)):
            for o in acyc(A,[(a,b) for a,b in itertools.combinations(sorted(A),2) if b in adj[a]]):
                sk=[v for v in A if not o[v]]
                if len(sk)==1:
                    key=(sum(w[a] for a in A),frozenset().union(*(supp[a] for a in A))); H[key]=H.get(key,0)+w[sk[0]]; cnt+=1
    return all(k[0]*lg.get(k,0)==H.get(k,0) for k in set(lg)|set(H)),cnt
ok=True; tot=0; T=1500; eq=ov=0
for _ in range(T):
    nv=random.randint(1,6); V=range(nv); n=random.randint(1,7); C=range(n); p=random.random()
    adj={i:set() for i in C}
    for a,b in itertools.combinations(C,2):
        if random.random()<p: adj[a].add(b); adj[b].add(a)
    mx=random.choice((1,2,2,3)); supp=[frozenset(random.sample(V,random.randint(1,min(mx,nv)))) for _ in C]; w=[random.randint(1,4) for _ in C]
    eq+=len(set(supp))<n; ov+=any(supp[a]&supp[b] and supp[a]!=supp[b] for a,b in itertools.combinations(C,2))
    o,c=heapcheck(V,C,adj,supp,w); ok&=o; tot+=c
rep("prop:heaps",ok,f"{T} random piece systems ({eq} with equal, {ov} with overlapping supports), {tot} connected heaps")
# exhaustive tiny: |V|<=2, up to 3 pieces, all supports, all N, weights 1..2
ok=True;c0=0
for nv in (1,2):
    sup=[s for s in subsets(range(nv)) if s]
    for n in (1,2,3):
        prs=list(itertools.combinations(range(n),2))
        for supp in itertools.product(sup,repeat=n):
            for w in itertools.product((1,2),repeat=n):
                for bits in itertools.product((0,1),repeat=len(prs)):
                    adj={i:set() for i in range(n)}
                    for (a,b),t in zip(prs,bits):
                        if t: adj[a].add(b);adj[b].add(a)
                    ok&=heapcheck(range(nv),range(n),adj,supp,w)[0]; c0+=1
rep("prop:heaps exhaustive small",ok,f"{c0} systems |V|<=2, |C|<=3, w<=2")
# --- tournaments
A_={('e','f'),('f','h'),('h','e'),('e','g'),('f','g'),('h','g')}; B_={('e','f'),('e','g'),('f','g'),('h','e'),('h','f'),('g','h')}
nA=nB=no=0; both=0; ps=list(itertools.combinations(range(4),2)); degok=True
for bits in itertools.product((0,1),repeat=6):
    ar={(a,b) if t else (b,a) for (a,b),t in zip(ps,bits)}; od=sorted((sum(x==v for x,_ in ar) for v in range(4)),reverse=True)
    if od[0]>2: continue
    f=[any({(p['efgh'.index(x)],p['efgh'.index(y)]) for x,y in X}==ar for p in itertools.permutations(range(4))) for X in (A_,B_)]
    nA+=f[0]; nB+=f[1]; no+=not any(f); both+=all(f); degok&=(od==[2,2,2,0])==f[0] and (od==[2,2,1,1])==f[1]
rep("lem:tournaments",no==0 and both==0 and degok,f"all 64 tournaments: (A) {nA}, (B) {nB}, neither {no}")
# --- six-vertex table, parsed from the TeX
tex=open('part-A.tex').read()
H={}
sec=tex[tex.index(r'\label{A:lem:types}'):]; sec=sec[:sec.index(r'\bottomrule')]
ed=lambda s:frozenset((int(a),int(b)) for a,b in re.findall(r"a_(\d)a_(\d)'",s))
for l in sec.split(r'\\'):
    mm=re.search(r"\$([CP3][^$]*)\$\s*&\s*\$(a_1a_1'.*)\$",l,re.S)
    if mm: H[mm.group(1)]=ed(mm.group(2))
print({k:len(v) for k,v in H.items()})
def BA(h):
    V=[('s',i) for i in (1,2,3)]+[('t',i) for i in (1,2,3)]
    E={frozenset(x) for x in itertools.combinations(V[:3],2)}|{frozenset(x) for x in itertools.combinations(V[3:],2)}|{frozenset((('s',a),('t',b))) for a,b in h}
    return V,E
tri=lambda S,E:all(frozenset(p) in E for p in itertools.combinations(S,2))
want={'3K_2':(2,0),'P_4+K_2':(2,1),'P_3+P_3':(4,4),'P_6':(4,4),'C_6':(8,8)}
kinds={'3K_2':(1,0,0),'P_4+K_2':(1,0,1),'P_3+P_3':(2,0,4),'P_6':(2,0,4),'C_6':(4,2,6)}
tab=tex[tex.index('witness, or reason for failure'):]; tab=tab[:tab.index(r'\bottomrule')]
rows=[];ty=None
for l in re.split(r'\\\\',tab):
    c=[x.strip() for x in l.replace(r'\midrule','').split('&')]
    if len(c)!=4 or 'a_' not in c[1]: continue
    if c[0]: ty=c[0].strip('$ \n')
    rows.append((ty,c[1],c[2],c[3]))
def vs(s): return [('t' if p else 's',int(i)) for i,p in re.findall(r"a_(\d)('?)",s)]
ok=True
for k,h in H.items():
    V,E=BA(h); K4=any(tri(S,E) for S in itertools.combinations(V,4)); spl={frozenset((frozenset(S),frozenset(V)-frozenset(S))) for S in itertools.combinations(V,3) if tri(S,E) and tri(set(V)-set(S),E)}
    com=lambda e,f:any(tri(S,E) for S in itertools.combinations(list(e)+list(f),3))
    k1=k2=0; pp=[]
    for p in itertools.permutations(V):
        P=frozenset(frozenset(p[i:i+2]) for i in (0,2,4))
        if P not in pp and all(x in E for x in P): pp.append(P)
    st={}
    for P in pp:
        good=all(com(e,f) for e,f in itertools.combinations(P,2)); inS=sum(all(x[0]=='s' for x in e) for e in P)
        k1+=good and inS==0; k2+=good and inS==1
        if inS==1: st[P]=good
    ok&=not K4 and (2*len(spl),k1+k2)==want[k] and (len(spl),k1,k2)==kinds[k]
    rr=[x for x in rows if x[0]==k]; seen=set()
    for _,a,b,w in rr:
        ea=frozenset(vs(a)); eb=[frozenset(vs(x)) for x in b.split(',')]; P=frozenset([ea]+eb); good=st[P]; seen.add(P)
        r0=('commute' in w)==good
        if 'commute' in w: W=vs(w); r0&=len(W)==3 and tri(W,E) and set(W)<=eb[0]|eb[1]
        else: r0&={frozenset(vs(x)) for x in w.split('only')[0].split(',')}=={e for e in E if e<=eb[0]|eb[1] and len({v[0] for v in e})==2}
        ok&=r0
        if not r0: print("ROW",k,a,b,w,good)
    ok&=seen==set(st)
    print("  ",k,"splittings",len(spl),"kind I",k1,"kind II",k2,"rows",len(rr),"complete",seen==set(st))
rep("lem:table: all rows, witnesses, failure reasons, kind totals",ok,f"5 types, {len(rows)} rows parsed from TeX")
# --- K4 bullet lists of lem:split / lem:i4 proofs, and exhaustive completions
def edges(s):
    s=re.sub(r'\$|\\,|\\ |\\qquad|\s','',s); return {frozenset(re.findall(r'([efgh]_\d)',x)) for x in s.split(',') if len(re.findall(r'[efgh]_\d',x))==2}
def block(lab): t=tex[tex.index(lab):]; return t[:t.index(r'\end{proof}')]
def bullets(t): 
    o=[]
    for l in re.findall(r"\\item \$([efgh]_\d[efgh]_\d)\$: (?:the set )?\$([^$]*)\$, with edges \$([^$]*)\$",t): o.append((frozenset(re.findall(r'[efgh]_\d',l[0])),re.findall(r'[efgh]_\d',l[1]),edges(l[2])))
    return o
def okb(bs,Es):
    return all(len(S)==4 and {frozenset(p) for p in itertools.combinations(S,2)}==ee|{ne} and ne not in ee and ee<=Es and ne not in Es for ne,S,ee in bs)
def sunq(V,E):
    for T in itertools.combinations(V,3):
        if tri(T,E):
            Y=[[v for v in V if v not in T and all((frozenset((v,x)) in E)==(i!=j) for j,x in enumerate(T))] for i in range(3)]
            for y in itertools.product(*Y):
                if len(set(y))==3 and not any(frozenset(p) in E for p in itertools.combinations(y,2)): return True
    return False
def clawq(V,E): return any(tri(T,E) and any(v not in T and not any(frozenset((v,x)) in E for x in T) for v in V) for T in itertools.combinations(V,3))
t=block(r'\label{A:lem:split}'); eq=re.search(r'eq:cyc\}\n(.*?)\\end\{equation\}',t,re.S).group(1); Ec=edges(eq); bs=bullets(t)
rep("lem:split Step 4 K4 lists",len(Ec)==9 and len(bs)==3 and okb(bs,Ec),f"{len(Ec)} edges, {len(bs)} items")
t=block(r'\label{A:lem:i4}'); gs=re.findall(r'\\begin\{gathered\}(.*?)\\end\{gathered\}',t,re.S); EA,EB=[edges(x.replace(r'\\',',')) for x in gs]; bs=bullets(t); bA,bB=bs[:6],bs[6:]
rep("lem:i4 Case A Step 3 / Case B Step 6 K4 lists",len(bs)==13 and okb(bA,EA) and okb(bB,EB),f"edges {len(EA)},{len(EB)}; items {len(bA)},{len(bB)}")
def arrows_edges(ov): 
    E={frozenset((p+'_1',p+'_2')) for p in 'efgh'}
    for x,f in ov: E|={frozenset((x,f+'_1')),frozenset((x,f+'_2'))}
    return E
rep("lem:i4 Steps 2,5 edge lists = arrows",EA==arrows_edges([('e_1','f'),('e_2','g'),('f_2','h'),('f_1','g'),('h_1','e'),('h_2','g')]) and EB==arrows_edges([('e_1','f'),('e_2','g'),('f_1','g'),('h_1','e'),('h_2','f'),('g_1','h')]),"")
V=[p+i for p in 'efgh' for i in ('_1','_2')]; allp=[frozenset(p) for p in itertools.combinations(V,2)]
for nm,E0 in (('A',EA),('B',EB)):
    fr=[p for p in allp if p not in E0]; c=dict(tot=0,noK4=0,noK4_nosun=0,noK4_noclaw=0,noK4_noclaw_nosun=0); w=None
    for bits in itertools.product((0,1),repeat=len(fr)):
        E=E0|{p for p,x in zip(fr,bits) if x}; c['tot']+=1
        if any(tri(S,E) for S in itertools.combinations(V,4)): continue
        c['noK4']+=1; su=sunq(V,E); cl=clawq(V,E); c['noK4_nosun']+=not su; c['noK4_noclaw']+=not cl; c['noK4_noclaw_nosun']+=not su and not cl
        if not su and w is None: w=sorted('-'.join(sorted(p)) for p in E)
    rep(f"lem:i4 case {nm}: every completion excluded",c['noK4_noclaw_nosun']==0,str(c)); 
    if w: print("   claw needed, example B-edges:",w)
