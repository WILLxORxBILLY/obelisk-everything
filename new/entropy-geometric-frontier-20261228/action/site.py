"""Assemble the offline cycle and actuator explorer."""
from pathlib import Path
from fractions import Fraction as Q
import base64, json, os
os.chdir(Path(__file__).resolve().parent)
def enc(p):return base64.b64encode(p.read_bytes()).decode()
def load(p):return json.loads(Path(p+'.json').read_text())
a=Path('atlas')
D=dict(d=load("dynamics"),e=load("equilibrium"),m=load("menus"))
template=Path("template.html").read_text().replace('@bank@',json.dumps(D,separators=(',',':')).replace('<',r'\u003c')).replace('@prior@',enc(Path('../prepare/atlas/Atlas.html')))
plates=sorted(a.glob('??-*.svg'))
assert len(plates)==8
for j,x in enumerate(plates,1):
    key='@%d@'%j
    assert template.count(key)==1
    template=template.replace(key,'<figure><img alt="Plate '+x.stem.replace('-',' • ')+'" src="data:image/svg+xml;base64,'+enc(x)+'"></figure>')
(a/'Atlas.html').write_text(template)
