"""Run with OBL=/.../obelisk-lang python3 -B engine/check.py. --write regenerates fixtures."""
from pathlib import Path
import hashlib, json, os, subprocess, sys, tempfile

HERE = Path(__file__).resolve().parent
OBL = os.environ['OBL']
WRITE = sys.argv[1:] == ['--write']
assert WRITE or len(sys.argv) == 1

def run(op, *args):
    return subprocess.run([OBL, op, *args], capture_output=True, text=True)

def check(path, code):
    if WRITE:
        path.parent.mkdir(parents=True, exist_ok=True)
        path.write_text(code)
    assert path.read_bytes() == code.encode(), path
    return path

def summary(proc):
    return json.loads(proc.stdout)['payload']['result']

def sha(bs):
    return hashlib.sha256(bs).hexdigest()

dictionary = summary(run('dict'))
assert dictionary['word_count'] == 32
print('dictionary:', ' '.join(entry['token'] for entry in dictionary['entries']))

# Frozen prefixes from StationE.obl and StationU.obl, before "case listpost".
prefix = {
    'E': '''model Generate {
 port [p0,p1,p2,p3,p4,p5,p6,p7]
 compare = [22,41,73,134,97,146,148,104]
}
g5 = produce(p0,p2)
g34 = produce(p1,p5)
g12 = produce(p2,p3)
g68 = produce(p2,p6)
g136 = produce(p3,p7)
g80 = produce(p4,p6)
g160 = produce(p5,p7)
g69 = produce(p0,g68)
g176 = produce(p4,g160)
g92 = produce(g12,g80)
g216 = produce(g136,g80)
g94 = produce(p1,g92)
''',
    'U': '''model Generate {
 port [p0,p1,p2,p3,p4,p5,p6,p7]
 compare = [230,217,185,118,110,157,155,103]
}
g5 = produce(p0,p2)
g10 = produce(p1,p3)
g29 = produce(p1,p4)
g39 = produce(p3,p5)
g80 = produce(p4,p6)
g192 = produce(p6,p7)
g8 = produce(p1,g5)
g224 = produce(p5,g192)
g119 = produce(g39,g80)
g124 = produce(p2,g119)
g232 = produce(g8,g224)
''',
}
heads = {'E': ('p1','g5','g94'), 'U': ('p2','p5','g232')}

def slot(i, d, v, z):
    return f'''t{i} = turn({d},{z})
w{i} = other({v},t{i})
h{i} = produce({z},w{i})
u{i} = other({d},h{i})
z{i} = turn(u{i},{z})
a{i} = compare({d},{z})
b{i} = compare({z},w{i})
c{i} = compare(u{i},{z})
e{i} = compare({d},u{i})
'''

def program(bank, count):
    d, d2, v = heads[bank]
    text = prefix[bank] + slot(1,d,v,'p0')
    if count == 1:
        return text
    for i in range(2,count+1):
        text += slot(i,d,v,f'z{i-1}')
    # Two independent counterfactual probes from the first post and a fresh start.
    text += slot('shared',d2,d,'z1') + slot('split',d2,d,'p0')
    text += '''read same = [c1,c1]
read answer = [c2,cshared]
read selected = [0,1]
read next = [eshared,esplit]
read accept = [cshared,csplit]
refute covers(same,answer)
prove force(same,1,answer,"free")
prove covers(selected,answer)
prove force(selected,0,answer,0)
prove force(selected,1,answer,1)
prove derive([selected],answer)
refute covers(accept,next)
prove force(accept,1,next,"free")
'''
    return text

