from avg import *
c=Counter()
for g in open('c11.g6'):
    g=g.strip();n,a=rd(g)
    if max(bin(s).count('1') for s in stables(n,a))<4: continue
    c['graphs']+=1;c['neg']+=min(eexp(n,a).values())<0
print(dict(c))
