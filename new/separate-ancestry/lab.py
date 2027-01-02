import json
from pathlib import Path
def load(n):
 return json.loads(Path(n+'.json').read_text())
D=dict(rows=load('data/audit')['rows'],fork=load('data/fork'),routes=load('data/routes'),
       states=load('data/carrier')['sample']['states'],edges=load('../intrinsic-order/data/tree')['Full']['events'])
Path('Lab.html').write_text(Path('lab.template').read_text().replace('@@DATA@@',json.dumps(D,separators=(',',':'))))
