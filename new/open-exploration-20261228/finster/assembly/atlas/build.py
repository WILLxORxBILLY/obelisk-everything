"""Build the offline comparison atlas from the verified ledgers."""
import csv,json
from fractions import Fraction as Q
from pathlib import Path
src=Path('../../population/atlas/Population.html').read_text()
def patch(a,b):
    global src
    assert src.count(a)==1,a
    src=src.replace(a,b)
def rows(f):
    with open('../'+f+'.csv') as h:return list(csv.reader(h))[1:]
def num(f):return [[float(Q(a))for a in r] for r in rows(f)]
data=dict(queries=rows('six/questions'),forms=rows('six/isolation'),edges=num('dual/edges'),bounds=num('global/budget'),barrier=rows('global/barrier'),exposure=num('bridge/exposure'))
from math import log10
def lg(x):
    q=Q(x)
    return log10(q.numerator)-log10(q.denominator)
data['rates']=[[lg(r[7]),lg(r[8]),lg(r[10])/2,lg(r[9])] for r in rows('panel/scale')]
extra='const data16='+json.dumps(data,separators=(',',':'))+';\n'+Path('extra.js').read_text()+'\n'
patch('Obelisk · Joint price and support','Obelisk · Reuse and assembly')
patch('15　·　JOINT PRICE AND SUPPORT　 /　89 – 94','16　·　REUSE AND ASSEMBLY　 /　95 – 100')
patch("const labels=['Marked test'",extra+"const labels=['Frame geometry','Local fits','Sector dual','Pivot barrier','Positive lifts','Six codes','Panel width','Marked test'")
patch('[door15,price15','[geom16,local16,dual16,pivot16,lift16,law16,cover16,door15,price15')
patch('main.hidden=i>=89;ifr.hidden=i<89','main.hidden=i>=96;ifr.hidden=i<96')
patch('if(i>=89){ifr','if(i>=96){ifr')
patch('atob(old[i-89])','atob(old[i-96])')
patch('if(i===35)main','if(i===42)main')
patch('Reports 07–94','Reports 07–100')
Path('Assembly.html').write_text(src)
print('99 views, Reports 95–100 at the front. No network required.')
