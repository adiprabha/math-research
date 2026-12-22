import subprocess,itertools,time,sys
from conv import *
def g6(s):
    n=ord(s[0])-63;bits=''.join(format(ord(c)-63,'06b') for c in s[1:]);a=[0]*n;k=0
    for j in range(1,n):
        for i in range(j):
            if bits[k]=='1':a[i]|=1<<j;a[j]|=1<<i
            k+=1
    return a
def cn(a):
    n=len(a);ad=lambda i,j:a[i]>>j&1
    for S in itertools.combinations(range(n),4):
        d=sorted(sum(ad(i,j) for j in S if j!=i) for i in S)
        if d==[1,1,1,3]:return False
    for S in itertools.combinations(range(n),6):
        d=sorted(sum(ad(i,j) for j in S if j!=i) for i in S)
        if d==[1,1,1,3,3,3]:  # net is the only claw-free such graph
            return False
    return True
if __name__=="__main__":
    t0=time.time();tested=0;found=0;seen=set()
    for n in (5,6):
      for l in subprocess.run(['nauty-geng','-cq',str(n)],capture_output=True,text=True).stdout.split():
        g=g6(l)
        if not cn(g):continue
        for A,B,cr in hompairs(g):
            if len(A)+len(B)>4:continue
            out=[v for v in range(n) if v not in A+B]
            for x1,x2,y1,y2 in [(2,0,1,1),(3,0,1,1),(4,0,1,1),(2,1,1,1),(2,2,1,1),(5,0,1,1),(3,1,1,1),(3,0,1,2),(3,0,2,1)]:
              for o in itertools.product((1,2),repeat=len(out)):
                m=[0]*n
                for v,k in zip(out,o):m[v]=k
                a1,a2,b1,b2=cr;m[a1],m[a2],m[b1],m[b2]=x1,x2,y1,y2
                if sum(m)>9 or sum(o)>len(out)+1:continue
                tested+=1;r=lp(g,A,B,cr,m)
                if r[0] is not None:
                    found+=1;E=[(i,j) for i in range(n) for j in range(i) if g[i]>>j&1]
                    if found<=12:print(n,E,'A',A,'B',B,'cr',cr,'m',m,r,flush=True)
                if time.time()-t0>540:print('time',tested,found);sys.exit()
    print('done',tested,found)
