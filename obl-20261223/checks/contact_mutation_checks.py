# Agent-written, 2027-01-01. Mutations of obl/55-Contact.obl (contact/CONTACT.md section 8). Own code. Run with the
# compiler's path: python3 -I contact_mutation_checks.py <obelisk-lang>. Each changed program is written to a temporary
# folder (removed at the end) and run; a run that exits with an error means the compiler refused it.
#  0 the program as written is accepted; every defined word is reached by a claim (directly, or through a later word that
#    is), no name is defined twice, and no name is used before it is defined;
#  1 stripes and checkerboards: each candidate's two orders are four lift steps (V on g, U on that; U on g, V on that).
#    Starting from each order ratio q, all 15 nonempty sets of those four turn branches are flipped (turn by the line taken
#    where the claim says silent, or left out where it says other; the line is read from the image's own parent): all
#    refused. For every lift image, the other pair of pinning identities written instead, alone or with its turn flipped:
#    all refused;
#  2 root blocks (branch-conditioned x, z, x, z on 0000 and 1111, the one-contact chains, and the -x control): every single
#    acting turn with its sign flipped, or skipped, is refused; the first acting turn flipped in each of any two blocks is
#    refused; flipping both acting turns of one block leaves that block's output on the root's word the same
#    (i i = (-i)(-i)), and is accepted, as the one change listed here that is meant to pass.
import itertools, os, re, shutil, subprocess, sys, tempfile
B = sys.argv[1]; HERE = os.path.dirname(os.path.abspath(__file__))
L = open(os.path.join(HERE, '..', 'obl', '55-Contact.obl')).read().split('\n')
tmp = tempfile.mkdtemp(prefix='contact-mut-')
def refused(lines):
    p = os.path.join(tmp, 'm.obl'); open(p, 'w').write('\n'.join(lines))
    return subprocess.run([B, 'run', p], capture_output=True).returncode != 0
ok0 = not refused(L)
# 0b reach
ident = lambda s: set(re.findall(r'\b[A-Za-z_]\w*\b', s))
defs, line_of, used_before_def, twice = {}, {}, [], []
for i, l in enumerate(L):
    m = re.match(r'(?:word|read) (\w+) = (.*)$', l)
    if m:
        name, expr = m.groups()
        if name in defs: twice.append(name)
        for d in ident(expr):
            if d in line_of or d in defs: continue
        defs[name] = expr; line_of[name] = i
words = {n for n, e in defs.items() if L[line_of[n]].startswith('word ')}
for n, e in defs.items():
    for d in ident(e):
        if d in line_of and line_of[d] > line_of[n]: used_before_def.append((n, d))
reached = set()
for l in L:
    if l.startswith('prove') or l.startswith('refute'): reached |= ident(l) & set(defs)
stack = list(reached)
while stack:
    n = stack.pop()
    for d in ident(defs[n]) & set(defs):
        if d not in reached: reached.add(d); stack.append(d)
ok0 &= not twice and not used_before_def and words <= reached
print('0 the program as written is accepted; every defined word reached by a claim, none defined twice, none used before defined:',
      ok0, f'({len(words)} words)')
# 1 stripes and checkerboards, by candidate
def expr_of(n): return defs[n]
def image_parent(img):  # img = enact(parent, t, enact(parent, "inv"))
    return re.match(r'enact\((\w+), (\w+), enact\(\1, "inv"\)\)$', expr_of(img)).groups()
def line_for(img):
    parent, _ = image_parent(img)
    if parent == 'x': return 'lx'
    return 'lz' + re.match(r'z(\d{4})$', parent).group(1)
def turn_input(t):  # t = enact(line, g) or g
    m = re.match(r'enact\((l\w+), (\w+)\)$', expr_of(t)); return m.group(2) if m else expr_of(t)
def flip_line(img):
    t = image_parent(img)[1]; e = expr_of(t)
    m = re.match(r'enact\((l\w+), (\w+)\)$', e)
    return line_of[t], (f'word {t} = {m.group(2)}' if m else f'word {t} = enact({line_for(img)}, {e})')
