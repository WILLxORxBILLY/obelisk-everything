"""Independent exact verification by 16 by 16 signed matrices and graph distances."""
from pathlib import Path
import json
from itertools import product,combinations,permutations
from collections import Counter,deque
import numpy as np
def get(n):return json.loads(Path('data/'+n+'.json').read_text())
K=get('bank')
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
hist=[]
cols=set(p)
for depth in range(5):
    f=Counter(y.tobytes()for y in sig[:,sorted(cols)])
    hist.append([len(cols),len(f),max(f.values())])
    if depth==0:assert Counter(f.values())=={1920:1,24:100}
    cols|={x^(a*B(x,a))for x in cols for a in E}
assert hist==[[10,101,1920],[34,2545,272],[85,4296,2],[129,4320,1],[135,4320,1]]
# Quaternionic erasure, integer real and imaginary parts. V^*V=2I before normalization.
J=np.kron(np.eye(4,dtype=int),np.array([[0,-1],[1,0]]))
A=np.stack([I[:8],J@I[:8]],axis=1).reshape(16,16)
B0=np.stack([I[8:],-J@I[8:]],axis=1).reshape(16,16)
assert np.array_equal(A.T@A+B0.T@B0,2*I) and not (A.T@B0-B0.T@A).any()
def gram(U,V):
    t=lambda x:x.transpose(0,2,1)
    return t(U)@U+t(V)@V,t(U)@V-t(V)@U
def enc(M):return (vs@M.T).reshape(-1,8,2)
re,im=gram(enc(A),enc(B0))
assert np.array_equal(re,d[:,None,None]*np.eye(2,dtype=int)) and not im.any()
bad=B0.copy();bad[:,8:]*=-1
bad[1::2,:]*=-1
rr,ii=gram(enc(A),enc(bad))
neg=int(np.sum(np.any((re!=rr)|(im!=ii),axis=(1,2))))
assert neg>0 and (A.T@bad-bad.T@A).any()
out=dict(turns=[[int((j+1)*G[k,i,j]) for i in range(16) for j in np.flatnonzero(G[k,i])] for k in E],basis=basis,blocks=blocks,matching=pairs0,root=root,depth=Counter(r.values()),future=hist,
         sizes={str(k):v for k,v in Counter(d).items()},moments=[4320,480],J=J.tolist(),bad=neg,
         examples=[vs[np.flatnonzero(d==n)[0]].tolist()for n in [1,2,4,8,16]])
print('rays',len(r),'closure',hist,'wrong conjugation fails',neg)
write('rays',out)
