# Agent-written, 2027-01-02, revised the same day after a third review. Mutations of obl/57-Reading.obl and of its generator
# contact/emit_reading.py (contact/READING.md, "Teeth"). Own code. Run with the compiler's path:
# python3 -I reading_mutation_checks.py <obelisk-lang>. Each changed program is written to a temporary folder (removed at the
# end, also on failure) and run; "refused" means the compiler ran it and reported a claim that does not match (a parse error
# or any other failure does not count).
#  0 the program as written is accepted; every defined word is reached by a claim;
#  1 each acting quarter turn of the root's two branch blocks (by Z v with -i, by Z with i) with its sign flipped, skipped, or
#    without its phase: refused; both turns of one block without phase, or both with phase -1: refused (each acting turn's
#    output is claimed to be a question, which pins its phase to i or -i); both turns of one block flipped (-i, i becomes
#    i, -i: the inverse quarter turns) give the same block output and pass, as meant;
#  2 the first conjugation by z dropped, alone or with the second: refused; the second dropped alone gives the same word
#    (the root's charge is then silent to z; its pin claims the factor +1) and passes, as meant;
#  3 a wrong parent put in: x as 16 or 3, z as 39, R's turned parent u as 3 (R as given), y as 7: all refused; in the
#    generator, a wrong grade (103 built as 6, 39 as 48, a probe changed) stops it: the grade words and question words are
#    pinned to their grades by their comparisons with all eight axis words, and the probes' table is claimed;
#  4 what the claims do not fix, stated: in the program text, the first conjugation by u or y in place of z gives the same
#    word (both are other to the root's charge) and passes; the words alone do not say which contact the root met. In the
#    generator, root() requires the conjugating word to have the row of 103 or 39 against the eight axis words (this row check
#    is what does the work; some names fail only because they are defined later): the receipt's word set to each named word
#    runs only for the words of grade 103 or 39 (g103, g39, s39, y, z: the receipt's parents), and z built from each named word
#    runs only for g103 (both swept over all names); y needs no catching: the root still meets the receipt, and 35 against 39
#    is also -1 on the 1111 table.
import os, re, shutil, subprocess, sys, tempfile
B = sys.argv[1]; HERE = os.path.dirname(os.path.abspath(__file__))
L = open(os.path.join(HERE, '..', 'obl', '57-Reading.obl')).read().split('\n')
GEN = open(os.path.join(HERE, '..', 'contact', 'emit_reading.py')).read()
tmp = tempfile.mkdtemp(prefix='reading-mut-')
MISMATCH = 'judgments did not match'
def outcome(lines):
    p = os.path.join(tmp, 'm.obl'); open(p, 'w').write('\n'.join(lines))
    r = subprocess.run([B, 'run', p], capture_output=True, text=True)
    if r.returncode == 0: return 'accepted'
    return 'refused' if MISMATCH in r.stdout + r.stderr else 'error'
def refused(lines): return outcome(lines) == 'refused'
def accepted(lines): return outcome(lines) == 'accepted'
def at(name): return next(i for i, l in enumerate(L) if l.startswith(f'word {name} = '))
def put(lines, name, expr):
    M = list(lines); M[at(name)] = f'word {name} = {expr}'; return M
