"""Freeze the new views into the last offline snapshot."""
from pathlib import Path
from fractions import Fraction as Q
import json,csv,math
src=Path('../../consistency/atlas/Consistency.html').read_text()
def patch(a,b):
    global src
    assert src.count(a)==1,a
    src=src.replace(a,b)
def rows(f):
    with open('../'+f+'.csv') as h:return list(csv.reader(h))[1:]
def floats(f):return [[float(Q(v)) for v in r]for r in rows(f)]
def log(v):
    x=Q(v)
    return math.log10(x.numerator)-math.log10(x.denominator)
h=rows('reversal/cells')
assert len(h)==1259
data=dict(cells=[[int(r),int(k),p,a[0]=='W']for r,k,p,a,_ in h],
 sign=floats('order/limits'),marks=floats('probes/radial'),graphs=rows('probes/graphs'),panel=rows('probes/panel'),
 exact=floats('spectra/fixture'),cost=[r[2] for r in floats('competitors/contacts')],
 budgets=[[log(v) for v in r]for r in rows('kernel/rates')])
extra='const data13='+json.dumps(data,separators=(',',':'))+';\n'+Path('extra.js').read_text()+'\n'
patch('Obelisk · One population','Obelisk · The lower crossing')
patch('12　·　ONE POPULATION　 /　67 – 74','13　·　THE LOWER CROSSING　 /　75 – 81')
patch("const labels=['Seventh slot'",extra+"const labels=['Sign bias','Angle gaps','Split packet','Order limit','Eleven controls','Fresh reference','Uniform error','Hidden radii','Seventh slot'")
patch('[depth12,reuse12','[bias13,gaps13,split13,order13,probes13,ref13,budget13,hidden13,depth12,reuse12')
patch('main.hidden=i>=68;ifr.hidden=i<68','main.hidden=i>=76;ifr.hidden=i<76')
patch('if(i>=68){ifr','if(i>=76){ifr')
patch('atob(old[i-68])','atob(old[i-76])')
patch('if(i===14)main','if(i===22)main')
patch('Reports 07–74','Reports 07–81')
patch('nav button:nth-child(-n+9){border-color:#7fcac0;font-weight:650}', 'nav button:nth-child(-n+8){border-color:#7fcac0;font-weight:650}')
Path('Realization.html').write_text(src)
print('79 offline views. Reports 75–81 use eight new tabs.')
