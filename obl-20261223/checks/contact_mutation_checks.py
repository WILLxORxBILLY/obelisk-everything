# Agent-written, 2027-01-01. Mutations of obl/55-Contact.obl (contact/CONTACT.md section 8). Own code. Run with the
# compiler's path: python3 -I contact_mutation_checks.py <obelisk-lang>. Each changed program is written to a temporary
# folder and run; a run that exits with an error means the compiler refused it.
#  0 the program as written is accepted;
#  1 stripes and checkerboards: in each candidate's lift steps (each image is made once and reused), every nonempty set of
#    turn branches flipped (turn by
#    the line taken where the claim says silent, or left out where it says other): all refused; for every lift image, the
#    other pair of pinning identities written instead, alone or together with its turn branch flipped: all refused;
#  2 root blocks (branch-conditioned x, z, x, z on 0000 and 1111, and the one-contact chains): every single acting turn with
#    its sign flipped, or skipped, is refused; single flips in any two different blocks are refused; flipping both acting
#    turns of one block leaves that block's output on the root's word the same (i i = (-i)(-i)), and is accepted.
import itertools, os, re, subprocess, sys, tempfile
B = sys.argv[1]; HERE = os.path.dirname(os.path.abspath(__file__))
L = open(os.path.join(HERE, '..', 'obl', '55-Contact.obl')).read().split('\n')
tmp = tempfile.mkdtemp(prefix='contact-mut-')
def refused(lines):
    p = os.path.join(tmp, 'm.obl'); open(p, 'w').write('\n'.join(lines))
    return subprocess.run([B, 'run', p], capture_output=True).returncode != 0
ok = not refused(L)
print('0 the program as written is accepted:', ok)
# 1
groups = {}
for i, l in enumerate(L):
    m = re.match(r'word (\w+?)_([VU])(\d{4})(_[VU])?t = (.*)$', l)
    if m: groups.setdefault((m.group(1), m.group(3)), []).append(i)
def flip(i):
    name, expr = re.match(r'word (\w+) = (.*)$', L[i]).groups()
    mm = re.match(r'enact\((l\w+), (\w+)\)$', expr)
    if mm: return f'word {name} = {mm.group(2)}'
    tab = re.search(r'_[VU](\d{4})', name).group(1)
    line = f'lz{tab}' if (name.endswith('_Vt') or (f'_V{tab}t' in name and not name.endswith('_Ut'))) else 'lx'
    return f'word {name} = enact({line}, {expr})'
n1 = r1 = 0
for key, idx in groups.items():
    for r in range(1, len(idx) + 1):
        for sub in itertools.combinations(idx, r):
            M = L[:]
            for i in sub: M[i] = flip(i)
            n1 += 1; r1 += refused(M)
# the pinning pair of each image, swapped: (a g)(h b)^-1 with (a, b) = (p, p), (q, q) becomes (p, q), (q, p), or back
pins = {}
for i, l in enumerate(L):
    m = re.match(r'word (\w+)k([01]) = enact\(enact\((\w+), (\w+)\), enact\(enact\((\w+), (\w+)\), "inv"\)\)$', l)
    if m: pins.setdefault(m.group(1), {})[int(m.group(2))] = (i, m.groups())
def swapped(i, g):
    img, n, a, gg, h, b = g
    other_ = {v for k, (_, gv) in pins[img].items() for v in (gv[2], gv[5])} - {a}
    nb = b if a != b else other_.pop()
    nb = a if a != b else nb
    return f'word {img}k{n} = enact(enact({a}, {gg}), enact(enact({h}, {nb}), "inv"))'
n2 = r2 = 0
for img, d in pins.items():
    ok &= len(d) == 2
    M = L[:]
    for n, (i, g) in d.items(): M[i] = swapped(i, g)
    n2 += 1; r2 += refused(M)
    t = [k for k, l in enumerate(L) if l.startswith(f'word {img}t = ')]
    if t:
        M2 = M[:]; M2[t[0]] = flip(t[0]); n2 += 1; r2 += refused(M2)
ok1 = ok and n1 == r1 and n2 == r2 and n1 >= 50 and n2 >= 50
print('1 stripes and checkerboards: every set of turn branches flipped within a candidate is refused:', f'{r1} of {n1};',
      'each image\'s other pinning pair, alone or with its turn flipped, is refused:', f'{r2} of {n2};', ok1)
# 2
acting = [i for i, l in enumerate(L) if re.match(r'word (r\d{4}_\d|s\d{4}_[02]|m[02])[abc] = enact\((i1|mi1), ', l)]
def sflip(line): return line.replace('enact(i1, ', 'enact(X1, ').replace('enact(mi1, ', 'enact(i1, ').replace('enact(X1, ', 'enact(mi1, ')
def skip(line):
    name, expr = re.match(r'word (\w+) = enact\(\w+, \w+, (\w+)\)$', line).groups(); return f'word {name} = {expr}'
blocks = {}
for i in acting: blocks.setdefault(re.match(r'word (\w+?)[abc] = ', L[i]).group(1), []).append(i)
single = all(refused([sflip(l) if k == i else l for k, l in enumerate(L)]) for i in acting)
skipped = all(refused([skip(l) if k == i else l for k, l in enumerate(L)]) for i in acting)
bl = sorted(blocks); two_blocks = all(refused([sflip(l) if k in (blocks[a][0], blocks[b][0]) else l for k, l in enumerate(L)])
                                      for a, b in itertools.combinations(bl, 2))
both = all(len(v) == 2 and not refused([sflip(l) if k in v else l for k, l in enumerate(L)]) for v in blocks.values())
ok2 = single and skipped and two_blocks and both
print('2 root blocks:', len(blocks), 'blocks,', len(acting), 'acting turns; single sign flips refused:', single, '; skips refused:', skipped,
      '; single flips in two blocks refused:', two_blocks, '; both acting turns of one block flipped, accepted (same output):', both)
