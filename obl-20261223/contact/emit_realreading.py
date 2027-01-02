#!/usr/bin/env python3
"""Agent-written, 2027-01-02. Writes ../obl/58-RealReading.obl (DERIVATION step 39; contact/SPAREPAIR.md): the program
57-Reading with every word carried to real words on one more wire by realify.py (i -> J of the spare sixth wire). The root
reads the double-cover sign on the actual square with no phase i at all. Run: python3 -I emit_realreading.py > ../obl/58-RealReading.obl"""
import os, re, sys
HERE = os.path.dirname(os.path.abspath(__file__))
src = open(os.path.join(HERE, '..', 'obl', '57-Reading.obl')).read().split('\n')
# the map, as in realify.py (kept here so the generator reads no code from another file)
def real_word(lit):
    m = re.match(r'^(-i|-|i)?([IXZJY]+)$', lit)
    if not m: raise SystemExit(f'emit_realreading: not a word literal: {lit}')
    t = ({'': 0, 'i': 1, '-': 2, '-i': 3}[m.group(1) or ''] + m.group(2).count('Y')) % 4
    return ('-' if t >= 2 else '') + m.group(2).replace('Y', 'J') + ('J' if t % 2 else 'I')
out = ['# 58. The root reading of 57-Reading in real words only. Register: F15, F16, F18. Words: word, enact. Written by',
       '# ../contact/emit_realreading.py; see ../contact/SPAREPAIR.md and DERIVATION step 39. Every word of 57 is carried to one',
       '# more wire: the phase i becomes J (= X Z) of the spare sixth wire, which squares to -1 and commutes with every other',
       '# word; Y becomes J. No word below has the phase i. The claims are those of 57, unchanged. The comments after this',
       '# header are 57\'s, and "i" in them now means the spare wire\'s J.']
k = next(i for i, l in enumerate(src) if not l.startswith('#'))   # 57's own header ends here
body = src[k:]
for l in body:
    l = re.sub(r'word\("([^"]*)"\)', lambda m: f'word("{real_word(m.group(1))}")', l)
    out.append(l.replace('model Reading {', 'model RealReading {'))
# the spare wire is reserved: every word commutes with its J (no X or Z on it); these claims are not 57's
names = [m.group(1) for m in (re.match(r'word (\w+) = ', l) for l in body) if m]
out += ['# the spare wire is reserved: every named word commutes with its J, so none has X or Z on the spare wire']
out += [f'prove force(zero, 0, [enact(enact(enact({n}, i1), enact(enact(i1, {n}), "inv")), "sign")], 0)' for n in names if n != 'i1']
sys.stdout.write('\n'.join(out) + '\n')
