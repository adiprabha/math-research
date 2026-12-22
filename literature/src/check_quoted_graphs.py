from itertools import combinations
def g6(s):
    b=[ord(c)-63 for c in s];n=b[0];bits=[(x>>(5-i))&1 for x in b[1:] for i in range(6)];E=set();k=0
    for j in range(n):
        for i in range(j):
            if bits[k]:E.add((i,j))
            k+=1
    return n,E
def ana(name,n,E):
    A=[set() for _ in range(n)]
    for a,b in E:A[a].add(b);A[b].add(a)
    claws=[(c,)+t for c in range(n) for t in combinations(sorted(A[c]),3) if all(y not in A[x] for x,y in combinations(t,2))]
    nets=[]
    for t in combinations(range(n),3):
        if all(y in A[x] for x,y in combinations(t,2)):
            L=[[v for v in range(n) if v not in t and A[v]&set(t)=={x}] for x in t]
            for p in L[0]:
                for q in L[1]:
                    for r in L[2]:
                        if len({p,q,r})==3 and q not in A[p] and r not in A[p] and r not in A[q]: nets.append((t,(p,q,r)))
    al=max(k for k in range(1,n+1) if any(all(y not in A[x] for x,y in combinations(s,2)) for s in combinations(range(n),k)))
    print(name,'n',n,'m',len(E),'alpha',al,'claws',len(claws),claws[:2],'nets',len(nets),nets[:1]);print('  E=',sorted(tuple(sorted(e)) for e in E))
ana('Praj G  ',*g6('K?`CRAWWUXIM'))
ana('Praj G\' ',*g6('K?`CR@`bAbRB'))
# line graph check of G=L(H)
H=['ab','bc','cd','da','au','av','uv','cx','cy','xy','bl','dm']
ana('L(H) labelled '+' '.join(H),12,{(i,j) for i in range(12) for j in range(i+1,12) if set(H[i])&set(H[j])})
H2=[(1,8),(1,9),(2,7),(3,6),(3,10),(4,5),(4,9),(5,9),(6,10),(7,9),(7,10),(8,10)]
ana('MM G2=L(H2)',12,{(i,j) for i in range(12) for j in range(i+1,12) if set(H2[i])&set(H2[j])})
# twinned tadpole T<4,1>_{v4}: v1..v4 cycle, v5 pendant at v4, 5=v4'
ana('T<4,1>_v4 (0..3=v1..v4,4=v5,5=v4prime)',6,{(0,1),(1,2),(2,3),(0,3),(3,4),(0,5),(2,5),(4,5),(3,5)})
# fork twinned: u-v-w-x,y ; w'
ana('F_w^(1) (0=u,1=v,2=w,3=x,4=y,5=wprime)',6,{(0,1),(1,2),(2,3),(2,4),(1,5),(5,3),(5,4),(2,5)})
ana('T<4,1>',5,{(0,1),(1,2),(2,3),(0,3),(3,4)})
# Wang-Zhang-Zhao Q (arXiv:2607.27166v2): G_1 plus u13, a true twin of u5; labels u1..u13 -> 0..12
Q="3-2 3-12 2-7 2-8 2-10 2-12 1-10 1-11 10-11 4-5 4-9 5-9 5-11 5-12 6-7 6-8 7-8 7-10 8-10 9-11 9-12 11-12 13-4 13-5 13-9 13-11 13-12"
ana('WZZ Q',13,{tuple(int(x)-1 for x in e.split('-')) for e in Q.split()})
