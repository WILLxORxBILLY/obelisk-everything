"""One external specification from historical Rust turns. No simulated output used as an input."""
import json
import numpy as np
from pathlib import Path
def read(name):return json.loads(Path(name+'.json').read_text())
native=read('native')['turns']
field={(w['op'],w['x'],w['y']):w['answer'] for w in read('field')}
net=read('net')
coast=read('coast')
checks=0
for x,y,t,updated,returned in native.values():
    n=field['AND',x,y]
    assert n==x*y and field['XOR',n,t]==updated and field['XOR',n,updated]==returned==t
    rows=[v for v in coast['runs'] if v['inp']==[x,y,t]]
    assert len(rows)==3
    for row in rows:
        assert row['answers']==[[n,None,None],[n,updated,None],[n,updated,returned]]
        checks+=1
    r=net['cases'][0]['trace'][net['rows'].index([x,y,t])]
    for time in [720,902,1080,1300]:
        q=np.array(r[time//2]).reshape(3,2)
        assert q.argmax(axis=1).tolist()==[n,updated,returned] and q.max(axis=1).min()>2.4
        checks+=1
assert checks==56
print('PASS: 8 Rust triples, field truth table, 24 autonomous outcomes, 32 cyclic snapshots')
