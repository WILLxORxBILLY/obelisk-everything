from pathlib import Path
import csv, json, itertools
from fractions import Fraction as Q
assert __debug__
def read(f):return list(csv.DictReader(open('../'+f+'.csv')))
b=[[int(x) for x in row.values()][1:7] for row in read('../frontier24/lower/vertices')]
e=[[int(x[k]) for k in ('left','right','mode','accepted')] for x in read('global/roots')]
for row in open('../global/last.csv'):
    x=row.split()
    e.append([int(x[1]),int(x[2]),122,int(x[8])])
assert len(b)==734 and len(e)==5671 and sum(x[3] for x in e)==7860721
def get(f,n):return [[float(Q(x[k])) for k in n.split()] for x in read(f)]
D=dict(b=b,e=e,paths=get('birth/paths','power curvature gamma'),coins=get('quantized/examples','h offset excess prediction'),
       bias=get('harmonic/bias','d bias L_lower prior150_lower L_actual'),
       cube=list(itertools.product([1,-1],repeat=5)),axes=list(itertools.combinations(range(5),3)))
assert len(D['bias'])==1890
D["frame"]=[list(map(int,x[1:])) for x in list(csv.reader(open("../transport.csv")))[1:]]
import re,ast
D["state"]=[ast.literal_eval(re.search(r"\[.*\]",x).group()) for x in Path("../compose.log").read_text().splitlines()[:16]]
D["branches"]=get("birth/paths","power delta S T")[:12]
s=Path('template.html').read_text()
for key,subst in [('/*DATA*/',json.dumps(D,separators=(',',':'))),('TABSHERE',Path('tabs.js').read_text()),('BODYHERE',Path('body.js').read_text())]:
    assert s.count(key)==1
    s=s.replace(key,subst)
Path('Selection.html').write_text(s)
