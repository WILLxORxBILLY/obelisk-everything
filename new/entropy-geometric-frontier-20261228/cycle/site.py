"""Assemble the offline cycle and actuator explorer."""
from pathlib import Path
from fractions import Fraction as Q
import base64, json, os
os.chdir(Path(__file__).resolve().parent)
def enc(p):return base64.b64encode(p.read_bytes()).decode()
def load(p):return json.loads(Path(p+'.json').read_text())
a=Path('atlas')
import runpy,contextlib,io
D=dict(c=load('cycles'),w=load('audit'),m=load('memory')['profiles'],l=load('actors'))
s=Path('winner.txt').read_text().strip()
assert s==D['c'][8]['bits']==D['w']['best']['bits']
star=runpy.run_path('memory.py')['star']
with contextlib.redirect_stdout(io.StringIO()):
    for r,profile in zip(D['l'],D['m'],strict=True):
        r["boundaries"]=[]
        assert star(s,r,r["boundaries"])==profile
assert len(D['l'])==6
template=Path("template.html").read_text().replace('@bank@',json.dumps(D,separators=(',',':')).replace('<',r'\u003c')).replace('@prior@',enc(Path('../gluing/atlas/Atlas.html')))
plates=sorted(a.glob('??-*.svg'))
assert len(plates)==8
for j,x in enumerate(plates,1):
    key='@%d@'%j
    assert template.count(key)==1
    template=template.replace(key,'<figure><img alt="Plate '+x.stem.replace('-',' • ')+'" src="data:image/svg+xml;base64,'+enc(x)+'"></figure>')
(a/'Atlas.html').write_text(template)
