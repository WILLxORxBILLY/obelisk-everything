"""Build the offline report and check shared rank, gate and geometric data."""
from pathlib import Path
from fractions import Fraction as Q
import base64, json, os
os.chdir(Path(__file__).resolve().parent)
def enc(p):return base64.b64encode(p.read_bytes()).decode()
def load(p):return json.loads(Path(p+'.json').read_text())
a=Path('atlas')
D=load("atlas/envelope")
D["trace"]=load("trajectory")
D.update(curves=load("atlas/curves"),orbit=load("atlas/orbit"),native=load("native"),P=load("port"),Z=load("arithmetic"))
prior=load("../descent/atlas/levels")["design"]
assert prior["z"]==[r["z"] for r in D["orbit"]["designs"]] and prior["rank"]==[1,6,11,12]
D["hierarchy"]=prior["rank"]+[12]
for name,row in zip(('H1','H13'),D["native"]["totals"],strict=True):
    assert D["orbits"][name]["W"]==row["W"]
for cfg in D["orbits"].values():
    m={Q(k):Q(v) for k,v in cfg['mass'].items()}
    assert sum(m.values())==1 and sum(x*p for x,p in m.items())==Q(6,7)
    assert sum((1-x*x)*p for x,p in m.items())==Q(4,147)
    assert (1-Q(cfg["allC"][4]))/8==Q(cfg["W"])
for e,d in zip(D['P']['tail'],D['orbit']['designs'],strict=True):
    assert e['L']==d['row'] and e['design']==d['i']
p=D['profiles'][0]
D['h1']=[float(Q(x[0])) for x in (p['low'],D['actual'],p['high'],p['old'])]
assert len(D['curves'])==241
s=Path("template.html").read_text().replace('@bank@',json.dumps(D,separators=(',',':')).replace('<',r'\u003c')).replace('@prior@',enc(Path('../descent/atlas/Atlas.html')))
titles=['The common meridian and distinct orbits','The rotation and input support','The pivot overlap obstruction','Return ranks and scalar correlations','Literal entropy bounds','Five-dimensional orientation test','Conditional conversion tails','Rational precision controls']
for j,(x,title) in enumerate(zip(sorted(a.glob('??-*.svg')),titles,strict=True),1):
    t='@%d@'%j
    assert s.count(t)==1
    s=s.replace(t, '<figure><img alt="'+title+'" src="data:image/svg+xml;base64,'+enc(x)+'"></figure>')
(a/'Atlas.html').write_text(s)
