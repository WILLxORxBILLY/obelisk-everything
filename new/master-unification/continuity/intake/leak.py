"""Exact small integer tests of arbitrary sector rotations at n=3 and native minimality.
All arrays are int64. Every scalar matrix entry has modulus <= 10 in numerator units.
No random draws, eigenvalue routines or approximate arithmetic."""
from pathlib import Path
exec(Path('../../descent/native.py').read_text().split('def nest(m)')[0])
from itertools import product,combinations
from math import prod
import numpy as np
from collections import Counter
plan=json.loads(Path('../../reference/data/plan.json').read_text())
for name,rows in zip('EU',plan['B']):
    raw=Path('../../reference/data/Advance'+name+'.obl').read_text()
    data=test('Advance'+name,raw)
    assert data['s96']['coord']==99 and data['s99']['coord']==96
    def eta(a,b):
        return ((a&b).bit_count()+sum((r&b&((1<<i)-1)).bit_count() for i,r in enumerate(rows) if a>>i&1))%2
    assert eta(3,3)==1 and eta(96,96)==eta(99,99)==0
    assert eta(96,99)!=eta(99,96)
    # F18's return of 96 and 99 gives the two axes. Their shared canonical
    # restriction on E and U is Z,X, with J=B A after orienting B=JA.
    print(name,'native labels',data['s96']['coord'],data['s99']['coord'])
A=np.diag([1,-1])
B=np.array([[0,1],[1,0]],dtype=np.int64)
Iy=A@B                       # Y = i * Iy
J=B@A
I=np.eye(2,dtype=np.int64)
assert np.array_equal((I+J)@A@(I-J),2*B)
assert np.array_equal((I+J)@B@(I-J),-2*A)
words=list(product(range(3),repeat=3))
ops=np.stack([functools.reduce(np.kron,([A,B,Iy][v] for v in w)) for w in words])
pows=np.array([w.count(2) for w in words])
factors=np.array([(1,0),(0,1),(-1,0),(0,-1)],dtype=np.int64)
real,imag=factors[pows].T
F=[sum(1<<k for k,x in enumerate(w) if x==2) for w in words]
basis=list(product((1,-1),repeat=3))
parity=[prod(x) for x in basis]
sectors=[x for x in basis if prod(x)==1]
def chi(f,x):return prod(t for j,t in enumerate(x) if f>>j&1)
def analyze(z,u,v):
    # Direct physical density on the active binary factors, denominator 40.
    # In the A-eigenbasis j(B) flips all three signs.
    R=np.zeros((8,8),dtype=np.int64);M=R.copy()
    for p,(s,L) in enumerate(zip(basis,parity)):
        t=tuple(L*b for b in s)
        a,b=z[sectors.index(t)]
        R[p,p]=5+L*u
        R[p,7-p]=v*a
        M[p,7-p]=-L*v*b
    assert np.array_equal(M,-M.T) and np.array_equal(R,R.T)
    assert np.array_equal(R@R-M@M,10*R) and np.array_equal(R@M+M@R,10*M)
    xr=(ops@R).trace(axis1=1,axis2=2);xi=(ops@M).trace(axis1=1,axis2=2)
    assert not np.any(xi*real+xr*imag)
    amplitude=xr*real-xi*imag
    bybin=[sum(int(amplitude[j])**2 for j,f in enumerate(F) if f==g) for g in range(8)]
    assert amplitude[0]==8*u and amplitude[words.index((1,1,1))]==2*v*sum(p[0] for p in z)
    assert bybin[0]==(8*u)**2+(2*v*sum(p[0] for p in z))**2
    for f in range(1,8):
        coefficient=sum(p[f.bit_count()%2]*chi(f,t) for p,t in zip(z,sectors))
        assert bybin[f]==(2*v*coefficient)**2
    return bybin
def record(z):
    left=analyze(z,3,4)
    right=analyze(z,-4,3)
    bins=[x+y for x,y in zip(left,right)]
    sumr,sumi=map(sum,zip(*z))
    assert sum(bins[1:7])==100*(16-sumr**2-sumi**2)
    # R+R' is computed in units of 1/100 below and W in units of 1/1600.
    r,rp=4*9+sumr*16,4*16+sumr*9
    assert (1600-sum(bins[1:7])-bins[7])*25==4*(r+rp-100)**2
    assert (sum(bins[1:7])==0)==(len(set(z))==1)
    return bins
bank=list(map(tuple,factors.tolist()))
tally=Counter()
for z in product(bank,repeat=4):
    bins=record(z); tally[sum(bins[1:7])//100]+=1
print('256 phase arrays, 16 Delta histogram',sorted(tally.items()))
fixtures=[((0,1),)*4]+[tuple((0,chi(f,t)) if f.bit_count()%2 else (chi(f,t),0) for t in sectors) for f in range(1,7)]
readings=[record(z) for z in fixtures]
assert len({r[0] for r in readings})==1
assert all(sum(a for a,b in z)==0 for z in fixtures)
assert all(r[1:7]==[1600*int(i==j) for j in range(1,7)] for i,r in enumerate(readings))
# Streamed sum equals direct expansion with no intermediate basis table.
for out in product((-1,0,1),repeat=3):
    h=[-1 if v else 1 for v in out]
    direct=sum(prod(h[k] if f>>k&1 else 2*v for k,v in enumerate(out)) for f in range(1,7))
    assert direct==prod(2*x+y for x,y in zip(out,h))-prod(h)-prod(2*x for x in out)
src='model Leakage { case 7 }\n'
src+='read gram = '+line([0]*7)+'\n'
src+='read lost = '+line(int(len(set(z))>1) for z in fixtures)+'\n'
for i in range(1,7):src+=f'read bin{i} = '+line(r[i]//1600 for r in readings)+'\n'
src+='prove force(gram,0,lost,"free")\n'
cases=[p for n in range(7) for p in combinations(range(1,7),n)]
def menu(q):return 'covers('+line(['gram']+[f'bin{v}' for v in q])+',lost)'
probe=dst/'trial.obl'
probe.write_text(src+''.join('prove '+menu(q)+'\n' for q in cases))
run=sp.run([exe,'run',probe],capture_output=True)
assert run.returncode==2
js=json.loads(run.stdout)['payload']['result']['judgments']
hits=[q for q,v in zip(cases,js[1:],strict=True) if v['satisfied']]
assert hits==[tuple(range(1,7))]
for q,v in zip(cases,js[1:],strict=True):
    if not v['satisfied']:
        i,j=v['evidence']['collision']
        assert i==0 and j not in q and 1<=j<=6
    src+=('prove ' if v['satisfied'] else 'refute ')+menu(q)+'\n'
src+='read total = '+functools.reduce(lambda a,b:f'other({a},{b})',(f'bin{v}' for v in hits[0]))+'\n'
src+='prove covers(total,lost)\n'
test('Leakage',src)
print('all 64 candidate bin sets, survivor',hits,'aggregate computed as XOR on single-bin bank only')
if '--write' in sys.argv:Path('Leakage.obl').write_text(src)
assert Path('Leakage.obl').read_text()==src
