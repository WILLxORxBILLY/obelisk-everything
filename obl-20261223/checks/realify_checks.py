# Agent-written, 2027-01-02. Checks for contact/SPAREPAIR.md and SparePair.lean (DERIVATION step 39): the phase i of .obl
# is one spare pair. Own code. Run with the compiler's path: python3 -I realify_checks.py <obelisk-lang>. Each program made
# here is written to a temporary folder (removed at the end) and run by the compiler; a claim counts as holding when the
# compiler's receipt marks it satisfied. Every line below is listed here:
#  0 the map on single words: i^p and Y (= i X Z) go to the spare wire as J (or -J); the image has phase +1 or -1 only, and
#    its spare wire only I or J; examples, and on all words of width 2: the map keeps products exactly (checked against the
#    word multiplication written out here);
#  1 every program of obl/ that has signed words (11 programs) is accepted in its real image (i -> J of a spare wire), with
#    every claim satisfied; the total count of claims;
#  2 the same with the other orientation (i -> -J): every claim satisfied in all 11, so no claim of the derivation reads
#    which way i points;
#  3 controls that do not keep products (i -> 1, i -> -1, on the same wires): the programs whose claims use i i = -1 fail
#    (44-TwoSides, 55-Contact, 56-Square, 57-Reading), and the number of claims that fail is given; the other seven
#    programs never depend on i;
#  4 58-RealReading.obl is 57-Reading's real image, line for line after its header, with no phase i in any word.
import itertools, json, os, re, shutil, subprocess, sys, tempfile
B = sys.argv[1]; HERE = os.path.dirname(os.path.abspath(__file__)); OBL = os.path.join(HERE, '..', 'obl')
LIT = re.compile(r'word\("([^"]*)"\)')
def parse(lit):
    m = re.match(r'^(-i|-|i)?([IXZJY]+)$', lit); assert m, lit
    return ({'': 0, 'i': 1, '-': 2, '-i': 3}[m.group(1) or ''] + m.group(2).count('Y')) % 4, m.group(2).replace('Y', 'J')
def real_word(lit, orient=1):
    t, body = parse(lit)
    if orient < 0 and t % 2: t = (t + 2) % 4
    return ('-' if t >= 2 else '') + body + ('J' if t % 2 else 'I')
def bad_word(lit, val):
    t, body = parse(lit)
    return ('-' if (t >= 2) ^ (val < 0 and t % 2 == 1) else '') + body + 'I'
def mapped(text, f): return LIT.sub(lambda m: f'word("{f(m.group(1))}")', text)
# signed words as (i-power, x bits, z bits), with the letters read per wire
def as_word(lit):
    """i^t X^x Z^z: J is X Z (no phase); Y is i X Z (its i is counted in t by parse)"""
    t, body = parse(lit)
    return t, tuple(int(c in 'XJ') for c in body), tuple(int(c in 'ZJ') for c in body)
def mul(a, b):
    return ((a[0] + b[0] + 2 * sum(u * v for u, v in zip(a[2], b[1]))) % 4, tuple(u ^ v for u, v in zip(a[1], b[1])), tuple(u ^ v for u, v in zip(a[2], b[2])))
def lit_of(w):
    """the literal for i^p X^x Z^z, with J for X Z"""
    p, x, z = w
    body = ''.join('I' if not a and not b else 'X' if a and not b else 'Z' if b and not a else 'J' for a, b in zip(x, z))
    return ('', 'i', '-', '-i')[p] + body
tmp = tempfile.mkdtemp(prefix='realify-')
def run(text):
    p = os.path.join(tmp, 'p.obl'); open(p, 'w').write(text)
    r = subprocess.run([B, 'run', p], capture_output=True, text=True)
    o = r.stdout; i = o.find('{')
    if i < 0: return r.returncode, None
    js = json.loads(o[i:o.rindex('}') + 1])['payload']['result']['judgments']
    return r.returncode, [j['satisfied'] for j in js]
try:
    ok0 = real_word('iIIII') == 'IIIIJ' and real_word('-iXZ') == '-XZJ' and real_word('Y') == 'JJ' and real_word('iY') == '-JI'
    ok0 &= real_word('iIIII', -1) == '-IIIIJ' and real_word('XZ') == 'XZI'
    W2 = [('', 'i', '-', '-i')[p] + a + b for p in range(4) for a in 'IXZJY' for b in 'IXZJY']
    for u, v in itertools.product(W2, W2):
        lhs = lit_of(mul(as_word(real_word(u)), as_word(real_word(v))))
        rhs = real_word(lit_of(mul(as_word(u), as_word(v))))
        ok0 &= as_word(lhs) == as_word(rhs) and 'i' not in lhs and lhs.lstrip('-')[-1] in 'IJ'
    print('0 the map: i and Y go to J of a spare wire; images have phase +1 or -1 and a spare wire of I or J; it keeps products on all',
          f'{len(W2) ** 2} pairs of words of width 2:', ok0)

    progs = sorted(f for f in os.listdir(OBL) if f.endswith('.obl') and LIT.search(open(os.path.join(OBL, f)).read()))
    progs = [f for f in progs if f != '58-RealReading.obl']
    total = 0; ok1 = ok2 = len(progs) == 11
    for f in progs:
        text = open(os.path.join(OBL, f)).read()
        rc0, s0 = run(text); rc1, s1 = run(mapped(text, real_word)); rc2, s2 = run(mapped(text, lambda l: real_word(l, -1)))
        ok1 &= rc0 == 0 and rc1 == 0 and s1 is not None and all(s1) and len(s1) == len(s0)
        ok2 &= rc2 == 0 and s2 is not None and all(s2) and len(s2) == len(s0)
        ok1 &= all('i' not in real_word(m) for m in LIT.findall(text))
        total += len(s0)
    print('1 every program with signed words,', len(progs), 'of them, holds in real words (i -> J of a spare wire): every claim satisfied,',
          total, 'claims:', ok1)
    print('2 the other orientation (i -> -J): every claim satisfied in all', len(progs), '(no claim reads which way i points):', ok2)

    fails = {}
    for f in progs:
        text = open(os.path.join(OBL, f)).read()
        for val in (1, -1):
            rc, s = run(mapped(text, lambda l: bad_word(l, val)))
            n = (len(s) - sum(s)) if s is not None else -1
            if n: fails.setdefault(f, []).append(n)
    ok3 = sorted(fails) == ['44-TwoSides.obl', '55-Contact.obl', '56-Square.obl', '57-Reading.obl']
    print('3 controls (i -> 1, i -> -1) fail exactly in the programs that use i i = -1; failing claims per program:',
          {k[:-4]: v for k, v in fails.items()}, ':', ok3)

    src = open(os.path.join(OBL, '57-Reading.obl')).read().split('\n'); k = next(i for i, l in enumerate(src) if not l.startswith('#'))
    r58 = open(os.path.join(OBL, '58-RealReading.obl')).read().split('\n'); k58 = next(i for i, l in enumerate(r58) if not l.startswith('#'))
    ok4 = [l.replace('model RealReading {', 'model Reading {') for l in r58[k58:]] == [mapped(l, real_word) for l in src[k:]]
    ok4 &= not any(re.match(r'(-?i)', m) for m in LIT.findall('\n'.join(r58))) and 'Y' not in ''.join(LIT.findall('\n'.join(r58)))
    print('4 58-RealReading.obl is 57-Reading\'s real image line for line, with no phase i and no Y in any word:', ok4)
finally:
    shutil.rmtree(tmp, ignore_errors=True)
