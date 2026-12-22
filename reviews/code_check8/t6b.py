# Step 2 of B:lem:compare: rebuild the three local configurations from traces + stated relations; every pair must be determined
from itertools import combinations
def build(tr,rel):
    g={}
    for x,y in combinations(tr,2):
        k=frozenset((x,y)); v=set()
        if x in S: v.add(x in tr[y])
        if y in S: v.add(y in tr[x])
        if k in rel: v.add(rel[k])
        g[k]=v
    return g
R=lambda s:{frozenset(p.split('-')) if '-' in p else frozenset(p.split('/')):'-' in p for p in s.split()}
S={'s0','s1','s2','s3'}
base='u-v v-w u-x u/w v/x '
def show(name,tr,rel,edges):
    g=build(tr,rel);bad={tuple(k):v for k,v in g.items() if len(v)!=1}
    E={frozenset(e.split('-')) for e in edges.split()}
    print(name,'undetermined/conflicting:',bad,'edge set as claimed:',{k for k,v in g.items() if v=={True}}==E)
# x stands for w'
for nm,t in (('C4,V',dict(u=['s0'],v=['s0'],w=['s0','s1'],x=['s1'])),('C4,W',dict(u=['s0','s1'],v=['s0','s1'],w=['s1'],x=['s1','s2']))):
    show(nm,{**t,'s3':['s3']},R(base+'w-x'),'u-v v-w w-x u-x')
show('C5 u v w s1 x',dict(u=['s0'],v=['s0'],w=['s0','s1'],x=['s1'],s1=['s1']),R(base+'w/x'),'u-v v-w w-s1 s1-x x-u')
show('  + s2',dict(u=['s0'],v=['s0'],w=['s0','s1'],x=['s1'],s1=['s1'],s2=['s2']),R(base+'w/x'),'u-v v-w w-s1 s1-x x-u')
show('net',dict(u=['s0','s1'],w=['s1'],x=['s1','s2'],s0=['s0'],s1=['s1'],s2=['s2']),R(base+'w/x'),'s1-u s1-x u-x s1-w u-s0 x-s2')
