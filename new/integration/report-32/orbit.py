"""Independent exact verification by 16 by 16 signed matrices and graph distances."""
from pathlib import Path
import json
from itertools import product,combinations,permutations
from collections import Counter,deque
import numpy as np
def get(n):return json.loads(Path('inputs/'+n+'.json').read_text())
K=get('source')
q=K['Q'];V=range(256);I=np.eye(16,dtype=np.int32);E=[1<<i for i in range(8)]
B=lambda x,y:q[x]^q[y]^q[x^y]
hot=[x for x in V if q[x]]
def pairs(space):
    if len(space)==1:return []
    for x,y in combinations([x for x in space if not q[x]],2):
        if B(x,y):return [(x,y)]+pairs([t for t in space if not(B(x,t) or B(y,t))])
    raise AssertionError
basis=pairs(V); assert len(basis)==4
def P(x):
    a=sum(B(x,v)<<i for i,(u,v) in enumerate(basis))
    b=sum(B(x,u)<<i for i,(u,v) in enumerate(basis))
    out=0*I
    for i in range(16):out[i^a,i]=(-1)**(i&b).bit_count()
    return out
G=[]
for x in V:
    t=I
    for a in E:
        if x&a:t=t@P(a)
    G.append(t)
G=np.stack(G)
assert np.array_equal(G.reshape(256,-1)@G.reshape(256,-1).T,16*np.eye(256,dtype=int))
def sign(x,y):return (-1)**((x&y).bit_count()+sum((K['J'][i]&y&(2**i-1)).bit_count()for i in range(8)if x>>i&1))
for x in V:
    assert np.array_equal(G[x]@G,np.array([sign(x,y)*G[x^y]for y in V]))
from bridge import write
src=get('measure')
p=src['p']
blocks=[[p[i] for i in part]for part in src['blocks']]
pairs0=[x^y for x,y in zip(*blocks)]
start=I.copy()
for t in pairs0[:4]:start=start@(I+G[t])
assert np.array_equal(start@start,16*start) and start.trace()==16
def norm(v):
    v=v//np.gcd.reduce(v)
    return tuple(map(int,v*np.sign(v[np.flatnonzero(v)[0]])))
root=norm(start[:,np.flatnonzero(start.diagonal())[0]])
r={root:0};queue=deque(r)
while queue:
    w=queue.popleft()
    for a in E:
        h=norm((I+G[a])@w)
        if h not in r:r[h]=r[w]+1;queue.append(h)
assert len(r)==4320
assert (1,)*16 in r
vs=np.array(list(r),dtype=np.int32)
d=(vs*vs).sum(axis=1)
assert Counter(d)=={1:16,2:240,4:1120,8:1920,16:1024}
rho=(vs[:,:,None]*vs[:,None,:])*(16//d)[:,None,None]
assert np.array_equal(rho.sum(axis=0),4320*I)
sig=rho.reshape(len(r),256)@G.reshape(256,-1).T
assert (sig%16==0).all()
sig//=16
assert np.all(sig[:,hot]==0)
h=[i for i in V if not q[i]]
assert np.array_equal(sig[:,h].T@sig[:,h],480*np.eye(136,dtype=int)+np.diag([3840]+[0]*135))
for i,j in combinations(range(16),2):
    for s in (1,-1):assert tuple(I[i]+s*I[j]) in r
for w in I:assert tuple(w) in r
planes={tuple(sorted((a,b,c,a^b^c))) for a,b,c in combinations(range(16),3)}
assert len(planes)==140
for a,b,c,e in planes:
    for i,j,k in product([1,-1],repeat=3):
        assert tuple(I[a]+i*I[b]+j*I[c]+k*I[e]) in r
supports={tuple(map(int,np.flatnonzero(row))) for row in sig}
assert len(supports)==270
assert len({tuple(sorted((a,b)))for L in supports for a,b in combinations(L,2) if a})==4725
print('Orbit',len(r),'rays, plane signs',8*len(planes),'stabilizers',len(supports))
