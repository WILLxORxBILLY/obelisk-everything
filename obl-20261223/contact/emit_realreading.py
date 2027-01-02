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
       '# more wire: the phase i becomes J (= X Z) of the spare sixth wire, which squares to -1 and commutes with every word',
       '# carried over from 57; Y becomes J. (57\'s probes cover wires 1 to 5; sX and sZ below are the spare wire\'s.)',
       '# No word below has the phase i. 57\'s claims follow unchanged, with 57\'s comments ("i" in them now means the spare',
       '# wire\'s J); then claims that pin i1 to the spare J and keep the spare wire reserved, which are not 57\'s.']
k = next(i for i, l in enumerate(src) if not l.startswith('#'))   # 57's own header ends here
body = src[k:]
for l in body:
    l = re.sub(r'word\("([^"]*)"\)', lambda m: f'word("{real_word(m.group(1))}")', l)
    out.append(l.replace('model Reading {', 'model RealReading {'))
# not 57's claims: i1 and mi1 pinned to the spare wire's J and -J; every word carried over from 57 commutes with i1 (so its spare-wire letter
# is I or J); every exact scalar of 57 (its sign claimed) commutes with X and Z of the spare wire too, the reading among them
names = [m.group(1) for m in (re.match(r'word (\w+) = ', l) for l in body) if m]
comm = lambda a, b: f'enact(enact(enact({a}, {b}), enact(enact({b}, {a}), "inv")), "sign")'
cl = lambda e, v: f'prove force(zero, 0, [{e}], {v})'
probes = [n for n in names if re.fullmatch(r'p[XZ][0-9]', n)]
exact = sorted({m.group(1) for m in (re.match(r'prove force\(zero, 0, \[enact\((\w+), "sign"\)\], [01]\)$', l) for l in body) if m})
if len(probes) != 10 or 'sd' not in exact: raise SystemExit('emit_realreading: 57 has changed shape')
out += ['# the spare wire is reserved (these claims are not 57\'s): sX and sZ are X and Z of the spare wire; i1 is other to both,',
        '# silent to the ten probes, squares to -1 and has sign 0, so i1 is +J of the spare wire (mi1 likewise -J); every word',
        '# carried over from 57 commutes with i1, so none has X alone or Z alone on the spare wire; every exact scalar of 57 commutes',
        '# with sX and sZ (these repeat what the i1 and mi1 pins force; kept as explicit statements; the scalar value itself rests',
        '# on 57\'s sign claims)']
out += ['word sX = word("IIIIIX")', 'word sZ = word("IIIIIZ")', cl(comm('sX', 'sZ'), 1)]
for j, sg in (('i1', 0), ('mi1', 1)):
    out += [cl(comm(j, 'sX'), 1), cl(comm(j, 'sZ'), 1), cl(f'enact(enact({j}, {j}), "sign")', 1), cl(f'enact({j}, "sign")', sg)]
    out += [cl(comm(j, p), 0) for p in probes]
out += [cl(comm(n, 'i1'), 0) for n in names if n != 'i1']
out += [cl(comm(d, s), 0) for d in exact for s in ('sX', 'sZ')]
sys.stdout.write('\n'.join(out) + '\n')
