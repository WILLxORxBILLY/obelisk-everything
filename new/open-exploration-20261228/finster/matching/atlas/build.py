"""Rebuild the single-file offline atlas."""
import csv,json
from fractions import Fraction as Q
from pathlib import Path
src=Path('../../assembly/atlas/Assembly.html').read_text()
def patch(a,b):
    global src
    assert src.count(a)==1,a
    src=src.replace(a,b)
def rows(f):
    with open('../'+f+'.csv') as h:return list(csv.reader(h))[1:]
def num(f):return [[float(Q(a))for a in r] for r in rows(f)]
data=dict(wires=num('bank/frontier'),readings=[list(map(int,x[:5])) for x in rows('probes/deletions')],circle=num('harmonic/modes'),inv=num('inverse/spectra'),power=num('cone/slices'),inc=num('graph/incidence'),wood=num('graph/forest'))
extra='const data17='+json.dumps(data,separators=(',',':'))+';\n'+Path('extra.js').read_text()+'\n'
patch('Obelisk · Reuse and assembly','Obelisk · A common population')
patch('16　·　REUSE AND ASSEMBLY　 /　95 – 100','17　·　ONE POPULATION　 /　101 – 106')
patch("const labels=['Frame geometry'",extra+"const labels=['Odd cuts','Price records','Matching law','Graph limits','Exact dual','Curvature','Frame geometry'")
patch('[geom16,local16','[wires17,readings17,inverse17,graph17,dual17,modes17,geom16,local16')
patch('main.hidden=i>=96;ifr.hidden=i<96','main.hidden=i>=102;ifr.hidden=i<102')
patch('if(i>=96){ifr','if(i>=102){ifr')
patch('atob(old[i-96])','atob(old[i-102])')
patch('if(i===42)main','if(i===48)main')
patch('Reports 07–100','Reports 07–106')
Path('Matching.html').write_text(src)
print('105 offline views. Reports 101–106 at the front.')
