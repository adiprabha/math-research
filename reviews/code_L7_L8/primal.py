from conv import *
import random
def primal(adj,A,B,cr,m):
    a1,a2,b1,b2=cr;out=[v for v in range(len(adj)) if v not in A and v not in B];Gp=ind(adj,out+[a1,a2,b1]);N=sum(m);k=len(Gp);pts={}
    for c in itertools.combinations(range(N+k-1),k-1):
        c=(-1,)+c+(N+k-1,);mm=tuple(c[i+1]-c[i]-1 for i in range(k));pts.setdefault(frozenset(X(blow(Gp,mm)).items()),mm)
    P=[dict(p) for p in pts];t=X(blow(adj,m));ty=sorted({x for p in P for x in p}|set(t))
    M=np.array([[p.get(x,0) for p in P] for x in ty]+[[1]*len(P)],float);b=np.array([t.get(x,0) for x in ty]+[1],float)
    r=linprog([0]*len(P),A_eq=M,b_eq=b,bounds=[(0,None)]*len(P),method='highs')
    D=[[p.get(x,0)-t.get(x,0) for x in ty] for p in P]
    r2=linprog([0]*len(ty),A_ub=-np.array(D,float),b_ub=-np.ones(len(D)),bounds=[(None,None)]*len(ty),method='highs')
    return r.status,r.message[:60],r2.status,dict(t),[(mm,round(w,4)) for mm,w in zip(pts.values(),r.x if r.status==0 else []) if w>1e-9]
def fe(n,s):
    a=[0]*n
    for e in s.split(): i,j=int(e[0]),int(e[1]);a[i]|=1<<j;a[j]|=1<<i
    return a
if __name__=="__main__":
    h=fe(5,'01 12 23 03 04 14')  # house: A={0,1} B={3,2}, roof 4
    for m in ([3,0,1,1,1],[1,1,1,1,1],[4,0,1,1,1],[5,0,1,1,1],[3,0,1,1,2]): print('house',m,primal(h,(0,1),(3,2),(0,1,3,2),m))
    g=fe(6,'03 13 04 24 05 25 35')
    for A,B,cr in hompairs(g):
      for x in ((3,0,1,1),(1,1,1,1),(2,1,1,1)):
        m=[1]*6
        for v,k in zip(cr,x):m[v]=k
        print('n6',A,B,cr,m,primal(g,A,B,cr,m))
