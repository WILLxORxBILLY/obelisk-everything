"""Use the evaluator built in native/replay.py. No changes to any proof."""
import sys, subprocess, json, hashlib, tempfile
from pathlib import Path
folder=Path(__file__).resolve().parent
binary=Path(sys.argv[1]).resolve()/'target/debug/obelisk-lang'
source=folder/'Third.obl'
if not __debug__: raise SystemExit("Use assertions")
def run(file,expected):
    result=subprocess.run([binary,'run',file],capture_output=True)
    assert result.returncode==expected
    data=json.loads(result.stdout)['payload']
    assert data['input']['source_sha256']==hashlib.sha256(file.read_bytes()).hexdigest()
    return data['result']
print('Third.obl',hashlib.sha256(source.read_bytes()).hexdigest())
record=run(source,0)
assert record['all_satisfied']
q=record['values']
for i in range(4):
    x=q[f'q{i}']
    print('q',i,x)
    assert len(set(zip(*(q[f'q{j}'] for j in range(i+1)))))==[2,4,4,8][i]
lines=source.read_text().splitlines()
n=0
with tempfile.TemporaryDirectory(dir=sys.argv[1]) as tmp:
    for i,line in enumerate(lines):
        if not line.startswith(('prove ','refute ')):continue
        copy=lines[:]
        copy[i]=('prove' if line.startswith('refute') else 'refute')+' '+line.split(' ',1)[1]
        f=Path(tmp)/'Reversed.obl'
        f.write_text('\n'.join(copy)+'\n')
        verdict=run(f,2)['judgments']
        assert [i['index'] for i in verdict if not i['satisfied']]==[n]
        n+=1
assert n==9==len(record['judgments'])
print('9 original judgments accepted, 9 single reversals rejected at the expected index')

# Check the additional third-turn fixture using the native replay's imports.
import re, os
work=Path(sys.argv[1]).resolve()
env=dict(os.environ, LEAN_PATH=str(work/'tree'))
raw=work/'ThirdRaw.lean'
p=subprocess.run([binary,'certify',source,raw],cwd=work,env=env,capture_output=True)
assert p.returncode==2 and b"unknown module prefix 'StandardComplexity'" in p.stderr
print('Raw certify exit 2, missing StandardComplexity')
assert raw.read_text().count("import StandardComplexity\n")==1
adapted=work/'ThirdChecked.lean'
adapted.write_text(raw.read_text().replace("import StandardComplexity\n",""))
for path in [raw,adapted]:
    print(path.name,hashlib.sha256(path.read_bytes()).hexdigest())
assert not re.search(r"\b(sorry|admit|axiom|native_decide)\b",adapted.read_text())
command=['lean','-j1','-DwarningAsError=true','-DmaxRecDepth=100000','-DmaxHeartbeats=4000000',adapted]
p=subprocess.run(command,cwd=work,env=env,capture_output=True,text=True)
print(p.stdout,end='')
assert p.returncode==0, p.stderr
assert p.stdout.count('.j_')==n
for line in p.stdout.splitlines():
    assert 'does not depend on any axioms' in line or ('depends on axioms: [' in line and
        set(line.split('[',1)[1].rstrip(']').split(', ')) <= {'Classical.choice','propext','Quot.sound'})
print('All nine third-turn claims checked after removal of the unused import')
