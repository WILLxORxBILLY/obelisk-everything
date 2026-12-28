"""Run the unweighted circuits after ../native/replay.py has built the evaluator."""
import sys, os, json, subprocess, re, tempfile, hashlib
from pathlib import Path
from itertools import product
from collections import Counter

if not __debug__:
    raise RuntimeError('Use assertions')
root=Path(__file__).resolve().parent
work=Path(sys.argv[1]).resolve()
binary=work/'target/debug/obelisk-lang'
env=dict(os.environ,LEAN_PATH=str(work/'tree'))
def digest(file):
    return hashlib.sha256(file.read_bytes()).hexdigest()

def run(file, code):
    p=subprocess.run([binary,'run',file],cwd=work,capture_output=True,env=env)
    assert p.returncode==code,p.stderr
    data=json.loads(p.stdout)['payload']
    assert data['input']['source_sha256']==digest(file)
    return data['result']

def check(name,tmp):
    src=root/(name+'.obl')
    table=run(src,0)
    print(src.name,digest(src))
    assert table['all_satisfied']
    lines=src.read_text().splitlines()
    n=0
    for i,line in enumerate(lines):
        if not line.startswith(('prove ','refute ')):continue
        word,goal=line.split(' ',1)
        rev=lines.copy()
        rev[i]=('prove ' if word=='refute' else 'refute ')+goal
        dst=tmp/(name+'Reversed.obl')
        dst.write_text('\n'.join(rev)+'\n')
        neg=run(dst,2)
        assert [j['index'] for j in neg['judgments'] if not j['satisfied']]==[n]
        n+=1
    assert n==len(table['judgments'])
    print(n,'positive judgments and',n,'isolated reversal controls')
    raw=tmp/(name+'Raw.lean')
    p=subprocess.run([binary,'certify',src,raw],cwd=tmp,env=env,capture_output=True)
    assert p.returncode==2 and b"unknown module prefix 'StandardComplexity'" in p.stderr
    print('Raw certify exit 2 missing StandardComplexity',digest(raw))
    assert raw.read_text().count('import StandardComplexity\n')==1
    copy=tmp/(name+'Checked.lean')
    copy.write_text(raw.read_text().replace('import StandardComplexity\n',''))
    assert not re.search(r'\b(axiom|sorry|admit|native_decide)\b',copy.read_text())
    p=subprocess.run(['lean','-j1','-DwarningAsError=true','-DmaxRecDepth=100000',
        '-DmaxHeartbeats=4000000',copy],cwd=tmp,env=env,capture_output=True,text=True)
    print(p.stdout,end='')
    assert p.returncode==0 and p.stdout.count('.j_')==n,p.stderr
    for line in p.stdout.splitlines():
        assert 'does not depend on any axioms' in line or ('depends on axioms: [' in line and
            set(line.split('[',1)[1].rstrip(']').split(', ')) <= {'propext','Quot.sound','Classical.choice'})
    print('Copy without unused import, exit 0',digest(copy))
    return table['values']

print('Python',sys.version.split()[0], 'evaluator', digest(binary))
print(subprocess.check_output(['lean','--version'],text=True).strip())
with tempfile.TemporaryDirectory(dir=work) as tmp:
    g=check('Column',Path(tmp))
    p=check('Profiles',Path(tmp))
    t=check('Reveal',Path(tmp))
    assert t['test']==t['parity']
    assert Counter(zip(t['v'],t['parity']))=={x:4 for x in product(range(2),repeat=2)}
    print('Before F18, 4 occurrences for each of the 4 pairs. After F18, exact agreement')

gate=dict(zip(zip(g['a'],g['b'],g['c']),g['parity']))
assert len(gate)==8
lookup={(p['context'][i],p['setting'][i]):(p['y'][i],p['after'][i],p['pivot'][i]) for i in range(20)}
assert len(lookup)==20
visits=Counter()
for word in product(range(2),repeat=12):
    u,v,w,h=[gate[word[k:k+3]] for k in range(0,12,3)]
    ix=2+4*u+2*v+w
    visits[ix,h]+=1
    y=(((12-2*sum(word))//2)%2)
    assert lookup[ix,h]==(y,1-y,1)
for i in range(2):
    for h in range(2):
        assert lookup[i,h]==(i,i,0)
assert len(visits)==16 and set(visits.values())=={256}
print('4096 early sign words passed through both native tables, 16 profiles with 256 preimages each')
print('Four flat type/setting pairs checked against empty early word and mixed-block answer')
print('PASS')
