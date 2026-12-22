"""Independent finite check on all permutations of four names."""
from itertools import permutations,product
from fractions import Fraction as F
P = tuple(permutations(range(4)))
e = P[0]
def compose(a,b): return tuple(a[i] for i in b)
def inv(a): return tuple(a.index(i) for i in e)
def conj(a,b): return compose(compose(a,b),inv(a))
def sq(a): return compose(a,a)
def generated(a,b):
    seen={e}
    while True:
        new=seen|{compose(u,v) for u in seen for v in (a,b)}
        if seen==new:return seen
        seen=new
C=[a for a in P if all(a[i]!=i and sq(a)[i]!=i for i in e)]
assert len(C)==6 and len(set(map(sq,C)))==3
X,Z=[next(a for a in C if sq(a)[0]==i) for i in (1,2)]
Y=conj(X,Z)
for a,b in product(C,repeat=2):
    if sq(a)==sq(b):continue
    assert conj(a,conj(a,b))==inv(b) and conj(a,b)==inv(conj(b,a))
    assert len(generated(a,b))==24
def signed(a):
    return tuple(next((i,t) for i,u in enumerate((X,Y,Z)) for t in [1,-1]
                      if (u if t==1 else inv(u))==conj(a,v)) for v in (X,Y,Z))
rotations={signed(p) for p in P}
assert len(rotations)==24
for (i,a),(j,b),(k,c) in rotations:
    assert (j-i)*(k-i)*(k-j)*a*b*c == 2
print('6 cycles, 3 inverse pairs, all 24 ordered pairs across axes generate 24 proper rotations')
plus,minus=1,-1
Q=[plus,minus]+C
def flip(a):return -a if type(a)==int else inv(a)
def mul(a,b):
    if a==plus:return b
    if b==plus:return a
    if a==minus:return flip(b)
    if b==minus:return flip(a)
    if a==b:return minus
    if a==inv(b):return plus
    return conj(a,b)
assert all(mul(mul(a,b),c)==mul(a,mul(b,c)) for a,b,c in product(Q,repeat=3))
assert all(len({mul(a,b) for b in Q})==8 for a in Q)
print('8 elements, 512 associativity triples, 8 bijective left multiplications')
# An affine rival with the same signed symmetry.
s=(1,1,1)
assert all(all(abs(t*s[i])==1 for i,t in r) for r in rotations)
p=(1+F(sum(s),3))/2
q=sum((1-F(x*x))/2 for x in s)/3
assert p==1 and q==0 and 2-3*q==2
assert (1-2*q)-3*F(1,3)==0 and (2*p-1)-3!=0
print('Cube rival, all signs supported. Matched vertex: p = 1, pooled q = 0. Direct tie fails.')
