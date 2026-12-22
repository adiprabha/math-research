import re
R=open('fhm-proof.tex').read()
r=re.sub(r'%%BEGIN-PROOF-ONLY.*?%%END-PROOF-ONLY[^\n]*\n',lambda m:'\n'*m[0].count('\n'),R,flags=re.S)
r=re.sub(r'\\providecommand[^\n]*',' ',r)
dec=[l[:4] for f in 'AB' for l in open(f'decisions-{f}.txt') if l.strip()]
i=0
for k,m in enumerate(re.finditer(r'\\(Avia|hvia)\{',r)):
    s=r[max(0,m.start()-330):m.end()+130].replace('\n',' ')
    if dec[k]=='DROP':
        i+=1
        s2=r[max(0,m.start()-230):m.start()].replace('\n',' ')
        # last sentence(s)
        print(f'[{k+1}] ref L{r[:m.start()].count(chr(10))+1}: …{s2} ##{r[m.start():m.end()+110]!r}\n')
print(i,len(dec))
