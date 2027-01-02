"""One extensional rule on E and U. The data operation is always a single positive turn."""
import sys,json
from functools import lru_cache
from pathlib import Path
from collections import Counter,defaultdict
from itertools import permutations,combinations
from operator import xor
from functools import reduce
BASE=(22,41,73,134,97,146,148,104)
BANKS={'E':tuple(1<<i for i in range(8)),'U':(14,13,11,7,16,32,64,128)}
R=range(8);OFFERS=tuple(permutations(R,2))
def choose(r,g):return reduce(xor,(x for k,x in enumerate(g)if r>>k&1),0)
duals=[choose(x,BASE) for x in range(256)]
def B(x,y):return (duals[x]&y).bit_count()%2
def T(x,y):return y^(B(x,y)*x)
@lru_cache(None)
def gram(g):return tuple(sum(B(x,y)<<j for j,y in enumerate(g))for x in g)
def put(g,j,x):return g[:j]+(x,)+g[j+1:]
def step(g,i,j):return put(g,j,T(g[i],g[j]))
def act(M,i,j):
    if not M[i]>>j&1:return M
    z=M[i]^(1<<j)
    return tuple(a^(z if k==j else 1<<j if z>>k&1 else 0)for k,a in enumerate(M))
def parse(s):return tuple(tuple(map(int,x))for x in s.split())
def fmt(w):return ' '.join(str(i)+str(j)for i,j in w)
def apply(g,w):
    for i,j in w:g=step(g,i,j)
    return g
def save(n,x):
    s=json.dumps(x,sort_keys=True,separators=(',',':'))+'\n'
    p=Path('evidence/'+n+'.json')
    if '--record'in sys.argv:p.write_text(s)
    assert p.read_text()==s
W={n:parse(s) for n,s in {
'E':'01 12 62 10 01 75 10 01 05 10 05',
'U':'01 12 10 01 15 10 01 02 13 10 03',
'V':'07 02 70 43 07 70 62 07 72 70 21'}.items()}
def opening(n):return BANKS['E' if n=='E' else 'U']
@lru_cache(None)
def walks(M):
    h=(1,)*8;v=[]
    for k in range(6):
        h=tuple(sum(h[i]for i in R if a>>i&1)for a in M)
        v.append(h)
    return tuple(v)
def color(M,i,j):
    h=walks(M)[3]
    return h[i],h[j],(M[i]&M[j]).bit_count()%2
def signatures():
    S=set()
    for n,w in W.items():
        M=gram(opening(n))
        for i,j in w:
            assert M[i]>>j&1
            S.add(color(M,i,j));M=act(M,i,j);S.add(color(M,i,j))
    return frozenset(S)
S=signatures()
@lru_cache(None)
def legal(M):
    return tuple((i,j) for i,j in OFFERS if M[i]>>j&1 and color(M,i,j)in S)

# Geometric audit only. Signs are the one-gauge representatives of Report 50.
data=json.loads(Path('../compulsion/evidence/roots.json').read_text())
indices={a:i for i,a in enumerate(data['labels'])}
def ip(x,y):return data['gram'][indices[x]][indices[y]]
def audit(g,t,i,j):
    y=step(g,i,j)
    return y,t^((ip(g[j],y[j])<0)<<j)
def record(a,g,t):return tuple(i for i in R if g[i]==a[i] and t>>i&1)
@lru_cache(None)
def shape(M):
    # Isomorphism-invariant signature used for fast bucketing, never as an isomorphism proof.
    return tuple(sorted(zip(*walks(M))))
def maps(A,B):
    # Enumerate all ways of matching old slots to new.
    if shape(A)!=shape(B):return
    X=list(zip(*walks(A)));Y=list(zip(*walks(B)))
    options=[[j for j in R if X[i]==Y[j]]for i in R]
    def go(p):
        i=len(p)
        if i==8:yield p;return
        for j in options[i]:
            if j not in p and all(((A[i]>>u)^(B[j]>>v))&1==0 for u,v in enumerate(p)):
                yield from go(p+(j,))
    yield from go(())
def reach(n):
    a=BANKS[n]
    q=[(a,0,(),None)];D={}
    for g,t,w,p in q:
        M=gram(g)
        if M in D:
            old,s,v,b=D[M]
            assert (old,s)==(g,t)
            if b is not None:
                assert p==b
            else:assert g==a
            continue
        D[M]=g,t,w,p
        for i,j in legal(M):
            z,u=audit(g,t,i,j);N=gram(z)
            assert N==act(M,i,j) and (i,j)in legal(N)
            b=p or tuple(sorted((i,j)))
            assert i in b or j not in b
            # The template height is checked independently after breadth first enumeration.
            q.append((z,u,w+((i,j),),b))
    return D

def samples():
    ys=set();ns=set()
    for n,w in W.items():
        M=gram(opening(n))
        for t in [None,*w]:
            if t:M=act(M,*t)
            for i,j in OFFERS:
                if M[i]>>j&1:(ys if (i,j) in legal(M)else ns).add(color(M,i,j))
    return ys,ns

def code(v):
    a,b,c=v
    return (a<<11)|(b<<1)|c

def smallest(data=None):
    ys,ns=samples() if data is None else data
    diffs={code(x)^code(y)for x in ys for y in ns}
    assert max(diffs)<(1<<21) and min(diffs)>0
    required={d.bit_length()-1 for d in diffs if d.bit_count()==1}
    more=sorted(set(range(21))-required)
    base=sum(1<<k for k in required)
    tests=sorted(d for d in diffs if not base&d)
    for m in range(1+len(more)):
        for z in combinations(more,m):
            mask=base+sum(1<<k for k in z)
            if all(d&mask for d in tests):
                return tuple(k for k in range(21) if mask>>k&1),mask
