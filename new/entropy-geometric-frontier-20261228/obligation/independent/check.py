"""All 293 single-omission machines. Exact verification by finite periods."""
from collections import Counter
from math import gcd, lcm
import sys

if not __debug__:
    raise RuntimeError('Enable assertions')
F, V, R, H = 286, 8, 512, 128
N = lcm(6, 7, 1024)
Z = frozenset(range(7))
# Row identifiers in the order of persistence/witness.py
masks = {('B',v): (v,Z) for v in range(V)}
masks.update({('J',j): (0,(Z-{0})|{j}) for j in range(7,F)})
masks.update({('I',i): (0,(Z-{i})|{7}) for i in range(1,7)})
assert len(set(masks.values())) == len(masks) == 293

def specs(key):
    # Return the two moving slots and the set of shifted rank clocks on B.
    typ,i=key
    if typ=='B' and i==0:
        return [0,0,7,8,8,8], [7,0,0,8,8,8], set(range(1,V))
    if typ=='B':
        return [0,8,8,8,8,8], [0,8,8,8,8,8], {i}
    if typ=='J' and i==7:
        return [0,7,8,7,8,8,8], [7,0,8,7,8,8,8], set()
    if typ=='J':
        j=9 if i==8 else 8
        return [0,j,i,i,i,i,i], [0,i,j,i,i,i,i], set()
    return [i,i,7,8,7,9,8], [i,i,8,7,8,9,7], set()

def shape(key,a,b):
    # A layer is a cyclic list of (name,length) blocks.
    # -1 is the variable flat slot, V curve names are F,...,F+V-1.
    v,S=masks[key]
    anchor=min(S-set(a))
    fill=Counter(a)
    assert fill==Counter(b)
    flats=[(anchor,H)]
    for f in range(F):
        if f==anchor:continue
        rest=H-fill[f]
        flats.extend([(f,rest//2),(f,rest-rest//2)])
    flats.append((-1,len(a)))
    assert len(flats)==572
    # Give every curve its quota, keeping v away from any selected flat.
    names=[]
    for k,(f,n) in enumerate(flats):
        j=k%V
        if j==v and (f in S|{-1} or flats[(k+1)%572][0] in S|{-1}):
            j=(j+1)%V
        names.append(j)
    counts=Counter(names)
    assert len(counts)==V and 44<=min(counts.values())<=max(counts.values())<=100
    used=Counter()
    row=[]
    for (f,n),c in zip(flats,names):
        size=H//counts[c]+int(used[c]<H%counts[c])
        row.extend([(f,n),(F+c,size)])
        used[c]+=1
    assert row[0]==(anchor,H)
    assert all(1<=n<=H//2 for f,n in row[1:])
    assert all((f<F)!=(g<F) for (f,_),(g,_) in zip(row,row[1:]+row[:1]))
    assert sum(n for f,n in row)==H*(F+V)
    for x in (a,b):
        total=Counter()
        for f,n in row:
            if f<0:
                for t in x:total[t]+=n
            else:total[f]+=len(x)*n
        assert total==Counter({i:len(x)*H for i in range(F+V)})
    # Even at the layer join, the selected curve and any positive flat
    # are never adjacent. The anchor is the unique longest positive block.
    for i,(f,n) in enumerate(row):
        if f in S or f==-1:
            assert row[i-1][0]!=F+v!=row[i+1][0]
    return len(row)

def rotations(a,b,S):
    return {k for k in range(len(a)) if
            all((f in S)==(b[(j+k)%len(b)] in S) for j,f in enumerate(a))}

def check(key):
    a,b,shifted=specs(key)
    g=len(a)
    assert shape(key,a,b)==1144
    d=1 if g==7 else 2
    assert N%(d*R)==N%g==0
    assert gcd(g,d*R)==d
    bad=set()
    for name,(v,S) in masks.items():
        offsets=rotations(a,b,S)
        # The rank notch is one residue (or two consecutive residues)
        # per d*R layers. Moving from any excluded rank to any other
        # changes its start by d times an integer plus the clock shift.
        possible=any(k%d==int(v in shifted)%d for k in offsets)
        if not possible:bad.add(name)
    assert bad=={key}, (key,bad)
    return g

print('Python',sys.version.split()[0])
print('layers',N,'memory',2*N*H,'ticks per cycle',N*(F+V)*H)
print('flat ticks',N*H,'signed ticks',N*H//R)
print('slot period and number of machines',sorted(Counter(check(k) for k in masks).items()))
print('machine and test pairs',len(masks)**2,'pass',len(masks)*(len(masks)-1),
      'isolated failures',len(masks))
print('PASS')
