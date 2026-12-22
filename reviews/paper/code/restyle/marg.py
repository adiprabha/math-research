import re
pg=0
for l in open('work/b.html'):
    if '<page' in l: pg+=1;print(l.strip()) if pg==1 else 0
    m=re.search(r'xMin="([\d.]+)" yMin="([\d.]+)" xMax="([\d.]+)" yMax="([\d.]+)">(.*?)</word',l)
    if m and (float(m[3])>543 or float(m[1])<70 or float(m[4])>730): print(pg,m.groups())
