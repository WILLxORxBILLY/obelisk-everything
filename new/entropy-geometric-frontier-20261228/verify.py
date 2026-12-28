"""Independent small controls. Counts are rational. Logarithms are numerical diagnostics."""

from itertools import product
from fractions import Fraction as Q
from math import log2, sqrt
import sys

if not __debug__:
    raise RuntimeError('Do not disable assertions')
print(sys.version.split()[0])

def g(x):
    return -sum(p*log2(p) for p in ((1+x)/2,(1-x)/2) if p)

def table(rows):
    # A row contains counts for one nonempty record.
    N=sum(a+b for a,b in rows)
    d=abs(Q(sum(a-b for a,b in rows),N))
    q=sum(Q((a-b)**2,N*(a+b)) for a,b in rows)
    C=sum((a+b)*g(Q(a-b,a+b)) for a,b in rows)/N
    lo=1-q if q>=d else (1-d)*g((d-q)/(1-d))/(1-(d-q)/(1-d))
    assert lo-1e-12 <= C <= g(sqrt(q))+1e-12
    ms=[abs(Q(a-b,a+b)) for a,b in rows]
    assert (abs(C-g(sqrt(q)))<1e-12) == (len(set(ms))==1)
    if q>d*d and q<1 and len(rows)==2:
        c=(d-q)/(1-d)
        assert C+1e-12 >= (1-q)*g(c)/(1-c*c)
    return d,q,C

def partitions(n,cap=None):
    if n==0:
        yield ()
        return
    for k in range(1,min(cap or n,n)+1):
        for j in range(k+1):
            for tail in partitions(n-k,k):
                if tail and tail[0][0]+tail[0][1]==k and j<tail[0][0]:
                    continue
                yield ((j,k-j),)+tail
count=0
for n in range(1,12):
    for rows in partitions(n):
        table(rows)
        count+=1
print('Unordered signed count tables through 11 occurrences:',count)
d,q,C=table([(18,3),(2,12)])
assert (d,q)==(Q(1,7),Q(25,49)) and 2*q==1+d*d
print('35-row simultaneous equilibrium',d,q,C)
print('Balanced disk equilibrium per reading',g(1/sqrt(2)))
print('First shell conditional maximum',g(sqrt(61)/8))
# All feasible parent allocations over the example used on plate 4:
# two equal records, counts (5,5) and (9,1), child labels pooled up to permutations.
def children(A,B):
    for rows in partitions(A+B):
        if sum(x for x,y in rows)==A:
            _,q,c=table(rows)
            yield q,c
n=0
for (x,s),(y,v) in product(children(5,5),children(9,1)):
    q=(x+y)/2
    high=g(sqrt(q)) if q>=Q(16,25) else (g(sqrt(2*q-Q(16,25)))+g(.8))/2
    a=max(0,10*(Q(2,5)-q))
    low=1-q if q>=Q(2,5) else .5+.1*g(a)/(1-a)
    assert low-1e-12 <= (s+v)/2 <= high+1e-12
    n+=1
print('Distinct unordered child-table pairs for fixed parent experiment:',n)
for left,right,expected_C,expected_Q in [
    ([(4,1),(1,4)],[(9,1)],(g(Q(3,5))+g(Q(4,5)))/2,Q(1,2)),
    ([(5,5)],[(9,0),(0,1)],Q(1,2),Q(1,2)),
    ([(2,0),(0,2),(3,3)],[(8,0),(1,1)],Q(2,5),Q(3,5))]:
    assert [tuple(map(sum,zip(*rows))) for rows in (left,right)]==[(5,5),(9,1)]
    d,q,c=table(left+right)
    assert d==Q(2,5) and q==expected_Q and abs(c-expected_C)<1e-12
    print('Plate 4',left,right,'q',q,'C',c,'signed dimensions',sum((a>0)+(b>0) for a,b in left+right))
# Orthogonal projections on each attained fibre and their parities.
def rank(rows):
    mat=[list(map(Q,row)) for row in rows]
    p=0
    for j in range(len(mat[0])):
        for i in range(p,len(mat)):
            if mat[i][j]:
                mat[p],mat[i]=mat[i],mat[p]
                break
        else: continue
        for i in range(p+1,len(mat)):
            k=mat[i][j]/mat[p][j]
            mat[i]=[x-k*y for x,y in zip(mat[i],mat[p])]
        p+=1
    return p

def chi(s,x):
    return (-1)**((s&x).bit_count())
for mask in range(1,256):
    words=[x for x in range(8) if mask>>x&1]
    a=[Q(sum((x+1)*chi(s,x) for x in words),sum(x+1 for x in words)) for s in range(8)]
    assert rank([[a[s^t]-a[s]*a[t] for s in range(8)] for t in range(8)])==len(words)-1
n=[0]*4
for f in product((0,1),repeat=8):
    words=[4*(x//4)+2*((x//2)%2)+f[x] for x in range(8)]
    for j in range(3):
        n[j]+=all(sum(chi(s,x) for x in words)==0 for s in range(1,8) if s.bit_count()<=j+1)
    n[3]+=len(set(words))==8
assert n==[70,18,16,16]
print('255 exact covariance ranks; three-bit balance tests',n)
# Compute every affine observation partition of the six-bit cube by row-space extension.
# The record partition is by cosets of its linear kernel. A translation only renames labels.
spaces={frozenset([0])}
for dim in range(6):
    spaces.update({V|{x^y for y in V} for V in list(spaces) if len(V)==1<<dim for x in range(1,64) if x not in V})
assert len(spaces)==2825
def sign(i,cubic):
    x,y=divmod(i,8)
    return chi(x,y)*(-1 if cubic and y==7 else 1)
for V in spaces:
    rest=set(range(64))
    q=[0,0]
    while rest:
        i=min(rest)
        fibre={i^x for x in V}
        rest-=fibre
        for j in (0,1):
            q[j]+=sum(sign(x,j) for x in fibre)**2
    assert q==[64,64]
print('All 2825 affine kernel partitions: q=|number of cosets|/64 for both six-bit comparisons')
# Successive F18 turns: two positive pairs (A,B),(C,D).
def cmp(x,y):
    return ((x & (((y & 5)<<1)|((y & 10)>>1))).bit_count())%2
def step(a,x):
    return x ^ (a*cmp(a,x))
def trace(x):
    y=[cmp(1,x)]
    for a in [2,1,2^4]:
        x=step(a,x)
        y.append(cmp(1,x))
    return tuple(y)
traces=[trace(x) for x in range(16)]
assert all(trace(x)==(cmp(1,x),cmp(3,x),cmp(3,x),cmp(6,x)) for x in range(16))
sizes=[len({t[:j] for t in traces}) for j in range(1,5)]
assert sizes==[2,4,4,8]
print('Successive retained profile counts',sizes,'third-step witness 0 and D:',trace(0),trace(8))
print('PASS')
