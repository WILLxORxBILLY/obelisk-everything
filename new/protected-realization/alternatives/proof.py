"""Analytic score bounds and native Boolean checks. No circuits run."""
from pathlib import Path
from fractions import Fraction as Q
from math import isqrt
from itertools import product
from hashlib import sha256
import json,sys,subprocess
assert __debug__
reader=Path(sys.argv[1]).resolve()
assert sha256(Path('../hz256/plan.json').read_bytes()).hexdigest()=='b466a23291df3e305b7b2f13ca780b9cabbabc9d0bef186f3ae01e691a3c96ae'
d=json.loads(Path('../hz256/plan.json').read_text())
assert d['order']=='ZXXZXZZX' and d['shots_per_batch']==256 and d['total']==2048
assert (d['F_max'],d['G_max'])==(400,391)
for i,x in enumerate(d['inputs']):
    assert x['index']==i and x['basis']==d['order'][i]
    assert sha256((Path('../hz256')/x['source']).read_bytes()).hexdigest()==x['sha256']
source=Path('Events.obl')
r=subprocess.run([reader,'run',source],capture_output=True,check=True)
doc=json.loads(r.stdout)
p=doc['payload']
assert sha256(json.dumps(p,sort_keys=True,ensure_ascii=False,separators=(',',':')).encode()).hexdigest()==doc['sha256']
assert sha256(source.read_bytes()).hexdigest()==p['input']['source_sha256']
v=p['result']['values']
assert len(p['result']['judgments'])==5 and all(g['satisfied'] for g in p['result']['judgments'])
assert [(i&1,(i&1)^((i>>1)&1)) for i in range(16)]==list(zip(v['a'],v['odd']))
print('Native event masks and five judgments',doc['sha256'])
# h(k) = .5 + sqrt(2)*(256-2k)/1024 + sqrt(2*k*(256-k))/512.
D=10**24
def radical(n):
    t=isqrt(n*D*D)
    assert t*t<=n*D*D<(t+1)**2
    return Q(t,D),Q(t+1,D)
def interval(k):
    a,b=radical(2)
    c,e=radical(2*k*(256-k))
    m=Q(256-2*k,1024)
    return Q(1,2)+m*(a if m>=0 else b)+c/512,Q(1,2)+m*(b if m>=0 else a)+e/512
values=[interval(k) for k in range(257)]
lo,hi=values[51]
assert Q('0.995112009448969')<lo<hi<Q('0.995112009448970')
assert all(values[k][1]<lo for k in range(52,257))
assert values[50][0]>hi and Q(254,256)<lo
assert max(k for k,(l,u) in enumerate(values) if u>hi)==50
# Exact feasibility at the boundary. Integer identities, not observations.
assert 51+3*50+4*50==401
assert (51+205,50+206,2*25+2*103)==(256,)*3
assert 4*50+4*1==204
print('certified h(51) in (0.995112009448969, 0.995112009448970)')
print('Strictly exceeding this floor suffices for both count screens.')
print('All 257 possible event counts enclosed with rational endpoints. No shots.')
assert len(d['inputs'])==8
assert (d['protocol'],d['execution'],d['bit_order'])==('S4-256-v1','physical only, no fallback','c3c2c1c0')
# On Z only labels 0 and 3 have positive target weight.
def indistinguishable(extra):
    assert extra not in (0,3)
    def total(mask):
        return 205*v[mask][0]+50*v[mask][3]+v[mask][extra]
    return (205,50), 350+total('a'), 200+total('odd')
assert indistinguishable(2)==((205,50),400,201)
assert indistinguishable(1)==((205,50),401,201)
print('Identical overlaps can straddle F = 400 with G fixed at 201.')
