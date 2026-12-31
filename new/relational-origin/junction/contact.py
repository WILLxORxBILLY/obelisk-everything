"""Audit actual line outputs, the type rejection and every two-step permission."""
from itertools import permutations
from pathlib import Path
import subprocess, os, json, tempfile

root=Path(__file__).resolve().parent
def call(src):
    return subprocess.run([os.environ['B'],'run',str(src)],capture_output=True,text=True)
r=call(root/'Contact.obl')
assert r.returncode==0
data=json.loads(r.stdout)['payload']['result']
v=data['values']
assert v['leftJoin']==v['rightJoin'] and v['leftJoin']['ends']==['p','r']
assert v['ask']==v['link']==v['still']==[1,0] and v['sense']==[1,1]
assert data['judgments'][-2]['evidence']['reason']=='permission_mismatch'
print('Outer',v['leftJoin']['ends'],'target',v['ask'],'incidence',v['link'],'profile read',v['sense'])
with tempfile.TemporaryDirectory() as tmp:
    f=Path(tmp)/'Control.obl'
    f.write_bytes((root/'GeneratedPort.obl.reject').read_bytes())
    r=call(f)
    assert r.returncode==2 and 'generated profiles are not boundary ports' in r.stderr
    print('Rejected implicit Profile to Port cast, exit 2')
    names='pqrst'
    lines=[''.join(x) for x in permutations(names,2)]
    src=(root/'Contact.obl').read_text().splitlines()[:4]
    src += [f'line {a}{b} = line({a},{b})' for a,b in lines]
    tests=[(x,y,x[1]==y[0] and x[0]!=y[1]) for x in lines for y in lines]
    src += [('prove' if yes else 'refute')+f' compose({x},{y})' for x,y,yes in tests]
    f.write_text('\n'.join(src)+'\n')
    r=call(f)
    assert r.returncode==0,r.stderr
    j=json.loads(r.stdout)['payload']['result']['judgments']
    assert len(j)==len(tests) and all(t['satisfied'] for t in j)
    print('5-port native permissions',len(j),'ordered pairs',sum(b for _,_,b in tests),'enabled')
