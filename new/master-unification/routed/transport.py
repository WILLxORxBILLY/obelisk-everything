"""Exact joint spectral prices. Run after discover.py. No floating point."""
from pathlib import Path
from itertools import product
import json,numpy as np,sys
import sympy as sy
assert __debug__
root=Path(sys.argv[1])
layers=json.loads((root/'layers.json').read_bytes())
actors=layers['actors']; q=layers['charge']
J=[22,41,73,134,97,146,148,104]
I=np.arange(256)
G=[np.array([x^(((x&j).bit_count()%2)<<k) for x in I.tolist()]) for k,j in enumerate(J)]
def stab(u):
    t={u:I};L=[u];H={}
    for x in L:
        for g in G:
            y=int(g[x]);w=g[t[x]]
            if y not in t:t[y]=w;L.append(y)
            else:
                p=np.argsort(t[y])[w]
                if not np.array_equal(p,I):H[p.tobytes()]=p
    return L,list(H.values())
# Canonical labels on ordered pairs under simultaneous transitions.
def partition(H):
    s=np.arange(65536).reshape(256,256)
    while True:
        a=s.copy()
        for g in H:
            s=np.minimum(s,s[np.ix_(g,g)])
        if np.array_equal(s,a):return s
def key(u,v):
    return str(q[u^v])+'-'+''.join(map(str,sorted([q[u],q[v]])))+('-origin' if u*v==0 else '')
# Show these elementary invariants classify the actual unordered pair orbits.
orb=partition(G)
classes={}
for u in range(256):
    for v in range(u+1,256):
        k=key(u,v)
        classes.setdefault(k,dict(ids=set(),pairs=0,labels=set(),delta=set()))
        c=classes[k];c['ids'].add(min(orb[u,v],orb[v,u]));c['pairs']+=1
        c['labels'].update((u,v));c['delta'].add(u^v)
assert len(classes)==8 and all(len(c['ids'])==1 and len(c['delta'])==(120 if k[0]=='1' else 135) for k,c in classes.items())
assert len({next(iter(c['ids']))for c in classes.values()})==8
print('orbit counts',[(k,v['pairs'])for k,v in classes.items()])
memo={};cache={}
def cost(u,keys):
    if u not in memo:
        L,H=stab(u)
        Z=partition(H)
        memo[u]=(len(L),Z)
    orbit,Z=memo[u]
    components=[[x for x in range(256) if x!=u and key(u,x)==k]for k in keys]
    components=[X for X in components if X]
    for X in components:
        assert len(set(Z[u,X]))==1
        R=Z[np.ix_(X,X)]
        assert np.array_equal(R,R.T)
    # Every self-orbital symmetric => multiplicity free. For a pair of
    # components certify all common constituents via independent powers.
    cross=0
    if len(components)==2:
        X,Y=components
        idx=(u,X[0],Y[0])
        if idx not in cache:
            R=Z[np.ix_(X,Y)]
            orbitals=sorted(set(R.flat));t=len(orbitals)
            reps=[np.argwhere(R==i)[0] for i in orbitals]
            for base in range(2,12):
                M=sum(base**j*(R==z).astype(np.int64) for j,z in enumerate(orbitals))
                X0=M.astype(object)
                U=X0@X0.T
                vectors=[]
                for j in range(t):
                    vectors.append([X0[i,k] for i,k in reps])
                    if j+1<t:X0=U@X0
                det=int(sy.Matrix(vectors).det())
                if det:break
            assert det
            rank=sy.polys.matrices.DomainMatrix.from_list_sympy(*M.shape,M.tolist()).rank()
            print('overlap certificate',idx,'orbitals',t,'base',base,'det',det,'dimension',rank)
            cache[idx]=rank
        cross=cache[idx]
    return orbit*(sum(map(len,components))-cross)
rows=[]
for k,l in product(*(sorted(k for k in classes if k[0]==a)for a in '01')):
    a,b=classes[k],classes[l]
    P=a['pairs']+b['pairs']
    D=len(a['labels']|b['labels'])
    joint=sum(cost(u,[k,l])for u in (0,1,6))
    assert D<=joint<=2*P
    rows.append([P,D,int(joint),k,l])
def front(inds):
    return sorted(r for r in rows if not any(all(s[j]<=r[j] for j in inds) and any(s[j]<r[j]for j in inds)for s in rows))
for r in sorted(rows):print(*r)
print('three costs',front([0,1,2]))
print('two costs',front([0,2]))
assert [r[:3]for r in front([0,1])]==[[255,256,425],[3900,121,7680],[7140,120,10920]]
(root/'transport.json').write_text(json.dumps(sorted(rows))+'\n')
# Full rank-eight order-five obstruction for the physical rail problem.
def b(x,y):return sum((v&y).bit_count() for i,v in enumerate(J) if x>>i&1)%2
def chain(S,X):
    if len(X)==4:return X
    for x in S:
        if all(b(x,y)==(i+1==len(X))for i,y in enumerate(X)):
            out=chain(S,X+[x])
            if out:return out
P=chain(actors,[])
Q=chain([x for x in actors if all(not b(x,p) for p in P)],[])
def perm(seq):
    v=I.copy()
    for a in seq:
        v=np.array([x^(a*b(x,a))for x in I.tolist()])[v]
    return v
def power(p,k):
    z=I
    for _ in range(k):z=p[z]
    return z
g,h=perm(P),perm(Q)
r=perm(P+P[:3]+P[:2]+P[:1])
assert np.array_equal(g[h],h[g]) and np.array_equal(r[h],h[r])
assert np.array_equal(r[g[r]],power(g,4))
assert all(np.array_equal(power(x,5),I) for x in (g,h))
assert len({power(g,i)[power(h,j)].tobytes()for i in range(5)for j in range(5)})==25
assert all(z[v]!=v for z,v in ((g,P[0]),(h,Q[0])))
assert h[P[0]]==P[0] and g[Q[0]]==Q[0]
print('two five-cycles and independent inversion',P,Q)
# Derive the two-source action and test each primitive against all ordered pairs.
# Both ordered labels consist of eight prepared rail bits. The charged
# panel came from actual native closure. Check each update independently.
v=I.tolist()
for j,mask in enumerate(J):
    def shear(x):return x^(((mask&x).bit_count()%2)<<j)
    assert list(map(shear,v))==G[j].tolist()
    assert all(q[shear(x)]==q[x]for x in v)
    assert all(b(shear(x),shear(y))==b(x,y)for x in v for y in v)
    assert mask.bit_count()==3
assert all(b(x^y,u)==b(x,u)^b(y,u)for x in [1<<i for i in range(8)]for y in v for u in actors)
print('all 8 transport shears, 256 masks, 65536 simultaneous pairings each, and basis signs PASS')
