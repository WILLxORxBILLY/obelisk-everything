"""Offline atlas builder. Proof sources use exact rationals."""
import json,csv
from fractions import Fraction as Q
from pathlib import Path
src=Path('../../oneside/atlas/OneSide.html').read_text()
def patch(a,b):
 global src
 assert src.count(a)==1,a
 src=src.replace(a,b)
def rows(f,k=0):
 with open('../'+f+'.csv') as h:return [[float(Q(x))for x in r[k:]] for r in list(csv.reader(h))[1:]]
data=dict(piv=rows('relative/greedy'),cost=rows('relative/allocation'),cavity=rows('cavity/partners'),exchange=rows('exchange/contacts'),physical=rows('physical/controls',1),controls=rows('reduce/controls'),saving=rows('reduce/rates'),masks=[v for v in rows('transport/planes') if v[3]==16])
extra='const data19='+json.dumps(data,separators=(',',':'))+';\n'+Path('extra.js').read_text()+'\n'
patch('Obelisk · One-sided price bounds','Obelisk · The lower crossing')
patch('18　·　ONE-SIDED BOUNDS　 /　107 – 112','19　·　THE LOWER CROSSING　 /　113 – 118')
patch("const labels=['Contact curvature'",extra+"const labels=['Gram pivots','Partner budgets','Two-site exchange','Split charge','Compression','Retained records','Contact curvature'")
patch('[jets18,pay18','[pivot19,budget19,swap19,cost19,compress19,tag19,jets18,pay18')
patch('main.hidden=i>=108;ifr.hidden=i<108','main.hidden=i>=114;ifr.hidden=i<114')
patch('if(i>=108){ifr','if(i>=114){ifr')
patch('atob(old[i-108])','atob(old[i-114])')
patch('if(i===54)main','if(i===60)main')
patch('Reports 07–112','Reports 07–118')
Path('Partners.html').write_text(src)
print('117 offline views. Reports 113–118 at the front.')
