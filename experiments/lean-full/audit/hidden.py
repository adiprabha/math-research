import sys,glob,unicodedata
for r in sys.argv[1:]:
  for f in glob.glob(r+'/**/*.lean',recursive=True):
    if '/.lake/' in f: continue
    for i,l in enumerate(open(f,encoding='utf8'),1):
      for ch in l:
        if unicodedata.category(ch) in('Cf','Co','Cn') or (unicodedata.category(ch)=='Cc' and ch not in '\n\t') or 'CYRILLIC' in unicodedata.name(ch,''): print(f,i,hex(ord(ch)))
