"""Append nine independent controls. Offline. Drawing precision only."""
from fractions import Fraction as Q
from pathlib import Path
import json,csv
src=Path('../../closure20/atlas/Closure.html').read_text()
def patch(a,b):
 global src
 assert src.count(a)==1,a
 src=src.replace(a,b)
def rows(f):
 with open('../'+f+'.csv') as h:return [[float(Q(x))for x in r] for r in list(csv.reader(h))[1:]]
data=dict(turn=rows('rotate/turns'),quotas=rows('cells/budget'),tol=rows('pack/margin'),curve=rows('moment/curve'),cut=rows('moment/cut'),rank=rows('dual/rank'),shell=rows('iid/ribbon'),harm=rows('iid/harmonics'),cone=rows('cone/columns'),levels=rows('stop/false'))
extra='const data21='+json.dumps(data,separators=(',',':'))+';\n'+Path('extra.js').read_text()+'\n'
patch('Obelisk · Contact and price','Obelisk · Cubic and inverse tests')
patch('20　·　CONTACT AND PRICE　 /　119 – 126','21　·　CUBIC AND INVERSE TESTS　 /　127 – 135')
patch("const labels=['Two endpoints'",extra+"const labels=['Packing','Rotated site','Group costs','Joint compression','Split cubic','Three dimensions','Quartic barrier','Inverse columns','26 shapes','Two endpoints'")
patch('[audit20,extend20','[pack21,rotate21,groups21,round21,split21,rank21,dual21,cone21,stop21,audit20,extend20')
patch('main.hidden=i>=122;ifr.hidden=i<122','main.hidden=i>=131;ifr.hidden=i<131')
patch('if(i>=122){ifr','if(i>=131){ifr')
patch('atob(old[i-122])','atob(old[i-131])')
patch('if(i===68)main','if(i===77)main')
patch('Reports 07–126','Reports 07–135')
Path('Cubic.html').write_text(src)
print('134 offline views. Reports 127–135 at the front.')
