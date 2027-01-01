"""Bundle registered CAD tessellation, exact data and the prior viewer offline."""
from pathlib import Path
import json,base64
def encode(p):return base64.b64encode(Path(p).read_bytes()).decode()
def load(p):return json.loads(Path(p).read_text())
s=Path('atlas.html').read_text()
data=dict(reader=load("data/reader.json"),**load('data/routes.json'),rivals=load('data/bypass.json'),frame=load('cad/frame.json'))
three='/*\n'+Path('../21/vendor/three.LICENSE').read_text()+'*/\n'+Path('../21/vendor/three.min.js').read_text()
for k,v in [('THREE',three),('DATA',json.dumps(data,separators=(',',':'))),('MESH',Path('cad/mesh.json').read_text()),('STEP',encode('cad/Transit.step')),('PREV',encode('../21/atlas/index.html'))]:
    assert s.count('/*'+k+'*/')==1
    s=s.replace('/*'+k+'*/',v)
Path('atlas/index.html').write_text('\n'.join(x.rstrip()for x in s.split('\n')))
