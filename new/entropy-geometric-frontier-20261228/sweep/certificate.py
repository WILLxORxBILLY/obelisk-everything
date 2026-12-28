"""Replay both small tables and verify the projection from all 512 rank values."""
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
    ripple=check('Carry',Path(tmp))
    half=check('Half',Path(tmp))
    probe=check('Probe',Path(tmp))
def step(r,mixed):
    accum=0
    c=mixed
    for i in range(9):
        row=2*((r>>i)&1)+c
        accum |= ripple['outbit'][row]<<i
        c=ripple['outcarry'][row]
    return accum
assert all(step(r,m)==(r+m)%512 for r in range(512) for m in range(2))
def apply(r,t):
    for _ in range(t):
        r=step(r,1)
    return r
def bits(r):
    return r>>8,apply(r,128*17)>>8,apply(r,256*17)>>8,((r+256)%511 if r!=511 else 511)>>8
freq=Counter(bits(r) for r in range(512))
assert list(freq)==list(zip(*(half[x] for x in ('h','quarter','half','near'))))
print('Complete image (current, quarter, half, near) with multiplicities',list(freq.items()))
print('The carry table was composed on every 9-bit input with both controls. PASS')
def reads(i,a):
    return (int(i>=286),int(i==286),int(i==287),int(i==0),
            int((i,a)==(286,0)),int((i,a)==(286,1)),int((i,a)==(0,0)))
freq=Counter(reads(i,a) for i in range(294) for a in range(512))
assert list(freq)==list(zip(*(probe[x] for x in ('early','vzero','vone','f','exc','second','pad'))))
print("Terminal probe image of 150528 states",list(freq.values()),'PASS')
