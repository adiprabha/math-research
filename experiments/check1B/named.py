from runner import *
def show(name,n,ed):
    a=mk(n,ed); ss=stables(a); al=max(map(len,ss)); X=X_e(a) if n<=11 else None
    print('==',name,'n',n,'conn',conn(a),'claw',claw(a),'net',net(a),'alpha',al,'PCA',pca(a),'crossing pair',crossing_pair(a),'C4s',len(c4s(a)),'neg X',{k:v for k,v in X.items() if v<0} if X else 'n/a')
    if not any(not dominating(a,C) for C in c4s(a)):
        for S in [P for P in ss if len(P)==al]:
            nt=[]
            try: print('  S=',S,run(a,S,nt),nt)
            except Fail as f: print('  S=',S,'FIRST FAIL',f.args,nt)
    else:
        try: print('  ',run(a))
        except Fail as f: print('  nondominating C4: FIRST FAIL',f.args)
H=[(i,(i+1)%5) for i in range(5)]+[(5,i) for i in range(5)]+[(6,0),(6,1)]
if __name__=='__main__':
    show('K1,4',5,[(0,i) for i in range(1,5)])
    show('spider222 (0 centre;1,2,3 middles;4,5,6 ends)',7,[(0,1),(0,2),(0,3),(1,4),(2,5),(3,6)])
    show('C4 with pendant at each',8,[(0,1),(1,2),(2,3),(3,0),(0,4),(1,5),(2,6),(3,7)])
    show('net+ p,q,r,x,y,z,xp',7,[(0,1),(0,2),(1,2),(0,3),(1,4),(2,5),(3,6)])
    show('H w0..w4 h x',7,H)
    show('C5+2K1',7,[(i,(i+1)%5) for i in range(5)])
    show('H+K1',8,H)
    show('2H',14,H+[(u+7,v+7) for u,v in H])
