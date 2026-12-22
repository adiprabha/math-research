"""Mechanical check for paper version 3: Section 5 (Definitions) and Parts A and B of fhm-paper.tex may differ
from paper version 2 only at item 8 (the spelling "formalization" in Section 5; a stray space in Step 1 of the
proof of the forced-closure lemma).
Usage: check_proof_part_v3.py OLD.tex NEW.tex   (prints every differing line; exit status 1 on an unlisted one)"""
import sys, difflib, re
def proofpart(p):
    s = open(p).read()
    m = re.search(r'\\part\*\{Formalization( and provenance)?\}', s)
    return s[s.index('\\section{Definitions}'):m.start()]
a, b = proofpart(sys.argv[1]), proofpart(sys.argv[2])
a2 = a.replace('is accompanied by a formalisation in Lean~4', 'is accompanied by a formalization in Lean~4', 1)
a2 = a2.replace('it is of type~I\n, so there are', 'it is of type~I, so there are', 1)
assert a2 != a
al, bl = a.split('\n'), b.split('\n')
for tag, i1, i2, j1, j2 in difflib.SequenceMatcher(None, al, bl, autojunk=False).get_opcodes():
    if tag != 'equal':
        for l in al[i1:i2]: print('OLD |', l[:140])
        for l in bl[j1:j2]: print('NEW |', l[:140])
ok = (a2 == b)
print('characters:', len(a), '->', len(b), '; Section 5 + Parts A, B identical apart from the two changes of item 8:', ok)
sys.exit(0 if ok else 1)
