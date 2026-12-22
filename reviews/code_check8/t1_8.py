# reduction lemma: all graphs n<=7 (connected), all crossing homogeneous pairs of cliques; (a),(c),(d),theta; (e) sampled
from lib import *
import itertools,random,sys
from fractions import Fraction as F
random.seed(1)
tot=0;gr=0;e=0;swapped=0
for n in range(8,9):
  for a in geng(n,'-c'):
    full=(1<<n)-1; cl=[m for m in range(1<<n) if all((m&~(1<<v))&~a[v]==0 for v in bits(m)) and bin(m).count('1')>=2]
    al=alpha(a);hit=0
    for A in cl:
      for B in cl:
        if A&B: continue
        U=full&~(A|B)
        if any(0<bin(a[u]&A).count('1')<bin(A).count('1') or 0<bin(a[u]&B).count('1')<bin(B).count('1') for u in bits(U)): continue
        for a1,a2 in itertools.permutations(bits(A),2):
          for b1,b2 in itertools.permutations(bits(B),2):
            if not(a[a1]>>b1&1 and a[a2]>>b2&1 and not a[a1]>>b2&1 and not a[a2]>>b1&1): continue
            tot+=1;hit=1
            for (X,Y,x1,x2,y1) in ((A,B,a1,a2,b1),(B,A,b1,b2,a1)):
              th=[x1 if X>>v&1 else y1 if Y>>v&1 else v for v in range(n)]
              for v in range(n):
                for w in bits(a[v]): assert th[v]==th[w] or a[th[v]]>>th[w]&1
              vs=sorted(set(bits(U))|{x1,x2,y1}); g=sub(a,vs)
              assert conn(g) and len(vs)<n and alpha(g)==al
            if random.random()<.003:
              mu=[random.randint(0,2) for _ in range(n)]
              if sum(mu)>8: continue
              p=sum(mu[v] for v in bits(A));q=sum(mu[v] for v in bits(B))
              X,Y,x1,x2,y1=(A,B,a1,a2,b1) if p<=q else (B,A,b1,b2,a1)
              swapped+=p>q
              Xs=[v for v in bits(X) for _ in range(mu[v])];Ys=[v for v in bits(Y) for _ in range(mu[v])]
              cnt={}
              for f in itertools.permutations(range(len(Ys)),len(Xs)):
                h=sum(not a[Xs[i]]>>Ys[f[i]]&1 for i in range(len(Xs)));cnt[h]=cnt.get(h,0)+1
              N=sum(cnt.values());L=coeffs(blow(a,mu));R={}
              for k,c in cnt.items():
                nu=[mu[v] if U>>v&1 else 0 for v in range(n)];nu[x1]=len(Xs)-k;nu[x2]=k;nu[y1]=len(Ys)
                for l,z in coeffs(blow(a,nu)).items(): R[l]=R.get(l,0)+F(c*z,N)
              assert all(L.get(l,0)==R.get(l,0) for l in set(L)|set(R)); e+=1
    gr+=hit
print('graphs with crossing pair',gr,'crossings',tot,'(e) samples',e,'with p>q',swapped)
