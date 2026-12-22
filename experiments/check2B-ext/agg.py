# agg.py N : merge res/N_*.tsv -> table; reports any failure of a statement under its own hypotheses
import sys,glob,collections
N=sys.argv[1];T=collections.OrderedDict();C=collections.Counter();g=0;fs=sorted(glob.glob(f'res/{N}_*.tsv'))
for f in fs:
    done=False
    for l in open(f):
        a=l.rstrip('\n').split('\t')
        if l.startswith('#done'): done=True;g+=int(l.split('=')[1])
        elif a[0]=='#count': C[a[1]]+=int(a[2])
        else:
            e=T.setdefault((a[0],int(a[1])),[0,0,'']);e[0]+=int(a[2]);e[1]+=int(a[3]);e[2]=e[2] or a[4]
    if not done: print('INCOMPLETE',f)
print(f'# n={N} chunks={len(fs)} graphs={g}')
for k,v in sorted(C.items()): print(f'# {k}\t{v}')
# rows with pattern 15 (graph has a non-dominating C4) lie outside the standing assumption of the arc-model section; only these ARC rows are claimed there:
ok15={'ARC.T2 C5 dominating','ARC.classes(a)','ARC.classes(b)V','ARC.classes(c)','ARC.link S2','ARC.L connected','ARC.L deg<=2','ARC.L path or cycle','ARC.V=disjoint union K_c','ARC.dist<=2','ARC.Nout/Nin disjoint,dual','ARC.interval S3b (ungated)','ARC.compare S1'}
bad=0
for (s,p),e in sorted(T.items()):
    out= p==15 and s.startswith('ARC') and s not in ok15
    # classes with |trace|=2 need not be cliques there: V=union K_c is still claimed only as a union
    fl='outside-hypotheses' if out and e[1] else ('ok' if not e[1] else 'FAILURE')
    bad+= fl=='FAILURE'
    print(f'{s}\t{p}\t{e[0]}\t{e[1]}\t{e[2]}\t{fl}')
print('# FAILURES:',bad)
