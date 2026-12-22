import sys; sys.path.insert(0,sys.argv[1])
def seqs(n):
    def rec(p):
        if len(p)==n:
            if p[0]>=p[-1]-1: yield tuple(p)
            return
        for x in range(max(0,p[-1]-1),n): yield from rec(p+[x])
    for a in range(n): yield from rec([a])
for n in range(1,8):
    K=n+2; C=2*K*n; c=0
    for f in seqs(n):
        P=[]
        for i in range(n):
            e=i+f[i]; r=0
            while (i-r-1)+f[(i-r-1)%n]==e: r+=1
            s=i*K; t=e*K+1+r; assert r+1<K and s<t<s+K*n
            P.append(frozenset(x%C for x in range(2*s,2*t+1)))
        assert not any(P[i]<=P[j] for i in range(n) for j in range(n) if i!=j)
        for i in range(n):
            for j in range(n):
                if i!=j: assert bool(P[i]&P[j])==((j-i)%n<=f[i] or (i-j)%n<=f[j])
        c+=1
    print('literal arc realization ok n',n,'models',c)
