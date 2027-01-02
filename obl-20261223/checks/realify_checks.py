# Agent-written, 2027-01-02. Checks for contact/SPAREPAIR.md and SparePair.lean (DERIVATION step 39): every signed program
# in real words, on the shared i-wire of the shared-i work. Own code. Run with the compiler's path: python3 -I realify_checks.py <obelisk-lang>. Each program made
# here is written to a temporary folder (removed at the end) and run by the compiler; a claim counts as holding when the
# compiler's receipt marks it satisfied. Every line below is listed here:
#  0 the map on single words: i^p and Y (= i X Z) go to the spare wire as J (or -J); the image has phase +1 or -1 only, and
#    its spare wire only I or J; examples; the word model used here agrees with the compiler on all 10,000 ordered products of
#    the 100 literals of width 2 (64 distinct words); and by that model the map keeps every one of those products;
#  1 every program of obl/ that has signed words (11 programs) is accepted in its real image (i -> J of a spare wire), with
#    every claim satisfied; the total count of claims; contact/realify.py itself gives the same image, in both orientations,
#    and the compiler reads every word of that image as the map's image of the same word of the input;
#  2 the same with the other orientation (i -> -J): every claim satisfied; the orientation changes words in 4 of the 11
#    programs (44, 55, 56, 57), and their claims are counted; in the other 7 the two images are the same;
#  3 the control: drop the spare J (keep i i = -1 on the same wires, so odd powers lose their J): claims fail in exactly
#    44-TwoSides, 55-Contact, 56-Square and 57-Reading, and the number that fail is given; at least these need i i = -1;
#  4 58-RealReading.obl is 57-Reading's real image, line for line after its header, followed by the spare-wire claims; this
#    line checks i1's pins, one claim with i1 (value 0) for every word of 57 other than i1, and sd against sX; no phase i and
#    no Y in any word;
#  5 contact/realify.py refuses what it cannot carry: `dual` (also written with an escape), a word with several arguments,
#    a word whose argument is not one quoted literal, a carriage return and a vertical tab, each tested as a full program
#    with realify's own message, the same program without the offending part being carried; it reads the program by the
#    compiler's tokens, so spaces and all three kinds of comment around and inside a word call are carried as the compiler
#    reads them (the compiler compares every named word of six crafted programs with the map's image, both orientations);
#    it accepts all 58 programs. (Other characters the compiler does not read make the compiler refuse the program.)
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
def values(text):
    p = os.path.join(tmp, 'v.obl'); open(p, 'w').write(text)
    r = subprocess.run([B, 'run', p], capture_output=True, text=True); o = r.stdout; i = o.find('{')
    if i < 0: return None          # the values are read even where a claim fails (an orientation-dependent claim)
    return {k: v for k, v in json.loads(o[i:o.rindex('}') + 1])['payload']['result']['values'].items() if isinstance(v, dict) and v.get('kind') == 'word'}
