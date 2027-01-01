"""Recompute the row and rank certificates for every minimal-width encoding.

The finite graph is reconstructed from the signed language. Native syntax is
checked by the parent study. The no-quadratic proof is in README.md.
"""

from collections import Counter
from itertools import combinations
from pathlib import Path
import json, sys

root = Path(__file__).resolve().parent
data = root.parent.parent / "closure21"
p = json.loads((data / "prefix.json").read_text())
sign = {r['word']:r['sign'] for r in json.loads((data / "transfer" / "data.json").read_text())['rows']}
offers = 'ABCDE'
A = range(len(offers))
actors = (36,96,67,99,0)
assert len(sign)==44 and all(len(w)==9 for w in sign)

def col(xs):
    return sum(int(x)<<i for i,x in enumerate(xs))

def columns(xs,width):
    return [col(x>>j&1 for x in xs) for j in range(width)]

def rank(xs):
    d={}
    for x in xs:
        while x and x.bit_length() in d:
            x ^= d[x.bit_length()]
        if x:
            d[x.bit_length()] = x
    return len(d)

def names(keys):
    d={}
    return [d.setdefault(k,len(d)) for k in keys]

def grade(w):
    g=128
    for c in w:
        g ^= actors[offers.index(c)]
    return g

# No claimed successor table is taken as the definition.
P=list(dict.fromkeys(w[:i] for w in sign for i in range(10)))
F=names([tuple((w[len(h):],s) for w,s in sign.items() if w.startswith(h)) for h in P])
assert P == p['words'] and F == p['signed'][-1] and len(P)==231 and len(set(F))==85
X=range(85)
words=[P[F.index(i)] for i in X]
G=[grade(h) for h in words]
z0=[p['packed'][F.index(i)] for i in X]
idx=dict(zip(P,F))
step=[ [idx.get(w+a) for a in offers] for w in words ]
for i,h in enumerate(P):
    assert grade(h)==G[F[i]]==p['grade'][i] and z0[F[i]]==p['packed'][i]
    for j,c in enumerate(offers):
        q=p['actions'][j][i]
        assert (None if q is None else F[q])==idx.get(h+c)==step[F[i]][j]
assert all(step[i].count(None)>0 for i in X)
T=[i for i in X if words[i] in sign]
assert len(T)==2 and {sign[words[i]] for i in T}=={0,1}
assert all(G[i]==128 and step[i].count(None)==5 for i in T)
anchor=[i for i in X if G[i]==128]
lives=[sum(step[i][j] is not None for i in anchor) for j in A]
assert len(anchor)==15 and lives==[5,0,5,0,4]
print('Prefixes, signed derivatives, terminal derivatives, denials',
      len(P),len(words),len(T),sum(r.count(None) for r in step))
print('Grade 128 classes',len(anchor),'accepted counts in ABCDE order',lives)
assert len(anchor)-len(T)>16-4 and len(anchor)-max(lives)>16-8

# Any fixed chart maps the private labels injectively into the four-bit cube
# inside grade 128. Verify minimum weights for all affine and quadratic bits.
basis=[(1<<16)-1,*columns(range(16),4)]
for degree in [1,2]:
    B=list(basis)
    if degree==2:
        B.extend(x&y for x,y in combinations(basis[1:],2))
    values=[0]
    for v in B:
        values+=[x^v for x in values]
    assert len(set(values))==len(values)==2**(5 if degree==1 else 11)
    dist=Counter(v.bit_count() for v in values[1:])
    assert min(dist)==2**(4-degree)
    print('Full four-bit degree',degree,'nonzero word weights',sorted(dist.items()))

def row(x,a):
    # 9 slots per offer, eight actual grade bits plus the unit
    return (G[x]+256) << (9*a)

allpairs=[(i,a,b) for i in X for a,b in combinations(A,2)]
blocked=[(i,a,b) for i,a,b in allpairs if step[i][a] is None and step[i][b] is None]
def constraints(ids):
    return [row(i,a)^row(i,b) for i,a,b in ids]
allrank=rank(constraints(allpairs))
B=[]
for edge in blocked:
    if rank(constraints(B+[edge]))>len(B):
        B.append(edge)
assert rank(constraints(blocked))==len(B)==allrank==20
print('Co-denial triples',len(blocked),'rank',len(B),'all triples',len(allpairs),'rank',allrank)
print('Basis (signed class, denied pair)',[(i,offers[a]+offers[b]) for i,a,b in B])
assert rank([256+g for g in G])==5

# Check the two possible joint rank gaps on two explicit encodings.
depth=col(len(w)%2 for w in words)
for i,w in enumerate(words):
    for j,k in enumerate(step[i]):
        if k is not None:
            assert G[k]==G[i]^actors[j] and len(w)+1==len(words[k])
proj=names([(g,len(h)%2) for g,h in zip(G,words)])
buckets=Counter()
z1=[]
for j,h in zip(proj,words):
    z1.append(2*buckets[j]+len(h)%2)
    buckets[j]+=1
assert max(buckets.values())==8

def test(z):
    assert all(0<=v<16 for v in z) and len(set(zip(G,z)))==85
    U=[(1<<85)-1,*columns(G,8),*columns(z,4)]
    poles=[1<<j for j in T]
    assert rank(U)==9 and rank(U+poles)==11
    rows=[(i,a,step[i][a]) for i in X for a in A]
    curr=[i for i,a,k in rows]
    nxt=[i if k is None else k for i,a,k in rows]
    def lift(B,xs):
        return [col(u>>x&1 for x in xs) for u in B]
    raw=lift(U,curr)+[col(a==b for i,a,k in rows) for b in A]
    assert rank(raw)==13
    quad=[x&y for x,y in combinations(raw,2)]
    ext=lift(U,nxt)+[col(k is not None for i,a,k in rows)]
    out=[]
    for current,next_ in [(0,0),(1,0),(0,1),(1,1)]:
        fields=ext+current*lift(poles,curr)+next_*lift(poles,nxt)
        W=U+(current*next_)*poles
        eps=int(rank(W+[depth])==rank(W))
        gap=rank(raw+fields)-rank(raw)
        assert gap==9+2*current+2*next_-eps
        assert rank(raw+quad+fields)-rank(raw+quad)==gap
        out.append([current,next_,eps,gap,gap+1])
    return out

result=dict(denialBasis=B,alternate=z1,fixed=test(z0),depthCode=test(z1))
print('Rows give current poles, next poles, depth relation, joint gap, strict lower bound')
for key,eps in [('fixed',0),('depthCode',1)]:
    print(key,result[key])
    assert all(t[2]==eps for t in result[key])
text=json.dumps(result,indent=1,sort_keys=True)+'\n'
out=root/'denial.json'
if '--write' in sys.argv:
    out.write_text(text)
assert out.read_text()==text
print('PASS finite support, two attained gap values and no quadratic target directions')
