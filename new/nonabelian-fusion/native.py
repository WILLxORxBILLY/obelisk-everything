from pathlib import Path
import json, os, subprocess, tempfile
binary=os.environ.get('OBELISK_LANG','obelisk-lang')
source=Path('Reference.obl')
def run(p):
    return subprocess.run([binary,'run',str(p)],capture_output=True)
r=run(source)
assert r.returncode==0,r.stderr
d=json.loads(r.stdout)['payload']['result']
assert d['all_satisfied'] and len(d['judgments'])==14
v=d['values']
assert v['minus']==1
from itertools import product
# Independent recurrence for the terminal vacuum multiplicity.
def legal(bits):
    vac,tau=1,0
    for bit in bits:
        if bit: vac,tau=tau,vac+tau
    return vac
assert list(zip(*v['triple']))==[s for s in product(range(2),repeat=3) if legal(s)]
assert d['judgments'][0]['evidence']['collision']==[3,4]
text=source.read_text().splitlines()
n=0
with tempfile.TemporaryDirectory() as td:
    p=Path(td)/source.name
    for i,line in enumerate(text):
        if not line.startswith(('prove ','refute ')): continue
        flip=('refute ' if line.startswith('prove ') else 'prove ')+line.split(' ',1)[1]
        p.write_text('\n'.join(text[:i]+[flip]+text[i+1:])+'\n')
        failed=run(p)
        assert failed.returncode!=0 and b'judgment' in (failed.stdout+failed.stderr).lower(),failed
        n+=1
assert n==14
assert Path('Reference.receipt.json').read_bytes()==r.stdout
print('Native: 14 judgments, 14 individual sign reversals refused. Receipt and fusion support agree.')
