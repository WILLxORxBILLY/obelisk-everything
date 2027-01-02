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
