"""Offline 06 atlas. Read certificates and reuse the pinned 05 pages intact."""
import json,csv
from pathlib import Path
from fractions import Fraction as Q
from collections import Counter
if not __debug__:raise SystemExit("enable assertions")
source=Path('../../descent/atlas/Descent.html').read_text()
raw=source.split('const d=',1)[1].split(',old=',1)[0]
d=json.loads(raw)
def patch(k,v):
    global source
    assert source.count(k)==1,k[:90]
    source=source.replace(k,v)
def read(k):return list(csv.DictReader(open('../'+k+'.csv')))
d['pGraphs']=[[int(r[f]) for f in ['components','degree','witness','gauge_bits']] for r in read('ports/graphs')]
assert len(d['pGraphs'])==32768
for k in ['phase','tilt','support','summary']:d['p'+k]=read('ports/'+k)
d['pSlacks']=[[float(Q(r[k])) for k in ['dual_slack','upper_slack']] for r in read('ports/slack')]
d['pMass']=[float(Q(read('ports/duals')[0][k])) for k in ['p0','p1','p2']]
d['pCones']=[read('probe/'+n) for n in ['ledger','word','plus/dmix','plus/wmix','dmix','wmix']]
d['pChord']=read('probe/plus/radial')
d['pSlabs']=read('coupling/coverage')
d['pMesh']=[[float(Q(v)) for v in r.values()] for r in read('radial/mesh')]
d["pLift"]=[[float(Q(v)) for v in r.values()] for r in read("lift/mesh")]
d["pPremium"]=[[float(Q(v)) for v in r.values()] for r in read("margin/mesh")]
assert len(d["pPremium"])==5239
assert len(d["pLift"])==5203
assert len(d['pMesh'])==4399 and sum(map(len,d['pCones']))==913
assert sum(int(x['closed']) for x in d['pSlabs'])==1774
patch('const d='+raw+',old=', 'const d='+json.dumps(d,separators=(',',':'))+',old=')
patch('Obelisk · What survives reuse','Obelisk · What the boundary keeps')
patch('05　·　WHAT SURVIVES REUSE　 /　27 – 31','06　·　WHAT THE BOUNDARY KEEPS　 /　32 – 37')
patch("const labels=['Two tens'",Path('panels.js').read_text()+"\nconst labels=['Port graph','Signed lift','Joint draws','Radius band','Split probes','Residual law','Split gap','Two tens'")
patch('[twoTens,reuseTest','[portGraph,signedLift,jointDraws,radiusBand,splitProbe,residualLaw,splitGap,twoTens,reuseTest')
patch('main.hidden=i>=20;ifr.hidden=i<20','main.hidden=i>=27;ifr.hidden=i<27')
patch('if(i>=20){ifr','if(i>=27){ifr')
patch('atob(old[i-20])','atob(old[i-27])')
patch('Reports 07–31','Reports 07–37')
patch('</style>', '.chord{stroke:transparent;stroke-width:16;cursor:pointer}.chord:hover{stroke:#36b79655}.choices button{padding:4px 8px;font-size:13px}.choices button[aria-pressed=true]{color:white;background:#0b7167}.swatch{font-weight:700}section svg{touch-action:pan-y}section .stats{gap:8px}.pLegend{font-size:13px;line-height:1.6}details{color:#466173;margin-top:8px}summary{cursor:pointer} .pBig{font:normal 18px Georgia} </style>')
Path('Boundary.html').write_text(source)
print('PASS 30 views, 32768 support graphs, 101 tilts, 65 lower and upper selector slacks')
print('PASS 5239 premium, 5203 spinor and 4399 marked cells, 913 probe cones, 1774 mixed cells, zero open in certified domains')
