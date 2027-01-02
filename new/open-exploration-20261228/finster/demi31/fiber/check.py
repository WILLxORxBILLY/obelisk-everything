"""All numbers exact. Coordinates in the common real Clifford star."""
from fractions import Fraction as R
from itertools import product
from pathlib import Path
import sys
assert __debug__
D=[v for v in product([1,-1],repeat=5) if sum(x<0 for x in v)%2==0]
dot=lambda a,b:sum(x*y for x,y in zip(a,b))
def cap(u):
    assert sum(u)>=1
    for i,z in enumerate(sorted(u)):
        t=(1-sum(sorted(u)[:i]))/R(16-i)
        if t<=z:
            w=[min(t,x) for x in u]
            assert sum(w)==1
            return w
    raise AssertionError
def mean(V):return [sum(r)/R(len(V)) for r in zip(*V)]
def norm(x):return dot(x,x)
h=R(1,16)
W=[[s*(int(i==j)-(R(2,3) if max(i,j)<3 else R(0))) for i in range(5)] for j in range(5) for s in (1,-1)]
assert all(dot(a,b)==(1 if i==j else -1 if i//2==j//2 else 0) for i,a in enumerate(W) for j,b in enumerate(W))
U=[[(R('-.105')+max(0,(1+dot(x,y))**2-R('1.5')))/10 for x in D] for y in W]
meanv=mean(list(map(cap,U)))
assert sorted(meanv)==[R('.0521')]*12+[R('.0937')]*4
assert cap(mean(U))==[h]*16
gap=10*(norm(meanv)-h)
assert gap==R('.0519168')
assert R('.14')+R(8,10)==R('.94')
print('W projected before pooling',meanv.count(R('.0937')),'high, false deficit',gap)
t=R(1,10**10)
c=(1-t*t)/(1+t*t)
s=2*t/(1+t*t)
def rot(v):
    x,y,*z=v
    return [c*x-s*y,s*x+c*y,*z]
B=[rot(x) for x in D]
def excess(x,y):return max(0,(1+dot(x,y)/R(2))**2-R('2.25'))/10
assert [[dot(x,y) for x in D] for y in D]==[[dot(x,y) for x in B] for y in B]
assert all(sum(excess(x,y) for x in B)==1 for y in B)
U=[[excess(x,y) for x in D] for y in B]
assert all(sum(row)>1 for row in U)
assert cap(mean(U))==[h]*16 and min(mean(U))>h
eps=max(U[i][j] for i in range(16) for j in range(16) if i!=j)
assert 0<eps<R('1e-10')
assert 2*(1-c)<R('1e-18')
print('rotated D maximum omitted charge',eps)
data='k,attained_loss_on_D,lower_loss_rotated_D\n'
for k in range(1,17):
    v=10*(R(1,k)-h)
    y=v*(1-16*eps)**2
    if k==15:assert y>R('.041666666')
    p=[R(1,k)]*k+[R(0)]*(16-k)
    assert 10*(norm(cap(p))-h)==v
    data+=f'{k},{v},{y}\n'
if sys.argv[1:]==['--build']:Path('pressure.csv').write_text(data)
assert Path('pressure.csv').read_text()==data
print('all sixteen orders, moving support and genuine W/D equality PASS')
