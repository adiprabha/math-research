import re,difflib,sys
R=open('fhm-proof.tex').read();P=open('fhm-paper.tex').read()
R0=R;P0=P
r=R[R.index(r'\section{Definitions}'):R.index(r'\end{document}')]
p=P[P.index(r'\section{Definitions}'):P.index(r'\part*{Formalization and provenance}')]
r,n=re.subn(r'%%BEGIN-PROOF-ONLY.*?%%END-PROOF-ONLY[^\n]*\n','',r,flags=re.S);print('blocks',n)
def arg(s,i):
    while s[i].isspace(): i+=1
    assert s[i]=='{',s[i-40:i+40]
    d=0;j=i
    while 1:
        if s[j]=='\\': j+=2;continue
        if s[j]=='{':d+=1
        if s[j]=='}':
            d-=1
            if d==0:return s[i+1:j],j+1
        j+=1
pc=lambda s:re.findall(r'^\\(?:provide|new|renew)command.*$',s,flags=re.M)
cr,cp=pc(r),pc(p)
for o in difflib.ndiff(cr,cp):
    if o[0] in '+-?': print('MACRO',o)
r=re.sub(r'^\\(?:provide|new|renew)command.*$','',r,flags=re.M);p=re.sub(r'^\\(?:provide|new|renew)command.*$','',p,flags=re.M)
# marker
via=[];out='';i=0
for m in re.finditer(r'\\(Avia|hvia)(?![A-Za-z])',r):
    x,e=arg(r,m.end());t,e=arg(r,e)
    out+=r[i:m.start()]+f' @@{len(via)}@@ ';via.append((m[1],x,t));i=e
r=out+r[i:]
print('via',len(via))
tags=r'\\(hCLAW|hNET|hALPHA|hCONN|hDOM|hMAX|CLAW|NET|ALPHA)(?![A-Za-z])(\{\})?'
print('tags R',len(re.findall(tags,r)),'tags P',len(re.findall(tags,p)))
# sequence of tag macros equal apart from via?
print('tagseq equal',[m[0] for m in re.findall(tags,r)]==[m[0] for m in re.findall(tags,p)])
strip=lambda s:re.sub(r'^\\part\*.*$','',re.sub(tags,' ',s),flags=re.M)
r=strip(r);p=strip(p)
# strict variant: keep spacing before punctuation comparisons for info
ns=lambda s:re.sub(r'\s+',' ',s)
r=ns(r);p=ns(p)
# align: walk
parts=re.split(r'@@(\d+)@@',r)
pos=0;kd=[]
nz=lambda s:re.sub(r'\s+','',s)
pz=nz(p); diffs=[]
q=0
def show(a,b,c): print('DIFF',c,'\n  R:',a,'\n  P:',b)
# build expected with alternatives greedily
tr=[]
for k in range(0,len(parts),2):
    seg=nz(parts[k])
    if pz.startswith(seg,q): q+=len(seg)
    else:
        # local difflib
        sm=difflib.SequenceMatcher(None,seg,pz[q:q+len(seg)+400],autojunk=False)
        ops=[o for o in sm.get_opcodes() if o[0]!='equal']
        last=ops[-1]
        for o in ops:
            if o[1]>=len(seg): endb=o[3];continue
            show(seg[max(0,o[1]-60):o[1]]+'<<'+seg[o[1]:o[2]]+'>>'+seg[o[2]:o[2]+40],'<<'+pz[q+o[3]:q+o[4]]+'>>',(k,o[0]))
        blocks=[b for b in sm.get_matching_blocks() if b.size]
        b=blocks[-1]; q+=b.b+b.size
    if k+1<len(parts):
        x=via[int(parts[k+1])][1]
        by='(by'+nz(x)+')'
        nxt=nz(parts[k+2])[:40]
        if pz.startswith(by,q): tr.append(('KEEP',x));q+=len(by)
        else: tr.append(('DROP',x))
print('left over',len(pz)-q, pz[q:q+200])
dec=[]
for f in 'AB':
    dec+=[tuple(z.strip() for z in l.rstrip('\n').split(' ',1)) for l in open(f'decisions-{f}.txt') if l.strip()]
d2=[(a,b.split('||')[1].strip()) for a,b in dec]
print(len(tr),len(d2),'via list matches decisions', [(a,nz(b)) for a,b in tr]==[(a,nz(b)) for a,b in d2])
for i,(a,b) in enumerate(zip(tr,d2)):
    if (a[0],nz(a[1]))!=(b[0],nz(b[1])): print(i,a,b)
# word-level space differences
def words(s): return re.sub(r'\s+([,.;:)])',r'\1',ns(s)).split()
rr=r
for k,(d,x) in enumerate(tr): rr=rr.replace(f'@@{k}@@', f'(by {x})' if d=='KEEP' else '')
a=words(rr);b=words(p)
sm=difflib.SequenceMatcher(None,a,b,autojunk=False)
for o in sm.get_opcodes():
    if o[0]!='equal': print('WORD',a[max(0,o[1]-4):o[2]+3],'|||',b[o[3]:o[4]])
