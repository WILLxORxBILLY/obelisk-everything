"""Whole six-bin mass fibre and independent sealed-step arithmetic."""
import numpy as np,json,sys
from itertools import combinations, product
from collections import Counter,defaultdict
from pathlib import Path
from functools import lru_cache
S=json.load(open('certificates/six.json'))
I=[i for i in range(12) if i not in (5,11)]
J=list(combinations(range(5),2))
R=np.zeros((12,10),int); R[I,:]=S['integer_rows']
R[5,[1,5,8]]=[1,2,1];R[11,[1,5,8,3]]=[15,24,15,6]
R*=np.repeat([64,16,4,1],3)[:,None]
# marginals [6,5,4,3,2,1] columns [1..6]
def tables(k):
 a=np.zeros((6,6),int);rem=[k*j for j in range(1,7)]
 def f(i,l,w):
  if i==0:
   a[0]=rem
   yield a.copy()
   return
  for x in ([w] if l==5 and w<=rem[l] else [] if l==5 else range(min(w,rem[l])+1)):
   a[i,l]=x;rem[l]-=x
   yield from (f(i,l+1,w-x) if l!=5 else f(i-1,i-1,k*(7-i)))
   rem[l]+=x
 yield from f(5,5,k)
L=np.asarray(list(tables(1)))
H=(L-np.triu(np.ones((6,6),int))).cumsum(axis=1).cumsum(axis=2)[:,*zip(*J)]
O=H@R.T
from clock import save
from fractions import Fraction as F
import hashlib, gzip
import sympy as sy
from math import prod
tri=np.triu_indices(6)
flat=np.triu(np.ones((6,6),dtype=int))
def step(x):
    y=np.zeros_like(x)
    for i,j in zip(*tri):
        for a,b in [(i+1,j),(i-1,j),(i,j+1),(i,j-1)]:
            if a<0 or a>=6 or b<0 or b>=6:a,b=i,j
            y[:,min(a,b),max(a,b)]+=x[:,i,j]
    return y
def run(x):
    T=[x]; cols=[]
    for k in range(4):
        T.append(step(T[-1]))
        cols.append(T[-1].sum(axis=1).cumsum(axis=1)[:,:3]*4**(3-k))
    return T,np.hstack(cols)
base=run(flat[None])[1][0]
Y=O+base
def exact(p,data):
    b=json.dumps(data,sort_keys=True,separators=(',',':'),default=int).encode()
    path=Path('certificates/'+p+'.json.gz')
    if '--write' in sys.argv:path.write_bytes(gzip.compress(b,mtime=0))
    assert gzip.decompress(path.read_bytes())==b
def gap(c):
    # For distance below four all coordinates through tick 3 agree.
    # The universal witness 317,8155 has only one nonzero entry of size 4.
    assert np.max(abs(O[317,c]-O[8155,c]))==4
    best=(4,317,8155)
    buckets=defaultdict(list)
    for j,row in enumerate(O[:,c].tolist()):
        buckets[tuple(row[:-2])].append((row[-2],row[-1],j))
    for pool in buckets.values():
        for (x,y,u),(w,h,v) in combinations(pool,2):
            d=max(abs(x-w),abs(y-h))
            if d<best[0]:best=d,u,v
    return best
def data():
    assert hashlib.sha256(Path('certificates/six.json').read_bytes()).hexdigest()=='d8b7394b4c6b347db525601fc7a4f24a7eec4b9e54763b7c883559e096b1249c'
    assert S['column_ab']==list(map(list,J))
    assert len(L)==25532 and np.all(L.sum(axis=1)==np.arange(1,7)) and np.all(L.sum(axis=2)==np.arange(6,0,-1))
    assert np.all(L>=0)
    T,V=run(L)
    assert np.array_equal(V,Y)
    assert np.array_equal(run(flat[None]+np.eye(6,dtype=int)[None]*np.array([0,0,0,0,0,3]))[1][0],base+run((np.eye(6,dtype=int)*np.array([0,0,0,0,0,3]))[None])[1][0])
    h=L.copy();h[:,5,5]+=3
    base24=run(h[:1])[1][0]-O[0]
    assert np.array_equal(run(h)[1]-base24,O)
    assert np.all((V[:,::3].max()<V[:,1::3].min())&(V[:,1::3].max()<V[:,2::3].min()))
    B=sy.Matrix(R[I,:])/256
    assert B.inv()==sy.Matrix([[sy.Rational(v) for v in row]for row in S['physical_inverse']])
    assert R[9,3]==1 and R[10,3]==4
    ranks=[sy.Matrix(R[:i]).rank() for i in [3,6,9,12]]
    assert ranks==[3,6,9,10]
    prices=[]
    for i,j in product(range(3,6),range(9,12)):
        c=[h for h in range(12) if h not in (i,j)]
        de=abs(int(sy.Matrix(R[c,:]).det()))//(64**3*16**2*4**3)
        d,u,v=gap(c)
        assert d>0 and (de>0)
        prices.append([i-3,j-9,de,d,u,v])
    print('Omitted cuts, determinant, finite minimum and witnesses',prices)
    f=[1,2,4,6,7,8,9,10]
    assert gap(f)[0]==1
    # Exact radius 1/2 intersection. Last two scaled coordinates alone can differ.
    D=Counter()
    for x in O[:,I].tolist():
        for a,b in product((0,1),repeat=2):
            D[tuple(x[:-2]+[x[-2]+a,x[-1]+b])]+=1
    print('Canonical half-unit maximum ambiguity',max(D.values()))
    physical={}
    for i,w in enumerate(T):
        for j,u in enumerate(w[:,*tri]*4**(4-i)):
            physical.setdefault(u.tobytes(),[]).append((i,j))
    print('Distinct walk states',len(physical),Counter(map(len,physical.values())))
    pairs=[a for a in physical.values() if len(a)>1]
    assert all(t>0 for a in pairs for t,_ in a)
    assert len(pairs)==6 and len(physical)==127654
    assert all(len({u.tobytes() for u in w[:,*tri]})==len(L) for w in T)
    U,_=run(h)
    assert len({u.tobytes() for i,w in enumerate(U) for u in w[:,*tri]*4**(4-i)})==127660
    assert (base==base24).all()
    # Every table packed once. No probability attached.
    exact('mass',L[:,*tri].tolist())
    P=[1]+[len(set(map(tuple,O[:,I[:i]])))for i in range(1,11)]
    sizes=[P[j] for j in [0,0,1,2,3,3,4,5,5,6,7,8,8,9,10]]
    K=[len(set(O[:,i])) for i in I]
    print('14 stages with initial',sizes,'clean, quarantine',sum(sizes),sum((15-k)*x for k,x in enumerate(sizes)))
    print('box',prod(K),'bits',(prod(K)-1).bit_length(),'individual widths',sum((v-1).bit_length() for v in K))
    doc=dict(prices=prices,canonical=I,fixed=f,fixedWitness=gap(f),grid=R.tolist(),pairs=J,
        base=base.tolist(),base24=base24.tolist(),bounds=[Y.min(0).tolist(),Y.max(0).tolist()],
        collisions=pairs,count=len(L),states=len(physical),prefix=P,stages=sizes,sizes=K,half=max(D.values()))
    save('fold',doc)
if __name__=='__main__':data()
