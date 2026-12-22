# brute-force independent count of connected claw-free / CN-free graphs from geng + networkx-free checks
import subprocess,itertools,sys
def g6(s):
    n=ord(s[0])-63;b=[]
    for ch in s[1:]:
        x=ord(ch)-63;b+=[x>>i&1 for i in range(5,-1,-1)]
    A=[set() for _ in range(n)];p=0
    for j in range(1,n):
        for i in range(j):
            if b[p]:A[i].add(j);A[j].add(i)
            p+=1
    return n,A
def claw(n,A): return any(all(y not in A[x] for x,y in itertools.combinations(t,2)) for v in range(n) for t in itertools.combinations(A[v],3))
def net(n,A):
    for S in itertools.combinations(range(n),6):
        d=[len(A[v]&set(S)) for v in S]
        if sorted(d)==[1,1,1,3,3,3]:
            T=[v for v,x in zip(S,d) if x==3]
            L=[v for v,x in zip(S,d) if x==1]
            if all(y in A[x] for x,y in itertools.combinations(T,2)) and all(len(A[x]&set(T))==1 for x in L): return True
    return False
def a3(n,A): return any(all(y not in A[x] for x,y in itertools.combinations(t,2)) for t in itertools.combinations(range(n),3))
if __name__=="__main__":
  for n in range(1,9):
    c=[0,0,0]
    for l in subprocess.run(["nauty-geng","-cq",str(n)],capture_output=True,text=True).stdout.split():
        m,A=g6(l)
        if claw(m,A):continue
        c[0]+=1
        if net(m,A):continue
        c[1]+=1;c[2]+=a3(m,A)
    print(n,c,flush=True)
