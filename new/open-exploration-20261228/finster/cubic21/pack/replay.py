import csv,itertools,math
from fractions import Fraction as Q
assert __debug__
words=[()]+[(i,) for i in range(6)]+list(itertools.combinations(range(6),2))
lengths=[0]*5
for a,b in itertools.permutations(words,2):
 x=a[::-1]+b
 assert any(sum(j!=k for j in x)%2 for k in range(6))
 lengths[len(x)]+=1
assert sum(lengths)==462
print('ordered off-diagonal graded commutations by length',lengths)
for n in [10,16]:
 if n==10:V=[[int(i==j)*s for i in range(5)] for j in range(5) for s in (1,-1)]
 else:V=[v for v in itertools.product([-1,1],repeat=5) if sum(y<0 for y in v)%2==0]
 assert len(V)==n
 a=[sum(x*y for x,y in zip(v,w)) for v,w in itertools.combinations(V,2)]
 assert sorted(a)==([-1]*5+[0]*40 if n==10 else [-3]*40+[1]*80)
print('10 and 16 geometric lists agree')
g=Q(1,17);t=Q(1,16)-g
v=16*t*t/15
assert v*Q(40,49)==Q(1,84966) and (Q(15,16)-v)/(v+t)==254
print('altered D exact last allowance 258')
with open('margin.csv') as f:
 r=csv.reader(f);next(r)
 for i in range(61):
    j,d,e,b,u=map(Q,next(r))
    assert j==i and 15000*d==19*i and 30000*e==11*i
    assert b==(d+4*e)*(1+4*d+4*d*d)
    assert u*((1+d*d)**2+21*b*b)==22*(1-d*d)**2
    if i<=30:assert u>16
 assert next(r,None)==None
print('61 exact tolerance steps through 60 ppm')
