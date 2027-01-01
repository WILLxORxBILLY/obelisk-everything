"""Append eight independent controls. Offline. Drawing precision only."""
from fractions import Fraction as Q
from pathlib import Path
import json,csv
src=Path('../../partners/atlas/Partners.html').read_text()
def patch(a,b):
 global src
 assert src.count(a)==1,a
 src=src.replace(a,b)
def rows(f):
 with open('../'+f+'.csv') as h:return [[float(Q(x))for x in r] for r in list(csv.reader(h))[1:]]
data=dict(prices=rows('frames/balance'),hist=rows('extend/hist'),actual=rows('upper/actual'),dual=rows('upper/required'),ang=rows('lower/angles'),m=rows('native/joint'),h=rows('coherent/chart'),front=rows('complement/frontier'))
extra='const data20='+json.dumps(data,separators=(',',':'))+';\n'+Path('extra.js').read_text()+'\n'
patch('Obelisk · The lower crossing','Obelisk · Contact and price')
patch('19　·　THE LOWER CROSSING　 /　113 – 118','20　·　CONTACT AND PRICE　 /　119 – 126')
patch("const labels=['Gram pivots'",extra+"const labels=['Two endpoints','Grafted cells','Exterior repair','Cubic test','Profile fibers','Signed charts','Missing axes','Price balance','Gram pivots'")
patch('[pivot19,budget19','[audit20,extend20,top20,bottom20,labels20,chart20,selected20,frame20,pivot19,budget19')
patch('main.hidden=i>=114;ifr.hidden=i<114','main.hidden=i>=122;ifr.hidden=i<122')
patch('if(i>=114){ifr','if(i>=122){ifr')
patch('atob(old[i-114])','atob(old[i-122])')
patch('if(i===60)main','if(i===68)main')
patch('Reports 07–118','Reports 07–126')
Path('Closure.html').write_text(src)
print('125 offline views. Reports 119–126 at the front.')
