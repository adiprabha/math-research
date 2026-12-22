import re,collections
P=re.sub(r'(?<!\\)%.*','',open('fhm-paper.tex').read())
L=re.findall(r'\\label\{([^}]*)\}',P);c=collections.Counter(L);print('dup',[k for k in c if c[k]>1])
rf=set(x for m in re.findall(r'\\(?:eq|page|auto|c|name)?ref\*?\{([^}]*)\}',P) for x in m.split(','));print('undef ref',rf-set(L));print('unused labels',len(set(L)-rf))
B=re.findall(r'\\bibitem(?:\[[^]]*\])?\{([^}]*)\}',P);print('dupbib',[k for k,v in collections.Counter(B).items() if v>1])
C=set(x.strip() for m in re.findall(r'\\cite(?:\[[^]]*\])?\{([^}]*)\}',P) for x in m.split(','));print('undef cite',C-set(B),'uncited',set(B)-C)
