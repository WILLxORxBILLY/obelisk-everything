"""Join this report's ledgers to the previous offline atlas."""
from pathlib import Path
from fractions import Fraction as Q
import json,csv,math
src=Path('../../survivors/atlas/Survivors.html').read_text()
def patch(a,b):
    global src
    assert src.count(a)==1,a
    src=src.replace(a,b)
def rows(f):
    with open('../'+f+'.csv') as h:return list(csv.reader(h))[1:]
def num(f):return [[float(Q(a))for a in r] for r in rows(f)]
def boxes():
    for path,test,floor in rows('compression/cells'):
        q=[[0,1]for i in range(3)]
        for i,t in enumerate(path):
            k=[0,1,0,2,1,2][i%6]
            q[k][1-int(t)]=sum(q[k])/2
        yield [*sum(q,[]),test,float(Q(floor)),path]
data=dict(boxes=list(boxes()),prices=num('adversary/curve'),bud=num('compression/budget'),table=num('lift/phantom'),modes=[[int(r[0]),r[1],float(r[4])]for r in rows('adversary/modes')],
          assign=[[r[0]]+[float(Q(t))for t in r[1:]]for r in rows('correspondence/assignments')],bounds=num('door/bounds'))
extra='const data15='+json.dumps(data,separators=(',',':'))+';\n'+Path('extra.js').read_text()+'\n'
patch('Obelisk · Independent populations','Obelisk · Joint price and support')
patch('14　·　INDEPENDENT POPULATIONS　 /　82 – 88','15　·　JOINT PRICE AND SUPPORT　 /　89 – 94')
patch("const labels=['Joint gaps'",extra+"const labels=['Marked test','Joint price','Spectral cube','Realizability','Shared marks','One probe','Joint gaps'")
patch('[joint14,debt14','[door15,price15,cube15,lift15,shared15,one15,joint14,debt14')
patch('main.hidden=i>=83;ifr.hidden=i<83','main.hidden=i>=89;ifr.hidden=i<89')
patch('if(i>=83){ifr','if(i>=89){ifr')
patch('atob(old[i-83])','atob(old[i-89])')
patch('if(i===29)main','if(i===35)main')
patch('Reports 07–88','Reports 07–94')
patch('nav button:nth-child(-n+7){border-color:#7fcac0;font-weight:650}', 'nav button:nth-child(-n+6){border-color:#7fcac0;font-weight:650}')
Path('Population.html').write_text(src)
print('92 offline views. Six new panels on Reports 89–94.')
