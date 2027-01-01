"""Bundle registered CAD tessellation, exact data and the prior viewer offline."""
from pathlib import Path
import json,base64
def encode(p):return base64.b64encode(Path(p).read_bytes()).decode()
def load(p):return json.loads(Path(p).read_text())
s=Path('atlas.html').read_text()
data=dict(repair=load('data/repair.json'),resident=load('data/resident.json'),**load('data/experiment.json'),frame=load('cad/frame.json'),joint=load('data/joint.json'))
three='/*\n'+Path('vendor/three.LICENSE').read_text()+'*/\n'+Path('vendor/three.min.js').read_text()
for k,v in [('THREE',three),('DATA',json.dumps(data,separators=(',',':'))),('MESH',Path('cad/mesh.json').read_text()),('STEP',encode('cad/Stock.step')),('PREV',encode('../20/atlas/index.html'))]:
    assert s.count('/*'+k+'*/')==1
    s=s.replace('/*'+k+'*/',v)
Path('atlas/index.html').write_text('\n'.join(x.rstrip()for x in s.split('\n')))
