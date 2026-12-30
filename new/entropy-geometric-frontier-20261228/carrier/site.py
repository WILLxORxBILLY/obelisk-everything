"""Compose the atlas offline, verifying all shared observation and controller fixtures."""
from pathlib import Path
from fractions import Fraction as Q
import base64, json, os
os.chdir(Path(__file__).resolve().parent)
def enc(p):return base64.b64encode(p.read_bytes()).decode()
def load(p):return json.loads(Path(p+'.json').read_text())
a=Path('atlas')
D=load("atlas/source")
D["path"]=load("atlas/path")
D["cap"]=load("capacity")
D["wait"]=load("waiting")
D["tilts"]=[str(x['m']) for x in load('../signed/atlas/information')['witness']]
for k,row in D['cap'].items():
    b=D['data'][k]
    assert row['orientedTV']==str(b['TV'])
    assert Q(row['F'][1])-Q(row['C'][1])==2*Q(b['TV'])
    assert sorted([Q(r['m']) for r in row['bins'] if abs(Q(r['m']))<1])==list(map(Q,b['free']))
    if k!='original':
        assert 1-4*Q(D['U'])*(Q(D['d'])**2+Q(b['W']))==Q(row['G'][2])
    for n in range(17):
        c=f=g=0
        for r in row['bins']:
            w,m=map(Q,[r['mass'],r['m']])
            if abs(m)==1:c+=w*m;f+=w*m;g+=w
            else:
                t=next(i for i in D['blocks'] if Q(i['m'])==m)['turns'][n]
                c+=w*Q(t['coherent']);f+=w*Q(t['read']);g+=w*(2*m*m-1)**n
        assert (c,f,g)==tuple(Q(row[k][n]) for k in 'CFG')
native=load("native")
routes=native['rows']+native['readout']
for r in routes:
    assert [z['weights'] for z in r['mixed'].values()]==D['data']['H'+str(r['H'])]['mixed']
    losses=[0,0,0,0]
    for z in r['mixed'].values():
        a1,a2=z['weights']
        w=Q(a1+a2,r['mass']); m=Q(a1-a2,a1+a2); u=1-m*m
        v=Q(2*sum(z['pairs'].values()),a1+a2)
        losses[1]+=w*m*m*v/(1-v)
        losses[2]+=w*(u-2*v)**2/u
        losses[3]+=w*u
    assert losses[3]==Q(D["U"])
    if 'flag_loss' in r:assert [Q(r['flag_loss']),Q(r['sign_loss'])]==losses[1:3]
    assert Q(r["mse"])==4*(losses[3]-Q(r['pivot']))
    r['loss']=list(map(str,losses))
    r['residual']=[str(-b*(64-3*(2*Q(D["t"])-b))) for b in losses]
D['trace']=load('atlas/traces')
for r,z in zip(routes,D['trace']['traces'],strict=True):
    assert (r['H'],r['mode'])==(z['H'],z['mode'])
    moves=0
    for u,c in enumerate(z['actions']):
        k=(ord(c)-65)%5
        v=u^(D['trace']['xor'][k]*2+int(k>0))
        assert z['actions'][v]==c
        moves+=int(u!=v)
    assert moves==2*r['pairs']
D['routes']=routes
(a/'routes.json').write_text(json.dumps(routes,indent=2)+'\n')
s=Path('template.html').read_text()
s=s.replace('@prior@',enc(Path('../signed/atlas/Atlas.html')))
s=s.replace('@bank@',json.dumps(D,separators=(',',':')).replace('<',r'\u003c'))
for j,x in enumerate(sorted(a.glob('??-*.svg')),1):
    assert s.count('@%d@'%j)==1
    alt=['Cone chart','Closure and recurrence','Rotation','Dispatch controls','Reversible resources','Phase shares','Rational tail controls','Full path errors'][j-1]
    s=s.replace('@%d@'%j,'<figure><img alt="'+alt+'" src="data:image/svg+xml;base64,'+enc(x)+'"></figure>')
assert j==8
(a/'Atlas.html').write_text(s)