try:
    ok0 = accepted(L)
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
    def nophase(e): return re.sub(r'^enact\((?:i1|mi1), ', 'enact(', e)
    def minus(e): return re.sub(r'^enact\((?:i1|mi1), ', 'enact(word("-IIIII"), ', e)
    def skipped(e): return e[len('enact('):-1].rsplit(', ', 1)[1]
    single = all(refused(put(L, n, f(body(n)))) for n in ACT for f in (flip, skipped, nophase))
    blocks = (('s0a', 's0c'), ('s2a', 's2c'))
    both_bad = all(refused(put(put(L, a, f(body(a))), b, f(body(b)))) for a, b in blocks for f in (nophase, minus))
    pair = all(accepted(put(put(L, a, flip(body(a))), b, flip(body(b)))) for a, b in blocks)
    print('1 acting quarter turns: single flips, skips, missing phases refused:', single, '; both of a block without phase or with -1, refused:', both_bad,
          '; both of a block flipped (inverse quarter turns), accepted:', pair)

    d1 = refused(put(L, 's1', 's0c')); d13 = refused(put(put(L, 's1', 's0c'), 's3', 's2c')); d3 = accepted(put(L, 's3', 's2c'))
    d3 &= 'prove force(zero, 0, [enact(s3q, "sign")], 0)' in L and 'prove force(zero, 0, [enact(s1q, "sign")], 1)' in L
    print('2 conjugation by z dropped: at s1 refused:', d1, '; at both refused:', d13, '; at s3 alone accepted, the same word (pinned factor +1, against -1 at s1):', d3)

    wrong = [put(L, 'x', 'e4'), put(L, 'x', 'g3'), put(L, 'z', 'g39'), put(L, 'u', 'g3'), put(L, 'y', 'enact(enact(e0, e1), e2)')]
    print('3 a wrong parent (x as 16 or 3, z as 39, u as 3, y as 7): all refused:', all(refused(M) for M in wrong))

    swap_text = all(accepted(put(L, 's1', f'enact({w}, s0c, enact({w}, "inv"))')) for w in ('u', 'y'))
    def gen_stops(a, b):
        if GEN.count(a) != 1: return False
        gp = os.path.join(tmp, 'gen.py'); open(gp, 'w').write(GEN.replace(a, b))
        r = subprocess.run([sys.executable, '-I', gp], capture_output=True, text=True)
        return r.returncode != 0 and 'emit_reading: expected' in r.stdout + r.stderr
    def gen_runs(a, b):
        if GEN.count(a) != 1: return False
        gp = os.path.join(tmp, 'gen.py'); open(gp, 'w').write(GEN.replace(a, b))
        r = subprocess.run([sys.executable, '-I', gp], capture_output=True, text=True)
        if r.returncode != 0: return False
        return accepted(r.stdout.split('\n'))
    grades = all(gen_stops(a, b) for a, b in (("product('g103', [g39, 'e6'])", "product('g103', [g39, 'e0', 'e5'])"),
                                              ("gw(3), gw(35), gw(39)", "gw(3), gw(35), gw(48)"),
                                              ("nm = f'p{c}{k}'; lit(nm, (0, tuple(int(c == 'X' and t == k)", "nm = f'p{c}{k}'; lit(nm, (0, tuple(int(c != 'X' and t == k)")))
    print('3b in the generator, a wrong grade (103 as 6, 39 as 48) or a wrong probe stops it:', grades)
    swap_gen = gen_stops("RECEIPT = 'z'", "RECEIPT = 'u'") and GEN.count("RECEIPT = 'z'") == 1
    y_runs = gen_runs("RECEIPT = 'z'", "RECEIPT = 'y'")
    runs = [n for n in sorted(defs) if gen_runs("RECEIPT = 'z'", f"RECEIPT = '{n}'")]
    swap_gen &= runs == ['g103', 'g39', 's39', 'y', 'z']     # exactly the words of grade 103 or 39: the receipt's parents
    base = [n for n in sorted(defs) if gen_runs("question('z', 'g103', False)", f"question('z', '{n}', False)")]
    swap_gen &= base == ['g103']      # what z is built from: only the receipt's parent 103 passes (its row is pinned)
    print('4 the conjugating word swapped for u or y in the program text: accepted, the same words (stated):', swap_text,
          '; in the generator, the receipt\'s word set to each of the', len(defs), 'named words runs only for the receipt\'s parents (grade 103 or 39), and z built from each runs only for g103:', swap_gen, '; set to y: runs and is accepted (harmless, stated):', y_runs)
finally:
    shutil.rmtree(tmp, ignore_errors=True)
