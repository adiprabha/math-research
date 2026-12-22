from named import *
E1=[(0, 2), (0, 3), (1, 4), (1, 5), (2, 4), (2, 6), (3, 5), (3, 6), (4, 6), (5, 6)]
show('c2: alpha3 nondominating C4',7,E1)
a=mk(7,E1); print('   C4s',[(C,dominating(a,C)) for C in c4s(a)])
E2=[(1, 4), (1, 5), (2, 4), (2, 6), (3, 5), (3, 6), (4, 6), (5, 6)]
show('d2: with isolated vertex',7,E2)
a=mk(7,E2); print('   C4s',[(C,dominating(a,C)) for C in c4s(a)])
show('d3: C6+K1',7,[(i,(i+1)%6) for i in range(6)])
show('b2: C4.7a net',8,[(0, 1), (1, 5), (2, 4), (2, 6), (3, 4), (3, 7), (4, 7), (5, 6), (5, 7), (6, 7)])
a=mk(8,[(0, 1), (1, 5), (2, 4), (2, 6), (3, 4), (3, 7), (4, 7), (5, 6), (5, 7), (6, 7)]);print('   C4s',[(C,dominating(a,C)) for C in c4s(a)])
# compare.2 net case: s1..s4=0..3,u=4,v=5 in W12; w=6 in V2; w'=7 in W23; x=8 in W34
G=[(0,4),(0,5),(1,4),(1,5),(4,5),(1,6),(5,6),(1,7),(2,7),(4,7),(2,8),(3,8),(7,8)]
show('compare.2 net case',9,G)
# interval 3b net: v=4 in W12,t=5 in V2,y=6 in W23, x=7 in W34 ; v~y,t none
G=[(0,4),(1,4),(1,5),(1,6),(2,6),(4,6),(2,7),(3,7),(6,7)]
show('interval 3b net case',8,G)
# compare.1 net case: V2 contains s2=1,u,v ; w+ in W23, w- in W12, w+~w-  (v~both,u none)
G=[(1,4),(1,5),(4,5),(0,6),(1,6),(1,7),(2,7),(6,7),(5,6),(5,7),(2,8),(3,8),(7,8)]
show('compare.1 net case',9,G)
