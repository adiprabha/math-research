import sys
# show rows of main family (pattern bits 1,2,4,8 all set)
for f in sys.argv[1:]:
    print(f); 
    d={}
    for l in open(f):
        a=l.rstrip('\n').split('\t')
        if int(a[1])&15==15:
            e=d.setdefault(a[0],[0,0,'',0,0]); dom=int(a[1])>>4
            e[0]+=int(a[2]); e[1]+=int(a[3])
            if dom: e[3]+=int(a[2]); e[4]+=int(a[3])
            if int(a[3]): e[2]+=' '+a[4]+('(dom)' if dom else '(nondom)')
    for k,e in d.items(): print(f'  {k:50s} tested {e[0]:7d} fail {e[1]:6d} | dom-only tested {e[3]:6d} fail {e[4]} {e[2]}')
