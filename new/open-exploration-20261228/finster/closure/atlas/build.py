"""Append report 10, rebuilding coverage from both rational ledgers."""
from pathlib import Path
import csv,json
if not __debug__:raise RuntimeError('enable assertions')
src=Path('../../hinge/atlas/Hinge.html').read_text()
def patch(a,b):
    global src
    assert src.count(a)==1,a
    src=src.replace(a,b)
counts=[[0]*94 for i in range(70)]
rows=list(csv.DictReader(open('../support/coverage.csv')))
assert len(rows)==4165 and sum(int(r['leaves']) for r in rows)==16056
for r in rows:
    i,j=int(r['i']),int(r['j'])
    h=int(r['leaves'])
    if r['test']=='low':
        counts[j][i]=counts[i][j]=h
    else:
        assert r['test']=='mixed'
        counts[i][70+j]=h
assert all(min(r)>=3 and max(r)<=7 for r in counts)
data=dict(counts=counts,marks=list(csv.DictReader(open('../support/marks.csv'))))
data['samples']=[list(map(int,line.split()[-2:])) for line in Path('../sharp/replay.log').read_text().splitlines()[:-1]]
assert len(data['samples'])==9 and all(b-a==1 for a,b in data['samples'])
panels='const ledger10='+json.dumps(data,separators=(',',':'))+';\n'+Path('closure.js').read_text()
patch('Obelisk · At the hinge','Obelisk · Forced contacts')
patch('09　·　AT THE HINGE　 /　50 – 55','10　·　FORCED CONTACTS　 /　56 – 60')
patch("const labels=['Two fixtures'",panels+"\nconst labels=['Sharp cost','Forced graph','Mixed band 10','Determinant','Moving edges','Two fixtures'")
patch('[qPay9,qStrip9','[qSharp10,qGraph10,qBand10,qSupport10,qMove10,qPay9,qStrip9')
patch('main.hidden=i>=47;ifr.hidden=i<47','main.hidden=i>=52;ifr.hidden=i<52')
patch('if(i>=47){ifr','if(i>=52){ifr')
patch('atob(old[i-47])','atob(old[i-52])')
patch('Reports 07–55','Reports 07–60')
Path('Closure.html').write_text(src)
print('55 offline views, 4165 certified boxes, 16056 accepted leaves and 70 marks loaded')
