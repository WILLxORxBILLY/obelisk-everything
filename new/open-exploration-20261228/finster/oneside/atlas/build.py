"""Offline atlas builder. Proof sources use exact rationals."""
import json,csv
from fractions import Fraction as Q
from pathlib import Path
src=Path('../../matching/atlas/Matching.html').read_text()
def patch(a,b):
 global src
 assert src.count(a)==1,a
 src=src.replace(a,b)
def rows(f,k=0):
 with open('../'+f+'.csv') as h:return [[float(Q(x))for x in r[k:]] for r in list(csv.reader(h))[1:]]
data=dict(nodes=rows('jets/nodes',2),repair=rows('minorant/repair'),turn=rows('replace/turns'),motion=rows('determinant/replacement',1),caps=rows('caps/contacts',1),ang=rows('modes/angular'))
extra='const data18='+json.dumps(data,separators=(',',':'))+';\n'+Path('extra.js').read_text()+'\n'
patch('Obelisk · A common population','Obelisk · One-sided price bounds')
patch('17　·　ONE POPULATION　 /　101 – 106','18　·　ONE-SIDED BOUNDS　 /　107 – 112')
patch("const labels=['Odd cuts'",extra+"const labels=['Contact curvature','Matching error','Common lift','Replacement','Cap obstruction','Negative modes','Odd cuts'")
patch('[wires17,readings17','[jets18,pay18,turn18,move18,cap18,rank18,wires17,readings17')
patch('main.hidden=i>=102;ifr.hidden=i<102','main.hidden=i>=108;ifr.hidden=i<108')
patch('if(i>=102){ifr','if(i>=108){ifr')
patch('atob(old[i-102])','atob(old[i-108])')
patch('if(i===48)main','if(i===54)main')
patch('Reports 07–106','Reports 07–112')
Path('OneSide.html').write_text(src)
print('111 offline views. Reports 107–112 at the front.')
