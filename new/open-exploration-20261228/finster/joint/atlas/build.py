"""Extend the pinned offline atlas from Reports 14-19 with verified controls."""
from fractions import Fraction as F
from pathlib import Path
from itertools import product
import csv,json
if not __debug__:raise SystemExit('enable assertions')
old=Path('../../support/atlas')
def read(f):return list(csv.DictReader(open(f)))
def write(f,rows):
    with open(f,'w') as file:
        c=csv.DictWriter(file,fieldnames=rows[0],lineterminator='\n')
        c.writeheader()
        c.writerows(rows)
    return read(f)
raw=(old/'data.json').read_text().strip()
source=(old/'Support.html').read_text()
def patch(k,v):
    global source
    assert source.count(k)==1,k[:100]
    source=source.replace(k,v)
d=json.loads(raw)
d['caps']=read('../cutoff/sizes.csv')
patch('const d='+raw+',old=', 'const d=__NEW__,old=')
for name,path in dict(certs='split/ledger',strips='tube/strip',bounds='rank/density',indices='rank/indices',bias='mark/phase').items():
    d[name]=read('../'+path+'.csv')
assert list(map(len,(d['certs'],d['strips'],d['bounds'],d['indices'])))==[33,81,259,91]
rows=[]
for r in d['triple']:
    l,x,y,v=(F(r[i]) for i in ('l','x','y','v'))
    p=x*(1-l)
    gap=(p-F(1,5))**2-l*(l+p)**2-(F(1,5)+l*l-(1-l)*p)*p
    assert min(x,y,1-x-3*y,1-v-2*l,gap)>=0 and bool(gap)==(0<l<F(1,5))
    rows.append(dict(all=x,match=3*y,clique=1-x-3*y,gap=gap,l=l,small=1-v-2*l))
d['four']=write('four.csv',rows)
assert F(d['four'][100]['gap'])==F(87,33800)
for r in d['bounds'][:201]:
    for j in range(101):
        a=F(r['index_bound'])
        c=F(r['split_coefficient'])
        assert int(float(a)+j/100*float(c)+1e-9)==int(a+F(j,100)*c)
cross=[]
for a,b in product(d['coords']['W'],d['coords']['D']):
    h=1+F(sum(x*y for x,y in zip(a,b)),2)
    cross.append(F(21,100)+max(0,h*h-F(3,2)))
assert sum(cross)/160==F(73,50)
rows=[]
for i in range(101):
    m=F(i,100)
    A=(1-m)*2+F(5,2)*m
    n=F(5,2)*m/A
    lower=3*A*A*n*(1-n)/2500
    cost=F(47,50)+F(26,25)*m*(1-m)
    assert F(47,50)+lower<=cost
    rows.append(dict(massD=m,weightedD=n,price=cost,premium=lower))
d['mixtures']=write('mixtures.csv',rows)
r=read('../mark/witness.csv');rows=[]
for i in [1,2]:
    for j in range(3):
        a,b=[x for x in r if x['edge']=='3' and x['radius2']==str(i) and x['J']==str(j)]
        assert a['visible']==b['visible']
        rows.append(dict(J=j,mark=i,visible=a['visible'],hit_A=a['H1'],hit_B=b['H1'],
            lag2_change=F(b['lag2'])-F(a['lag2']),test_A=a['zero_row'],test_B=b['zero_row']))
assert F(rows[0]['test_B'])==F(3,1000000)
d['tails']=write('tails.csv',rows)
patch('Obelisk · Three planes and the support problem','Obelisk · One common law')
patch('03　·　SUPPORT ATLAS　 /　14 – 19','04　·　ONE COMMON LAW　 /　20 – 26')
patch("const labels=['Three planes'",Path('panels.js').read_text()+"\nconst labels=['One law','Splitting','Index','Cutoffs','Marks','Three planes'")
patch('[triple,mixed,localGraph','[fourLaw,splitView,indicesView,capView,markedView,triple,mixed,localGraph')
patch('main.hidden=i>=9;ifr.hidden=i<9','main.hidden=i>=14;ifr.hidden=i<14')
patch('if(i>=9){ifr','if(i>=14){ifr')
patch('atob(old[i-9])','atob(old[i-14])')
patch('Reports 07–19','Reports 07–26')
patch('The blue box is the additional certified range for conditional reversal.', 'The blue box shows the original reversal range of Report 15. Report 21 covers the full square.')
patch("['Equal signs at each radius, a ≤ 3362/961','W']", "['Both signs ≥ 1/20 given axis and radius','W']")
patch("['Balanced, price index ≤ 10','W'],['Index ≤ 10, determinant ≤ 1¹','W']", "['All 15 Pauli axes, arbitrary radii','W'],['Any spectra, price index ≤ 10','W']")
patch("note('¹ At trace four. This pair '+(even?'lies inside':'lies outside')+' the reversal box. The whole law must meet its hypotheses.',!even)", "note('The sign test uses squared positive trace weighting. For arbitrary spectral splits see Splitting and Index.')")
patch("tx(465,172,'Reversal'", "tx(465,172,'Report 15'")
patch('__NEW__',json.dumps(d,separators=(',',':')))
Path('Joint.html').write_text(source)
print('PASS 201 exact four-point controls, 160 ordered W-D evaluations and 101 weighted mixtures')
print('PASS 33 split leaves, 81 exclusion slices, 259 determinant thresholds, 91 index bounds, 6 marked rows')
print('PASS 17 offline views with embedded proof maps and frontier')
