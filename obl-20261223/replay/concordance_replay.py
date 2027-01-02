# Agent-written, 2027-01-02. Independent replay of the joint lane's core-concordance fixture with the original Rust
# compiler (fundamental-9d56c052), as the joint board asks (CORE-CONCORDANCE-PRIORITY-20270102.md, "Prioritize independent
# original Rust/Lean replay of the concordance fixture and resolve semantic disagreements by actual provenance"). Own code;
# the fixture's own Python generator is not run. See replay/CONCORDANCE.md.
# Inputs: Concordance.obl and PortConcordance.obl from new/joint-acquisition-frontier/core-concordance-v1/ at 98bd9bd4
# (unchanged at 5126de60), checked here by SHA-256. Run: python3 -I concordance_replay.py <obelisk-lang> <folder with both>.
# The archived Python evaluator accepts three forms that the Rust checker refuses; each is rewritten to a form the checker
# accepts, and the evaluator's own reading of each form (obl_eval2.py at e5cac119) shows the meaning is unchanged:
#  a several `model` statements in one file: the Rust parser takes one per program; the dictionary's `model` isolates its
#    scope, and the evaluator does not reset names at `model`, so each scope is run as its own program (it must then have no
#    unbound name, which the compiler checks);
#  b `enact` with more than three arguments: the Rust checker takes 1 to 3; the evaluator reads n arguments as the ordered
#    product (obl_eval2.py, from about line 55), so the product is written as nested enact;
#  c `derive` or `perp` given one bare reading: the Rust compiler wants a list; the evaluator reads a bare reading as one
#    reading (obl_eval2.py, about lines 132 to 134), so the reading is wrapped in a list.
# Lines: 0 the inputs are the pinned files; 1 per scope, the compiler accepts it and every judgment is satisfied (each scope
# runs alone, so it has no unbound name); 2 PortConcordance as given; 3 the totals; 4 own recomputation of the fixture's
# numbers (J8, q_S, the dual and its blocks), with the ten cases read from the pinned file.
import hashlib, json, os, re, subprocess, sys, tempfile, shutil
B, SRC = sys.argv[1], sys.argv[2]
PIN = {'Concordance.obl': 'd583cfcdcb3ef3e722bda87ccf6191bbab13e7bb01fe5226234c299f7492d31f', 'PortConcordance.obl': '8b5fd54d63019b3f6a761f42c5524d107b6919149b2175a0c7770664e1f9cdde'}
def split_args(s):
    out, depth, cur = [], 0, ''
    for ch in s:
        if ch in '([': depth += 1
        if ch in ')]': depth -= 1
        if ch == ',' and depth == 0: out.append(cur.strip()); cur = ''
        else: cur += ch
    out.append(cur.strip()); return out
def fix_enact(line):
    """enact with more than 3 arguments -> the nested ordered product (the Rust checker allows 1..3; the evaluator reads n arguments as the ordered product)"""
    i = 0; res = ''
    while True:
        mm = re.compile(r'(?<![A-Za-z0-9_])enact\(').search(line, i)
        j = mm.start() if mm else -1
        if j < 0: return res + line[i:]
        k = j + 6; depth = 1
        while depth: depth += {'(': 1, ')': -1}.get(line[k], 0); k += 1
        args = [fix_enact(a) for a in split_args(line[j + 6:k - 1])]
        if len(args) > 3:
            e = f'enact({args[0]}, {args[1]})'
            for a in args[2:]: e = f'enact({e}, {a})'
        else: e = 'enact(' + ', '.join(args) + ')'
        res += line[i:j] + e; i = k
def fix_reads(line, reads):
    """derive/perp given one bare reading where the dictionary takes a list of readings"""
    line = re.sub(r'\bderive\((\w+),', lambda m: f'derive([{m.group(1)}],' if m.group(1) in reads else m.group(0), line)
    line = re.sub(r'\bperp\((\w+)\)', lambda m: f'perp([{m.group(1)}])' if m.group(1) in reads else m.group(0), line)
    return line

def judgments(text, tmp):
    p = os.path.join(tmp, 'p.obl'); open(p, 'w').write(text)
    r = subprocess.run([B, 'run', p], capture_output=True, text=True); o = r.stdout; i = o.find('{')
    if i < 0: return r.returncode, None, (r.stderr or o)[:200]
    js = json.loads(o[i:o.rindex('}') + 1])['payload']['result']['judgments']
    return r.returncode, js, ''
