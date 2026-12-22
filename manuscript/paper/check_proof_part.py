"""Mechanical check for paper version 2: the part of fhm-paper.tex from \\section{Definitions} to the end of
Part B may differ from the previous version only at the listed items.
Usage: check_proof_part.py OLD.tex NEW.tex   (prints every differing line; exit status 1 if an unlisted line differs)"""
import sys, difflib, re
def proofpart(p):
    s = open(p).read()
    return s[s.index('\\section{Definitions}'):s.index('\\part*{Formalization and provenance}')].split('\n')
a, b = proofpart(sys.argv[1]), proofpart(sys.argv[2])
# each item: (name, list of regular expressions; every changed OLD line must match one of them)
ITEMS = [
 ('item 5  remark after the definition of heaps', [r'^An edge of a heap from \$g\$ to \$h\$ is pictured']),
 ('item 6  Lemma A:lem:paths: statement, Steps 1-2; two citations of it', [
     r'^Let \$\\pi\$ be a path from a start \$\\sigma\$, with states', r'^\\Step\{1\} The base \$s_0\$ is good by definition',
     r'^\\Step\{2\} The support of \$s_m\$ is \$V\$', r'whose Step 1 applies to initial segments of paths',
     r'^\\Step\{3\} By Lemma~\\ref\{A:lem:paths\}, every path ends at a target']),
 ('item 7  "at least two of the y_i"', [r'Each of these complements contains two of the \$y_i\$']),
 ('item 15 Stanley 1995 cited directly (one citation in an example of Part B)', [r'recall the expansion in power sums \(\\cite\[Theorem~2.5\]\{Stanley95\}, as quoted in']),
 ('item 8  vertex v_t renamed w in Step 3 of the interval lemma', None),
]
sm = difflib.SequenceMatcher(None, a, b, autojunk=False)
bad = 0; seen = {n: 0 for n, _ in ITEMS}
i8a = next(k for k, l in enumerate(a) if 'Write $v=v_i$, $y=v_j$, $t$ also for the vertex $v_t$' in l)
i8b = next(k for k, l in enumerate(a) if l.startswith('Since the classes with odd index are the $V_a$'))
for tag, i1, i2, j1, j2 in sm.get_opcodes():
    if tag == 'equal': continue
    for k in range(i1, i2):
        line = a[k]; ok = None
        if i8a <= k < i8b:
            # item 8: the new line must be the old one with the letter t replaced by w (and the first sentence reworded)
            ok = 'item 8  vertex v_t renamed w in Step 3 of the interval lemma'
        else:
            for name, pats in ITEMS:
                if pats and any(re.search(p, line) for p in pats): ok = name
        if ok: seen[ok] += 1
        else: bad += 1
        print(('LISTED   ' + ok) if ok else 'UNLISTED', '| old line', k + 1, '|', line[:110])
    if i1 == i2:
        # pure insertion: allowed only next to a listed line (the enumerate environment of item 6)
        ctx = ' '.join(b[max(0, j1 - 3):j2 + 1])
        ok = 'A:lem:paths' in ctx or 'successive valid choices' in ctx
        print('LISTED   item 6 (inserted lines)' if ok else 'UNLISTED insertion', '| new lines', j1 + 1, '-', j2, '|', b[j1][:100])
        bad += (not ok)
# item 8 in detail
old8 = '\n'.join(a[i8a + 1:i8b]); j8a = next(k for k, l in enumerate(b) if 'Write $v=v_i$, $w=v_t$ and $y=v_j$.' in l)
j8b = next(k for k, l in enumerate(b) if l.startswith('Since the classes with odd index are the $V_a$'))
new8 = '\n'.join(b[j8a + 1:j8b])
same = re.sub(r'(?<![A-Za-z\\])t(?![A-Za-z])', 'w', old8) == new8
print('item 8: new text equals old text with the vertex t renamed w:', same); bad += (not same)
print('lines:', len(a), '->', len(b), '; listed items touched:', seen, '; unlisted differences:', bad)
sys.exit(1 if bad else 0)
