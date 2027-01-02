"""Independent exact verification by 16 by 16 signed matrices and graph distances."""
from pathlib import Path
import json
from itertools import product,combinations,permutations
from collections import Counter,deque
import numpy as np
def get(n):return json.loads(Path('data/'+n+'.json').read_text())
D=get('atlas');S=get('completion');K=get('bank')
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
for x,y,z,r in S['lines']:assert np.array_equal(G[x]@G[y]@G[z],(-1)**r*I)
H=sum(D['grid'],[])
U=[0]+D['L'];W=[0]+D['R'];loc={x^y for x,y in product(U,W)}
def f(a,x):return x^a if B(a,x)else x
def sg(a,x):return sign(a,x) if B(a,x)else 1
for a in hot:
    T=I+G[a]
    assert np.array_equal(T.T@T,2*I)
    assert np.array_equal(T@G@T.T,np.array([2*sg(a,x)*G[f(a,x)]for x in V]))
    # Using the same turn twice negates every hit, even though the grade returns.
    assert all(f(a,f(a,x))==x and sg(a,x)*sg(a,f(a,x))==(-1)**B(a,x) for x in V)
def bfs(target,actors):
    dist={tuple(sorted(t)):[] for t in target};front=deque(dist)
    while front:
        t=front.popleft()
        for a in actors:
            u=tuple(sorted(f(a,x) for x in t))
            if u not in dist:dist[u]=[a]+dist[t];front.append(u)
    return dist
localLines=[(x,y,x^y)for x,y in product(U[1:],W[1:])]
lines=[tuple(sorted(t['g']))for t in D['lines']]
allcost=[]
for menu in [hot,E]:
    steps=bfs(localLines,menu);single=bfs([(x,)for x in loc-{0}],menu)
    assert len(steps)==1575 and len(single)==135
    paths=[steps[t]for t in lines];one=[single[x,]for x in H]
    hist=lambda w:dict(Counter(map(len,w)))
    allcost.append(dict(lines=hist(paths),cells=hist(one),paths=paths,one=one))
    for gs,route in list(zip(lines,paths))+list(zip([(x,)for x in H],one)):
        for a in route:gs=tuple(f(a,x)for x in gs)
        assert set(gs)<=loc
assert allcost[0]['lines']=={2:600} and allcost[0]['cells']=={1:100}
flip=0;inverse=0
for l in D['lines']:
    x,y,z=l['g'];a,b=l['word']
    A=G[x];Y=G[y];C=G[z]
    T=(I+G[b])@(I+G[a])
    assert np.array_equal(T.T@T,4*I)
    for g,t,s in zip(l['g'],l['dest'],l['corr']):
        assert np.array_equal(T@G[g]@T.T,4*s*G[t])
        assert np.array_equal(T.T@G[t]@T,4*s*G[g])
        w=(I+G[a])@(I+G[b])
        inverse+=int(not np.array_equal(w@G[t]@w.T,4*s*G[g]))
        flip+=s<0
    tot=0*I
    for h,k in product([-1,1],repeat=2):
        Q=(I+h*A)@(I+k*Y)
        assert np.array_equal(Q,Q.T) and np.array_equal(Q@Q,4*Q) and Q.trace()==16
        tot+=Q
        for g,v in zip([x,y,z],[h,k,h*k*l['phase']]):
            assert np.array_equal(Q@G[g],v*Q)
            # maximally entangled vector, denominator 4*2*16
            assert np.trace(Q@(I-v*G[g]).T)==0
    assert np.array_equal(tot,4*I)
assert flip>0 and inverse>0
for g in H:
    a,x,r=D['single'][str(g)]
    assert x==f(a,g) and sg(a,g)==r and x in loc
# Check the factor extraction for EVERY intermediate and opposite edge.
def ext(p,r):
    ct=0
    for i,j,k in permutations(p,3):
        for a,b in combinations(r,2):
            x=G[i]@G[j]@G[a]@G[b];y=G[j]@G[k]@G[a]@G[b]
            assert np.array_equal(-x@y,G[i]@G[k]) and np.array_equal(x@y,-y@x)
            ct+=1
    return ct
n=ext(D['L'],D['R'])+ext(D['R'],D['L'])
# Fix one classical label at all occurrences of a grade and give Bob no index.
assert len({tuple(l['g'])for l in D['lines']})==600
assert all(sum(g in l['g'] for l in D['lines'])==18 for g in H)
prices=[dict(k=k,t=t,L=h,d=str(16**k*(120*h)**t),bob=str(16**k))for k in range(4)for t in range(1,13)for h in [1,2]]
print(json.dumps(dict(basis=basis,flips=flip,inverse=inverse,cost=allcost,extract=n,prices=prices,
    positivity=2400,wrong=7200,products=65536,turns=30720),sort_keys=True,separators=(',',':')))