cands = []
for n, e in defs.items():
    m = re.match(r'q(\d{4})_\w+$', n)
    if m and re.match(r'enact\((\w+), enact\((\w+), "inv"\)\)$', e):
        uv, vu = re.match(r'enact\((\w+), enact\((\w+), "inv"\)\)$', e).groups()
        a1 = turn_input(image_parent(uv)[1]); b1 = turn_input(image_parent(vu)[1])
        cands.append((n, [a1, uv, b1, vu]))
n1 = r1 = 0
for name, imgs in cands:
    flips = [flip_line(img) for img in imgs]
    ok0 &= len(set(i for i, _ in flips)) == 4
    for r in range(1, 5):
        for sub in itertools.combinations(flips, r):
            M = L[:]
            for i, new in sub: M[i] = new
            n1 += 1; r1 += refused(M)
pins = {}
for i, l in enumerate(L):
    m = re.match(r'word (\w+)k([01]) = enact\(enact\((\w+), (\w+)\), enact\(enact\((\w+), (\w+)\), "inv"\)\)$', l)
    if m: pins.setdefault(m.group(1), {})[int(m.group(2))] = (i, m.groups())
n2 = r2 = 0
for img, d in pins.items():
    parent, _ = image_parent(img)
    names = {d[0][1][2], d[0][1][5], d[1][1][2], d[1][1][5]}
    ok0 &= len(d) == 2 and len(names) == 2
    M = L[:]
    for n, (i, g) in d.items():
        _, k, a, gg, h, b = g; nb = (names - {b}).pop()  # the other pair: keep a, change b
        M[i] = f'word {img}k{k} = enact(enact({a}, {gg}), enact(enact({h}, {nb}), "inv"))'
    n2 += 1; r2 += refused(M)
    i, new = flip_line(img); M2 = M[:]; M2[i] = new; n2 += 1; r2 += refused(M2)
ok1 = ok0 and n1 == r1 == 15 * len(cands) and len(cands) == 14 and n2 == r2 == 2 * len(pins) and len(pins) >= 40
print('1 stripes and checkerboards:', len(cands), 'candidates; all 15 sets of their four turn branches flipped, refused:', f'{r1} of {n1};',
      len(pins), 'images; the other pinning pair, alone or with its turn flipped, refused:', f'{r2} of {n2};', ok1)
# 2 root blocks
acting = [i for i, l in enumerate(L) if re.match(r'word (r\d{4}_\d|s\d{4}_[02]|m[02])[abc] = enact\((i1|mi1), ', l)]
def sflip(line): return line.replace('enact(i1, ', 'enact(X1, ').replace('enact(mi1, ', 'enact(i1, ').replace('enact(X1, ', 'enact(mi1, ')
def skip(line):
    name, expr = re.match(r'word (\w+) = enact\(\w+, \w+, (\w+)\)$', line).groups(); return f'word {name} = {expr}'
blocks = {}
for i in acting: blocks.setdefault(re.match(r'word (\w+?)[abc] = ', L[i]).group(1), []).append(i)
single = all(refused([sflip(l) if k == i else l for k, l in enumerate(L)]) for i in acting)
skipped = all(refused([skip(l) if k == i else l for k, l in enumerate(L)]) for i in acting)
two_blocks = all(refused([sflip(l) if k in (blocks[a][0], blocks[b][0]) else l for k, l in enumerate(L)])
                 for a, b in itertools.combinations(sorted(blocks), 2))
both = all(len(v) == 2 and not refused([sflip(l) if k in v else l for k, l in enumerate(L)]) for v in blocks.values())
print('2 root blocks:', len(blocks), 'blocks,', len(acting), 'acting turns; single sign flips refused:', single, '; skips refused:', skipped,
      '; the first acting turn flipped in each of any two blocks, refused:', two_blocks,
      '; both acting turns of one block flipped, accepted (same output, the one change meant to pass):', both)
shutil.rmtree(tmp)
