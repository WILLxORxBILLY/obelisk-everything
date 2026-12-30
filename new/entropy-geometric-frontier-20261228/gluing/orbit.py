"""Independent finite checks on labelled packet arrays and proper rotations."""
from fractions import Fraction as Q
import json,os,sys
from itertools import permutations,product,combinations
from math import prod,factorial
from pathlib import Path
os.chdir(Path(__file__).resolve().parent)
if not __debug__:raise RuntimeError("Enable assertions")
L=json.load(open('../descent/atlas/levels.json'))
D=L['design']
u,v=map(Q,(L['u'],L['v']))
Z=D['z']
A=[i for i,x in enumerate(D['polarity']) if Q(x)>0]
B=[Z.index([-a for a in Z[i]]) for i in A]
def dot(x,y):return sum(i*j for i,j in zip(x,y))
def det(a):
    if not a:return 1
    return sum((-1)**j*x*det([r[:j]+r[j+1:] for r in a[1:]]) for j,x in enumerate(a[0]))
C=[]
for i,z in enumerate(Z):
    row=[sum((-1)**((s&j).bit_count())*x for s,x in zip(D["masks"],z)) for j in range(8)]
    moms=[Q(sum(x**r for x in row),8) for r in range(5)]
    assert moms[:3]==[1,0,5] and moms[3] in (-12,0,12)
    C.append(dict(i=i,z=z,row=row,cube=int(moms[3]),quartic=int(moms[4])))
assert [C[i]['cube'] for i in A].count(12)==4
assert [C[i]['cube'] for i in B].count(-12)==4
assert len({tuple(sorted(x['row'])) for x in C})==3
assert v/5!=4*u*u
for i,j in product(range(12),repeat=2):
    assert dot(C[i]['row'],C[j]['row'])==8*dot(Z[i],Z[j])
print('Twelve laws, three unlabelled spectra, exact opposite cubic sum',sum(C[j]['cube'] for j in A))
gram=[[dot(Z[i],Z[j]) for j in A] for i in A]
groups={}
for o,idx in enumerate((A,B)):
    for P in permutations(idx,5):
        key=tuple(dot(Z[i],Z[j]) for i,j in combinations(P,2))
        d=det([Z[i] for i in P])
        assert d
        groups.setdefault(key,[set(),set()])[o].add(d)
assert all(len(s)==len(t)==1 and t=={-next(iter(s))} for s,t in groups.values())
print('Proper rotation test',len(groups),'Gram patterns, distinct five, determinants',sorted({next(iter(s)) for s,t in groups.values()}))
hits=[1]+[0]*6
tvs=[]
for k in range(24):
    tvs.append(str(Q(sum(hits[5:]),6**k)))
    hits=[j*hits[j]+((7-j)*hits[j-1] if j else 0) for j in range(7)]
assert Q(tvs[5])==Q(5,54) and Q(tvs[4])==0
print('TV at five',tvs[5],'mean stopping',sum(Q(6,j) for j in range(2,7)))
def single(x):
    return [sum((-1)**((s&i).bit_count())*t for s,t in zip((1,2,4),x)) for i in range(8)]
test=[]
for a in [[5,0,0],[3,4,0]]:
    z=single(a)
    test.append([Q(sum(x**k for x in z),8) for k in range(5)])
assert test[0][:4]==test[1][:4] and test[1][4]-test[0][4]==576
# The two completions are affine in u and sqrt(v)/5. Check every raw coefficient.
for s in [1,2,4]:
    mask=4095^(73*s)
    assert mask.bit_count()==9
    for word in range(4096):
        address=sum(((word&(73<<j)).bit_count()%2)<<j for j in range(3))
        assert (word.bit_count()+(address&s).bit_count()-(word&mask).bit_count())%2==0
print('Three nine-leaf modes checked on all active words. W difference',Q(8,294)*576*(v/25)**2)
# Finite-difference alternatives and mixed coordinates.
for n in range(2,8):
    import math
    h=2*n-1
    rows=[Q((-1)**i*math.comb(h,i),2**(h-1)) for i in range(h+1)]
    assert all(sum(c*Q(i,h)**k for i,c in enumerate(rows))==0 for k in range(h))
    assert sum(c*Q(i,h)**h for i,c in enumerate(rows))==-Q(factorial(h),h**h*2**(h-1))
print('Rank lower examples 2 through 7')
doc=dict(A=A,B=B,designs=C,gram=gram,tv=tvs,probes=test,u=u,v=v,
         orientation=[dict(gram=k,det=next(iter(s))) for k,(s,t) in sorted(groups.items())])
p=Path('atlas/orbit.json')
raw=json.dumps(doc,default=str,indent=1)+'\n'
if '--build' in sys.argv:p.write_text(raw)
assert p.read_text()==raw
print('PASS')