def image_ok(src, out, orient):
    """the compiler's own reading: every word of the output is the map's image of the same word of the input"""
    a, b = values(src), values(out)
    if a is None or b is None or set(a) != set(b): return False
    for k, v in a.items():
        t = v['phase'] % 4
        if orient < 0 and t % 2: t = (t + 2) % 4
        want = ((t - 1) % 4 if t % 2 else t, v['x'] + ('1' if t % 2 else '0'), v['z'] + ('1' if t % 2 else '0'))
        if (b[k]['phase'] % 4, b[k]['x'], b[k]['z']) != want: return False
    return True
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
    # the word model against the compiler: all products of the width-2 literals, read from the compiler's receipt
    prog = ['model W { case 1 }', 'read zero = [0]'] + [f'word a{k} = word("{u}")' for k, u in enumerate(W2)]
    prog += [f'word p{k}_{l} = enact(a{k}, a{l})' for k in range(len(W2)) for l in range(len(W2))]
    prog += ['prove force(zero, 0, [enact(enact(a0, a0), "sign")], 0)']
    pth = os.path.join(tmp, 'w.obl'); open(pth, 'w').write('\n'.join(prog) + '\n')
    r = subprocess.run([B, 'run', pth], capture_output=True, text=True); o = r.stdout
    vals = json.loads(o[o.find('{'):o.rindex('}') + 1])['payload']['result']['values']
    cv = lambda v: (v['phase'] % 4, tuple(int(c) for c in v['x']), tuple(int(c) for c in v['z']))
    agree = all(cv(vals[f'a{k}']) == as_word(u) for k, u in enumerate(W2))
    agree &= all(cv(vals[f'p{k}_{l}']) == mul(as_word(u), as_word(v)) for k, u in enumerate(W2) for l, v in enumerate(W2))
    ok0 &= agree and r.returncode == 0
    print('0 the map: i and Y go to J of a spare wire; images have phase +1 or -1 and a spare wire of I or J; the word model agrees',
          f'with the compiler on all {len(W2) ** 2} products of the width-2 literals, and the map keeps them all:', ok0)

    progs = sorted(f for f in os.listdir(OBL) if f.endswith('.obl') and LIT.search(open(os.path.join(OBL, f)).read()))
    progs = [f for f in progs if f != '58-RealReading.obl']
    total = 0; ok1 = ok2 = len(progs) == 11; changed = []; total2 = 0
    for f in progs:
        text = open(os.path.join(OBL, f)).read()
        rc0, s0 = run(text); rc1, s1 = run(mapped(text, real_word)); rc2, s2 = run(mapped(text, lambda l: real_word(l, -1)))
        ok1 &= rc0 == 0 and rc1 == 0 and s1 is not None and all(s1) and len(s1) == len(s0)
        ok2 &= rc2 == 0 and s2 is not None and all(s2) and len(s2) == len(s0)
        ok1 &= all('i' not in real_word(m) for m in LIT.findall(text))
        total += len(s0)
        for o_ in (1, -1):   # contact/realify.py itself gives the same image as the map written here
            r_ = subprocess.run([sys.executable, '-I', os.path.join(HERE, '..', 'contact', 'realify.py'), os.path.join(OBL, f), str(o_)], capture_output=True, text=True)
            ok1 &= r_.returncode == 0 and r_.stdout == mapped(text, lambda l: real_word(l, o_)) and image_ok(text, r_.stdout, o_)
        if mapped(text, real_word) != mapped(text, lambda l: real_word(l, -1)): changed.append(f[:-4]); total2 += len(s0)
    print('1 every program with signed words,', len(progs), 'of them, holds in real words (i -> J of a spare wire): every claim satisfied,',
          total, 'claims:', ok1)
    ok2 &= changed == ['44-TwoSides', '55-Contact', '56-Square', '57-Reading']
    print('2 the other orientation (i -> -J): every claim satisfied in all', len(progs), '; it changes words in', len(changed), 'of them',
          changed, 'with', total2, 'claims; so no claim of these programs reads the global orientation:', ok2)

    fails = {}
    for f in progs:
        text = open(os.path.join(OBL, f)).read()
        for val in (1, -1):
            rc, s = run(mapped(text, lambda l: bad_word(l, val)))
            n = (len(s) - sum(s)) if s is not None else -1
            if n: fails.setdefault(f, []).append(n)
    ok3 = sorted(fails) == ['44-TwoSides.obl', '55-Contact.obl', '56-Square.obl', '57-Reading.obl']
    print('3 the control (the spare J dropped) fails exactly in these programs; failing claims per program (two variants):',
          {k[:-4]: v for k, v in fails.items()}, ':', ok3)

    src = open(os.path.join(OBL, '57-Reading.obl')).read().split('\n'); k = next(i for i, l in enumerate(src) if not l.startswith('#'))
    r58 = open(os.path.join(OBL, '58-RealReading.obl')).read().split('\n'); k58 = next(i for i, l in enumerate(r58) if not l.startswith('#'))
    mark = next(i for i, l in enumerate(r58) if l.startswith('# the spare wire is reserved'))
    ok4 = [l.replace('model RealReading {', 'model Reading {') for l in r58[k58:mark]] == [mapped(l, real_word) for l in src[k:]][:mark - k58]
    ok4 &= src[k:][mark - k58:] in ([], [''])
    names57 = [m.group(1) for m in (re.match(r'word (\w+) = ', l) for l in src) if m]
    tail = [l for l in r58[mark:] if l.startswith('prove')]
    withi1 = [m.group(1) for m in (re.fullmatch(r'prove force\(zero, 0, \[enact\(enact\(enact\((\w+), i1\), enact\(enact\(i1, \1\), "inv"\)\), "sign"\)\], 0\)', l) for l in tail) if m]
    ok4 &= sorted(withi1) == sorted(n for n in names57 if n != 'i1') and len(withi1) == len(set(withi1))
    pins = [f'prove force(zero, 0, [enact(enact(enact(i1, {s_}), enact(enact({s_}, i1), "inv")), "sign")], 1)' for s_ in ('sX', 'sZ')]
    pins += ['prove force(zero, 0, [enact(i1, "sign")], 0)', 'prove force(zero, 0, [enact(enact(i1, i1), "sign")], 1)',
             'word sX = word("IIIIIX")', 'word sZ = word("IIIIIZ")',
             'prove force(zero, 0, [enact(enact(enact(sd, sX), enact(enact(sX, sd), "inv")), "sign")], 0)']
    ok4 &= all(p_ in r58 for p_ in pins)
    strs = re.findall(r'"([^"]*)"', '\n'.join(r58))   # every string of 58, spaced literals too
    ok4 &= not any(re.fullmatch(r'(-?i)[IXZJY]+|-?[IXZJ]*Y[IXZJY]*', m) for m in strs)
    print('4 58-RealReading.obl is 57-Reading\'s real image line for line, then i1\'s pins, one claim with i1 (value 0) for every word',
          'of 57, and sd against sX; no phase i, no Y:', ok4)
    RF = os.path.join(HERE, '..', 'contact', 'realify.py')
    def refuses(text):
        p = os.path.join(tmp, 'r.obl'); open(p, 'w').write(text)
        return subprocess.run([sys.executable, '-I', RF, p], capture_output=True).returncode != 0
    HEAD_ = 'model T { case 1 }\nread zero = [0]\nword b = word("X")\nword c = word("Z")\n'
    TAIL_ = 'prove force(zero, 0, [enact(enact(b, b), "sign")], 0)\n'
    bad_ = ['word a = enact(word("X"), "dual")\n', 'word a = word("X", "iZ")\n', 'word a = word("X", enact(b, c))\n',
            'word a = word(b)\n', 'word a = enact(word("iX"), word("Y") # note\r, word("Z")\n)\n', 'word a = word\x0b("iX")\n']
    def refuses_msg(text):
        p = os.path.join(tmp, 'r.obl'); open(p, 'w', newline='').write(text)
        r = subprocess.run([sys.executable, '-I', RF, p], capture_output=True)
        return r.returncode != 0 and b'realify:' in r.stderr + r.stdout
    ok5 = all(refuses_msg(HEAD_ + b_ + TAIL_) for b_ in bad_) and not refuses_msg(HEAD_ + 'word a = word("iX")\n' + TAIL_)
    ok5 &= refuses_msg(HEAD_ + 'read q = "du\\al"\n' + TAIL_)
    crafted = ['model T { case 1 }\nread zero = [0]\nword a = word( "iX")\nword b = word ("Y" )\nprove force(zero, 0, [enact(a, "sign")], 0)\n',
               'model T { case 1 }\nread zero = [0]\nword a = word/**/("iX")\nprove force(zero, 0, [enact(a, "sign")], 0)\n',
               'model T { case 1 }\nread zero = [0]\nword d = word("Z")\nword a = word #\n( # word(\n"iX") word b = enact(d,\nd)\nprove force(zero, 0, [enact(a, "sign")], 0)\n',
               'model T { case 1 }\nread zero = [0]\n# a "quote\nword a = word("iX")\n# end"\nprove force(zero, 0, [enact(a, "sign")], 0)\n',
               'model T { case 1 }\nread zero = [0]\n// a "quote\nword a = word("iX")\n// end"\nprove force(zero, 0, [enact(a, "sign")], 0)\n',
               'model T { case 1 }\nread zero = [0]\n/* a "quote */ word a = word("iX") /* end" */\nprove force(zero, 0, [enact(a, "sign")], 0)\n']
    for c_ in crafted:   # comments and spaces inside a word call: carried as the compiler reads it
        for o_ in (1, -1):
            p_ = os.path.join(tmp, 's.obl'); open(p_, 'w').write(c_)
            r_ = subprocess.run([sys.executable, '-I', RF, p_, str(o_)], capture_output=True, text=True)
            ok5 &= r_.returncode == 0 and image_ok(c_, r_.stdout, o_)
    ok5 &= refuses('word a = word\x0b("iX")\n')   # a character the compiler does not read
    ok5 &= not any(refuses(open(os.path.join(OBL, f)).read()) for f in os.listdir(OBL) if f.endswith('.obl'))
    print('5 realify.py refuses dual (also escaped), several-argument and non-literal words, carriage returns and vertical tabs, as full programs with its own message; carries spaces and #, // and /* */ comments as the compiler reads them (every named word compared); accepts all 58 programs:', ok5)
finally:
    shutil.rmtree(tmp, ignore_errors=True)
