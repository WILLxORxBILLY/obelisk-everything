"""Exact polynomial identities only. No simulator, sampling, data or network."""
from pathlib import Path
from hashlib import sha256
from itertools import product
import json, sys, subprocess
assert __debug__
plan=Path('../hz256/plan.json')
assert sha256(plan.read_bytes()).hexdigest()=='b466a23291df3e305b7b2f13ca780b9cabbabc9d0bef186f3ae01e691a3c96ae'
d=json.loads(plan.read_text())
for k,r in enumerate(d['inputs']):
    assert r['index']==k and r['basis']=='ZXXZXZZX'[k]
    assert sha256((plan.parent/r['source']).read_bytes()).hexdigest()==r['sha256']
print('Plan and both QASM digests pinned. No jobs.')
obl=Path('Frame.obl')
doc=json.loads(subprocess.check_output([sys.argv[1],'run',obl]))
p=doc['payload']
assert p['input']['source_sha256']==sha256(obl.read_bytes()).hexdigest()
assert sha256(json.dumps(p,sort_keys=True,separators=(',',':'),ensure_ascii=False).encode()).hexdigest()==doc['sha256']
assert len(p['result']['judgments'])==10 and all(x['satisfied'] for x in p['result']['judgments'])
f=p['result']['values']
assert (f['actor']['x'],f['actor']['z'],f['actor']['phase'])==('1100','1000',0)
for a,b in [('ya','za'),('ya','xa'),('xb','zb')]:
    assert (f[a+b]['phase']-f[b+a]['phase'])%4==2
assert f['xbxb']['phase']==0
print('Native masks, signed products, ten judgments',doc['sha256'])
# Polynomial normal form in Z[zeta], zeta^8 = -1. Never construct a quantum state.
def poly(*terms):
    coef=[0]*8
    for k,v in terms:
        coef[k%8]+=(-1 if k//8%2 else 1)*v
    return tuple(coef)
def multiply(a,b):
    return poly(*((i+j,x*y) for i,x in enumerate(a) for j,y in enumerate(b) if x*y))
def add(a,b):
    return tuple(x+y for x,y in zip(a,b))
def scale(a,c):
    return tuple(c*x for x in a)
# The two Fourier coefficients of the formal rotation at angle k*pi/8,
# with a factor 2 to keep all coefficients integral.
def component(k,flip):
    return poly((-k,1),(k,(-1)**flip))
def factor(k,read,phase,control,target):
    return add(*(scale(component(k,read^j),(-1)**(j*phase)*target**j*control**(read^j)) for j in range(2)))
for idx,(u,v,w,t) in enumerate(product(range(2),repeat=4)):
    a,b=t^(v&w),u^(v&w)
    assert [f[name][idx] for name in ('u','v','w','t','vw','left','right','parity')]==[u,v,w,t,v*w,a,b,u^t]
    for y,x in product([-1,1],repeat=2):
        actual=multiply(factor(1,u,v,y,x),factor(2*v,t,w,x,y))
        want=poly((4*v*w-y*x,4*(-1)**(u*v+t*w)*y**a*x**b))
        assert actual==want
        assert factor((-1)**v,u,v,y,x)==poly((-y*x,2*(-1)**(u*v)*x**u))
    for z in range(16):
        for mask in (a+2*b,a):
            assert (z^mask)^mask==z and (z^mask)//4==z//4
print('16 formal branches x 4 characters. Also checked the one-pair adaptive identity.')
print('512 label decodings are reversible and preserve both spectator bits.')
# Projective matrix patterns in the rank-two obstruction.
# H = [[z^-1,z],[z,z^-1]]. Use adjugate to omit common determinant.
def h(k,l):
    return poly((1 if k!=l else -1,1))
def adj(k,l):
    return scale(h(k,l),1 if k==l else -1)
det=poly((-2,1),(2,-1))
assert any(det)
patterns={}
for a,b,c in product(range(2),repeat=3):
    arr=[]
    for i,j in product(range(2),repeat=2):
        arr.append(add(*(scale(multiply(adj(i,k),h(k,j)),(-1)**(b*i+a*k+c*j)) for k in range(2))))
    assert sum(map(any,arr))==(2 if a==0 else 4)
    patterns[a,b,c]=arr
for (a,b,c),m in patterns.items():
    for (aa,bb,cc),n in patterns.items():
        same=all(multiply(m[0],y)==multiply(n[0],x) for x,y in zip(m,n))
        assert same==(a==aa and (b==bb and c==cc if a else b^c==bb^cc))
print('64 projective comparisons checked in Z[zeta_16].')
assert len({(t,t^v) for v,t in product(range(2),repeat=2)})==4
assert len({(u,u^w) for u,w in product(range(2),repeat=2)})==4
print('Both simultaneous messages distinguish four response functions.')
