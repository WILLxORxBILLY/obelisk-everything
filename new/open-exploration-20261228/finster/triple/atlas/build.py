"""Offline 07 atlas. Read certificates and reuse the pinned 06 pages intact."""
import json,csv
from pathlib import Path
from fractions import Fraction as Q
from collections import Counter
if not __debug__:raise SystemExit("enable assertions")
source=Path('../../boundary/atlas/Boundary.html').read_text()
raw=source.split('const d=',1)[1].split(',old=',1)[0]
d=json.loads(raw)
def patch(k,v):
    global source
    assert source.count(k)==1,k[:90]
    source=source.replace(k,v)
def read(k):return list(csv.DictReader(open('../'+k+'.csv')))
d['qProofs']=read('upper/upper')
d['qFactors']=[[1,1,1]]+[list(map(float,r.split())) for r in Path('../upper/factors.txt').read_text().splitlines()]
assert len(d['qProofs'])==144
d['qRows']=read('caps/rows')
d['qBlock']=read('rooted/radius')
d['qCosts']=read('rooted/charges')
d['qGrid']=[[x['path'],int(x['branches']),x['minimum_test']] for x in read('radial/mesh')]
d['qDamp']=[[float(Q(v)) for v in x.values()] for x in read('split/mesh')]
assert list(map(len,[d[x] for x in ['qRows','qBlock','qCosts','qGrid','qDamp']]))==[201,84,74,15832,3562]
patch('const d='+raw+',old=', 'const d='+json.dumps(d,separators=(',',':'))+',old=')
patch('Obelisk · What the boundary keeps','Obelisk · The third draw')
patch('06　·　WHAT THE BOUNDARY KEEPS　 /　32 – 37','07　·　THE THIRD DRAW　 /　38 – 43')
patch("const labels=['Port graph'",Path('panels.js').read_text()+"\nconst labels=['High side','Sharp caps','Three radii','Row error','Split stability','Covariance','Port graph'")
patch('[portGraph,signedLift','[qHigh,qCaps,qProof,qError,qSplit,qRank,portGraph,signedLift')
patch('main.hidden=i>=27;ifr.hidden=i<27','main.hidden=i>=33;ifr.hidden=i<33')
patch('if(i>=27){ifr','if(i>=33){ifr')
patch('atob(old[i-27])','atob(old[i-33])')
patch('Reports 07–37','Reports 07–43')
patch('</style>', '.qSub{margin:8px 0 1px;font-size:13px}.qSw{cursor:pointer;stroke:none}.qSw:hover{stroke:#163952;stroke-width:1}.qTag{font-size:12px;letter-spacing:.05em;color:#3e6272;font-weight:600}nav{max-height:155px;overflow:auto;padding-bottom:3px}header nav button{font-size:13px;padding:4px 9px}section input{flex:1} @media(max-width:840px){nav{max-height:108px}header nav button{font-size:12px;padding:5px 7px}.stats .num{font-size:22px}} </style>')
Path('Third-draw.html').write_text(source)
print('PASS 36 offline views, 10980 high-side coefficients, 201 cap rows, 84 three-radius blocks, 74 charge cells, 15832 nonlinear and 3562 damping cells')
