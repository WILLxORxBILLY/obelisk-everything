"""Run the pinned finite evaluator, compare all reads, damage controls and audit Lean copies."""
from hashlib import sha256
from pathlib import Path
import json
import os
import re
import runpy
import subprocess
import sys
import tempfile

if not __debug__:
    raise RuntimeError('Use assertions')
HERE = Path(__file__).resolve().parent
WORK = Path(sys.argv[1]).resolve()
BIN = WORK / 'target/debug/obelisk-lang'
ENV = dict(os.environ, LEAN_PATH=str(WORK/'tree'))


def digest(path):
    return sha256(path.read_bytes()).hexdigest()


def run(path, scratch, failed=None):
    p = subprocess.run([BIN,'run',path], cwd=scratch, capture_output=True, env=ENV)
    assert p.returncode == (0 if failed is None else 2), p.stderr
    data = json.loads(p.stdout)['payload']
    assert data['input']['source_sha256'] == digest(path)
    out = data['result']
    assert out['all_satisfied'] == (failed is None)
    assert [j['index'] for j in out['judgments'] if not j['satisfied']] == (
        [] if failed is None else [failed])
    return out


def damage(name, src, scratch):
    if name == 'Step':
        edits = [
            ('read wire0 = compare(p5,ingress)', 'read wire0 = compare(p4,ingress)', 0),
            ('read k10 = other(j10,j11)', 'read k10 = j10', 0),
            ('read d0 = compare(p5,lifted)', 'read d0 = compare(p4,lifted)', 1),
            ('read tag = compare(p7,lifted)', 'read tag = compare(p6,lifted)', 2),
            ('read tagTickend0 = branch(tag,n0,tagTick0)', 'read tagTickend0 = tagTick0', 10),
            ('read signTickendh = branch(h,nh,signTickh)', 'read signTickendh = signTickh', 12)]
    else:
        # A fake offspring in the silent pair (0,2^i) trips only axis i.
        edits = [(f'produce(v0,v{1<<i})', f'v{1<<i}', i) for i in range(6)]
    dst = scratch / 'Damaged.obl'
    for old, new, index in edits:
        assert src.count(old) == 1
        dst.write_text(src.replace(old, new))
        run(dst, scratch, index)
        print('Isolated fault',old,'->',new,'fails only',index)


def audit_lean(path, scratch, n):
    raw = scratch / (path.stem+'Raw.lean')
    p = subprocess.run([BIN,'certify',path,raw], cwd=scratch, env=ENV, capture_output=True)
    assert p.returncode == 2 and b"unknown module prefix 'StandardComplexity'" in p.stderr
    print('Raw certify exit 2 missing StandardComplexity',digest(raw))
    assert raw.read_bytes().count(b'import StandardComplexity\n') == 1
    copy = scratch / (path.stem+'Checked.lean')
    copy.write_bytes(raw.read_bytes().replace(b'import StandardComplexity\n',b''))
    assert not re.search(r'\b(axiom|sorry|admit|native_decide)\b',copy.read_text())
    p = subprocess.run(['lean','-j1','-DwarningAsError=true','-DmaxRecDepth=100000',
                        '-DmaxHeartbeats=4000000',copy], cwd=scratch, env=ENV, capture_output=True, text=True)
    assert p.returncode == 0, (p.stdout[-1000:],p.stderr)
    assert sorted(int(i) for i in re.findall(r'\.j_([0-9]+)_',p.stdout)) == list(range(n))
    for line in p.stdout.splitlines():
        assert 'does not depend on any axioms' in line or (
            'depends on axioms: [' in line and
            set(line.split('[',1)[1].rstrip(']').split(', ')) <= {'propext','Quot.sound','Classical.choice'})
    print(p.stdout,end='')
    print('Copy without unused import, exit 0',digest(copy))


def check(name, scratch, program):
    path = HERE / (name+'.obl')
    src = path.read_text()
    table = run(path, scratch)
    js = table['judgments']
    print(path.name,digest(path))
    for j in js:
        print(j['index'],j['head'],j['verdict'],j['evidence'])
        assert j['evidence']['status'] in ('forced', 'collision', 'free')
    other = program(src)
    judgments = other.run()
    assert len(judgments) == len(js) and all(ok is True for _,_,ok,_ in judgments)
    reads = {k:v for k,v in table['values'].items() if isinstance(v,list)}
    assert {k:v for k,(typ,v) in other.env.items() if typ == 'col'} == reads
    print(len(reads),'read columns match the independent evaluator')
    lines = src.splitlines()
    n = 0
    for line_no,line in enumerate(lines):
        if not line.startswith(('prove ','refute ')):
            continue
        mode,goal = line.split(' ',1)
        changed = lines.copy()
        changed[line_no] = ('prove ' if mode=='refute' else 'refute ') + goal
        rev = scratch / (name+'Reversed.obl')
        rev.write_text('\n'.join(changed)+'\n')
        wrong = run(rev, scratch, n)
        assert len(wrong['judgments']) == len(js) and wrong['values'] == table['values']
        n += 1
    assert n == len(js)
    print(n,'judgments and',n,'isolated reversals')
    damage(name, src, scratch)
    audit_lean(path,scratch,n)
    return table['values']


if __name__ == '__main__':
    other = Path(sys.argv[2]).resolve()
    assert digest(other) == '4b0ac2414d5e29bb77823b81e0a350afbd544ad51dc76d72bc12c1680d5c24a0'
    print('Python',sys.version.split()[0], 'evaluator',digest(BIN))
    print(subprocess.check_output(['lean','--version'],text=True).strip())
    print('Independent evaluator',digest(other))
    prog = runpy.run_path(str(other))['Prog']
    with tempfile.TemporaryDirectory(dir=os.environ.get('TMPDIR')) as temp:
        out = {name:check(name,Path(temp),prog) for name in ('Step','Census')}
        runpy.run_path(str(HERE/'physical.py'))['replay'](out)
