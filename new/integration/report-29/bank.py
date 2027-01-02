"""Independent integral audit of the generated comparison and its operator lift."""
import json, ast, itertools
from pathlib import Path
from collections import Counter,deque
import numpy as np
J=ast.literal_eval(Path('inputs/Chart.txt').read_text().split('=')[1])
bank=json.loads(Path('data/native.json').read_text())
V=range(256);E=[1<<i for i in range(8)]
# Expand the quadratic polynomial once by its square-free terms.
edges=[(i,j)for i in E for j in E if i<j and J[i.bit_length()-1]&j]
Q=[(x.bit_count()+sum(bool(x&i and x&j)for i,j in edges))%2 for x in V]
B=np.array([[Q[x^y]^Q[x]^Q[y] for y in V] for x in V],dtype=np.int64)
assert [sum(1<<k for k,v in enumerate(B[i,E])if v) for i in E]==J
A=[x for x in V if Q[x]]
assert A==bank['roster']
turns={a:np.array([x^a if B[x,a]else x for x in V]) for a in A}
def orbit(v):
    todo=deque([v]);paths={v:[]}
    while todo:
        x=todo.popleft()
        for i in E:
            y=int(turns[i][x])
            if y not in paths:paths[y]=paths[x]+[i];todo.append(y)
    return paths
paths=orbit(1)
assert set(paths)==set(A) and len(orbit(6))==135
for a,path in paths.items():
    y=np.arange(256)
    for i in path[::-1]+[1]+path:y=turns[i][y]
    assert np.array_equal(y,turns[a])
for x,y in itertools.product(A,repeat=2):
    assert all(turns[i][x]^turns[i][y]==turns[i][x^y]for i in E)
mult=Counter(x^y for x in A for y in A)
assert [mult[x]for x in V]==[120]+[56]*255
# Discover minimum silent cover by increasing size. Check counts by parity.
covers=[]
for k in range(1,4):
    trial=[sum(1<<x for x in V if B[x,a])for a in A]
    from functools import reduce
    from operator import and_
    covers=[c for c in itertools.combinations(range(120),k) if not reduce(and_,(trial[i]for i in c))]
    if covers:break
assert k==3 and len(covers)==1120
assert all(A[i]^A[j]==A[l] for i,j,l in covers)
menu=[A[i] for i in covers[0]]
assert menu==[1,2,3]
# Independent re-computation of all joint scores, using unnormalized matrices.
H=1-2*B[:,A];W=len(A);G=H@H.T
assert np.array_equal(H.T@H,256*np.eye(W,dtype=np.int64))
assert np.array_equal(G,np.array([[120 if i==j else 16*Q[i^j]-8 for j in V] for i in V]))
C=B[np.ix_(A,A)]
ones=np.ones_like(C);I=np.eye(W,dtype=np.int64)
assert np.array_equal(C@C,32*I+24*ones+4*C)
assert np.array_equal(((H@C)*H).sum(axis=1),56*G[0])
assert np.array_equal(G**2,64+14336*np.eye(256,dtype=np.int64))
# Conjugation gives every late target. Check all transports on this common action.
for i in E:
    aperm=[A.index(int(turns[i][a])) for a in A]
    assert np.array_equal(H[:,aperm],H[turns[i]]) and np.array_equal(C[np.ix_(aperm,aperm)],C)
v=np.outer(H[0],H[0]);w=np.outer(H[1],H[1])
assert np.any(v@w!=w@v)
# A noncommuting pair of actual effects also in the signed comparison menu.
tw=H[1,:,None]*C*H[1,None,:]
assert np.any(C@tw!=tw@C)
eigs={56:1,8:35,-4:84}
assert sum(eigs.values())==120 and sum(i*j for i,j in eigs.items())==0
points=[next([x,x^d] for x in A if x^d in A) for d in V]
reps=list(dict.fromkeys(x^y for x in A for y in A))
assert [reps[i] for i in (1,2,5,120)]==[3,2,6,1]
directed=[a for a in A if B[a,1]]
assert len(directed)==56
result=dict(J=J,Q=Q,base=E,dist=[int(x)for x in ((W-G[0])//2)],menu=menu,
    coverCount=len(covers),orbitPaths=paths,pairs=points,reps=reps,edges=edges,spectrum=eigs,
    hot=directed,allPairs=sum(mult.values()),multiplicity=dict(Counter(mult.values())))
print(json.dumps(result,sort_keys=True,indent=1))
