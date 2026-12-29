"""Exhaustive shortest histories, F19 components and exact lifting tests."""
from collections import Counter
from itertools import permutations
import sys

if not __debug__:
    raise RuntimeError('Enable assertions.')
print('Python',sys.version.split()[0])
mask=sum(4**i for i in range(8))
def B(x,y):
    return ((((x>>1)&y)^((y>>1)&x))&mask).bit_count()%2
def G(x):
    return (((x&mask)<<1)^(x&2*mask)) ^ ((x>>1)&mask)
def T(a,x):
    return x ^ a*B(a,x)
def run(word,x):
    for a in reversed(word):
        x=T(a,x)
    return x
def line(x):
    return tuple(sorted((x,G(x),G(G(x)))))
def shortest(units,n,w=()):
    # Necessary triangular constraints only. Direct action check below.
    if not n:
        yield w
    for z in units:
        tail=tuple(x for x in units if not B(x,G(z)))
        yield from shortest(tail,n-1,w+(z,))
def planes(w):
    return tuple(sorted({line(u) for u in w}))

for k,size,parts in [(1,3,1),(2,54,1),(3,9720,4)]:
    V=range(4**k)
    unit=[x for x in V if B(x,G(x))]
    words=set(shortest(unit,2*k))
    assert len(words)==size
    assert all(run(w,x)==G(x) for w in words for x in V)
    assert all(sum(B(x,y) for y in w)==1 for w in words for x in w)
    pending=set(words)
    components={}
    while pending:
        w=pending.pop()
        frame=planes(w)
        assert frame not in components and len(frame)==k
        wait=[w]
        count=0
        while wait:
            w=wait.pop()
            assert planes(w)==frame
            count+=1
            for i in range(2*k-1):
                x,y=w[i:i+2]
                t=w[:i]+(T(x,y),x)+w[i+2:]
                assert t in words
                if t in pending:
                    pending.remove(t)
                    wait.append(t)
        components[frame]=count
    assert list(components.values())==[size//parts]*parts
    assert len({tuple(T(u,1<<i) for i in range(2*k)) for u in unit})==len(unit)
    records=[len({w[:i] for w in words}) for i in range(2*k+1)]
    print(k,'pairs, histories',len(words),'F19 components',len(components),
          'per component',size//parts,'prefix counts',records)

w=(1,4,16,42,64,138,162,168)
assert all(run(w,x)==G(x) for x in range(256))
reached={w[0]}
for _ in w:
    reached|={y for y in w if any(B(x,y) for x in reached)}
assert len(reached)==len(w)
print('Four pairs, connected counterexample',w,'degrees',[sum(B(x,y) for y in w) for x in w])

# A phase is read from silence. Work in Z[z]/(1+z+z^2).
def mult(x,y):
    a,b=x
    c,d=y
    return a*c-b*d,a*d+b*c-b*d
def add(xs):
    return tuple(map(sum,zip(*xs)))
def phase(x,y):
    silent=[t for t,z in enumerate([y,G(y),G(G(y))]) if not B(x,z)]
    if len(silent)==3:return (0,0)
    assert len(silent)==1
    return [(1,0),(0,1),(-1,-1)][-silent[0]]
def mat(a,b):
    return [[phase(x,y) for y in b] for x in a]
def times(a,b):
    return [[add(mult(x,y) for x,y in zip(row,col)) for col in zip(*b)] for row in a]
def scale(a,s):
    return [[mult(x,s) for x in row] for row in a]
frames=sorted(tuple(p[0] for p in f) for f in components)
assert len(set(sum(frames,())))==12
signs=Counter()
for a,b in permutations(frames,2):
    assert all(len({phase(x,y) for x in line(t)})==3 for t in a for y in b)
    assert times(mat(a,b),mat(b,a))==scale(mat(a,a),(3,0))
    for c in frames:
        if c==a or c==b:continue
        prod=times(mat(a,b),mat(b,c))
        sign,=[s for s in (-1,1) if prod==scale(mat(a,c),(s,2*s))]
        signs[sign]+=1
assert signs=={-1:12,1:12}
print('Twelve unit lines, representatives by frame',frames)
print('12 exact inverse identities, triangle defect signs',dict(signs))
assert mult((1,2),(1,2))==(-3,0)

basis=[4**i for i in range(4)]
other=[sum(basis)-x for x in basis]
assert mat(basis,basis)==mat(other,other)
assert mat(basis,other)==[[(int(x!=y),0) for y in basis] for x in basis]
print('Four-pair off-diagonal overlap',times(mat(basis,other),mat(other,basis))[0][1])
ans=[1,1+4+16,1+4+32,1+4+48]
assert all(sum(line(x)[0] in f for x in ans)==1 for f in frames)
print('Read after acting on b',[(B(16,T(x,2)),B(32,T(x,2))) for x in ans])
