import sys
from itertools import combinations
H=['CLAW','NET','ALPHA','CONN']
bits={'CLAW':1,'NET':2,'ALPHA':4,'CONN':8}
D={}
for f in sys.argv[1:]:
    for l in open(f):
        a=l.rstrip('\n').split('\t'); s=a[0]; p=int(a[1])
        e=D.setdefault(s,{}).setdefault(p,[0,0,''])
        e[0]+=int(a[2]); e[1]+=int(a[3])
        if int(a[3]) and not e[2]: e[2]=a[4]
def failing(s,must,dom):
    n=f=0;w=''
    for p,e in D[s].items():
        if (p&must)==must and (not dom or p&16):
            n+=e[0]; f+=e[1]
            if e[1] and (not w or len(e[2])<len(w)): w=e[2]
    return n,f,w
for s in D:
    if s=='GRAPHS': continue
    dom=s.startswith('ARC')
    # minimal hypothesis sets with no failure in range
    ok=[]
    for r in range(5):
        for c in combinations(H,r):
            m=sum(bits[x] for x in c)
            if any(set(o)<=set(c) for o in ok): continue
            n,f,w=failing(s,m,dom)
            if f==0: ok.append(c)
    print(f"{s:44s} minimal sufficient sets in range:", ' | '.join('+'.join(o) or 'none' for o in ok) if ok else 'NONE')
    for h in H:   # drop exactly one hypothesis
        m=15&~bits[h]; n=f=0;w=''
        for p,e in D[s].items():
            if (p&15)==m and (not dom or p&16):
                n+=e[0];f+=e[1]
                if e[1] and (not w or len(e[2])<len(w)): w=e[2]
        print(f"      only {h:5s} violated: tested {n:7d} fail {f:7d} {w}")
