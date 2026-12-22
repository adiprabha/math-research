"""Turns the hypothesis-tagged proof text (part-A.tex, part-B.tex, as used in fhm-proof.tex) into the
text used in fhm-paper.tex.  This script changes no word of a proof; only the tags are treated
(a short list of rewordings of citations is applied afterwards, see paper_edits.py):
  * a block between lines %%BEGIN-PROOF-ONLY and %%END-PROOF-ONLY (explanation of the tags, tables of
    tags) is left out;
  * a standing tag such as \\hCLAW is typeset as nothing (the macros are redefined in the paper's preamble);
  * "(via <statement>: <tags>)" becomes "(by <statement>)", or nothing if the same sentence already
    names every statement in it.
Usage: untag.py FILE [report]   -> transformed text on stdout."""
import re, sys

def drop_proof_only(s):
    out, keep = [], True
    for l in s.split('\n'):
        if l.startswith('%%BEGIN-PROOF-ONLY'): keep = False; continue
        if l.startswith('%%END-PROOF-ONLY'): keep = True; continue
        if keep: out.append(l)
    assert keep
    return '\n'.join(out)

def arg(s, j):
    assert s[j] == '{', s[j-30:j+30]
    d, k = 1, j + 1
    while d:
        d += (s[k] == '{') - (s[k] == '}'); k += 1
    return s[j+1:k-1], k

def untag(s, report=None):
    s = drop_proof_only(s)
    out, i = [], 0
    for m in re.finditer(r'\\(?:Avia|hvia)\{', s):
        if m.start() < i: continue
        if s[max(0, m.start()-16):m.start()].endswith('\\providecommand{'): continue
        a1, k = arg(s, m.end()-1)
        a2, k = arg(s, k)
        before = s[i:m.start()]
        out.append(before)
        ctx = ''.join(out)[-600:]
        # the current sentence: text after the last sentence boundary
        cuts = [c.end() for c in re.finditer(r'\.\s|\\Step\{[^}]*\}|\\item|\n\s*\n|\\begin\{proof\}', ctx)]
        sent = ctx[cuts[-1]:] if cuts else ctx
        labels = re.findall(r'\\(?:eq)?ref\{([^}]*)\}', a1)
        if labels:
            named = all(('ref{%s}' % l) in sent for l in labels)
            # "By (P4) ... (via Lemma X(P4): ...)": the item of the lemma is already named
            sfx = re.match(r'^[A-Za-z]+~\\(?:eq)?ref\{[^}]*\}(\([A-Za-z0-9]+\))$', a1.strip())
            if sfx and re.search(r'[Bb]y\s+' + re.escape(sfx.group(1)), sent): named = True
        else:
            named = a1.strip() in sent
        if named:
            # remove the space before the dropped parenthesis
            out[-1] = out[-1].rstrip(' ') if out[-1].endswith(' ') else out[-1]
            if out[-1].endswith('\n'): pass
            rep = ''
            # keep one space if the next character continues the sentence with a word
            if k < len(s) and s[k] == ' ' and out[-1] and not out[-1].endswith(('\n', ' ')):
                rep = ''
        else:
            rep = '(by ' + a1 + ')'
        if report is not None:
            report.append(('DROP ' if named else 'KEEP ') + sent[-70:].replace('\n', ' ') + ' || ' + a1 + ' || ' + s[k:k+25].replace('\n', ' '))
        out.append(rep)
        i = k
    out.append(s[i:])
    return ''.join(out)

if __name__ == '__main__':
    rep = []
    sys.stdout.write(untag(open(sys.argv[1]).read(), rep))
    if len(sys.argv) > 2: open(sys.argv[2], 'w').write('\n'.join(rep) + '\n')
