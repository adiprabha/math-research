# all PCA graphs on n vertices. Model: distinct starts 0..n-1 in circular order (equal starts would nest);
# R(i)=last start inside arc i in lifted numbering, i<=R(i)<=i+n-1, R nondecreasing (no nesting), R(i+n)=R(i)+n.
# Conversely every such R is realised by arcs [i,R(i)+eps_i], eps increasing on runs of equal R.
import sys
n=int(sys.argv[1]); out=set()
def g6(adj):
    b=[adj[j]>>i&1 for j in range(1,n) for i in range(j)]
    while len(b)%6:b.append(0)
    return chr(63+n)+''.join(chr(63+int(''.join(map(str,b[k:k+6])),2)) for k in range(0,len(b),6))
def rec(i,R):
    if i==n:
        if R[0]+n<R[-1]:return
        a=[0]*n
        for v in range(n):
            for w in range(v+1,R[v]+1):
                a[v]|=1<<(w%n);a[w%n]|=1<<v
        out.add(g6(a));return
    for r in range(max(i,R[-1] if R else 0),i+n):rec(i+1,R+[r])
rec(0,[])
print('\n'.join(out))
