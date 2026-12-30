"""Build with the preserved frame, action and global-certificate sources."""
from fractions import Fraction as F
from pathlib import Path
from itertools import combinations
import csv, json
if not __debug__:raise SystemExit('enable assertions')
old=Path('../../structure/atlas')
prev=(old/'Structure.html').read_text()
source=(old/'source.html.in').read_text()
def replace(a,b):
    global source
    assert source.count(a)==1,a
    source=source.replace(a,b)
def read(p):return list(csv.DictReader(open(p)))
def write(name,rows):
    with open(name+'.csv','w') as out:
        w=csv.DictWriter(out,fieldnames=rows[0],lineterminator='\n')
        w.writeheader();w.writerows(rows)
    return read(name+'.csv')
d=json.loads((old/'data.json').read_text())
rows=[]
for i in range(201):
    l=F(i,1000)
    v=(1+l)/(1+5*l);a=2/(1-l)
    x=(1-5*l*l)/(10*(1-l)*(1+3*l))
    y=(1+5*l)**3/(10*(1+3*l)*(1+2*l+5*l*l))
    z=1-x-y
    assert x-y*v+z*l==x-y*v**3+z*l**3==0 and x+y*v*v+z*l*l==F(1,5)
    G=(10*l*l-27*l+10)/50
    D=l*(1-5*l)*(20*l**3+176*l**2+519*l+170)/5000
    best=2*(1-l)*x
    cap=(F(1,2)+4*l)*(G-best)
    need=v*v*y;have=l*y+(1-l)*x
    assert (need>have)==(D>cap)==(G>best)==(0<i<200)
    rows.append(dict(l=l,a=a,v=v,x=x,y=y,z=z,G=G,F=best,D=D,cap=cap,need=need,have=have,
                     false_price=(F(47,50)-(G-best)*a*a)*F(25,1376)))
assert rows[0]["false_price"]==rows[-1]["false_price"]==F(47,2752)
d['triple']=write('gap',rows)
d['contacts']=read('../split/contacts.csv')
for n in ['ranks','clock','selectors']:d['new'+n]=read('../mark/'+n+'.csv')
rows=[]
for m in range(2,6):
    for j in range(m+1):
        r=[row for row in d['newclock'] if int(row['m'])==m and int(row['J'])==j]
        assert [row['law'] for row in r]==['a','b']
        out=dict(m=m,J=j)
        for field in ('mass_hit','lag1_return','lag2_return','exit_age1','exit_age2'):
            a,b=[F(row[field]) for row in r]
            out[field]=b-a
        assert out['lag1_return']==0
        rows.append(out)
    assert any(o['lag2_return'] and o['m']==m for o in rows)
d['changes']=write('returns',rows)
rows=[]
for name,pts in d['coords'].items():
    for i,j in combinations(range(len(pts)),2):
        dp=sum(x*y for x,y in zip(pts[i],pts[j]))
        dist=sum((x-y)**2 for x,y in zip(pts[i],pts[j]))
        rows.append(dict(law=name,i=i,j=j,dot=F(dp,2),distance2=F(dist,2),edge=int(dist==8)))
    assert sum(x['edge'] for x in rows if x['law']==name)==(40 if name=='W' else 80)
d['edges']=write('graph',rows)
rows=[]
for i in range(101):
    for j in range(i+1):
        t=F(i,100);s=F(j,100)
        u=((t+s)/2)**2;h=((t-s)/2)**2
        kind='base' if u<=F(249,1000) else 'midpoint' if 8*u/5-F(7,25)-4*h/5>=F(1,1000) else 'moment'
        rows.append(dict(t=t,s=s,method=kind,premium=h/1000,even=int(s*s>=F(961,3362))))
write('radial',rows)
replace('Obelisk · Incidence and action','Obelisk · Three planes and the support problem')
replace('02　·　STRUCTURAL ATLAS　 /　07 – 13','03　·　SUPPORT ATLAS　 /　14 – 19')
replace('One radius  ·  analytic W guarantee\',[[1/16,1/6,G','Independent radius  ·  sharp W interval\',[[7/172,1/6,B')
replace('10 – 13　/　PHASE','10 – 15　/　PHASE')
replace('The full 26-direction competition includes arbitrary radii.', 'Blue marks the sharp W interval when the radius is independent of orientation after trace weighting.')
replace('1+2*l+5*l)', '1+2*l+5*l*l)')
replace('Actual minimizers stay at W on some interval below 1/16 by infinitesimal rigidity.', 'Three sampled planes certify W down to 7/172 on every common shell. D ties at that endpoint.')
replace('No numerical width follows from that compactness argument. Neither this curve nor the reserve slider plots a candidate law.','The curve represents a test distribution. The slider is an input to a proven bound.')
replace("const labels=['Frames'",Path('panels.js').read_text()+"\nconst labels=['Three planes','Radii','Local rigidity','Selection','Frames'")
replace('[geometry,phases','[triple,mixed,localGraph,identification,geometry,phases')
replace('main.hidden=i>=5;ifr.hidden=i<5','main.hidden=i>=9;ifr.hidden=i<9')
replace('if(i>=5){ifr','if(i>=9){ifr')
replace('atob(old[i-5])','atob(old[i-9])')
replace('Reports 07–13','Reports 07–19')
payload=json.dumps(d,separators=(',',':'))
Path('data.json').write_text(payload+'\n')
archive=prev.split(',old=',1)[1].split(',el=id=>',1)[0]
assert len(json.loads(archive))==3
Path('Support.html').write_text(source.replace('__OLD__',archive).replace('__DATA__',payload))
print('PASS 201 exact triple rows, 18 clock contrasts, 165 graph pairs, 5151 inverse-radius examples')
print('PASS assembled 12 offline views with archived ledger and domain')
