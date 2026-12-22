# Insertion lemma, exhaustive. T={0,1,2}; T_i={3i,3i+1,3i+2}, marked v_i=3i, e_i=(3i+1,3i+2), i=1..p.
from local import *
from fractions import Fraction as F
from collections import Counter
def mk(n):
    A=[0]*n
    for i in range(0,n,3):
        for a,b in combinations(range(i,i+3),2): A[a]|=1<<b;A[b]|=1<<a
    return A
def cross(bits,A,i,j):
    A=A[:]
    for k in range(9):
        if bits>>k&1:
            a=3*i+k//3;b=3*j+k%3; A[a]|=1<<b;A[b]|=1<<a
    return A
pairs=[b for b in range(512) if ok(6,cross(b,mk(6),0,1))]
print("allowed patterns between two disjoint stable triples:",len(pairs))
def comm2(b): # v0~v1 and e0,e1 commute
    A=cross(b,mk(6),0,1); return A[0]>>3&1 and comm(A,(1,2),(4,5))
pp=[b for b in pairs if comm2(b)]
print("co-peelable patterns",len(pp))
def test(A,p):
    tot=F(0); ks=[]
    for u in range(3):
        e=tuple(x for x in range(3) if x!=u)
        va=any(not A[u]>>(3*i)&1 for i in range(1,p+1))
        ce=[comm(A,e,(3*i+1,3*i+2)) for i in range(1,p+1)]
        if va and not all(ce):
            k=1+sum(1 for i in range(1,p+1) if (A[u]>>(3*i)&1) and ce[i-1]); tot+=F(1,k); ks.append(k)
    return tot,tuple(ks)
C=Counter()
for b in pairs: C[test(cross(b,mk(6),0,1),1)]+=1
print("p=1",dict(C)); 
C=Counter(); good2=[]
for c in pp:
    A0=cross(c,mk(9),1,2)
    for b1 in pairs:
        A1=cross(b1,A0,0,1)
        for b2 in pairs:
            A=cross(b2,A1,0,2)
            if ok(9,A): C[test(A,2)]+=1; good2.append((c,b1,b2))
print("p=2",{str(k):v for k,v in C.items()})
C=Counter(); S={}
for c,b1,b2 in good2: S.setdefault(c,[]).append((b1,b2))
bases=[(c,d,e) for c in pp for d in pp for e in pp]
nb=0
for c12,c13,c23 in bases:
    B0=cross(c23,cross(c13,cross(c12,mk(12),1,2),1,3),2,3)
    if not ok(12,B0,range(3,12)): continue
    nb+=1
    s13={}
    for b1,b3 in S.get(c13,[]): s13.setdefault(b1,[]).append(b3)
    s23=set(S.get(c23,[]))
    for b1,b2 in S.get(c12,[]):
        for b3 in s13.get(b1,[]):
            if (b2,b3) in s23:
                A=cross(b3,cross(b2,cross(b1,B0,0,1),0,2),0,3)
                if ok(12,A): C[test(A,3)]+=1
print("p=3 bases",nb,{str(k):v for k,v in C.items()})
