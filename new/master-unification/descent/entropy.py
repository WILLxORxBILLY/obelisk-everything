"""Count every chart and every successor. Test flat, extremal and interior amplitudes."""
import json
from pathlib import Path
from fractions import Fraction as F
from collections import Counter
import numpy as np
assert __debug__
def get(name):return json.loads(Path(name).read_text())
M,O,W=get('data/bank.json'),get('data/orbit.json'),get('relative/witness.json')
Y=M['Y']
def b(x,t):return (Y[x]&Y[t]).bit_count()%2
V=[x for x in range(1,256) if not M['Q'][x]]
P=W['pairs']
def coords(x):return tuple(sum(b(x,p[i])<<j for j,p in enumerate(P)) for i in range(2))
assert len(set(map(coords,range(256))))==256
assert all((a&c).bit_count()%2==M['Q'][x] for x,(a,c) in enumerate(map(coords,range(256))))
left=np.array([[int(x in s) for x in V] for s,t in O['states']],dtype=np.int64)
right=np.array([[int(x in t) for x in V] for s,t in O['states']],dtype=np.int64)
Z=left+right
H=np.array([[b(x,y) for x in V] for y in V],dtype=np.int64)
assert np.array_equal(Z.T@Z,832*np.eye(135,dtype=np.int64)+64-8*H)
print('135 x 135 Gram: diagonal 896, hot 56, silent 64')
T=np.zeros_like(H)
for j,x in enumerate(V):
    for a in M['actors']:T[j,V.index(x^(a*b(a,x)))]+=1
cross=np.zeros_like(Z)
idx={x:i for i,x in enumerate(V)}
for j,(l,r) in enumerate(O['states']):
    for a in l:
        for c in r:cross[j,idx[a^c]]=1
assert np.array_equal(Z@T,56*Z+4+4*cross)
print('all chart rows: Z times turn sum equals 56 Z plus 4 plus 4 cross')
inputs=[[int(x in (0,1,2,4,8,15)) for x in range(16)],[1]+[0]*15,list(range(-7,9)),[1,2]+14*[0]]
for j,amp in enumerate(inputs):
    norm=sum(w*w for w in amp)
    p=np.array([sum(amp[x]*amp[x^a]*(-1)**((x&c).bit_count()%2) for x in range(16))**2 for a,c in map(coords,V)],dtype=np.int64)
    d=norm**2
    assert sum(p)==15*d and np.array_equal(H@p,8*(d-p))
    assert np.array_equal(left@p,right@p)
    assert np.all(cross@p==5*d-4*(left@p)) and np.all(Z@(T@p)==48*(Z@p)+80*d)
    r=list(map(int,left@p))
    assert F(sum(r),d*12096)==F(5,9)
    fourth=F(sum(int(v)**2 for v in p),d*d)
    var=F(sum(x*x for x in r),d*d*12096)-F(25,81)
    assert var==(fourth-F(5,3))/54
    if j==0:assert set(p)=={d//9} and not var
    if j==1:assert Counter(r)=={0:5376,1:6720}
    print(j,'norm2',norm,'fourth',fourth,'radius variance',var,'distinct radii',len(set(r)))
