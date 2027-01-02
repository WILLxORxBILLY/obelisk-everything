"""Reconstruct the paired controls and their frozen queries independently."""
from pathlib import Path
exec(Path('../../descent/native.py').read_text().split('def nest(m)')[0])
from fractions import Fraction
from collections import Counter
from functools import reduce
from operator import xor
def dot(x,y):
    return (x&y).bit_count()%2
R=[]
for chart in 'EU':
    src=(Path('../../continuity/data')/('Source'+chart+'.obl')).read_text().split('t1x0 =')[0]
    h=test('Native'+chart,src)
    axes=[1<<i for i in range(8)]
    B=[sum(h[f'r{a}'][b]*b for b in axes) for a in axes]
    R.append(B)
print('native bases',R)
def map8(B,x):
    return reduce(xor,(r for j,r in enumerate(B) if x>>j&1),0)
def ell(B,s):
    return map8(B,s>>8)+256*map8(B,s&255)
def q(B,x):
    return dot(map8(B,x&255),x>>8)
def eta(B,x):
    # negative individual squares, lower crossings from the signed lift
    return dot(x&255,x>>8)^sum(dot(r&((1<<j)-1),x>>8) for j,r in enumerate(B) if x>>j&1)%2
def span(vs):
    b={0}
    for v in vs:
        if v not in b:b.update([x^v for x in b])
    return b
def extend(S,chosen=()):
    b=span(chosen); out=[]
    for s in S:
        if s in b:continue
        out.append(s)
        b.update([x^s for x in b])
    return out
def walsh(f):
    m=len(f)
    for k in range(m.bit_length()-1):
        p=1<<k
        for j in range(m):
            if j&p:continue
            f[j],f[j+p]=f[j]+f[j+p],f[j]-f[j+p]
    return f
V=range(65536)
pool=[x for x in V if all(q(B,x) for B in R) and eta(R[0],x)==eta(R[1],x)]
assert len(pool)==18304
for z,axes1,axes2,full in [(15,2,3,6080),(63,4,15,4544)]:
    (v,)=[x for x in V if all(ell(B,x)==z for B in R)]
    assert not any(q(B,v) for B in R)
    S={x for x in pool if not dot(x,z)}
    assert {s^v for s in S}==S
    C=[x for x in V if not dot(x,z) and x<(x^v)]
    A=[x for x in V if not dot(x,v) and x<(x^z)]
    assert len(A)==len(C)==2**14
    def safe(s):return ell(R[0],s)^ell(R[1],s) in (0,z)
    B=extend([s for s in C if safe(s)],[v])
    missing=extend([s for s in C if s in S],[v]+B)
    assert len(missing)==axes1 and len(B)==14-axes1
    blind=[a for a in A[1:] if not any(dot(a,s) for s in B)]
    assert len(blind)==axes2
    W=walsh([int(x in S) for x in V])
    W2=walsh([x*x for x in W])
    assert all(x%65536==0 for x in W2)
    m=min(W2[x]//65536 for x in C[1:])
    assert m=={15:3968,63:1920}[z]
    cost=Counter(0 if not x else 2 if x in S else 4 for x in C)
    assert cost[2]==full
    print('z',z,'v',v,'frozen',blind,'repair',missing,'counts',dict(cost),'mean acts',Fraction(sum(i*j for i,j in cost.items()),len(C)),'min pairs',m)
    # Compose two physical grade permutations on every raw profile in both charts.
    # Test the uniform law on all nonzero characters and the effect of revealing length.
    assert walsh([1]*len(A))==[len(A)]+[0]*(len(A)-1)
    # Coefficients of each conditional count table. A length reveal recovers the bit
    # with advantage half of the corresponding normalized l1 sum over lengths.
    chars=extend(A,[z])
    assert len(chars)==14
    labels={sum(dot(u,s)<<k for k,u in enumerate(chars)):s for s in C}
    assert len(labels)==len(C)
    spectra=[[int((0 if not labels[i] else 2 if labels[i] in S else 4)==c)
              for i in range(len(A))] for c in (0,2,4)]
    for a in spectra:walsh(a)
    assert [a[0] for a in spectra]==[cost[i] for i in (0,2,4)]
    assert all(sum(g)==0 for g in list(zip(*spectra))[1:])
    gaps=Counter(sum(abs(x) for x in g) for g in list(zip(*spectra))[1:])
    print('length leak x 16384 (TV between opposite inputs)',sorted(gaps.items()))
    assert min(gaps)==2 and max(gaps)=={15:4224,63:3200}[z]
    s={15:3+256*16,63:3+256*80}[z]
    assert s in S
    for r in R:
        one,two=ell(r,s),ell(r,s^v)
        assert one^two==z
        def pair(u):
            h=u^(dot(s,u)*one)
            return h^(dot(s^v,h)*two)
        flips=0
        for u in V:
            y=pair(u)
            assert y==u^(dot(v,u)*one)^(dot(s^v,u)*z) and pair(y)==u
            if not dot(v,u):flips+=int(y!=u)
        assert flips==16384 and pair(1)==1^z
    # One dual witness per independent row, plus the XOR of the first two.
    allbasis=B+missing
    replies={sum(dot(a,s)<<i for i,s in enumerate(allbasis)):a for a in A}
    assert len(replies)==2**14
    cases=[replies[i] for i in [0,*(1<<k for k in range(14)),3]]
    names=['x'+str(i) for i in range(14)]
    src=f'model Hidden{z} {{ case {len(cases)} }}\n'
    for name,s in zip(names,allbasis):
        src+=f'read {name} = '+line(dot(a,s) for a in cases)+'\n'
    src+='read nilcase = '+line(int(a==0) for a in cases)+'\n'
    src+='read combo = other(x0,x1)\nread actual = '+line(dot(a,allbasis[0]^allbasis[1]) for a in cases)+'\n'
    src+='prove covers(combo,actual)\nrefute covers(x0,actual)\nprove force(x0,0,nilcase,"free")\n'
    src+='refute covers('+line(names[:len(B)])+',nilcase)\nprove covers('+line(names)+',nilcase)\n'
    for key in names:src+='refute covers('+line(k for k in names if k!=key)+',nilcase)\n'
    test('Hidden'+str(z),src)
print('character replay PASS')
