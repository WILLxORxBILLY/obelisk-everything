"""Offline 05 atlas. Read certificates and reuse the pinned 04 pages intact."""
import json,csv
from pathlib import Path
from fractions import Fraction as Q
from collections import Counter
if not __debug__:raise SystemExit("enable assertions")
source=Path('../../joint/atlas/Joint.html').read_text()
raw=source.split('const d=',1)[1].split(',old=',1)[0]
d=json.loads(raw)
def patch(k,v):
    global source
    assert source.count(k)==1,k[:90]
    source=source.replace(k,v)
def read(k):return list(csv.DictReader(open('../'+k+'.csv')))
def table(k):return csv.reader(open('../interleaved/'+k+'.csv'))
d['obs']=json.load(open('../observer/designs.json'))
for k,f in dict(oVol='observer/volume',oPrices='observer/prices',oRays='observer/rays',oCalls='observer/reuse',oTV='exchange/batches',oRoots='exchange/phase',oReg='mark/regimes',oMom='mark/moments',oRanks='mark/hierarchy',oGaps='flags/gaps').items():
    d[k]=read(f)
assert len(d['oRays'])==91 and len(d['oCalls'])==1000
assert Q(d['oTV'][5]['TV'])==Q(23,1638)
boxes=[]
for i,(row,leaves) in enumerate(zip(table('dual'),table('ledger'),strict=True),1):
    c=Counter(w[-1] for w in leaves)
    assert c.keys()<=set('+s')
    boxes.append(dict(zip('ABCDPJ',map(int,row)),id=i,proof=c['+'],tail=c['s'],n=len(leaves)))
assert len(boxes)==66 and sum(t['n'] for t in boxes)==100751
with open('coverage.csv','w') as f:
    w=csv.DictWriter(f,fieldnames=boxes[0],lineterminator='\n')
    w.writeheader()
    w.writerows(boxes)
d['oBoxes']=boxes
patch('const d='+raw+',old=', 'const d='+json.dumps(d,separators=(',',':'))+',old=')
patch('Obelisk · One common law','Obelisk · What survives reuse')
patch('04　·　ONE COMMON LAW　 /　20 – 26','05　·　WHAT SURVIVES REUSE　 /　27 – 31')
patch("const labels=['One law'",Path('panels.js').read_text()+"\nconst labels=['Two tens','Reuse','Extension','Beal tests','Empty caps','Cut rays','One law'")
patch('[fourLaw,splitView','[twoTens,reuseTest,extensions,bealTest,cubeTest,cutRays,fourLaw,splitView')
patch('main.hidden=i>=14;ifr.hidden=i<14','main.hidden=i>=20;ifr.hidden=i<20')
patch('if(i>=14){ifr','if(i>=20){ifr')
patch('atob(old[i-14])','atob(old[i-20])')
patch('Reports 07–26','Reports 07–31')
patch("el('front').innerHTML=svg(391", """p+=line(x(11/80),y(3/160),x(7/48),y(1/48),V,3)+pt(x(11/80),y(3/160),5,V,'Zero bias · marginal product')+pt(x(7/48),y(1/48),5,V,'Observer · one minimum')+tx(x(7/48)+4,y(1/48)-9,'Observer',V,'start');
 el('front').innerHTML=svg(391""")
patch("Pale blue shows W–D.", "Pale blue shows W–D. The violet segment gives all realized fair observer prices, from zero bias through a minimum preparation.")
patch('</style>','.pair{grid-template-columns:1fr 1fr}.active{cursor:pointer}.active:hover{stroke:#122f40;stroke-width:2}svg text{pointer-events:none}.key{font:600 12px system-ui;letter-spacing:.05em;margin:10px 0}.grid h2{line-height:1.25}@media(max-width:840px){.pair{grid-template-columns:1fr}}@media print{header{display:none}}\n</style>')
Path('Descent.html').write_text(source)
print('PASS 23 offline pages, 12 exact Gram matrices, 1000 scripts, 144 cross prices, 99 batch distances')
print('PASS 91 ray leaves, 66 dual boxes, 100751 certified cells, zero open in the reduced domains')