def good(bank, n):
    code = program(bank, n)
    path = check(HERE/f'Slots{bank}{n}.obl', code)
    outcome = run('run', path)
    assert outcome.returncode == 0, (outcome.stderr, outcome.stdout[-250:])
    res = summary(outcome)
    assert res['all_satisfied'] and res['space']['rank'] == 8
    values = res['values']
    def bits(i):
        return ''.join(str(values[f'{c}{i}']) for c in 'abce')
    roles = list(range(1,n+1)) + ([] if n==1 else ['shared','split'])
    pattern = [bits(i) for i in roles]
    assert pattern == ['1010'] + (n-1)*['1101'] + ([] if n==1 else ['0111','1010']), pattern
    assert all(values[f'z{i}'] == values['z1'] for i in range(2,n+1))
    if n>1:
        assert values['zshared'] == values['zsplit'] != values['z1']
        assert values['answer'] == [0,1] and values['accept'] == [1,1]
    tested = 0
    with tempfile.TemporaryDirectory() as temp:
        tmp = Path(temp)/'flip.obl'
        lines = code.splitlines(keepends=True)
        for k,line in enumerate(lines):
            if not line.startswith(('prove ', 'refute ')):
                continue
            flip = ('prove' if line.startswith('refute ') else 'refute') + line[line.index(' '):]
            tmp.write_text(''.join(lines[:k]+[flip]+lines[k+1:]))
            fail = run('run',tmp)
            actual = summary(fail)
            assert fail.returncode != 0 and not actual['all_satisfied']
            assert actual['values'] == values
            assert [j['index'] for j in actual['judgments'] if not j['satisfied']] == [tested]
            tested += 1
    assert tested == len(res['judgments']) == (0 if n == 1 else 8)
    print(path.name, 'native stdout SHA256', sha(outcome.stdout.encode()))
    print('  inner/product/final/age', ' '.join(pattern), 'inversions', tested)
    print('  post coords', [values[f'z{i}']['coord'] for i in roles],
          'turn nodes', code.count('turn('), 'binary products incl setup', code.count('produce('))
    return values

for bank in 'EU':
    short = good(bank,1)
    long = good(bank,6)
    assert all(long[k]==v for k,v in short.items())
    assert 'z2' not in short

for bank in 'EU':
    # Fixed named port sites. The two hot patterns differ in the last test.
    base = prefix[bank].split('g5 =')[0]
    test = """first = turn(p1,p0,compare)
stale = turn(p1,p0,compare)
undo = turn(p1,p0,first)
hot = compare(p5,p0)
flag = branch(hot,1,0)
visit = turn(p5,p0,compare)
request = read([p1,p2],hot)
case panel = [p0,p1,p2,p3,p4,p5,p6,p7]
read answers = compare(request,panel)
read lhs = compare(p1,panel)
read rhs = compare(p2,panel)
"""
    path = check(HERE/f'Graph{bank}.obl',base+test)
    proc = run('run',path)
    assert proc.returncode == 0,proc.stderr
    res = summary(proc)
    v = res['values']
    assert v['first'] == v['stale'] != v['undo']
    assert v['undo']['adjacency'] == json.loads(base.split('compare = ')[1].splitlines()[0])
    assert v['hot'] == v['flag'] == int(bank=='U')
    assert (v['visit']!=v['undo']) == bool(v['hot'])
    index = 1 + v['hot']
    assert v['request']['kind'] == 'port' and v['request']['id'] == index
    assert v['lhs'] != v['rhs'] and v['answers'] == [v['lhs'],v['rhs']][index-1]
    assert sum(bit<<i for i,bit in enumerate(v['answers'])) == v['undo']['adjacency'][index]
    print('  selected panel probe', v['request']['name'], v['answers'])
    print(path.name, 'turn nodes', test.count('turn('), 'last hot',v['hot'],'native stdout SHA256',sha(proc.stdout.encode()))

reject = {
    'self': ('x = turn(p1,x)', "unbound identifier 'x'"),
    'command': ('x = issue(p1)', "unknown operator 'issue'"),
    'portcast': ('x = turn(other(p0,p1),p1,compare)', 'cannot implicitly cast Profile to Port'),
    'branchport': ('x = turn(branch(1,p0,p1),p1,compare)', 'expects Port at arg 1, got Reading'),
    'readgraph': ('x = turn(read([p1,p2],compare(p5,p0)),p0,compare)', 'expects Port at arg 1, got Reading'),
    'readprofile': ('x = turn(read([p1,p2],compare(p5,p0)),p0)', 'expects Port/Profile operands'),
    'eager': ('x = branch(1,1,port(0,other(1,1)))', 'evaluation error: NoIdleState: zero port direction'),
    'dispatch': ('x = enact(turn(p1),p0)', 'expects SignedWord operands'),
}
for key,(bad,reason) in reject.items():
    path = check(HERE/'reject'/f'{key}.obl', prefix['E'].split('g5 =')[0]+bad+'\n')
    err = run('run',path)
    assert err.returncode != 0 and reason in err.stderr
    print(path.name, err.stderr.strip())
