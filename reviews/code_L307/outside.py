import subprocess,sys
s=open('struct_.py').read().split('lo,hi,allch=')[0];exec(s)
from avg import admissible
for kind in ('net-free with claw','claw-free with net'):
  for n in (7,8):
    C.clear();ex.clear();cr=0
    import networkx as nx
    for g in subprocess.run(['nauty-geng','-cq',str(n)],capture_output=True,text=True).stdout.split():
        _,a=rd(g);cl=any(has3(a,x) for x in a)
        if max(bin(t).count('1') for t in stables(n,a))<4 or admissible(n,a):continue
        if kind[0]=='c' and cl: continue
        if kind[0]=='n':
            if not cl: continue
            net=False
            for p,q,r in combinations(range(n),3):
                if a[p]>>q&1 and a[p]&a[q]>>r&1:
                    P=a[p]&~a[q]&~a[r]&~(1<<q|1<<r);Q=a[q]&~a[p]&~a[r]&~(1<<p|1<<r);R=a[r]&~a[p]&~a[q]&~(1<<p|1<<q)
                    if any(R&~a[i]&~a[j] for i in bits(P) for j in bits(Q&~a[i])):net=True
            if net: continue
        try: run(g,1,4,99)
        except Exception as e: cr+=1
    print('==',kind,n,'crashes',cr)
    for k in sorted(C):print('  ',C[k],k,ex[k])