tmp = tempfile.mkdtemp(prefix='concord-')
try:
    ok0 = all(hashlib.sha256(open(os.path.join(SRC, f), 'rb').read()).hexdigest() == h for f, h in PIN.items())
    print('0 the inputs are the pinned files (SHA-256):', ok0)
    L = open(os.path.join(SRC, 'Concordance.obl')).read().split('\n')
    starts = [i for i, l in enumerate(L) if l.startswith('model ')]
    total = 0; ok1 = True; bound = []; changes = {'enact': 0, 'reads': 0}
    for k, s in enumerate(starts):
        seg = L[s:(starts[k + 1] if k + 1 < len(starts) else len(L))]
        reads = set(re.findall(r'^read\s+(\w+)\s*=\s*\[[01,\s]*\]\s*$', '\n'.join(seg), re.M))
        out = []
        for l in seg:
            a = fix_enact(l) if 'enact(' in l else l; changes['enact'] += a.replace(' ', '') != l.replace(' ', '')
            b = fix_reads(a, reads); changes['reads'] += b != a; out.append(b)
        text = '\n'.join(out) + '\n'
        defs = set(re.findall(r'^(?:read|word|rule|line)\s+(\w+)\s*=', text, re.M))
        used = set(re.findall(r'\b([A-Za-z_]\w*)\b', re.sub(r'"[^"]*"', '', re.sub(r'#.*', '', text))))
        crossing = sorted(u for u in used - defs if any(u in d for d in bound)); bound.append(defs)
        rc, js, err = judgments(text, tmp)
        good = rc == 0 and js is not None and all(j['satisfied'] for j in js) and not crossing
        ok1 &= good; total += len(js or [])
        print('1', seg[0].split()[1], ': accepted, all satisfied:', good, f'({len(js or [])} judgments)', err)
    print('  lines changed (spaces ignored): enact with more than three arguments', changes['enact'], '; bare readings', changes['reads'],
          '; scopes', len(starts), '; each scope runs alone with no unbound name (the compiler would refuse one)')
    rc, js, err = judgments(open(os.path.join(SRC, 'PortConcordance.obl')).read(), tmp)
    ok2 = rc == 0 and js is not None and all(j['satisfied'] for j in js)
    print('2 PortConcordance as given: accepted, all satisfied:', ok2, f'({len(js or [])} judgments)')
    print('3 total judgments replayed with the Rust compiler:', total + len(js or []), '; all satisfied:', ok0 and ok1 and ok2)
    # 4 own recomputation of the fixture's stated mathematics (PROOF.md sections 1 to 3), with this lane's chart and step 37
    J8 = [22, 41, 73, 134, 97, 146, 148, 104]
    rows = {m.group(1): [int(b) for b in m.group(2).split(',')] for m in re.finditer(r'^read (r[0-7]) = \[([01,]+)\]$', '\n'.join(L), re.M)}
    S = [sum(rows[f'r{i}'][k] << i for i in range(8)) for k in range(10)]   # the ten cases, read from the pinned file
    expect_S = S == [24, 205, 242, 132, 96, 144, 72, 88, 152, 219]
    def B8(x, y):
        acc = 0
        for i in range(8):
            if x >> i & 1: acc ^= J8[i]
        return bin(acc & y).count('1') % 2
    dot = lambda a, x: bin(a & x).count('1') % 2
    cw = lambda a: sum(dot(a, x) << k for k, x in enumerate(S))           # the evaluated word c_S(a), 10 bits
    BS = lambda a, b: bin(cw(a) & cw(b)).count('1') % 2
    qS = lambda a: (bin(cw(a)).count('1') // 2) % 2
    ok4 = expect_S and len(set(S)) == 10 and all(bin(cw(a)).count('1') % 2 == 0 for a in range(256))
    ok4 &= all(BS(a, b) == B8(a, b) for a in range(256) for b in range(256))
    ok4 &= all(qS(a ^ b) == (qS(a) + qS(b) + BS(a, b)) % 2 for a in range(256) for b in range(256))
    ok4 &= all(qS(1 << i) == 1 for i in range(8))                          # every axis charge one: the declared charge
    C = {cw(a) for a in range(256)}
    dual = sorted(w for w in range(1024) if all(bin(w & c).count('1') % 2 == 0 for c in C))
    ok4 &= len(C) == 256 and dual == [0, 481, 542, 1023]
    ok4 &= [k for k in range(10) if 481 >> k & 1] == [0, 5, 6, 7, 8] and [k for k in range(10) if 542 >> k & 1] == [1, 2, 3, 4, 9]
    real = qS(32) == 1 and qS(64) == 1 and qS(35) == 1 and qS(3) == 1      # step 37: R's route is real in this structure
    print('4 own recomputation (the ten cases read from the pinned file are PROOF.md\'s list): they give J8 on all 65,536 pairs, a refinement q_S with every axis charge one (the',
          'declared charge), the dual {0, 481, 542, 1023} and blocks (0,5,6,7,8), (1,2,3,4,9):', ok4,
          '; under q_S the square\'s actors and R\'s charges are odd, so R\'s route is real (step 37):', real)
finally:
    shutil.rmtree(tmp, ignore_errors=True)
