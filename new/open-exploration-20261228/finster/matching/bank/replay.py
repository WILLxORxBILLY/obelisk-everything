"""Independent reconstruction by binary contractions and explicit joint laws."""
from pathlib import Path
import csv
from fractions import Fraction as Q
from itertools import combinations, product


assert __debug__
bits=[1,2,4,8,16,32]
def dot(u,v):return (u&v).bit_count()%2
def orth(cols=()):
    if len(cols)==6: yield cols
    else:
        for v in range(1+max(cols,default=0),64):
            if dot(v,v) and not any(dot(v,w) for w in cols):yield from orth(cols+(v,))
def bank(cols):
    known=set(cols)
    while True:
        grown=known|{u^v for u,v in combinations(known,2)
                     if sum(dot(row,u)*dot(t,v) for row,t in zip([34,29,10,6,2,1],bits))%2}
        if known==grown:return known
        known=grown
def defect(f,x,y,z):
    return sum(dot(v,x)*dot(v,y)*dot(v,z) for v in f+tuple(bits))%2
def encode(f):
    c=sum(defect(f,*args)*2**i for i,args in enumerate(combinations(bits[:5],3)))
    t=0
    for i in range(5):
        w=[e for e in bits[:5] if e!=bits[4-i]]
        t+=defect(f,*(w[0]^e for e in w[1:]))*2**i
    return c,t
rgb=[tuple(v^m if m&v else v for v in bits) for m in (39,43,51)]
K=bank(rgb[0])
assert len(K)==36
frames=list(orth())
assert len(frames)==32
actual=[encode(f) for f in frames if set(f)<=K and bank(f)==K]
assert len(actual)==4 and sorted((c,t) for c,t in actual if c in (1,2,4))==[(1,3),(2,5),(4,6)]
assert {encode(f) for f in frames}=={(int(r['code']),int(r['tag'])) for r in csv.DictReader(
    Path('../../assembly/six/isolation.csv').open())}
print('Reconstructed 32 orthogonal products, 4 on the same 36-site closure. Three admitted tags 3 5 6.')
def cost(red):
    p=[red/8]*8+[(1-red)/8]*8
    # Walsh basis on four independent bits. Place tested parity in high bit.
    vals=[sum(a*(-1)**dot(i,m) for i,a in enumerate(p)) for m in range(1,16)]
    assert vals[:7]+vals[8:]==[0]*14
    return Q(47,50)+Q(10,16)*sum(a*a for a in vals)
def configuration(r,i,b):
    # An odd cycle chooses only cycle edges, mismatching only edge i.
    # j names an edge from j to j+1. A vertex j answers j or j-1.
    state=[(b+((j-i-1)%r))%2 for j in range(r)]
    result=[(j-q)%r for j,q in enumerate(state)]
    assert [e for e in range(r) if (result[e]==e)!=(result[(e+1)%r]==e)]==[i]
    return result
def audit(r):
    for e in range(r):
        a,b=(configuration(r,e,t) for t in [0,1])
        assert all({a[j],b[j]}=={j,(j-1)%r} for j in range(r))
    zero=[1 if j==0 else int(j%2==1) for j in range(r)]
    split=[(j-u)%r for j,u in enumerate(zero)]
    assert all(e%2==0 for e in split)
    assert sum((split[e]==e)!=(split[(e+1)%r]==e) for e in range(r))==1
def read(r,d,common,free,x,red):
    # Endpoint marginals from the forced Red assembly + complementary patterns.
    q=[x*int(j%2==1)+(1-x)/2 for j in range(r)]
    assert x+q[-1]+q[0]==1 and all(q[i]+q[i-1]==1 for i in range(1,r))
    assert red==(2*sum(q[1::2])+x)/r
    assert 0<=x<=1 and 2*(1-x)<=d
    assert 2*(1-x)==d or red==Q(1,2)
    assert cost(red)==common
    # Free optimum requires a mixture of the forced and nonred assemblies.
    y=1-min(d,Q(1))/2
    assert cost(y)==free
    assert 0<=free<=common
    # Dual linear lower bound for the two experiments.
    for z,a,k in [(2*red-1,common,Q(r+1,2*r)),(2*y-1,free,Q(1))]:
        t=5*z/4
        assert t>=0 and a==Q(47,50)+t*(1-k*d)-2*t*t/5
seen=set()
for row in csv.DictReader(Path('frontier.csv').open()):
    r=int(row.pop('r'))
    if r not in seen:audit(r)
    seen.add(r)
    read(r,*(Q(row[k]) for k in ['d','common','free','x','red']))
assert seen=={3,5,7,9,15,31}
print('Matched common and free primal laws, all single-wire choices and Walsh dual prices at every ledger entry.')
