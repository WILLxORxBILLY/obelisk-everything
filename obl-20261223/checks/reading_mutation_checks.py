# Agent-written, 2027-01-02. Mutations of obl/57-Reading.obl (contact/READING.md, "Teeth"). Own code. Run with the
# compiler's path: python3 -I reading_mutation_checks.py <obelisk-lang>. Each changed program is written to a temporary
# folder (removed at the end) and run; a run that exits with an error means the compiler refused it.
#  0 the program as written is accepted; every defined word is reached by a claim;
#  1 each acting turn of the root's two branch blocks (by Z v with -i, by Z with i) with its sign flipped, or skipped: all
#    refused; both acting turns of one block flipped leave the block's output the same (i i = (-i)(-i)) and are accepted, as
#    the one change listed here that is meant to pass;
#  2 the first conjugation by z dropped (s1), alone or with the second: refused; the second (s3) dropped alone gives the same
#    word, because the root's charge is then silent to z (its pin claims the factor +1), and is accepted, as meant;
#  3 a wrong parent put in: the root's x as the grade 16 (e4), or as 3; z as 39; R's turned parent u as 3 (R as given); the
#    other contact's y as 7: all refused.
import os, re, shutil, subprocess, sys, tempfile
B = sys.argv[1]; HERE = os.path.dirname(os.path.abspath(__file__))
L = open(os.path.join(HERE, '..', 'obl', '57-Reading.obl')).read().split('\n')
tmp = tempfile.mkdtemp(prefix='reading-mut-')
def refused(lines):
    p = os.path.join(tmp, 'm.obl'); open(p, 'w').write('\n'.join(lines))
    return subprocess.run([B, 'run', p], capture_output=True).returncode != 0
def at(name): return next(i for i, l in enumerate(L) if l.startswith(f'word {name} = '))
def put(lines, name, expr):
    M = list(lines); M[at(name)] = f'word {name} = {expr}'; return M
ok0 = not refused(L)
ident = lambda s: set(re.findall(r'\b[A-Za-z_]\w*\b', s))
defs = {m.group(1): m.group(2) for m in (re.match(r'word (\w+) = (.*)$', l) for l in L) if m}
used = set()
for l in L:
    if l.startswith('prove'): used |= ident(l) & set(defs)
stack = list(used)
while stack:
    for d in ident(defs[stack.pop()]) & set(defs):
        if d not in used: used.add(d); stack.append(d)
ok0 &= used == set(defs)
print('0 the program as written is accepted; every defined word is reached by a claim:', ok0, f'({len(defs)} words)')

ACT = ['s0a', 's0c', 's2a', 's2c']
def body(n): return L[at(n)].split(' = ', 1)[1]
def flip(e): return e.replace('enact(i1, ', 'enact(X1, ').replace('enact(mi1, ', 'enact(i1, ').replace('enact(X1, ', 'enact(mi1, ')
def skipped(e):  # enact(s, m, g) -> g
    inner = e[len('enact('):-1]; return inner.rsplit(', ', 1)[1]
single = all(refused(put(L, n, flip(body(n)))) for n in ACT)
skips = all(refused(put(L, n, skipped(body(n)))) for n in ACT)
pair = all(not refused(put(put(L, a, flip(body(a))), b, flip(body(b)))) for a, b in (('s0a', 's0c'), ('s2a', 's2c')))
print('1 acting turns: single sign flips refused:', single, '; skips refused:', skips, '; both turns of one block flipped, accepted (same output):', pair)

d1 = refused(put(L, 's1', 's0c')); d3 = not refused(put(L, 's3', 's2c')); d13 = refused(put(put(L, 's1', 's0c'), 's3', 's2c'))
d3 &= 'prove force(zero, 0, [enact(s3q, "sign")], 0)' in L and 'prove force(zero, 0, [enact(s1q, "sign")], 1)' in L
print('2 conjugation by z dropped: at s1 refused:', d1, '; at both refused:', d13, '; at s3 alone accepted, the same word (pinned factor +1, against -1 at s1):', d3)

wrong = [put(L, 'x', 'e4'), put(L, 'x', 'g3'), put(L, 'z', 'g39'), put(L, 'u', 'g3'), put(L, 'y', 'enact(enact(e0, e1), e2)')]
print('3 a wrong parent (x as 16 or 3, z as 39, u as 3, y as 7): all refused:', all(refused(M) for M in wrong))
shutil.rmtree(tmp)
