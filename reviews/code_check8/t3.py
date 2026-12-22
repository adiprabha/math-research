import itertools
V='efgh';P=list(itertools.combinations(V,2))
A={'ef','fh','he','eg','fg','hg'};B={'ef','eg','fg','he','hf','gh'}
img=lambda S:{frozenset(dict(zip(V,p))[x[0]]+dict(zip(V,p))[x[1]] for x in S) for p in itertools.permutations(V)}
a,b=img(A),img(B);n=0;c=[0,0]
for s in itertools.product((0,1),repeat=6):
    T=frozenset(x+y if t else y+x for (x,y),t in zip(P,s))
    if max(sum(z[0]==v for z in T) for v in V)<=2:
        n+=1;c[0]+=T in a;c[1]+=T in b;assert (T in a)!=(T in b)
print(n,c,[[sum(z[0]==v for z in S) for v in V] for S in (A,B)])
