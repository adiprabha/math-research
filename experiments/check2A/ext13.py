import subprocess,random,os
random.seed(7)
o=subprocess.run(['./local3','0','0','0','0'],env={**os.environ,'DUMP':'1'},capture_output=True,text=True).stdout.split('\n')
L=[l.split() for l in o if len(l.split())==2 and l.split()[0] in('9','10','11')]
print('12-vertex cores (labelled leaves) with e0 under all e_i:',len(L),flush=True)
def dec(s):
    bits=''.join(format(ord(c)-63,'06b') for c in s[1:]);k=0;a=[0]*12
    for j in range(1,12):
        for i in range(j):
            if bits[k]=='1':a[i]|=1<<j;a[j]|=1<<i
            k+=1
    return a
def enc(a):
    n=len(a);b=''.join('1' if a[i]>>j&1 else '0' for j in range(1,n) for i in range(j));b+='0'*(-len(b)%6)
    return chr(63+n)+''.join(chr(63+int(b[i:i+6],2)) for i in range(0,len(b),6))
random.shuffle(L);out=set()
for t,s in L[:4000]:
    t=int(t);a=dec(s); need=sum(1<<i for i in range(3) if not a[t]>>i&1)|1<<t
    c=[]
    for S in range(1<<12):
        if S&need==need:
            b=[x|((S>>i&1)<<12) for i,x in enumerate(a)]+[S]; c.append(enc(b))
    r=subprocess.run(['./classcount','in'],input='\n'.join(c),capture_output=True,text=True).stdout.split()
    if r: out.add(random.choice(r))
    if len(out)>=40: break
open('p3_13.g6','w').write('\n'.join(sorted(out))+'\n');print('13-vertex graphs',len(out))
