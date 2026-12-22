"""Compare identity, structural incidence and occurrence on the same observations."""
from pathlib import Path
import json, subprocess
root = Path(__file__).resolve().parent
if not __debug__: raise RuntimeError("Assertions required")
steps, checks = [], []
for n in (4,16):
    def pairing(x,y):
        return sum(((x>>i)&1)*((y>>(i^1))&1) for i in range(n.bit_length()-1)) % 2
    rows = [tuple(pairing(x,y) for y in range(n)) for x in range(n)]
    assert all(rows[x][x]==0 and sum(rows[x])==(n//2 if x else 0) for x in range(n))
    assert len(set(rows))==n
    # Intern entire bit tuples as dense integers in sorted order.
    codes = sorted(set(rows))
    worlds = [(x,flag) for flag in (0,1) for x in range(n)]
    obs = [codes.index(rows[x]) for x,_ in worlds]
    for key,targets,expected in [
        ('identity',[x for x,_ in worlds],'decoder'),
        ('incident',[int(any(rows[x])) for x,_ in worlds],'decoder'),
        ('event incident',[flag*int(any(rows[x])) for x,flag in worlds],'collision')]:
        steps.append(dict(op='finite',input=dict(records=obs,targets=targets)))
        checks.append((n,key,expected))
data=json.dumps(dict(steps=steps,outputs=list(range(len(steps)))))
(root/'profiles-input.json').write_text(data)
run=subprocess.run([str(root.parent/'obelisk-core/obelisk'),'run'],input=data,text=True,capture_output=True)
if run.returncode: raise RuntimeError((run.stdout+run.stderr)[:500])
report=json.loads(run.stdout)
assert len(report['results'])==len(checks)
for step,(n,key,expected),res in zip(steps,checks,report['results']):
    current=res['value']['current']
    assert expected in current
    if expected=='collision':
        i,j=current[expected]
        assert step['input']['records'][i]==step['input']['records'][j]
        assert step['input']['targets'][i]!=step['input']['targets'][j]
    print(n,key,expected,current.get('collision',''))
(root/'profiles-core.json').write_text(run.stdout)
print(report['sha256'])
