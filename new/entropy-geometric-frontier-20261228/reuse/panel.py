"""Independent finite checks for frame access and exact reply-vs-reuse costs."""
import json,sys
from fractions import Fraction as Q
from pathlib import Path
from functools import reduce
from operator import xor
from itertools import permutations,product
if not __debug__:raise RuntimeError("enable assertions")
def frames(n,x=()):
    if len(x)==n:yield x;return
    for i in range(1 if not x else 1+x[-1],2**n):
        if i.bit_count()%2 and all((i&j).bit_count()%2==0 for j in x):
            yield from frames(n,x+(i,))
all6=list(frames(6))
assert len(all6)==32
results=[]
for mat in [[36,20,11,4,2,1],[22,41,73,134,97,146,148,104]]:
    r=len(mat);n=1<<r
    axis=tuple(1<<j for j in range(r))
    B=[reduce(xor,(v for j,v in enumerate(mat)if x>>j&1),0) for x in range(n)]
    def q(x,y):return (B[x]&y).bit_count()%2
    T=[[y^v*q(v,y) for y in range(n)]for v in range(n)]
    def close(F):
        z=set(F)
        while True:
            new={i^j for i in z for j in z if q(i,j)}-z
            if not new:return z
            z.update(new)
    alt=(7,11,13,14)+axis[4:]
    if r==6:assert [f for f in all6 if close(f)==close(axis)]==[axis,alt]
    S=n-1;t=B.index(S)
    counts=[]
    for F in [axis,(14,13,11,7)+axis[4:]]:
        def R(x,y,W):return reduce(xor,(y^T[w][T[x][T[v][y]]]for v,w in zip(F,W)))
        def coef(j):return [i for i,v in enumerate(F)if (j&v).bit_count()%2]
        def calibration(z,W):
            y=T[t][B.index(z)]
            D=R(t,y,W)^R(0,y,W)^t*q(S,y)^z
            assert D==reduce(xor,(F[i]^W[i]*q(W[i],t) for i in coef(z)),0)
            return D
        def pass_panel(W):
            return all(not (calibration(z,W)&~axis[(j+1)%r])for j,z in enumerate(axis))
        for z in range(n):
            y=T[t][B.index(z)]
            assert R(0,y,F)==0 and R(t,y,F)==t*q(S,y)^z
        sensor=1 if r==6 else 64
        initial=q(sensor,R(16,32,F))
        lanes=[[32,T[v][32],T[16][T[v][32]],T[v][T[16][T[v][32]]]]for v in F]
        assert (sum(a[1]!=32 for a in lanes),initial) in ((1,0),(3,1),(3,0),(5,1))
        wrong=passed=0
        for W in permutations(F):
            if W==F:continue
            wrong+=q(sensor,R(16,32,W))==initial
            passed+=pass_panel(W)
        assert passed==0 and pass_panel(F)
        for i in range(r):
            for j in range(n):
                W=list(F);W[i]=j
                assert pass_panel(W)==(j==F[i])
        counts.append({'lanes':lanes,'sign':initial,'echo':R(16,32,F),'missed':wrong})
    assert [c['missed'] for c in counts]==([479,383] if r==6 else [40319,20543])
    print(r,'both honest raw calibration transcripts constant. Single-bit misses',*[c['missed'] for c in counts],'. Panel misses 0')
    results.append(counts)
print('Only two of 32 frames have the prescribed rank-six closure.')
# Clifford and coherent optimality formulas on rational square-root grids.
for n in (2,4,8,32,512):
    for j in range(1,18):
        # Ratio of correct to rival amplitude j.
        a2=Q(j*j,j*j+n-1);b2=Q(1,j*j+n-1)
        e=n*b2/2;c=(2*j+n-2)*b2
        assert c>=e and 2*e*(n-1)/n==1-a2
        F=(j+n-1)**2*b2/n
        assert F==(1+(n-1)*c)/n
        assert F>=(1+(n-1)*2*e)/n
        for s in range(1,n):
            A=c+(1-c)/s-e;B=c+(1-c)/(n-s)-e
            # sqrt(e)*(sqrt(A)+sqrt(B)) >= c, squared safely
            residual=c*c-e*(A+B)
            assert residual<=0 or 4*e*e*A*B>=residual**2
            if s*2==n:assert residual>=0 and 4*e*e*A*B==residual**2
    for a in range(1,n):
        assert sum((a&z).bit_count()%2 for z in range(n))==n//2
print('Five alphabets, 17 integer-amplitude ratios, every nonempty split and parity tested.')
# Extremal seeded policies at equality for balanced two-bit parity experiment.
def legal(t):
    for i,j in product(range(4),repeat=2):
        for a in (1,2,3):
            if (a&(i^j)).bit_count()%2:
                d=(a&(t[i]^t[j])).bit_count()%2
                if t[i]!=t[j] and not d:return False
    return True
opts=[t for t in product(range(4),repeat=4)if legal(t)]
assert len(opts)==8 and all(len(set(t))==1 or len({x^y for x,y in enumerate(t)})==1 for t in opts)
for a in range(1,11):
    for l in range(a+1):
        for d in range(a+1):
            v=max(0,d-l)
            assert 0<=v<=a-l and (a-max(l,d))**2<=(a-l)**2-v*v
print('256 seed maps leave 4 constants and 4 translations before error accounting. Attachment grid passed.')
out=Path('panel.json')
if '--build'in sys.argv:out.write_text(json.dumps(results,indent=1)+'\n')
assert json.loads(out.read_text())==results
