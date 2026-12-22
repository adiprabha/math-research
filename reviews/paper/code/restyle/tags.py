import re
P=open('fhm-paper.tex').read()
a=P.index(r'\section{Definitions}');b=P.index(r'\part*{Formalization and prov')
p='\n'.join('%'*0+l if 'providecommand' not in l else '' for l in P[a:b].split('\n'))
base=P[:a].count('\n')+1
for m in re.finditer(r'(\\(?:hCLAW|hNET|hALPHA|hCONN|hDOM|hMAX|CLAW|NET|ALPHA)(?![A-Za-z])(\{\})?[\s~]*)+',p):
    after=p[m.end():m.end()+75].replace('\n',' ')
    print(base+p[:m.start()].count('\n'),repr(p[max(0,m.start()-90):m.start()].replace('\n',' ')),'##',repr(m[0]),'##',repr(after),'  <<<GLUE?' if after[:1] not in '.,;:)' else '')
print('---BY')
for m in re.finditer(r'\((?:by|via) ',p):
    print(base+p[:m.start()].count('\n'),p[max(0,m.start()-170):m.end()+130].replace('\n',' '));print()
