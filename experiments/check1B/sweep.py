import sys
from collections import Counter,defaultdict
from runner import *
def load(f):
    for l in open(f):
        x=list(map(int,l.split())); yield x[1:]
def al(a): return max(map(len,stables(a)))
mode=sys.argv[1]
if mode=='in':
    c=Counter()
    for a in load('cn10.txt'):
        if not conn(a) or al(a)<4: continue
        c['graphs n=%d'%len(a)]+=1; C=c4s(a); nd=[x for x in C if not dominating(a,x)]
        for x in C: 
            assert c4lemma(a,x)[0]==('I' if x in nd else 'II'); c['C4']+=1
        p=pca(a); cp=crossing_pair(a)
        assert p==(not nd)==(cp is None),a
        for x in nd:
            A,B=closure(a,x)   # check homogeneous
            for P in(A,B):
                for u in range(len(a)):
                    if u not in A+B: assert len({adj(a,u,q) for q in P})==1
            c['closures']+=1
        if cp:
            A,B=cp; k=None
            for A,B in((A,B),(B,A)):
              for a1 in A:
                for a2 in A:
                  for b1 in B:
                    for b2 in B:
                      if adj(a,a1,b1) and adj(a,a2,b2) and not adj(a,a1,b2) and not adj(a,a2,b1):
                        g=sub(a,[u for u in range(len(a)) if u not in A+B]+[a1,a2,b1])
                        assert conn(g) and al(g)==al(a) and len(g)<len(a) and not claw(g) and not net(g); c['reductions']+=1
        if not nd:
            m=al(a)
            for S in [P for P in stables(a) if len(P)==m]: assert arcs(a,S)=='arcs ok'; c['arc models']+=1
    print(c); sys.exit()
# outside: non-PCA without crossing pair, exactly one hypothesis dropped
f={'claw':'all8.txt','net':'cf9.txt','alpha':'cn10.txt','conn':'cn10.txt'}[mode]
h=Counter(); ex={}; tot=0; neg_=0;examples=[]
for a in load(f):
    cl,nt,co,m=claw(a),net(a),conn(a),al(a)
    ok={'claw':cl and not nt and co and m>=4,'net':nt and not cl and co and m>=4,'alpha':not cl and not nt and co and m<=3,'conn':not cl and not nt and not co and m>=4}[mode]
    if not ok or pca(a): continue
    if crossing_pair(a): h['(has crossing pair)']+=1; continue
    tot+=1
    try: r=str(run(a))[:14]
    except Fail as x: r=x.args[0]
    except Exception as x: r='EXC '+repr(x)
    if mode=='alpha': r='alpha=%d: '%m+r
    h[r]+=1
    if len(a)<=8 and neg(a): neg_+=1; h['   of which X not e-pos: '+r]+=1
    ex.setdefault(r,(len(a),[(u,v) for u in range(len(a)) for v in bits(a[u]) if u<v]))
print(mode,'non-PCA, no crossing pair:',tot,'non e-positive (n<=8):',neg_)
for k,v in h.most_common(): print('  ',v,k,ex.get(k,''))
