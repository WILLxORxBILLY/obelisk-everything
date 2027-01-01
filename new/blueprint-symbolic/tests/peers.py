"""Execute the pinned Node scripts unchanged and compare every JSON value."""
import json,subprocess
from pathlib import Path
s=Path(__file__).resolve().parents[1]
def run(name,*params):
    buf=subprocess.check_output(['node',s/'pins'/(name+'.cjs'),*params],text=True).strip()
    values=[]
    while buf:
        v,n=json.JSONDecoder().raw_decode(buf);values.append(v);buf=buf[n:].strip()
    return values[0] if len(values)==1 else values
def chk(name,z):
    expected=json.loads((s/'pins'/(name+'-replay.json')).read_text())
    if z!=expected:
        print('unexpected',str(z)[:450],str(expected)[:450]);raise ValueError(name)
    print(name,'all returned values identical')
chk('algorithm-derived-controller',run('algorithm-derived-controller',s.parent/'blueprint-derive/generated/controller.tsv'))
chk('paired-hit',dict(admission=run('paired-hit-admission'),signedCount=run('paired-hit-signed-count')))
chk('fragment-equivalence',run('fragment-equivalence'))
chk('forward-backward-rank',dict(zip(['rank','defect'],run('forward-backward-rank'))))
